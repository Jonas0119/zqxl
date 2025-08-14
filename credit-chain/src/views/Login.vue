<script setup>
import { ref } from 'vue'
import { useRouter, RouterLink } from 'vue-router'
import { useAuth } from '../composables/auth'

const router = useRouter()
const { login } = useAuth()
const mobile = ref('')
const password = ref('')
const loading = ref(false)

function doLogin(){
  if(!mobile.value){ alert('请输入手机号'); return }
  if(!password.value){ alert('请输入密码'); return }
  loading.value = true
  setTimeout(() => {
    login({ name: '用户' + mobile.value.slice(-4), mobile: mobile.value })
    loading.value = false
    router.push('/')
  }, 800)
}
</script>

<template>
  <div class="login-page">
    <div class="overlay">
      <div class="panel">
        <div class="brand">
          <img src="/logo.png" alt="众企信链" />
          <div class="brand-text">
            <div class="title">Credit Chain</div>
            <div class="sub">调解 · 仲裁 · 见证</div>
          </div>
        </div>

        <div class="field">
          <input v-model="mobile" placeholder="请输入手机号" inputmode="numeric" />
        </div>
        <div class="field">
          <input v-model="password" placeholder="请输入密码" type="password" />
        </div>

        <div class="row between">
          <RouterLink class="link" to="/members">立即注册</RouterLink>
          <a class="link" href="#">忘记密码？</a>
        </div>

        <button class="btn primary" :disabled="loading" @click="doLogin">{{ loading ? '登录中...' : '登 录' }}</button>
      </div>
    </div>
  </div>
</template>

<style scoped>
.login-page { position: relative; min-height: calc(100vh - 72px); }
.overlay { position:absolute; inset:0; display:flex; align-items:center; justify-content:center; background:url('/demo.png') center/cover no-repeat; }
.panel {
  width: 380px;
  background: rgba(51,56,63,.85);
  border-radius: 12px;
  box-shadow: 0 10px 30px rgba(0,0,0,.25);
  padding: 18px 18px 20px;
  color: #fff;
  margin-top: 350px;
}
.brand { display:flex; align-items:center; gap:12px; padding: 6px 4px 12px; border-bottom: 1px solid rgba(255,255,255,.12); margin-bottom: 12px; }
.brand img { width: 44px; height: 44px; border-radius: 8px; background:#fff; padding:4px; }
.brand-text .title { font-weight:700; letter-spacing:.3px; }
.brand-text .sub { font-size:12px; opacity:.8; }
.field { margin: 10px 0; }
input { width: 90%; padding: 10px 12px; border: 1px solid rgba(255,255,255,.25); background: rgba(255,255,255,.1); border-radius: 8px; color:#fff; }
input::placeholder { color: rgba(255,255,255,.75); }
.row { display:flex; align-items:center; gap:10px; margin: 6px 0 12px; }
.between { justify-content: space-between; }
.link { color: #d7e6ff; text-decoration: none; font-size: 12px; }
.btn.primary { width: 100%; background: #0b66ff; color: #fff; border:none; border-radius: 10px; padding: 10px 16px; cursor:pointer; font-weight: 700; }
.btn.primary:disabled { opacity:.7; cursor:not-allowed; }
@media (max-width: 480px) {
  .panel { width: 92%; }
}
</style> 