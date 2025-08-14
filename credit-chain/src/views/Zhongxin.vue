<script setup>
const services = [
  { key: 'notices', name: '公示公告', desc: '应收账款转让公告公开披露与检索。', to: '/login' },
  { key: 'transfer', name: '转让', desc: '应收账款电子凭证转让指引与办理。', to: '/login' },
  { key: 'pledge', name: '质押融资贷款', desc: '以应收账款为质押的融资服务。', to: '/login' },
  { key: 'collection', name: '清收', desc: '逾期应收账款的清收与处置方案。', to: '/login' },
  { key: 'erc-transfer', name: '应收账款电子凭证转让', desc: '电子凭证的合规流转服务。', to: '/login' },
  { key: 'supply-bill', name: '供应链票据服务', desc: '供应链票据的开立、流转与托管。', to: '/login' },
  { key: 'erc-business', name: '应收账款电子凭证业务', desc: '全流程电子凭证业务办理。', to: '/login' },
]
const steps = ['选择服务','提交申请/材料','办理与见证','上链留痕（可选）','公示/结果查询']
</script>

<template>
  <div class="container page">
    <header class="page-hero">
      <div class="hero-wrap">
        <img class="hero-img" src="/zhongxin.png" alt="众信场景插画（占位）" />
        <div class="hero-overlay">
          <h1>众信</h1>
          <p>可信见证与服务目录，围绕公告、转让、融资、票据与清收等场景展开。</p>
        </div>
      </div>
    </header>

    <section>
      <div class="grid">
        <RouterLink v-for="s in services" :key="s.key" :to="s.to" class="card">
          <h3>{{ s.name }}</h3>
          <p>{{ s.desc }}</p>
          <span class="link">进入</span>
        </RouterLink>
      </div>
    </section>

    <section>
      <h2>服务流程</h2>
      <div class="steps">
        <div v-for="(s, i) in steps" :key="s" class="step">
          <span class="idx">{{ i + 1 }}</span>
          <span>{{ s }}</span>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.page { padding: 24px 0 40px; }
.page-hero { padding: 0 0 16px; border-bottom: 1px solid #eef0f3; margin-bottom: 20px; }
.hero-wrap { position: relative; }
.hero-img { width:100%; height:auto; display:block; border-radius:12px; box-shadow:0 6px 24px rgba(0,0,0,0.06); }
.hero-overlay { position:absolute; left:16px; right:16px; top:0; padding:20px 16px 40px; color:#fff; text-shadow:0 2px 8px rgba(0,0,0,0.4); font-weight:600; }
.hero-overlay::before { content:""; position:absolute; inset:0 0 auto 0; height:48%; background:linear-gradient(180deg, rgba(0,0,0,.45) 0%, rgba(0,0,0,.25) 40%, rgba(0,0,0,0) 100%); border-top-left-radius:12px; border-top-right-radius:12px; z-index:-1; }
.hero-overlay h1 { margin:0 0 6px; font-size:36px; }
.hero-overlay p { margin:0; font-weight:500; }
.grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
.card { display: block; border: 1px solid #eef0f3; border-radius: 12px; padding: 16px; background: #fff; color: inherit; text-decoration: none; }
.card h3 { margin: 0 0 6px; }
.link { color: #0b66ff; font-weight: 600; }
.steps { display: grid; grid-template-columns: repeat(5, 1fr); gap: 12px; margin-top: 12px; }
.step { display:flex; align-items:center; gap:10px; border:1px dashed #cfd6e4; border-radius: 12px; padding: 12px; background: #fafbfd; }
.idx { display:inline-flex; width: 24px; height:24px; border-radius: 999px; align-items:center; justify-content:center; background:#0b66ff; color:#fff; font-weight:700; }
@media (max-width: 900px) {
  .hero-overlay h1 { font-size:28px; }
  .grid { grid-template-columns: 1fr; }
  .steps { grid-template-columns: 1fr; }
}
</style> 