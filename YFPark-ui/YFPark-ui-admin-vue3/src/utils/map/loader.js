/**
 * 管理后台地图 SDK 加载器
 *
 * 腾讯使用 v2 JS（qq.maps），高德使用 JS API 2.0（AMap）。
 * 地图未开启时不注入任何脚本。
 */

const DEFAULT_TENCENT_V2 = 'https://map.qq.com/api/js'
const DEFAULT_AMAP = 'https://webapi.amap.com/maps'

// 地图配置接口已下线，统一按未开启处理
const DEFAULT_CLIENT_CONFIG = { enabled: false }
let cachedConfig = DEFAULT_CLIENT_CONFIG
const scriptPromises = {}

function getFlags() {
  if (!window.__map_sdk_loaded) {
    window.__map_sdk_loaded = {
      tencent_v2: false,
      tencent_gl: false,
      amap: false
    }
  }
  return window.__map_sdk_loaded
}

const isTencentReady = () => !!(window.qq && window.qq.maps && window.qq.maps.LatLng)
const isAmapReady = () => !!(window.AMap && window.AMap.Map)

/**
 * 腾讯 v2 / 高德 JS 都存在二次异步初始化，脚本 onload 后 SDK 可能尚未就绪，
 * 这里轮询等待真正的构造函数可用，避免 instanceof / new 报错。
 */
function waitForReady(check, timeout = 10000) {
  return new Promise((resolve, reject) => {
    if (check()) return resolve()
    const start = Date.now()
    const timer = setInterval(() => {
      if (check()) {
        clearInterval(timer)
        resolve()
      } else if (Date.now() - start > timeout) {
        clearInterval(timer)
        reject(new Error('地图 SDK 初始化超时，请检查 key 是否有效'))
      }
    }, 50)
  })
}

function injectScript(id, src) {
  const flags = getFlags()
  if (flags[id]) return Promise.resolve()
  if (scriptPromises[id]) return scriptPromises[id]

  scriptPromises[id] = new Promise((resolve, reject) => {
    const script = document.createElement('script')
    script.id = `map-sdk-${id}`
    script.async = true
    script.src = src
    script.onload = () => {
      flags[id] = true
      resolve()
    }
    script.onerror = () => {
      delete scriptPromises[id]
      reject(new Error(`地图 SDK 加载失败：${src}`))
    }
    document.head.appendChild(script)
  })
  return scriptPromises[id]
}

export function getMapClientConfig() {
  // 不再请求后端 client-config，固定按地图未开启处理
  return Promise.resolve(DEFAULT_CLIENT_CONFIG)
}

export function getCachedMapConfig() {
  return cachedConfig
}

export async function loadMapSdk(provider) {
  const config = await getMapClientConfig()
  if (!config || !config.enabled) {
    return { enabled: false, provider: null, config }
  }
  const target = provider || config.provider || 'tencent'

  if (target === 'amap') {
    const amap = config.amap || {}
    if (!amap.jsKey) throw new Error('未配置高德前端 JS key')
    if (!isAmapReady()) {
      if (amap.securityJsCode) {
        window._AMapSecurityConfig = { securityJsCode: amap.securityJsCode }
      }
      await injectScript(
        'amap',
        `${amap.jsUrl || DEFAULT_AMAP}?v=${amap.version || '2.0'}&key=${amap.jsKey}`
      )
      await waitForReady(isAmapReady)
    }
    getFlags().amap = true
    return { enabled: true, provider: 'amap', config }
  }

  const tencent = config.tencent || {}
  if (!tencent.jsKey) throw new Error('未配置腾讯前端 JS key')
  if (!isTencentReady()) {
    // 腾讯 v2 SDK 不带 callback 时会用 document.write 同步写脚本，async 注入会被浏览器拒绝
    const callback = `__map_sdk_cb_tencent_${Date.now()}`
    window[callback] = () => {}
    await injectScript(
      'tencent_v2',
      `${tencent.v2JsUrl || DEFAULT_TENCENT_V2}?v=${
        tencent.v2Version || '2.exp'
      }&key=${tencent.jsKey}&callback=${callback}`
    )
    await waitForReady(isTencentReady)
  }
  getFlags().tencent_v2 = true
  return { enabled: true, provider: 'tencent', config }
}
