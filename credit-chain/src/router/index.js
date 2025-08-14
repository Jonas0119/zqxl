import { createRouter, createWebHistory } from 'vue-router'

const Home = () => import('../views/Home.vue')
const Lianxin = () => import('../views/Lianxin.vue')
const Zhongxin = () => import('../views/Zhongxin.vue')
const NewsList = () => import('../views/NewsList.vue')
const NewsDetail = () => import('../views/NewsDetail.vue')
const NoticesList = () => import('../views/NoticesList.vue')
const NoticeDetail = () => import('../views/NoticeDetail.vue')
const Members = () => import('../views/Members.vue')
const Login = () => import('../views/Login.vue')

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/', name: 'home', component: Home },
    { path: '/login', name: 'login', component: Login },
    { path: '/lianxin', name: 'lianxin', component: Lianxin },
    { path: '/zhongxin', name: 'zhongxin', component: Zhongxin },
    { path: '/news', name: 'news-list', component: NewsList },
    { path: '/news/:id', name: 'news-detail', component: NewsDetail },
    { path: '/notices', name: 'notices-list', component: NoticesList },
    { path: '/notices/:id', name: 'notice-detail', component: NoticeDetail },
    { path: '/members', name: 'members', component: Members },
  ],
  scrollBehavior() { return { top: 0 } }
})

export default router 