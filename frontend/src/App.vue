<template>
  <div class="app-layout" @click="closeMenus">
    <aside class="sidebar">
      <div class="sidebar-header">
        <h2 class="sidebar-title">智能 OnCall 助手</h2>
      </div>
      <div class="sidebar-content">
        <button class="new-chat-btn" type="button" @click.stop="newChat">
          <svg viewBox="0 0 24 24" fill="none"><path d="M12 5V19M5 12H19" stroke="currentColor" stroke-width="2" stroke-linecap="round" /></svg>
          <span>新建对话</span>
        </button>
        <div class="chat-history-section">
          <div class="history-header"><span>近期对话</span></div>
          <div class="chat-history-list">
            <div
              v-for="history in chatHistories"
              :key="history.id"
              class="history-item"
              :class="{ active: history.id === sessionId }"
              @click="loadChatHistory(history.id)"
            >
              <div class="history-item-content">
                <span class="history-item-title">{{ history.title }}</span>
              </div>
              <button class="history-item-delete" type="button" title="删除" @click.stop="deleteChatHistory(history.id)">
                <svg viewBox="0 0 24 24" fill="none"><path d="M18 6L6 18M6 6L18 18" stroke="currentColor" stroke-width="2" stroke-linecap="round" /></svg>
              </button>
            </div>
          </div>
        </div>
      </div>
    </aside>

    <main class="main-content">
      <button class="ai-ops-top-btn" type="button" :disabled="isBusy" @click="triggerAIOps">
        <svg viewBox="0 0 24 24" fill="none">
          <path d="M12 2L2 7L12 12L22 7L12 2Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
          <path d="M2 17L12 22L22 17" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
          <path d="M2 12L12 17L22 12" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
        </svg>
        <span>AI Ops</span>
      </button>

      <div class="chat-container" :class="{ centered: messages.length === 0 }">
        <div class="welcome-greeting"><p>你好！我是智能 OnCall 小助手</p></div>

        <div ref="chatMessagesRef" class="chat-messages">
          <div
            v-for="message in messages"
            :key="message.id"
            class="message"
            :class="[message.type, { streaming: message.streaming, 'aiops-message': message.aiops }]"
          >
            <div v-if="message.type === 'assistant'" class="message-avatar">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M12 2L15.09 8.26L22 9.27L17 14.14L18.18 21.02L12 17.77L5.82 21.02L7 14.14L2 9.27L8.91 8.26L12 2Z" fill="white" /></svg>
            </div>
            <div class="message-content-wrapper">
              <div v-if="message.details?.length" class="aiops-details">
                <div class="details-toggle" :class="{ expanded: message.detailsOpen }" @click="message.detailsOpen = !message.detailsOpen">
                  <svg class="toggle-icon" viewBox="0 0 24 24" fill="none"><path d="M9 18L15 12L9 6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" /></svg>
                  <span>查看详细步骤 ({{ message.details.length }} 条)</span>
                </div>
                <div class="details-content" :class="{ expanded: message.detailsOpen }">
                  <div v-for="(detail, index) in message.details" :key="index" class="detail-item">
                    <strong>步骤 {{ index + 1 }}:</strong> {{ detail }}
                  </div>
                </div>
              </div>
              <div v-if="message.loading" class="message-content loading-message-content">
                <span>{{ message.content }}</span>
                <span class="loading-spinner-icon"><span class="loading-spinner-inline"></span></span>
              </div>
              <div v-else class="message-content" v-html="renderMessage(message)"></div>
            </div>
          </div>
        </div>

        <div class="chat-input-container">
          <div class="input-group-wrapper">
            <div class="input-wrapper">
              <input
                v-model="messageInput"
                type="text"
                maxlength="1000"
                class="message-input"
                placeholder="问问智能 OnCall 助手"
                :disabled="isBusy"
                @keydown.enter.prevent="sendMessage"
              />
              <div class="input-bottom-bar">
                <div class="tools-btn-wrapper" :class="{ active: toolsOpen }">
                  <button class="tools-btn" type="button" title="更多选项" @click.stop="toolsOpen = !toolsOpen">
                    <svg class="tools-icon" viewBox="0 0 24 24" fill="none">
                      <circle cx="12" cy="12" r="1.5" fill="currentColor" />
                      <circle cx="19" cy="12" r="1.5" fill="currentColor" />
                      <circle cx="5" cy="12" r="1.5" fill="currentColor" />
                    </svg>
                  </button>
                  <div class="tools-menu">
                    <div class="tools-menu-item" @click.stop="chooseFile">
                      <svg viewBox="0 0 24 24" fill="none"><path d="M21.44 11.05l-9.19 9.19a6 6 0 0 1-8.49-8.49l9.19-9.19a4 4 0 0 1 5.66 5.66l-9.2 9.19a2 2 0 0 1-2.83-2.83l8.49-8.48" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" /></svg>
                      <span>上传文件</span>
                    </div>
                  </div>
                </div>
                <div class="right-actions">
                  <div class="mode-selector-wrapper" :class="{ active: modeOpen }">
                    <button class="mode-selector-btn" type="button" @click.stop="modeOpen = !modeOpen">
                      <span>{{ currentMode === 'quick' ? '快速' : '流式' }}</span>
                      <svg class="dropdown-arrow" viewBox="0 0 24 24" fill="none"><path d="M6 9L12 15L18 9" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" /></svg>
                    </button>
                    <div class="mode-dropdown">
                      <div class="dropdown-header">选择对话方式</div>
                      <div class="dropdown-item" :class="{ active: currentMode === 'quick' }" @click.stop="selectMode('quick')">
                        <div class="dropdown-item-main"><span>快速</span><span class="badge-new">新</span></div>
                        <div class="dropdown-item-sub">快速对话</div>
                      </div>
                      <div class="dropdown-item" :class="{ active: currentMode === 'stream' }" @click.stop="selectMode('stream')">
                        <div class="dropdown-item-main"><span>流式</span></div>
                        <div class="dropdown-item-sub">流式对话</div>
                      </div>
                    </div>
                  </div>
                  <button class="send-btn-circle" type="button" title="发送" :disabled="isBusy || !messageInput.trim()" @click="sendMessage">
                    <svg viewBox="0 0 24 24" fill="none"><path d="M22 2L11 13M22 2L15 22L11 13M22 2L2 9L11 13" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" /></svg>
                  </button>
                </div>
              </div>
            </div>
          </div>
          <input ref="fileInputRef" type="file" accept=".txt,.md,.markdown" style="display:none" @change="handleFileSelect" />
        </div>
      </div>
    </main>

    <div v-if="overlay.visible" class="loading-overlay" style="display:flex">
      <div class="loading-content">
        <div class="loading-spinner"></div>
        <div class="loading-text">{{ overlay.title }}</div>
        <div class="loading-subtext">{{ overlay.subtitle }}</div>
      </div>
    </div>

    <div
      v-for="notice in notifications"
      :key="notice.id"
      class="notification"
      :class="notice.type"
      :style="{ backgroundColor: notice.color }"
    >
      {{ notice.message }}
    </div>
  </div>
</template>

<script setup>
import { computed, nextTick, onMounted, ref } from 'vue'
import { marked } from 'marked'
import hljs from 'highlight.js'

const apiBaseUrl = '/api'
const currentMode = ref('quick')
const sessionId = ref(generateSessionId())
const messageInput = ref('')
const messages = ref([])
const chatHistories = ref(loadChatHistories())
const isBusy = ref(false)
const isCurrentChatFromHistory = ref(false)
const modeOpen = ref(false)
const toolsOpen = ref(false)
const chatMessagesRef = ref(null)
const fileInputRef = ref(null)
const notifications = ref([])
const overlay = ref({ visible: false, title: '', subtitle: '' })

const historyMessages = computed(() =>
  messages.value.filter((message) => !message.loading).map((message) => ({
    type: message.type,
    content: message.content,
    timestamp: message.timestamp
  }))
)

marked.setOptions({
  breaks: true,
  gfm: true,
  highlight(code, lang) {
    if (lang && hljs.getLanguage(lang)) {
      return hljs.highlight(code, { language: lang }).value
    }
    return code
  }
})

onMounted(scrollToBottom)

function generateSessionId() {
  return `session-${Date.now()}-${Math.random().toString(36).slice(2, 11)}`
}

function loadChatHistories() {
  try {
    return JSON.parse(localStorage.getItem('chatHistories') || '[]')
  } catch {
    return []
  }
}

function persistChatHistories() {
  localStorage.setItem('chatHistories', JSON.stringify(chatHistories.value))
}

function closeMenus() {
  modeOpen.value = false
  toolsOpen.value = false
}

function selectMode(mode) {
  currentMode.value = mode
  modeOpen.value = false
}

function renderMessage(message) {
  if (message.type !== 'assistant' && !message.aiops) return escapeHtml(message.content)
  return marked.parse(message.content || '')
}

function escapeHtml(text) {
  const div = document.createElement('div')
  div.textContent = text || ''
  return div.innerHTML
}

function createMessage(type, content, options = {}) {
  return {
    id: `msg-${Date.now()}-${Math.random().toString(36).slice(2, 8)}`,
    type,
    content,
    timestamp: new Date().toISOString(),
    streaming: Boolean(options.streaming),
    loading: Boolean(options.loading),
    aiops: Boolean(options.aiops),
    details: options.details || [],
    detailsOpen: false
  }
}

function addMessage(type, content, options = {}) {
  const message = createMessage(type, content, options)
  messages.value.push(message)
  if (options.save !== false && !message.loading) syncCurrentHistory()
  scrollToBottom()
  return message
}

function updateMessage(message, patch) {
  Object.assign(message, patch)
  scrollToBottom()
}

function scrollToBottom() {
  nextTick(() => {
    if (chatMessagesRef.value) chatMessagesRef.value.scrollTop = chatMessagesRef.value.scrollHeight
    nextTick(() => document.querySelectorAll('pre code').forEach((block) => hljs.highlightElement(block)))
  })
}

function closeCurrentChat() {
  syncCurrentHistory()
  messages.value = []
  sessionId.value = generateSessionId()
  isCurrentChatFromHistory.value = false
}

function newChat() {
  if (isBusy.value) {
    showNotification('请等待当前操作完成后再新建对话', 'warning')
    return
  }
  closeCurrentChat()
}

async function sendMessage() {
  const text = messageInput.value.trim()
  if (!text || isBusy.value) return
  addMessage('user', text)
  messageInput.value = ''
  isBusy.value = true
  try {
    if (currentMode.value === 'stream') await sendStreamMessage(text)
    else await sendQuickMessage(text)
    syncCurrentHistory()
  } catch (error) {
    addMessage('assistant', `错误: ${error.message || error}`, { save: true })
    showNotification(`请求失败: ${error.message || error}`, 'error')
  } finally {
    isBusy.value = false
  }
}

async function sendQuickMessage(text) {
  const loading = addMessage('assistant', '思考中...', { loading: true, save: false })
  const response = await fetch(`${apiBaseUrl}/chat`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ Id: sessionId.value, Question: text })
  })
  if (!response.ok) throw new Error(`HTTP 错误: ${response.status}`)
  const data = await response.json()
  const chatResponse = data.data || {}
  if (data.code === 200 && chatResponse.success) {
    updateMessage(loading, { content: chatResponse.answer || '（无回复内容）', loading: false })
    return
  }
  throw new Error(chatResponse.errorMessage || data.message || '请求失败')
}

async function sendStreamMessage(text) {
  const assistant = addMessage('assistant', '', { streaming: true, save: false })
  const response = await fetch(`${apiBaseUrl}/chat_stream`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ Id: sessionId.value, Question: text })
  })
  if (!response.ok) throw new Error(`HTTP 错误: ${response.status}`)
  let fullResponse = ''
  await readSseStream(response, (event) => {
    if (event.type === 'content') {
      fullResponse += event.data || ''
      updateMessage(assistant, { content: fullResponse })
    } else if (event.type === 'done' || event.type === 'complete') {
      updateMessage(assistant, { content: fullResponse, streaming: false })
    } else if (event.type === 'error') {
      throw new Error(event.data || '流式对话失败')
    }
  })
  updateMessage(assistant, { content: fullResponse || assistant.content, streaming: false })
}

async function readSseStream(response, onMessage) {
  const reader = response.body.getReader()
  const decoder = new TextDecoder()
  let buffer = ''
  try {
    while (true) {
      const { done, value } = await reader.read()
      if (done) break
      buffer += decoder.decode(value, { stream: true })
      const chunks = buffer.split('\n\n')
      buffer = chunks.pop() || ''
      for (const chunk of chunks) {
        const dataLines = chunk.split('\n').filter((line) => line.startsWith('data:')).map((line) => line.slice(5).trim())
        for (const rawData of dataLines) {
          if (!rawData || rawData === '[DONE]') continue
          try {
            onMessage(JSON.parse(rawData))
          } catch {
            onMessage({ type: 'content', data: rawData })
          }
        }
      }
    }
  } finally {
    reader.releaseLock()
  }
}

function syncCurrentHistory() {
  const savedMessages = historyMessages.value
  if (!savedMessages.length) return
  const firstUser = savedMessages.find((message) => message.type === 'user')
  const title = (firstUser?.content || savedMessages[0].content || '新对话').slice(0, 32)
  const payload = {
    id: sessionId.value,
    title,
    updatedAt: new Date().toISOString(),
    messages: savedMessages
  }
  const index = chatHistories.value.findIndex((history) => history.id === sessionId.value)
  if (index >= 0) chatHistories.value[index] = payload
  else chatHistories.value.unshift(payload)
  chatHistories.value = chatHistories.value.slice(0, 30)
  persistChatHistories()
}

async function loadChatHistory(historyId) {
  if (isBusy.value) return
  const localHistory = chatHistories.value.find((history) => history.id === historyId)
  if (!localHistory) return
  syncCurrentHistory()
  sessionId.value = historyId
  isCurrentChatFromHistory.value = true
  try {
    const response = await fetch(`${apiBaseUrl}/chat/session/${historyId}`)
    if (response.ok) {
      const data = await response.json()
      const backendHistory = data.history || []
      if (backendHistory.length) {
        messages.value = backendHistory.map((item) => createMessage(item.role === 'user' ? 'user' : 'assistant', item.content, { save: false }))
        scrollToBottom()
        return
      }
    }
  } catch {
    // fall back to local history
  }
  messages.value = localHistory.messages.map((item) => createMessage(item.type, item.content, { save: false }))
  scrollToBottom()
}

async function deleteChatHistory(historyId) {
  try {
    await fetch(`${apiBaseUrl}/chat/clear`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ sessionId: historyId })
    })
  } catch {}
  chatHistories.value = chatHistories.value.filter((history) => history.id !== historyId)
  persistChatHistories()
  if (sessionId.value === historyId) closeCurrentChat()
  showNotification('会话已删除', 'success')
}

function chooseFile() {
  toolsOpen.value = false
  fileInputRef.value?.click()
}

function handleFileSelect(event) {
  const file = event.target.files?.[0]
  if (!file) return
  uploadFile(file).finally(() => {
    event.target.value = ''
  })
}

function validateFile(file) {
  const name = file.name.toLowerCase()
  if (!['.txt', '.md', '.markdown'].some((ext) => name.endsWith(ext))) throw new Error('只支持上传 TXT 或 Markdown 文件')
  if (file.size > 50 * 1024 * 1024) throw new Error('文件大小不能超过 50MB')
}

async function uploadFile(file) {
  try {
    validateFile(file)
    isBusy.value = true
    overlay.value = { visible: true, title: '正在上传文件...', subtitle: `上传: ${file.name}` }
    const formData = new FormData()
    formData.append('file', file)
    const response = await fetch(`${apiBaseUrl}/upload`, { method: 'POST', body: formData })
    if (!response.ok) throw new Error(`HTTP 错误: ${response.status}`)
    const data = await response.json()
    if ((data.code === 200 || data.message === 'success') && data.data) {
      addMessage('assistant', `${file.name} 上传到知识库成功`)
      showNotification('文件上传成功', 'success')
    } else {
      throw new Error(data.message || '上传失败')
    }
  } catch (error) {
    showNotification(`文件上传失败: ${error.message || error}`, 'error')
  } finally {
    isBusy.value = false
    overlay.value = { visible: false, title: '', subtitle: '' }
  }
}

async function triggerAIOps() {
  if (isBusy.value) {
    showNotification('请等待当前操作完成', 'warning')
    return
  }
  closeCurrentChat()
  const aiopsMessage = addMessage('assistant', '分析中...', { loading: true, aiops: true, save: false })
  isBusy.value = true
  try {
    const response = await fetch(`${apiBaseUrl}/aiops`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ session_id: sessionId.value })
    })
    if (!response.ok) throw new Error(`HTTP 错误: ${response.status}`)
    let fullResponse = ''
    const details = []
    await readSseStream(response, (event) => {
      if (event.type === 'step_complete') details.push(event.current_step || event.message || '步骤完成')
      const text = formatAIOpsEvent(event)
      if (text) {
        fullResponse += text
        updateMessage(aiopsMessage, { content: fullResponse, loading: false, aiops: true, details })
      }
      if (event.type === 'error') throw new Error(event.message || event.data || '智能运维分析失败')
    })
    updateMessage(aiopsMessage, { content: fullResponse || '诊断流程已完成', loading: false, aiops: true, details })
    syncCurrentHistory()
  } catch (error) {
    updateMessage(aiopsMessage, { content: `抱歉，智能运维分析时出现错误: ${error.message || error}`, loading: false, aiops: true })
    showNotification(`AI Ops 失败: ${error.message || error}`, 'error')
  } finally {
    isBusy.value = false
  }
}

function formatAIOpsEvent(event) {
  if (!event || !event.type) return ''
  if (event.type === 'status') return `\n${event.message || ''}\n`
  if (event.type === 'plan') {
    const plan = Array.isArray(event.plan) ? event.plan.map((item, index) => `${index + 1}. ${item}`).join('\n') : ''
    return `\n\n## 执行计划\n${event.message || ''}\n\n${plan}\n`
  }
  if (event.type === 'step_complete') return `\n- ${event.message || event.current_step || '步骤完成'}\n`
  if (event.type === 'report') return `\n\n## 诊断报告\n\n${event.report || ''}\n`
  if (event.type === 'complete') return event.response ? `\n\n${event.response}` : '\n\n诊断完成。\n'
  if (event.type === 'content') return event.data || ''
  return ''
}

function showNotification(message, type = 'info') {
  const colors = { info: '#1a73e8', success: '#34a853', warning: '#fbbc04', error: '#ea4335' }
  const notice = {
    id: `notice-${Date.now()}-${Math.random().toString(36).slice(2, 8)}`,
    message,
    type,
    color: colors[type] || colors.info
  }
  notifications.value.push(notice)
  setTimeout(() => {
    notifications.value = notifications.value.filter((item) => item.id !== notice.id)
  }, 3000)
}
</script>
