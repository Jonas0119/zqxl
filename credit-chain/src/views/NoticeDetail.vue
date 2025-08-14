<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const id = computed(() => route.params.id)

const mock = {
  A1001: { code: 'A1001', name: '项目A-电子元器件采购', price: 3200000, transferorName: '甲方科技有限公司', managerName: '张三', startDate: '2025-08-01', endDate: '2025-08-15', status: 'listed', updatedAt: '2025-08-10', attachments: [{ title: '合同扫描件.pdf', url: '#' }], desc: '公告说明与背景介绍……' },
  A1002: { code: 'A1002', name: '项目B-物流服务合同', price: 1800000, transferorName: '乙方物流股份', managerName: '李四', startDate: '2025-08-05', endDate: '2025-08-20', status: 'auction', updatedAt: '2025-08-09', attachments: [], desc: '公告说明与背景介绍……' },
  A1003: { code: 'A1003', name: '项目C-机械设备供货', price: 5600000, transferorName: '丙方装备制造', managerName: '王五', startDate: '2025-08-02', endDate: '2025-08-22', status: 'listed', updatedAt: '2025-08-11', attachments: [], desc: '公告说明与背景介绍……' },
}
const data = computed(() => mock[id.value] || null)

function formatPrice(v){
  return new Intl.NumberFormat('zh-CN', { style: 'currency', currency: 'CNY', maximumFractionDigits: 0 }).format(v)
}
</script>

<template>
  <div class="container page" v-if="data">
    <header class="page-hero">
      <h1>{{ data.name }}</h1>
      <div class="meta">项目编号：{{ data.code }} · 状态：{{ data.status }} · 更新：{{ data.updatedAt }}</div>
    </header>
    <section class="detail">
      <div class="row"><label>资产价格</label><div>{{ formatPrice(data.price) }}</div></div>
      <div class="row"><label>转让方名称</label><div>{{ data.transferorName }}</div></div>
      <div class="row"><label>项目经理</label><div>{{ data.managerName }}</div></div>
      <div class="row"><label>挂牌开始</label><div>{{ data.startDate }}</div></div>
      <div class="row"><label>结束时间</label><div>{{ data.endDate }}</div></div>
      <div class="row col"><label>说明</label><div>{{ data.desc }}</div></div>
      <div class="row col" v-if="data.attachments?.length">
        <label>附件</label>
        <ul class="attachments">
          <li v-for="a in data.attachments" :key="a.title"><a :href="a.url">{{ a.title }}</a></li>
        </ul>
      </div>
    </section>
  </div>
  <div v-else class="container page">
    <p>未找到公告。</p>
  </div>
</template>

<style scoped>
.page { padding: 24px 0 40px; }
.page-hero { padding: 12px 0 16px; border-bottom: 1px solid #eef0f3; margin-bottom: 20px; }
.meta { color: #999; }
.detail { display: grid; gap: 10px; }
.row { display: grid; grid-template-columns: 160px 1fr; gap: 12px; padding: 12px; border: 1px solid #eef0f3; border-radius: 10px; background: #fff; }
.row.col { grid-template-columns: 1fr; }
label { color: #666; }
.attachments { margin:0; padding-left: 18px; }
</style> 