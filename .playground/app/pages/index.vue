<script setup lang="ts">
import type { UiButtonVariant } from '../../../app/components/ui/UiButton.vue'
import type { UiSidebarItem } from '../../../app/components/ui/UiSidebar.vue'

const toast = useToast()

const buttonVariants: UiButtonVariant[] = ['primary', 'secondary', 'danger', 'ghost', 'danger-ghost']
const buttonSizes = ['sm', 'md', 'lg'] as const
const alertVariants = ['danger', 'warning', 'success', 'info'] as const
const badgeVariants = ['success', 'danger', 'warning', 'primary', 'neutral'] as const

const isModalOpen = ref(false)
const isSaving = ref(false)

const menuItems: UiSidebarItem[] = [
  { label: 'Botones', to: '/#botones', icon: 'M4 7h16M4 12h16M4 17h10', section: 'Componentes' },
  { label: 'Tarjetas', to: '/#tarjetas', icon: 'M4 5h16v14H4zM4 10h16', section: 'Componentes' },
  { label: 'Avisos', to: '/#avisos', icon: 'M12 8v5M12 16h.01M3 12a9 9 0 1018 0 9 9 0 00-18 0', section: 'Componentes' },
  { label: 'Notificaciones', to: '/#toasts', icon: 'M6 8a6 6 0 0112 0c0 7 3 9 3 9H3s3-2 3-9M10 21h4', section: 'Interacción' },
  { label: 'Modal', to: '/#modal', icon: 'M5 5h14v14H5zM9 9h6', section: 'Interacción' }
]

function simulateSave() {
  isSaving.value = true
  setTimeout(() => {
    isSaving.value = false
    isModalOpen.value = false
    toast.success('Cambios guardados')
  }, 1200)
}
</script>

<template>
  <UiAppShell :items="menuItems" brand="Andromeda" brand-to="/" storage-key="andromeda.playground.sidebar">
    <div class="flex flex-col gap-10">
      <UiPageHeader title="Vitrina de Andromeda" description="Componentes reales del sistema de diseño compartido." />

      <section id="botones" class="flex flex-col gap-4">
        <h2 class="text-xl font-semibold text-text">Botones</h2>
        <UiCard title="Variantes y tamaños">
          <div class="flex flex-col gap-4">
            <div v-for="size in buttonSizes" :key="size" class="flex flex-wrap items-center gap-3">
              <UiButton v-for="variant in buttonVariants" :key="variant" :variant="variant" :size="size">
                {{ variant }} {{ size }}
              </UiButton>
            </div>
          </div>
        </UiCard>
        <UiCard title="Estados">
          <div class="flex flex-wrap items-center gap-3">
            <UiButton loading>Guardando</UiButton>
            <UiButton variant="secondary" loading>Cargando</UiButton>
            <UiButton variant="danger" loading>Eliminando</UiButton>
            <UiButton disabled>Deshabilitado</UiButton>
          </div>
        </UiCard>
      </section>

      <section id="tarjetas" class="flex flex-col gap-4">
        <h2 class="text-xl font-semibold text-text">Tarjetas</h2>
        <div class="grid gap-4 md:grid-cols-2">
          <UiCard title="Con cabecera" description="Título, descripción y acciones.">
            <template #actions>
              <UiButton size="sm" variant="ghost">Editar</UiButton>
            </template>
            <p class="text-sm text-text-muted">Cuerpo de la tarjeta.</p>
            <template #footer>
              <span class="text-xs text-text-muted">Pie de tarjeta</span>
            </template>
          </UiCard>
          <UiCard shadow="md">
            <p class="text-sm text-text-muted">Tarjeta sin cabecera y con sombra media.</p>
          </UiCard>
        </div>
      </section>

      <section id="avisos" class="flex flex-col gap-4">
        <h2 class="text-xl font-semibold text-text">Avisos, spinner y chips de estado</h2>
        <div class="flex flex-col gap-3">
          <UiAlert
            v-for="variant in alertVariants"
            :key="variant"
            :variant="variant"
            :title="`Aviso ${variant}`"
            message="Mensaje de ejemplo del aviso en línea."
          />
        </div>
        <UiCard title="Spinner">
          <div class="flex items-center gap-4">
            <UiSpinner size="sm" color="primary" />
            <UiSpinner size="md" color="primary" />
            <UiSpinner size="lg" color="primary" />
          </div>
        </UiCard>
        <UiCard title="Chips de estado">
          <div class="flex flex-wrap items-center gap-3">
            <UiStatusBadge :active="true" />
            <UiStatusBadge :active="false" />
            <UiStatusBadge v-for="variant in badgeVariants" :key="variant" :variant="variant" :label="variant" dot />
          </div>
        </UiCard>
      </section>

      <section id="toasts" class="flex flex-col gap-4">
        <h2 class="text-xl font-semibold text-text">Notificaciones (toast)</h2>
        <UiCard title="useToast">
          <div class="flex flex-wrap gap-3">
            <UiButton @click="toast.success('Operación exitosa')">Success</UiButton>
            <UiButton variant="danger" @click="toast.error('Ocurrió un error')">Error</UiButton>
            <UiButton variant="secondary" @click="toast.warning('Revisa los datos')">Warning</UiButton>
            <UiButton variant="ghost" @click="toast.info('Información útil')">Info</UiButton>
          </div>
        </UiCard>
      </section>

      <section id="modal" class="flex flex-col gap-4">
        <h2 class="text-xl font-semibold text-text">Modal</h2>
        <UiCard title="UiModal">
          <UiButton @click="isModalOpen = true">Abrir modal</UiButton>
        </UiCard>
        <UiModal v-model:open="isModalOpen" title="Modal de ejemplo" description="Se cierra con Esc, el fondo o la X." :dismissable="!isSaving">
          <p class="text-sm text-text-muted">Contenido del modal.</p>
          <template #footer>
            <UiButton variant="secondary" :disabled="isSaving" @click="isModalOpen = false">Cancelar</UiButton>
            <UiButton :loading="isSaving" @click="simulateSave">Guardar</UiButton>
          </template>
        </UiModal>
      </section>
    </div>
  </UiAppShell>
</template>
