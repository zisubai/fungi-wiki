import { SiteEditor } from './SiteEditor';
import { useEffect, useState } from 'react';
import { authTokenKey, request } from './api';
import { DataQualityPage, RecommendationQualityPage, SearchAnalytics } from './features/analytics/AnalyticsPages';
import { AuditManagement } from './features/audit/AuditManagement';
import { LoginPage } from './features/auth/LoginPage';
import { EvidenceManagement } from './features/evidence/EvidenceManagement';
import { ImportManagement } from './features/import/ImportManagement';
import { DataAssetsManagement } from './features/data/DataAssetsManagement';
import { SpeciesManagement } from './features/species/SpeciesManagement';
import { FunctionTagManagement } from './features/tags/FunctionTagManagement';
import { UserManagement } from './features/users/UserManagement';
import { SearchConfigManagement } from './features/search/SearchConfigManagement';
import { SecurityAuditManagement } from './features/security/SecurityAuditManagement';
import { PathwayManagement } from './features/pathway/PathwayManagement';
import type { ActiveMenu, AuthUser } from './types';

const menus: ActiveMenu[] = ['菌种管理', '网站装修', '功能标签', '代谢通路', '应用与版本', '批量导入', '文献证据', '数据审核', '数据质量', '搜索分析', '搜索配置', '账号管理', '推荐质量', '安全审计'];

function menusFor(user: AuthUser): ActiveMenu[] {
  if (user.role === 'admin') return menus;
  if (user.role === 'expert') return ['数据审核'];
  return menus.filter((menu) => !['数据审核', '账号管理', '安全审计'].includes(menu));
}

export function App() {
  const [activeMenu, setActiveMenu] = useState<ActiveMenu>(() => window.location.hash === '#site' ? '网站装修' : '菌种管理');
  const [user, setUser] = useState<AuthUser | null>(null);
  const [editing, setEditing] = useState(false);
  function mayLeave() {
    if (editing && !window.confirm('有未保存的首页修改，仍要离开吗？')) return false;
    setEditing(false);
    return true;
  }
  const [checkingAuth, setCheckingAuth] = useState(true);

  useEffect(() => {
    if (!window.localStorage.getItem(authTokenKey)) { setCheckingAuth(false); return; }
    void request<AuthUser>('/api/auth/me').then(setUser).catch(() => setUser(null)).finally(() => setCheckingAuth(false));
  }, []);
  useEffect(() => {
    const expire = () => setUser(null);
    window.addEventListener('auth-expired', expire);
    return () => window.removeEventListener('auth-expired', expire);
  }, []);

  if (checkingAuth) return <main className="loginPage"><div className="loginCard">正在验证登录状态…</div></main>;
  if (!user) return <LoginPage onLogin={setUser} />;

  const visibleMenus = menusFor(user);
  const currentMenu = visibleMenus.includes(activeMenu) ? activeMenu : visibleMenus[0];
  function logout() { if (!mayLeave()) return; window.localStorage.removeItem(authTokenKey); setUser(null); }

  return <main className="layout">
    <aside className="sidebar">
      <h1>作者中心</h1>
      <div className="currentUser"><strong>{user.displayName}</strong><span>{user.email} · {user.role}</span></div>
      {visibleMenus.map((menu) => <button className={menu === currentMenu ? 'active' : ''} key={menu} onClick={() => { if (menu !== currentMenu && mayLeave()) {
        setActiveMenu(menu);
        window.history.replaceState(null, '', menu === '网站装修' ? '#site' : window.location.pathname);
      } }}>{menu}</button>)}
      <button className="logoutButton" onClick={logout}>退出登录</button>
    </aside>
    {currentMenu === '网站装修' && <SiteEditor onDirty={setEditing} canPublish={user.role === 'admin'} />}
    {currentMenu === '菌种管理' && <SpeciesManagement />}
    {currentMenu === '功能标签' && <FunctionTagManagement />}
    {currentMenu === '代谢通路' && <PathwayManagement />}
    {currentMenu === '应用与版本' && <DataAssetsManagement />}
    {currentMenu === '批量导入' && <ImportManagement />}
    {currentMenu === '文献证据' && <EvidenceManagement />}
    {currentMenu === '数据审核' && <AuditManagement />}
    {currentMenu === '数据质量' && <DataQualityPage />}
    {currentMenu === '搜索分析' && <SearchAnalytics />}
    {currentMenu === '搜索配置' && <SearchConfigManagement />}
    {currentMenu === '账号管理' && <UserManagement />}
    {currentMenu === '推荐质量' && <RecommendationQualityPage />}
    {currentMenu === '安全审计' && <SecurityAuditManagement />}
  </main>;
}
