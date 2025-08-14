<script setup>
import { ref, computed } from 'vue'

const keyword = ref('')
const status = ref('')
const dateStart = ref('')
const dateEnd = ref('')
const priceMin = ref('')
const priceMax = ref('')

const page = ref(1)
const pageSize = ref(10)

const statusMap = {
  listed: '挂牌中',
  auction: '拍卖中',
  transferred: '已转让',
  closed: '已结束'
}

const allNotices = ref([
  { id: 'A1001', code: 'A1001', name: '项目A-电子元器件采购', price: 3200000, transferorName: '甲方科技有限公司', managerName: '张三', startDate: '2025-08-01', endDate: '2025-08-15', status: 'listed', updatedAt: '2025-08-10', attachments: [{ title: '合同扫描件.pdf', url: '#' }] },
  { id: 'A1002', code: 'A1002', name: '项目B-物流服务合同', price: 1800000, transferorName: '乙方物流股份', managerName: '李四', startDate: '2025-08-05', endDate: '2025-08-20', status: 'auction', updatedAt: '2025-08-09' },
  { id: 'A1003', code: 'A1003', name: '项目C-机械设备供货', price: 5600000, transferorName: '丙方装备制造', managerName: '王五', startDate: '2025-08-02', endDate: '2025-08-22', status: 'listed', updatedAt: '2025-08-11' },
])

const filtered = computed(() => {
  const start = dateStart.value ? new Date(dateStart.value) : null
  const end = dateEnd.value ? new Date(dateEnd.value) : null
  const min = priceMin.value ? Number(priceMin.value) : null
  const max = priceMax.value ? Number(priceMax.value) : null
  return allNotices.value.filter(n => {
    const byKw = keyword.value ? (n.name.includes(keyword.value) || n.code.includes(keyword.value)) : true
    const bySt = status.value ? n.status === status.value : true
    const sd = new Date(n.startDate)
    const byStart = start ? sd >= start : true
    const byEnd = end ? sd <= end : true
    const byMin = min !== null ? n.price >= min : true
    const byMax = max !== null ? n.price <= max : true
    return byKw && bySt && byStart && byEnd && byMin && byMax
  })
})

const total = computed(() => filtered.value.length)
const totalPages = computed(() => Math.max(1, Math.ceil(total.value / pageSize.value)))
const paged = computed(() => {
  const start = (page.value - 1) * pageSize.value
  return filtered.value.slice(start, start + pageSize.value)
})

function prevPage(){ page.value = Math.max(1, page.value - 1) }
function nextPage(){ page.value = Math.min(totalPages.value, page.value + 1) }

function formatPrice(v){
  return new Intl.NumberFormat('zh-CN', { style: 'currency', currency: 'CNY', maximumFractionDigits: 0 }).format(v)
}
</script>

<template>
  <div class="container page">
    <header class="page-hero">
      <h1>公示公告</h1>
      <p>应收账款转让公告列表与检索。</p>
    </header>

    <div class="filters">
      <input v-model="keyword" placeholder="搜索项目名称/编号" />
      <select v-model="status">
        <option value="">全部状态</option>
        <option value="listed">挂牌中</option>
        <option value="auction">拍卖中</option>
        <option value="transferred">已转让</option>
        <option value="closed">已结束</option>
      </select>
      <input v-model="dateStart" type="date" />
      <span class="sep">至</span>
      <input v-model="dateEnd" type="date" />
      <input v-model="priceMin" type="number" inputmode="numeric" placeholder="最小价格" />
      <input v-model="priceMax" type="number" inputmode="numeric" placeholder="最大价格" />
    </div>

    <div class="table">
      <div class="thead">
        <div>项目编号</div>
        <div>项目名称</div>
        <div>资产价格</div>
        <div>转让方</div>
        <div>项目经理</div>
        <div>挂牌开始</div>
        <div>结束时间</div>
        <div>状态</div>
      </div>
      <RouterLink v-for="it in paged" :key="it.id" :to="`/notices/${it.id}`" class="trow">
        <div>{{ it.code }}</div>
        <div>{{ it.name }}</div>
        <div>{{ formatPrice(it.price) }}</div>
        <div>{{ it.transferorName }}</div>
        <div>{{ it.managerName }}</div>
        <div>{{ it.startDate }}</div>
        <div>{{ it.endDate }}</div>
        <div><span class="badge" :data-status="it.status">{{ statusMap[it.status] || it.status }}</span></div>
      </RouterLink>
    </div>

    <div class="pagination">
      <button class="pg" @click="prevPage" :disabled="page<=1">上一页</button>
      <span>第 {{ page }} / {{ totalPages }} 页 · 共 {{ total }} 条</span>
      <button class="pg" @click="nextPage" :disabled="page>=totalPages">下一页</button>
    </div>
  </div>
</template>

<style scoped>
.page { padding: 24px 0 40px; }
.page-hero { padding: 12px 0 16px; border-bottom: 1px solid #eef0f3; margin-bottom: 20px; }
.filters { display: flex; flex-wrap: wrap; gap: 8px; margin: 12px 0 16px; }
.filters input, .filters select { border: 1px solid #cfd6e4; border-radius: 10px; padding: 8px 12px; }
.sep { color:#999; display:flex; align-items:center; }
.table { width: 100%; }
.thead, .trow { display: grid; grid-template-columns: 120px 1.4fr 120px 1.2fr 100px 120px 120px 90px; gap: 12px; padding: 10px 12px; align-items: center; }
.thead { font-size: 12px; color: #666; border: 1px solid #eef0f3; border-radius: 10px; background: #fff; }
.trow { margin-top: 8px; border: 1px solid #eef0f3; border-radius: 10px; background: #fff; color: inherit; text-decoration: none; }
.badge { padding: 4px 8px; border-radius: 999px; background: #eef3ff; color: #0b66ff; font-size: 12px; }
.pagination { display:flex; gap:12px; align-items:center; justify-content:flex-end; margin-top:12px; }
.pg { border:1px solid #cfd6e4; background:#fff; color:#111; padding:6px 12px; border-radius:10px; }
.pg:disabled { opacity:.5; cursor:not-allowed; }
@media (max-width: 900px) {
  .thead, .trow { grid-template-columns: 1fr 1fr; }
  .thead div:nth-child(n+3), .trow div:nth-child(n+3) { display: none; }
  .pagination { justify-content:center; }
}
</style> 