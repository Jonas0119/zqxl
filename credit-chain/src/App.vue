<script setup>
import { RouterLink, RouterView, useRoute } from 'vue-router'
import { computed } from 'vue'
import { useAuth } from './composables/auth'

const route = useRoute()
const { currentUser, logout } = useAuth()
const user = currentUser
const isHome = computed(() => route.path === '/')
const isLogin = computed(() => route.path === '/login')
</script>

<template>
  <div class="app-layout">
    <header v-if="!isLogin" class="site-header">
      <div class="container header-inner">
        <a class="brand" href="/" aria-label="众企信链 Credit Chain">
          <img src="/logo.png" alt="众企信链 Logo" />
        </a>
        <nav class="nav-center">
          <RouterLink to="/">首页</RouterLink>
          <RouterLink to="/lianxin">链信</RouterLink>
          <RouterLink to="/zhongxin">众信</RouterLink>
          <RouterLink to="/news">动态</RouterLink>
        </nav>
        <div class="nav-right">
          <RouterLink v-if="!user" to="/login">成员登录</RouterLink>
          <template v-else>
            <span class="welcome" v-if="isHome">欢迎您，{{ user.name }}</span>
            <button class="link-btn" @click="logout">退出</button>
          </template>
        </div>
      </div>
    </header>

    <main class="site-main">
      <RouterView />
    </main>

    <footer v-if="!isLogin" class="site-footer">
      <div class="container footer-inner">
        <div class="col brand-col">
          <img class="footer-logo" src="/logo.png" alt="众企信链" />
          <div class="brand-name">众企信链 Credit Chain</div>
          <div class="icp"><a href="#">新ICP备00000000号-1</a></div>
        </div>
        <div class="col">
          <div class="ft-title">联系我们</div>
          <ul class="ft-list">
            <li>地址：新疆伊犁州霍尔果斯市创新创业中心16楼</li>
            <li>电话：400-000-0000</li>
            <li>邮箱：contact@creditchain.com</li>
          </ul>
        </div>
        <div class="col">
          <div class="ft-title">相关</div>
          <div class="ft-links">
            <a href="#privacy">隐私政策</a>
            <a href="#terms">服务条款</a>
            <a href="#about">关于我们</a>
          </div>
        </div>
      </div>
      <div class="container copyright">© {{ new Date().getFullYear() }} 众企信链 Credit Chain. 保留所有权利。</div>
    </footer>
  </div>
</template>

<style scoped>
.app-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}
.container {
  width: min(1200px, 92%);
  margin: 0 auto;
}
.site-header {
  position: sticky;
  top: 0;
  z-index: 10;
  background: #ffffffd9;
  backdrop-filter: saturate(180%) blur(10px);
  border-bottom: 1px solid #eef0f3;
}
.header-inner {
  display: grid;
  grid-template-columns: 1fr auto 1fr;
  align-items: center;
  height: 72px;
}
.brand {
  display: flex;
  align-items: center;
  gap: 12px;
  color: #0b66ff;
  font-weight: 700;
  text-decoration: none;
}
.brand img { height: 66px; }
.nav-center { display: flex; gap: 20px; align-items: center; justify-content: center; }
.nav-right { display: flex; justify-content: flex-end; align-items:center; gap:12px; }
.nav-center a, .nav-right a { color: #111; text-decoration: none; font-weight: 500; }
.nav-center a.router-link-active, .nav-right a.router-link-active { color: #0b66ff; }
.welcome { color:#0b66ff; font-weight:600; }
.link-btn { background:none; border:none; color:#0b66ff; cursor:pointer; padding:0; }

.site-main { flex: 1; }
.site-footer {
  border-top: 1px solid #eef0f3;
  padding: 32px 0 16px;
  color: #666;
  background: #fafbfd;
}
.footer-inner {
  display: grid;
  grid-template-columns: 1.2fr 1fr 1fr;
  gap: 24px;
  align-items: start;
}
.footer-logo { height: 32px; margin-bottom: 6px; }
.brand-name { color: #111; font-weight: 600; margin-bottom: 6px; }
.icp a { color: #888; text-decoration: none; font-size: 12px; }
.ft-title { color: #111; font-weight: 600; margin-bottom: 8px; }
.ft-list { list-style: none; padding: 0; margin: 0; display: grid; gap: 6px; }
.ft-links { display: grid; gap: 6px; }
.ft-links a { color: #666; text-decoration: none; }
.copyright { margin-top: 16px; font-size: 12px; color: #888; }

@media (max-width: 900px) {
  .header-inner { grid-template-columns: auto 1fr auto; }
  .nav-center { gap: 12px; font-size: 14px; }
}
</style>
