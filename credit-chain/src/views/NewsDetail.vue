<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const id = computed(() => route.params.id)

const mock = {
  n1: { title: '平台上线：可信确权助力应收账款高效流转', publishedAt: '2025-08-12', content: '众企信链正式上线，提供链信与众信两大能力，助力企业应收账款可信确权与公开披露。' },
  n2: { title: '合作升级：引入多家法律/公证/仲裁机构', publishedAt: '2025-07-30', content: '多机构协作共建可信生态，为企业提供合规与效率保障。' },
  n3: { title: '产品更新：公告检索体验与性能优化', publishedAt: '2025-07-15', content: '新增筛选与排序，移动端适配优化，检索更快更准。' },
}
const data = computed(() => mock[id.value] || { title: '未找到内容', publishedAt: '', content: '' })
</script>

<template>
  <div class="container page">
    <header class="page-hero">
      <h1>{{ data.title }}</h1>
      <div class="meta">{{ data.publishedAt }}</div>
    </header>
    <article class="content">
      <p>{{ data.content }}</p>
    </article>
  </div>
</template>

<style scoped>
.page { padding: 24px 0 40px; }
.page-hero { padding: 12px 0 16px; border-bottom: 1px solid #eef0f3; margin-bottom: 20px; }
.meta { color: #999; }
.content { line-height: 1.8; }
</style> 