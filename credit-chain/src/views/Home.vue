<script setup>
import { ref, computed } from 'vue'
import { useAuth } from '../composables/auth'

const brandColor = '#0b66ff'
const { currentUser } = useAuth()
const user = currentUser

const newsList = ref([
  { id: 'n1', title: '平台上线：可信确权助力应收账款高效流转', publishedAt: '2025-08-12', summary: '众企信链正式上线，聚焦确权与公示两大核心能力，提供合同/证明文件的合规模板、流程化审核与上链留痕，支持企业高效管理应收账款数据资产。' },
  { id: 'n2', title: '合作升级：引入多家法律/公证/仲裁机构', publishedAt: '2025-07-30', summary: '多机构协作建立统一服务标准，覆盖受理、核验、出具文书到上链归档的全流程，进一步提升办理效率与合规性，降低企业沟通成本。' },
  { id: 'n3', title: '产品更新：公告检索体验与性能优化', publishedAt: '2025-07-15', summary: '新增公告筛选与排序、关键字搜索与日期区间过滤，移动端阅读体验与加载性能全面优化，公示信息更清晰、响应更迅速。' },
])

const statusMap = { listed: '挂牌中', auction: '拍卖中', transferred: '已转让', closed: '已结束' }

const notices = ref([
  { id: 'A1001', code: 'A1001', name: '项目A-电子元器件采购', price: 3200000, transferorName: '甲方科技有限公司', managerName: '张三', startDate: '2025-08-01', endDate: '2025-08-15', status: 'listed' },
  { id: 'A1002', code: 'A1002', name: '项目B-物流服务合同', price: 1800000, transferorName: '乙方物流股份', managerName: '李四', startDate: '2025-08-05', endDate: '2025-08-20', status: 'auction' },
  { id: 'A1003', code: 'A1003', name: '项目C-机械设备供货', price: 5600000, transferorName: '丙方装备制造', managerName: '王五', startDate: '2025-08-02', endDate: '2025-08-22', status: 'listed' },
])

function formatPrice(v){
  return new Intl.NumberFormat('zh-CN', { style: 'currency', currency: 'CNY', maximumFractionDigits: 0 }).format(v)
}
</script>

<template>
  <div>
    <section class="banner">
      <div class="container">
        <div class="banner-content">
          <h1>让应收账款在可信链上高效流转</h1>
          <p>链信确权 · 众信公示 · 公开透明 · 合规高效</p>
          <div class="actions">
            <RouterLink class="btn primary" to="/lianxin">了解链信</RouterLink>
            <RouterLink class="btn ghost" to="/notices">查看公示公告</RouterLink>
          </div>
          <div v-if="user" class="welcome-banner">欢迎回来，{{ user.name }}！</div>
        </div>
        <div class="banner-media">
          <img src="/demo.png" alt="品牌主视觉示意（占位）" />
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="section-head">
          <h2>信链动态</h2>
          <RouterLink to="/news" class="link">更多</RouterLink>
        </div>
        <div class="news-grid">
          <RouterLink v-for="n in newsList" :key="n.id" class="news-card" :to="`/news/${n.id}`">
            <h3>{{ n.title }}</h3>
            <div class="meta">{{ n.publishedAt }}</div>
            <p>{{ n.summary }}</p>
          </RouterLink>
        </div>
      </div>
    </section>

    <section class="section alt">
      <div class="container">
        <div class="section-head">
          <h2>公示公告</h2>
          <RouterLink to="/notices" class="link">更多</RouterLink>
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
          <RouterLink v-for="it in notices" :key="it.id" :to="`/notices/${it.id}`" class="trow">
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
      </div>
    </section>
  </div>
</template>

<style scoped>
.banner {
  background: linear-gradient(135deg, #0b66ff10 0%, #12c2b110 100%);
  border-bottom: 1px solid #eef0f3;
}
.banner .container {
  display: grid;
  grid-template-columns: 1.1fr 0.9fr;
  gap: 24px;
  align-items: center;
  padding: 48px 0;
}
.banner-content h1 { font-size: 36px; margin: 0 0 10px; }
.banner-content p { color: #333; margin: 0 0 16px; }
.actions { display: flex; gap: 12px; }
.btn { padding: 10px 16px; border-radius: 10px; text-decoration: none; font-weight: 600; }
.btn.primary { background: v-bind(brandColor); color: #fff; }
.btn.ghost { border: 1px solid #cfd6e4; color: #111; }
.banner-media img { width: 100%; border-radius: 12px; box-shadow: 0 6px 24px rgba(0,0,0,0.06); }

.section { padding: 36px 0; }
.section.alt { background: #fafbfd; border-top: 1px solid #eef0f3; border-bottom: 1px solid #eef0f3; }
.section-head { display: flex; justify-content: space-between; align-items: baseline; margin-bottom: 16px; }
.section h2 { margin: 0; font-size: 22px; }
.link { color: #0b66ff; text-decoration: none; }

.news-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
.news-card { display: block; padding: 16px; border: 1px solid #eef0f3; border-radius: 12px; background: #fff; color: inherit; text-decoration: none; }
.news-card h3 { margin: 0 0 8px; font-size: 16px; }
.news-card .meta { color: #999; font-size: 12px; margin-bottom: 8px; }
.news-card p { margin:0; display:-webkit-box; -webkit-line-clamp:2; -webkit-box-orient:vertical; overflow:hidden; }

.table { width: 100%; }
.thead, .trow { display: grid; grid-template-columns: 120px 1.4fr 120px 1.2fr 100px 120px 120px 90px; gap: 12px; padding: 10px 12px; align-items: center; }
.thead { font-size: 12px; color: #666; border: 1px solid #eef0f3; border-radius: 10px; background: #fff; }
.trow { margin-top: 8px; border: 1px solid #eef0f3; border-radius: 10px; background: #fff; color: inherit; text-decoration: none; }
.badge { padding: 4px 8px; border-radius: 999px; background: #eef3ff; color: #0b66ff; font-size: 12px; }
.welcome-banner { margin-top: 8px; font-weight:600; color:#0b66ff; }

@media (max-width: 900px) {
  .banner .container { grid-template-columns: 1fr; }
  .news-grid { grid-template-columns: 1fr; }
  .thead, .trow { grid-template-columns: 1fr 1fr; }
  .thead div:nth-child(n+3), .trow div:nth-child(n+3) { display: none; }
}
</style> 