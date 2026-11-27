/**
 * Vitrina local de Andromeda: app Nuxt mínima que extiende la capa y muestra
 * sus componentes reales. No se publica (`files` de package.json no la incluye).
 * La capa no declara `compatibilityDate`, por lo que se fija aquí.
 */
export default defineNuxtConfig({
  extends: ['..'],
  compatibilityDate: '2025-07-15',
  devtools: { enabled: false }
})
