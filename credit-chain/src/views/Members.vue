<script setup>
import { reactive } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()

const form = reactive({
  name: '',
  userType: '',
  uscc: '',
  regCapital: '',
  legalName: '',
  regRegion: '',
  address: '',
  contact: '',
  contactEmail: '',
  contactMobile: '',
  licenses: [],
  agree: false,
})

function onFilesChange(e){
  form.licenses = Array.from(e.target.files || [])
}

function submit(){
  // 简化：此处仅模拟提交并返回首页
  if(!form.agree){
    alert('请勾选同意《众企信链用户须知》《众企信链服务授权书》')
    return
  }
  alert('注册申请已提交，注册成功！即将跳转登录页面。')
  setTimeout(() => router.push('/login'), 2000)
}
</script>

<template>
  <div class="container page">
    <header class="page-hero center">
      <h1>会员注册</h1>
    </header>

    <form class="form" @submit.prevent="submit">
      <div class="grid">
        <label class="item">
          <span class="lab required">用户全称</span>
          <input v-model="form.name" placeholder="请输入" />
        </label>
        <label class="item">
          <span class="lab required">用户类型</span>
          <select v-model="form.userType">
            <option value="">请选择</option>
            <option value="enterprise">企业</option>
            <option value="finance">金融机构</option>
            <option value="legal">法律/公证/仲裁机构</option>
          </select>
        </label>

        <label class="item">
          <span class="lab required">统一社会信用代码</span>
          <input v-model="form.uscc" placeholder="请输入" />
        </label>
        <label class="item">
          <span class="lab">注册资本(万元)</span>
          <input v-model="form.regCapital" placeholder="请输入" />
        </label>

        <label class="item">
          <span class="lab required">用户注册地</span>
          <input v-model="form.regRegion" placeholder="请选择" />
        </label>
        <label class="item">
          <span class="lab required">法定代表人姓名</span>
          <input v-model="form.legalName" placeholder="请输入" />
        </label>

        <label class="item">
          <span class="lab required">联系人</span>
          <input v-model="form.contact" placeholder="请输入" />
        </label>
        <label class="item">
          <span class="lab required">用户地址详址</span>
          <input v-model="form.address" placeholder="请输入" />
        </label>

        <label class="item">
          <span class="lab required">联系人邮箱</span>
          <input v-model="form.contactEmail" type="email" placeholder="请输入" />
        </label>
        <label class="item">
          <span class="lab required">联系人手机号</span>
          <input v-model="form.contactMobile" placeholder="请输入" />
        </label>

        <div class="item full">
          <span class="lab required">营业执照</span>
          <div class="file">
            <input type="file" multiple @change="onFilesChange" />
          </div>
        </div>

        <div class="item full agree-container">
          <div class="agree">
            <div class="checkbox-wrapper">
              <input id="agree" type="checkbox" v-model="form.agree" />
              <label class="checkmark" for="agree"></label>
            </div>
            <div class="agree-content">
              <span class="agree-text">我已阅读并同意</span>
              <a href="#" target="_blank" class="agree-link">《众企信链用户须知》</a>
              <span class="separator">、</span>
              <a href="#" target="_blank" class="agree-link">《众企信链服务授权书》</a>
            </div>
          </div>
        </div>
      </div>

      <div class="actions">
        <button class="btn primary" type="submit">立即注册</button>
      </div>
    </form>
  </div>
</template>

<style scoped>
.page { padding: 24px 0 40px; }
.page-hero { padding: 12px 0 16px; border-bottom: 1px solid #eef0f3; margin-bottom: 16px; }
.page-hero.center { text-align: center; margin-bottom: 12px; }
.page-hero h1 { font-size: 22px; margin: 0; }

.form { margin-top: 8px; }
.grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 12px 24px;
}
.item { display: grid; gap: 4px; }
.item.full { grid-column: 1 / -1; align-items: center; grid-template-columns: 160px 1fr; }
.item.full.no-label { grid-template-columns: 160px 1fr; }
.item.full.no-label > .agree { grid-column: 2 / -1; }
.item.full.agree-container { grid-template-columns: 1fr; align-items: flex-start; }
.item.col-2 { grid-column: 1 / -1; display: grid; grid-template-columns: 1fr 1fr; align-items: center; }
.lab { color:#444; font-weight:600; font-size: 13px; }
.required::before { content:'* '; color:#ff4d4f; }
 input, select { border: 1px solid #cfd6e4; border-radius: 10px; padding: 6px 10px; width: 100%; font-size: 14px; }
.file input { padding: 8px; border-radius: 10px; border: 1px dashed #cfd6e4; }
.agree { 
  display: flex; 
  align-items: flex-start; 
  gap: 12px; 
  margin: 16px 0 0; 
  color: #666; 
  font-size: 14px; 
  border: 1px solid #e8eaed; 
  border-radius: 12px; 
  background: #fafbfc; 
  padding: 16px; 
  width: 100%; 
  box-sizing: border-box;
  transition: all 0.2s ease;
}
.agree:hover {
  border-color: #d1d5db;
  background: #f9fafb;
}

/* 自定义复选框样式 */
.checkbox-wrapper {
  position: relative;
  display: flex;
  align-items: center;
  flex-shrink: 0;
}

.checkbox-wrapper input[type="checkbox"] {
  opacity: 0;
  position: absolute;
  width: 18px;
  height: 18px;
  margin: 0;
  cursor: pointer;
}

.checkmark {
  display: inline-block;
  width: 18px;
  height: 18px;
  border: 2px solid #d1d5db;
  border-radius: 4px;
  background: #fff;
  cursor: pointer;
  position: relative;
  transition: all 0.2s ease;
}

.checkbox-wrapper input[type="checkbox"]:checked + .checkmark {
  background: #0b66ff;
  border-color: #0b66ff;
}

.checkbox-wrapper input[type="checkbox"]:checked + .checkmark::after {
  content: '';
  position: absolute;
  left: 5px;
  top: 2px;
  width: 4px;
  height: 8px;
  border: solid white;
  border-width: 0 2px 2px 0;
  transform: rotate(45deg);
}

.checkbox-wrapper input[type="checkbox"]:hover + .checkmark {
  border-color: #0b66ff;
}

/* 同意内容区域 */
.agree-content {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 4px;
  line-height: 1.5;
}

.agree-text {
  color: #374151;
  font-weight: 500;
}

.agree-link {
  color: #0b66ff;
  text-decoration: none;
  font-weight: 500;
  transition: color 0.2s ease;
}

.agree-link:hover {
  color: #0052cc;
  text-decoration: underline;
}

.separator {
  color: #6b7280;
  margin: 0 2px;
}
.actions { display:flex; justify-content:center; margin-top: 8px; }
.btn.primary { background:#0b66ff; color:#fff; padding: 10px 20px; border:none; border-radius:10px; cursor:pointer; font-weight:600; }
@media (max-width: 900px) {
  .grid { grid-template-columns: 1fr; }
  .item.full { grid-template-columns: 1fr; }
  .agree {
    padding: 12px;
    gap: 10px;
  }
  .agree-content {
    gap: 3px;
  }
}
@media (min-width: 901px) {
  input, select { width: 100%; }
  .file input { width: 100%; }
}
</style> 