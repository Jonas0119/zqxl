import { ref } from 'vue'

const STORAGE_KEY = 'cc:user'
const stored = (() => { try { return JSON.parse(localStorage.getItem(STORAGE_KEY) || 'null') } catch { return null } })()
const currentUserRef = ref(stored)

export function useAuth(){
  function login(user){
    currentUserRef.value = user || null
    localStorage.setItem(STORAGE_KEY, JSON.stringify(currentUserRef.value))
  }
  function logout(){
    currentUserRef.value = null
    localStorage.removeItem(STORAGE_KEY)
  }
  function setUser(user){ login(user) }
  return { currentUser: currentUserRef, login, logout, setUser }
} 