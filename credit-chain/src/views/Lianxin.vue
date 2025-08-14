<script setup>
const proofFiles = [
  '银行回单','发票','入/出库单','收/发货单','运输合同/单据','结算单','欠款证明','银行承兑汇票','商业承兑汇票'
]
const lawDocs = {
  律师事务所: ['法律意见书','履约提示函','履约告知函','履约催告函'],
  公证处: ['公证书','强制执行公证'],
  调解机构: ['调解协议书'],
  仲裁机构: ['预审理备案告知函','仲裁裁决书']
}
const steps = ['提交材料','合同/证明文件校验','上链确权','出具凭证/报告','结果公示/可核验']
const lawSteps = ['受理','材料核验','出具文书/办理','上链留存（可选）','归档与查询']
</script>

<template>
  <div class="container page">
    <header class="page-hero">
      <div class="hero-wrap">
        <img class="hero-img" src="/lianxin.png" alt="链信场景插画（占位）" />
        <div class="hero-overlay">
          <h1>链信</h1>
          <p>应收账款确权与可信凭证，支撑后续流转与金融服务。</p>
        </div>
      </div>
    </header>

    <section>
      <h2>应收账款确权服务文件</h2>
      <div class="cards">
        <div class="card">
          <h3>合同</h3>
          <p>与应收账款相关的合同文本与补充协议。</p>
        </div>
        <div class="card">
          <h3>证明文件</h3>
          <ul class="bullets">
            <li v-for="it in proofFiles" :key="it">{{ it }}</li>
          </ul>
        </div>
      </div>
    </section>
    
    <section>
      <h2>确权流程</h2>
      <div class="steps">
        <div v-for="(s, i) in steps" :key="s" class="step">
          <span class="idx">{{ i + 1 }}</span>
          <span>{{ s }}</span>
        </div>
      </div>
    </section>

    <section>
      <h2>法律机构意见报告</h2>
      <div class="grid">
        <div v-for="(arr, org) in lawDocs" :key="org" class="card">
          <h3>{{ org }}</h3>
          <ul class="bullets">
            <li v-for="d in arr" :key="d">{{ d }}</li>
          </ul>
        </div>
      </div>
    </section>

    <section>
      <h2>法律服务流程</h2>
      <div class="steps">
        <div v-for="(s, i) in lawSteps" :key="s" class="step">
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
.cards { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
.card { border: 1px solid #eef0f3; border-radius: 12px; padding: 16px; background: #fff; }
.grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; }
.bullets { margin: 8px 0 0; padding-left: 18px; }
.steps { display: grid; grid-template-columns: repeat(5, 1fr); gap: 12px; margin-bottom:12px; }
.step { display:flex; align-items:center; gap:10px; border:1px dashed #cfd6e4; border-radius: 12px; padding: 12px; background: #fafbfd; }
.idx { display:inline-flex; width: 24px; height:24px; border-radius: 999px; align-items:center; justify-content:center; background:#0b66ff; color:#fff; font-weight:700; }
@media (max-width: 900px) {
  .cards { grid-template-columns: 1fr; }
  .grid { grid-template-columns: 1fr 1fr; }
  .steps { grid-template-columns: 1fr; }
  .hero-overlay h1 { font-size:28px; }
}
</style> 