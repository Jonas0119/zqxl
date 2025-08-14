<script setup>
import { ref, computed } from 'vue'

const keyword = ref('')
const dateStart = ref('')
const dateEnd = ref('')

const allNews = ref([
  { id: 'n1', title: '平台上线：可信确权助力应收账款高效流转', publishedAt: '2025-08-12', summary: '众企信链正式上线，聚焦确权与公示两大核心能力，提供合同/证明文件的合规模板、流程化审核与上链留痕，支持企业高效管理应收账款数据资产。' },
  { id: 'n2', title: '合作升级：引入多家法律/公证/仲裁机构', publishedAt: '2025-07-30', summary: '多机构协作建立统一服务标准，覆盖受理、核验、出具文书到上链归档的全流程，进一步提升办理效率与合规性，降低企业沟通成本。' },
  { id: 'n3', title: '产品更新：公告检索体验与性能优化', publishedAt: '2025-07-15', summary: '新增公告筛选与排序、关键字搜索与日期区间过滤，移动端阅读体验与加载性能全面优化，公示信息更清晰、响应更迅速。' },
])

const newsList = computed(() => {
  const start = dateStart.value ? new Date(dateStart.value) : null
  const end = dateEnd.value ? new Date(dateEnd.value) : null
  return allNews.value.filter(n => {
    const byKw = keyword.value ? (n.title.includes(keyword.value) || n.summary.includes(keyword.value)) : true
    const d = new Date(n.publishedAt)
    const byStart = start ? d >= start : true
    const byEnd = end ? d <= end : true
    return byKw && byStart && byEnd
  })
})
</script>

<template>
  <div class="container page">
    <header class="page-hero">
      <h1>信链动态</h1>
      <p>平台新闻与行业资讯。</p>
    </header>

    <div class="filters">
      <input v-model="keyword" placeholder="搜索标题/摘要" />
      <input v-model="dateStart" type="date" />
      <span class="sep">至</span>
      <input v-model="dateEnd" type="date" />
    </div>

    <div class="list">
      <RouterLink v-for="n in newsList" :key="n.id" :to="`/news/${n.id}`" class="item">
        <h3>{{ n.title }}</h3>
        <div class="meta">{{ n.publishedAt }}</div>
        <p>{{ n.summary }}</p>
      </RouterLink>
    </div>
  </div>
</template>

<style scoped>
.page { padding: 24px 0 40px; }
.page-hero { padding: 12px 0 16px; border-bottom: 1px solid #eef0f3; margin-bottom: 20px; }
.filters { display:flex; align-items:center; gap:8px; margin: 12px 0 16px; }
.filters input { border:1px solid #cfd6e4; border-radius:10px; padding:8px 12px; }
.sep { color:#999; }
.list { display: grid; gap: 12px; }
.item { display:block; border: 1px solid #eef0f3; border-radius: 12px; padding: 16px; background: #fff; color: inherit; text-decoration: none; }
.item h3 { margin: 0 0 6px; }
.item .meta { color: #999; font-size: 12px; margin-bottom: 8px; }
.item p { margin:0; display:-webkit-box; -webkit-line-clamp:2; -webkit-box-orient:vertical; overflow:hidden; }
</style> 