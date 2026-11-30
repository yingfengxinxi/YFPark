import { loadMapSdk } from './loader'

/**
 * 管理后台地图适配器
 *
 * 统一腾讯 v2（qq.maps）与高德（AMap）的常用能力：
 * Marker / Label / Circle / 事件 / 视野 / 销毁。
 */

function tencentLatLng(position) {
  if (!position) return null
  if (position instanceof window.qq.maps.LatLng) return position
  return new window.qq.maps.LatLng(Number(position.lat), Number(position.lng))
}

function amapLngLat(position) {
  if (!position) return null
  if (Array.isArray(position)) return position
  return [Number(position.lng), Number(position.lat)]
}

function createTencentAdapter(el, center, opts) {
  const map = new window.qq.maps.Map(el, {
    center: tencentLatLng(center),
    zoom: opts.zoom || 13,
    showControl: false,
    zoomControl: false,
    mapTypeId: window.qq.maps.MapTypeId.ROADMAP,
    ...(opts.mapOptions || {})
  })
  const listeners = []

  const listen = (target, event, handler) => {
    const listener = window.qq.maps.event.addListener(target, event, handler)
    listeners.push(listener)
    return listener
  }

  return {
    provider: 'tencent',
    raw: map,

    addLabel({ position, html, onClick, style } = {}) {
      const label = new window.qq.maps.Label({
        map,
        position: tencentLatLng(position),
        content: html
      })
      if (style) label.setStyle(style)
      if (onClick) listen(label, 'click', onClick)
      return {
        raw: label,
        setPosition: (p) => label.setPosition(tencentLatLng(p)),
        remove: () => label.setMap(null)
      }
    },

    addCircle({ center, radius, style = {} } = {}) {
      const circle = new window.qq.maps.Circle({
        map,
        center: tencentLatLng(center),
        radius: Number(radius),
        strokeColor: style.strokeColor || '#17a1e6',
        strokeWeight: style.strokeWeight || 1,
        fillColor: style.fillColor || '#17a1e6',
        fillOpacity: style.fillOpacity === undefined ? 0.15 : style.fillOpacity
      })
      return {
        raw: circle,
        remove: () => circle.setMap(null)
      }
    },

    on(event, handler) {
      const listener = listen(map, event, handler)
      return () => window.qq.maps.event.removeListener(listener)
    },

    setCenter(position) {
      map.setCenter(tencentLatLng(position))
    },

    getZoom() {
      return map.getZoom()
    },

    panTo(position) {
      map.panTo(tencentLatLng(position))
    },

    zoomTo(zoom) {
      map.zoomTo(zoom)
    },

    destroy() {
      if (window.qq && window.qq.maps && window.qq.maps.event) {
        listeners.forEach((listener) =>
          window.qq.maps.event.removeListener(listener)
        )
        try {
          window.qq.maps.event.clearInstanceListeners(map)
        } catch (e) {
          // ignore
        }
      }
      if (el) el.innerHTML = ''
    }
  }
}

function createAmapAdapter(el, center, opts) {
  const map = new window.AMap.Map(el, {
    center: amapLngLat(center),
    zoom: opts.zoom || 13,
    ...(opts.mapOptions || {})
  })
  const listeners = []

  const bind = (target, event, handler) => {
    target.on(event, handler)
    listeners.push({ target, event, handler })
    return () => target.off(event, handler)
  }

  return {
    provider: 'amap',
    raw: map,

    addLabel({ position, html, onClick, style } = {}) {
      const size = style && style.width ? style.width : '20px'
      const label = new window.AMap.Marker({
        map,
        position: amapLngLat(position),
        content: `<div style="width:${size};height:${size}">${html || ''}</div>`,
        anchor: 'center'
      })
      if (onClick) bind(label, 'click', onClick)
      return {
        raw: label,
        setPosition: (p) => label.setPosition(amapLngLat(p)),
        remove: () => {
          map.remove(label)
          label.setMap(null)
        }
      }
    },

    addCircle({ center, radius, style = {} } = {}) {
      const circle = new window.AMap.Circle({
        map,
        center: amapLngLat(center),
        radius: Number(radius),
        strokeColor: style.strokeColor || '#17a1e6',
        strokeWeight: style.strokeWeight || 1,
        fillColor: style.fillColor || '#17a1e6',
        fillOpacity: style.fillOpacity === undefined ? 0.15 : style.fillOpacity
      })
      return {
        raw: circle,
        remove: () => {
          map.remove(circle)
          circle.setMap(null)
        }
      }
    },

    on(event, handler) {
      const amapEvent = event === 'zoom_changed' ? 'zoomend' : event
      return bind(map, amapEvent, handler)
    },

    setCenter(position) {
      map.setCenter(amapLngLat(position))
    },

    getZoom() {
      return map.getZoom()
    },

    panTo(position) {
      map.panTo(amapLngLat(position))
    },

    zoomTo(zoom) {
      map.setZoom(zoom)
    },

    destroy() {
      listeners.forEach(({ target, event, handler }) => {
        try {
          target.off(event, handler)
        } catch (e) {
          // ignore
        }
      })
      listeners.length = 0
      map.destroy()
    }
  }
}

/**
 * 按当前配置创建地图适配器
 *
 * @param {HTMLElement} el 地图容器
 * @param {{lat:number|string, lng:number|string}} center 中心点
 * @param {object} [opts] { provider, zoom, mapOptions }
 * @returns {Promise<object|null>} 地图未开启时返回 null
 */
export async function createMapAdapter(el, center, opts = {}) {
  const loaded = await loadMapSdk(opts.provider)
  if (!loaded.enabled) return null
  return loaded.provider === 'amap'
    ? createAmapAdapter(el, center, opts)
    : createTencentAdapter(el, center, opts)
}
