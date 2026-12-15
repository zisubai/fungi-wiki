import { Landing } from '../../../packages/ui/src/Landing';
import { defaults, labels, type Site } from '../../../packages/ui/src/site';
import { FormEvent, useEffect, useMemo, useRef, useState } from 'react';
import { useLatestRequest } from './useLatestRequest';
import { getUserToken, request, setUserToken } from './api';
import { RecommendationPanel } from './features/recommend/RecommendationPanel';
import { CombinationPanel } from './features/recommend/CombinationPanel';
import { SearchHero } from './features/search/SearchHero';
import { AccountPanel } from './features/account/AccountPanel';
import { DesignProjectsPanel } from './features/design/DesignProjectsPanel';
import { PathwayLibrary } from './features/pathway/PathwayLibrary';
import { SpeciesComparisonPanel, SpeciesDetailPanel, SpeciesListPanel } from './features/species/SpeciesPanels';
import type { ApplicationCase, CultureCondition, Evidence, FunctionTag, ListResponse, RecommendationResponse, SearchFilters, SearchHistory, Species, SpeciesAlias, SpeciesComparison, SpeciesFunction, SpeciesProfile, User } from './types';
const emptyFilters: SearchFilters = { papers: '', paperQuery: '', functionTag: '', temperature: '', ph: '', safetyLevel: '', sourceEnvironment: '' };

function getRouteSpeciesSlug() {
  const match = window.location.pathname.match(/^\/species\/([^/]+)\/?$/);
  return match ? decodeURIComponent(match[1]) : '';
}

function getRoutePage() {
  const path = window.location.pathname;
  if (path === '/recommend') return 'recommend';
  if (path === '/topics') return 'topics';
  if (path === '/account') return 'account';
  if (path === '/designs') return 'designs';
  if (path === '/pathways') return 'pathways';
  return 'search';
}

function navigateTo(path: string) {
  window.history.pushState({}, '', path);
  window.dispatchEvent(new PopStateEvent('popstate'));
}

export function App() {
  const [site, setSite] = useState(defaults);
  const [featured, setFeatured] = useState<Species[]>([]);
  useEffect(() => {
    let generation = 0;
    async function refresh() {
      const current = ++generation;
      const data = await request<Site | null>('/api/site').catch(() => undefined);
      if (current !== generation || data === undefined) return;
      const next = data ?? defaults;
      setSite(next);
      document.title = next.brand + ' · ' + next.title + next.accent;
      const icon = document.querySelector<HTMLLinkElement>('link[rel="icon"]');
      if (icon) icon.href = next.logo || '/fungi-mark.svg';
      const records = await Promise.all(next.featured.map(slug =>
        request<Species>('/api/species/' + encodeURIComponent(slug)).catch(() => null)));
      if (current === generation) setFeatured(records.filter((r): r is Species => !!r));
    }
    void refresh();
    window.addEventListener('focus', refresh);
    return () => { generation++; window.removeEventListener('focus', refresh); };
  }, []);
  const [items, setItems] = useState<Species[]>([]);
  const [selected, setSelected] = useState<Species | null>(null);
  const [query, setQuery] = useState('');
  const [submittedQuery, setSubmittedQuery] = useState('');
  const [detailLoading, setDetailLoading] = useState(false);
  const [error, setError] = useState('');
  const [routeSlug, setRouteSlug] = useState(() => getRouteSpeciesSlug());
  const [routePage, setRoutePage] = useState(() => getRoutePage());
  const [speciesFunctions, setSpeciesFunctions] = useState<SpeciesFunction[]>([]);
  const [cultureConditions, setCultureConditions] = useState<CultureCondition[]>([]);
  const [evidences, setEvidences] = useState<Evidence[]>([]);
  const [aliases, setAliases] = useState<SpeciesAlias[]>([]);
  const [applicationCases, setApplicationCases] = useState<ApplicationCase[]>([]);
  const [speciesProfile,setSpeciesProfile]=useState<SpeciesProfile|null>(null);
  const [user,setUser]=useState<User|null>(null); const [favorites,setFavorites]=useState<Species[]>([]); const [history,setHistory]=useState<SearchHistory[]>([]);
  const [semanticEnabled,setSemanticEnabled]=useState(false); const [expandedTerms,setExpandedTerms]=useState<string[]>([]);
  const [functionTags, setFunctionTags] = useState<FunctionTag[]>([]);
  const [filters, setFilters] = useState<SearchFilters>(emptyFilters);
  const [appliedFilters, setAppliedFilters] = useState<SearchFilters>(emptyFilters);
  const [total, setTotal] = useState(0); const [page, setPage] = useState(1); const pageSize = 10; const [sort, setSort] = useState('relevance');
  const [recommendRequirement, setRecommendRequirement] = useState(''); const [recommendFunction, setRecommendFunction] = useState(''); const [recommending, setRecommending] = useState(false); const [recommendation, setRecommendation] = useState<RecommendationResponse | null>(null);
  const [recommendFeedback, setRecommendFeedback] = useState('');
  const [compareIds, setCompareIds] = useState<string[]>([]); const [comparison, setComparison] = useState<SpeciesComparison[]>([]); const [comparisonLoading, setComparisonLoading] = useState(false);
  const detailRequest = useRef(0);
  const { loading, run, cancel } = useLatestRequest(setError);

  const stats = useMemo(() => {
    const modelCount = items.filter((item) => item.isModelOrganism).length;
    const safetyLevels = new Set(items.map((item) => item.safetyLevel).filter(Boolean));
    return { modelCount, safetyLevelCount: safetyLevels.size };
  }, [items]);

  async function loadSpecies(search = query, nextFilters = filters, targetPage = 1, nextSort = sort) {
    return run(async (signal) => {
      const params = new URLSearchParams();
      if (search.trim()) params.set('q', search.trim());
      Object.entries(nextFilters).forEach(([key, value]) => { if (value.trim()) params.set(key, value.trim()); });
      params.set('limit', String(pageSize)); params.set('offset', String((targetPage - 1) * pageSize)); params.set('sort', nextSort);
      return request<ListResponse & {semanticEnabled?:boolean;expandedTerms?:string[]}>(`/api/search?${params.toString()}`, { signal });
    }, (data) => {
      setItems(data.items);
      setTotal(data.total); setPage(targetPage); setSort(nextSort);
      setSubmittedQuery(search.trim());
      setAppliedFilters(nextFilters);
      setSemanticEnabled(Boolean(data.semanticEnabled)); setExpandedTerms(data.expandedTerms ?? []);
    });
  }

  async function loadDetail(idOrSlug: string, shouldNavigate = true) {
    const requestId = ++detailRequest.current;
    setDetailLoading(true);
    setError('');
    try {
      const data = await request<Species>(`/api/species/${idOrSlug}`);
      const [functionData, conditionData, evidenceData, aliasData, caseData, profileData] = await Promise.all([
        request<{ items: SpeciesFunction[] }>(`/api/species/${data.slug || data.id}/functions`),
        request<{ items: CultureCondition[] }>(`/api/species/${data.slug || data.id}/culture-conditions`),
        request<{ items: Evidence[] }>(`/api/species/${data.slug || data.id}/evidences`),
        request<{ items: SpeciesAlias[] }>(`/api/species/${data.slug || data.id}/aliases`),
        request<{ items: ApplicationCase[] }>(`/api/species/${data.slug || data.id}/application-cases`),
        request<SpeciesProfile>(`/api/species/${data.slug || data.id}/profile`).catch(()=>null),
      ]);
      if (requestId !== detailRequest.current) return;
      setSelected(data);
      setSpeciesFunctions(functionData.items); setCultureConditions(conditionData.items); setEvidences(evidenceData.items);
      setAliases(aliasData.items);
      setApplicationCases(caseData.items);
      setSpeciesProfile(profileData);
      if (shouldNavigate) {
        navigateTo(`/species/${encodeURIComponent(data.slug || data.id)}`);
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : '加载详情失败');
    } finally {
      if (requestId === detailRequest.current) setDetailLoading(false);
    }
  }

  function submitSearch(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    closeDetail();
    void loadSpecies(query, filters, 1);
  }

  function resetSearch() {
    closeDetail(); setQuery(''); setFilters(emptyFilters); setSort('relevance'); void loadSpecies('', emptyFilters, 1, 'relevance');
  }

  function closeDetail() {
    detailRequest.current += 1;
    setSelected(null); setSpeciesFunctions([]); setCultureConditions([]); setEvidences([]); setAliases([]); setApplicationCases([]);setSpeciesProfile(null);
    if (window.location.pathname !== '/') navigateTo('/');
    if (routeSlug && window.matchMedia?.('(max-width: 960px)').matches) {
      requestAnimationFrame(() => document.getElementById('catalog')?.scrollIntoView());
    }
  }

  function navigatePage(path: string) {
    detailRequest.current += 1; setDetailLoading(false);
    if (path !== '/account') { setSelected(null); setSpeciesFunctions([]); setCultureConditions([]); setEvidences([]); setAliases([]); setApplicationCases([]);setSpeciesProfile(null); }
    navigateTo(path);
    document.documentElement.scrollTop = 0;
  }

  async function submitRecommendation(event: FormEvent) { event.preventDefault(); setRecommending(true); setError(''); setRecommendFeedback(''); try { const payload = { requirement: recommendRequirement, functionTag: recommendFunction || undefined, temperature: filters.temperature ? Number(filters.temperature) : undefined, ph: filters.ph ? Number(filters.ph) : undefined, safetyLevel: filters.safetyLevel || undefined, sourceEnvironment: filters.sourceEnvironment || undefined, limit: 5 }; setRecommendation(await request<RecommendationResponse>('/api/recommendations', { method: 'POST', body: JSON.stringify(payload) })); } catch (err) { setError(err instanceof Error ? err.message : '推荐失败'); } finally { setRecommending(false); } }
  async function sendRecommendationFeedback(feedbackType: 'helpful' | 'unhelpful') { if (!recommendation) return; const content = window.prompt(feedbackType === 'helpful' ? '哪些内容对你有帮助？（可选）' : '推荐哪里不符合需求？（可选）') ?? ''; try { await request(`/api/recommendations/${recommendation.recordId}/feedback`, { method: 'POST', body: JSON.stringify({ feedbackType, content }) }); setRecommendFeedback(feedbackType); } catch (err) { setError(err instanceof Error ? err.message : '反馈提交失败'); } }
  function toggleCompare(id: string) { setCompareIds((current) => current.includes(id) ? current.filter((item) => item !== id) : current.length < 3 ? [...current, id] : current); }
  async function loadComparison() { if (compareIds.length < 2) return; setComparisonLoading(true); setError(''); try { const data = await request<{items:SpeciesComparison[]}>(`/api/species/compare?ids=${encodeURIComponent(compareIds.join(','))}`); setComparison(data.items); } catch (err) { setError(err instanceof Error ? err.message : '加载对比失败'); } finally { setComparisonLoading(false); } }

  useEffect(() => {
    const handlePopState = () => { setRouteSlug(getRouteSpeciesSlug()); setRoutePage(getRoutePage()); };
    window.addEventListener('popstate', handlePopState);
    return () => window.removeEventListener('popstate', handlePopState);
  }, []);

  async function loadLibrary(){const [a,b]=await Promise.all([request<{items:Species[]}>('/api/me/favorites'),request<{items:SearchHistory[]}>('/api/me/search-history')]);setFavorites(a.items);setHistory(b.items)}
  const returningToProjects = routePage === 'account' && new URLSearchParams(window.location.search).get('from') === 'designs';
  useEffect(() => {
    if (returningToProjects && user) {
      const params = new URLSearchParams(window.location.search);
      params.delete('from');
      window.history.replaceState({}, '', '/designs' + (params.toString() ? '?' + params : ''));
      setRoutePage('designs');
      document.documentElement.scrollTop = 0;
    }
  }, [returningToProjects, user]);

  async function login(email:string,password:string){const data=await request<{token:string;user:User}>('/api/auth/login',{method:'POST',body:JSON.stringify({email,password})});setUserToken(data.token);setUser(data.user);await loadLibrary()}
  async function register(displayName:string,email:string,password:string){const data=await request<{token:string;user:User}>('/api/auth/register',{method:'POST',body:JSON.stringify({displayName,email,password})});setUserToken(data.token);setUser(data.user);await loadLibrary()}
  function logout(){setUserToken('');setUser(null);setFavorites([]);setHistory([])}
  async function toggleFavorite(item:Species){const exists=favorites.some(x=>x.id===item.id);await request(`/api/me/favorites/${item.slug||item.id}`,{method:exists?'DELETE':'PUT',body:exists?undefined:'{}'});await loadLibrary()}
  function runHistory(item: SearchHistory) {
    const next = { ...emptyFilters };
    for (const key of Object.keys(next) as (keyof SearchFilters)[]) {
      const value = item.filters?.[key];
      next[key] = value == null ? '' : String(value);
    }
    setQuery(item.query);
    setFilters(next);
    void loadSpecies(item.query, next, 1, 'relevance');
  }
  async function clearHistory(){await request('/api/me/search-history',{method:'DELETE'});setHistory([])}
  useEffect(()=>{if(getUserToken())void request<User>('/api/auth/me').then(async u=>{setUser(u);await loadLibrary()}).catch(()=>logout())},[]);

  useEffect(() => {
    if (window.location.hash === '#catalog') document.getElementById('catalog')?.scrollIntoView?.();
    void loadSpecies('');
    void request<{ items: FunctionTag[] }>('/api/function-tags?limit=200').then((data) => setFunctionTags(data.items)).catch(() => undefined);
  }, []);

  const activeFilterCount = Object.values(appliedFilters).filter(Boolean).length;

  useEffect(() => {
    if (routeSlug) {
      if (window.matchMedia?.('(max-width: 960px)').matches) document.documentElement.scrollTop = 0;
      void loadDetail(routeSlug, false);
    }
  }, [routeSlug]);

  return (
    <main className="page" style={{ "--theme": site.color } as React.CSSProperties}>
      <header className="siteHeader">
        <button className="brand" onClick={() => { navigatePage('/'); if (submittedQuery || activeFilterCount) resetSearch(); }}>
          <img src={site.logo || "/fungi-mark.svg"} width="38" height="38" alt="" />
          {site.brand}
        </button>
        <nav aria-label="主导航">
          {site.nav.map(key =>
            <button key={key} className={routePage === key ? 'active' : ''} onClick={() => {
              if (key !== 'search') return navigatePage('/' + key);
              navigatePage('/');
              requestAnimationFrame(() => document.getElementById('catalog')?.scrollIntoView());
            }}>{labels[key]}</button>)}
        </nav>
        <div className="libraryLinks">
          <button className={user ? undefined : 'guestLibrary'} onClick={() => navigatePage('/account')}>我的资料库</button>
          {!user && <button className="signIn" onClick={() => navigatePage('/account')}>登录 / 注册</button>}
        </div>
      </header>

      {routePage === 'search' && <>
        {!routeSlug && !submittedQuery && !activeFilterCount && <><Landing request={request} site={site} navigate={navigatePage} />
        {!!featured.length && <div className="featuredLinks"><strong>推荐菌种</strong>{featured.map(item => <button key={item.id} onClick={() => void loadDetail(item.slug)}>{item.chineseName || item.latinName}</button>)}</div>}</>}
        <div className={routeSlug ? 'catalog detailOpen' : 'catalog'}>
        <SearchHero routeSlug={routeSlug} query={query} loading={loading} filters={filters} functionTags={functionTags} onBack={closeDetail} onQueryChange={value => { cancel(); setQuery(value); }} onFiltersChange={value => { cancel(); setFilters(value); }} onSubmit={submitSearch} />
        <div className="results">
        <div className="catalogMeta">
          {(appliedFilters.papers || appliedFilters.paperQuery) && <strong className="paperSummary" role="status">
            {appliedFilters.paperQuery ? `文献含“${appliedFilters.paperQuery}”` : appliedFilters.papers === 'taxonomy' ? '仅有分类资料' : appliedFilters.papers === 'with' ? '有关联文献' : '暂无关联文献'} · 共 {total} 个菌种
          </strong>}
          <span>{semanticEnabled ? '混合检索' : '关键词检索'}{expandedTerms.length > 1 && ` · 同义词 ${expandedTerms.slice(1).join('、')}`}</span>
          {!!items.length && <span>本页含模式菌或底盘菌 {stats.modelCount} 种 · 安全等级 {stats.safetyLevelCount} 类</span>}
        </div>

        {error && <div className="message error" role="alert">{error.startsWith('Failed to fetch') ? '暂时无法连接数据服务，请确认服务已启动。' : error}
          {!items.length && !routeSlug && <button onClick={() => void loadSpecies()}>重新加载</button>}
        </div>}

        <section className={`contentGrid ${selected || detailLoading || routeSlug ? 'hasDetail' : 'listOnly'} ${routeSlug ? 'detailRoute' : ''}`}>
          {(!error || items.length > 0) && <SpeciesListPanel items={items} selectedId={selected?.id} loading={loading} submittedQuery={submittedQuery} activeFilterCount={activeFilterCount} page={page} pageSize={pageSize} total={total} sort={sort} compareIds={compareIds} onReset={resetSearch} onSort={(value) => void loadSpecies(submittedQuery, appliedFilters, 1, value)} onPage={(target) => void loadSpecies(submittedQuery, appliedFilters, target)} onSelect={(slug) => void loadDetail(slug)} onToggleCompare={toggleCompare} onCompare={() => void loadComparison()} />}
          {(selected || detailLoading || routeSlug) && <SpeciesDetailPanel selected={selected} profile={speciesProfile} detailLoading={detailLoading} routeSlug={routeSlug} aliases={aliases} functions={speciesFunctions} conditions={cultureConditions} evidences={evidences} applicationCases={applicationCases} onClose={closeDetail} />}
        </section>
        </div>
        </div>
        <SpeciesComparisonPanel items={comparison} loading={comparisonLoading} onClose={() => { setComparison([]); setCompareIds([]); }} />
      </>}

      {routePage === 'recommend' && <section className="subPage"><div className="pageIntro"><h1>智能推荐</h1><p>描述研究目标，获得可解释的单菌候选或组合菌设计建议。</p></div>{error && <div className="message error">{error}</div>}<RecommendationPanel requirement={recommendRequirement} functionCode={recommendFunction} recommending={recommending} recommendation={recommendation} feedback={recommendFeedback} functionTags={functionTags} onRequirementChange={setRecommendRequirement} onFunctionChange={setRecommendFunction} onSubmit={submitRecommendation} onOpenSpecies={(slug) => void loadDetail(slug)} onFeedback={(type) => void sendRecommendationFeedback(type)} /><CombinationPanel functionTags={functionTags} onOpenSpecies={(slug) => void loadDetail(slug)} /></section>}

      {routePage === 'topics' && <section className="subPage"><div className="pageIntro"><h1>功能菌专题库</h1><p>选择一项功能，查看相关菌种。</p></div><section className="topicLibrary"><div>{functionTags.map((tag) => <button key={tag.id} onClick={() => { const next = { ...emptyFilters, functionTag: tag.code }; setFilters(next); navigateTo('/'); void loadSpecies('', next, 1, 'quality'); }}><strong>{tag.name}</strong><span>{tag.publishedSpeciesCount ?? 0} 个菌种</span><small>{tag.description || '查看该功能方向的候选菌种'}</small></button>)}</div></section></section>}

      {routePage === 'account' && <section className="subPage libraryPage"><div className="pageIntro"><h1>我的资料库</h1><p>查看收藏的菌种和最近的检索记录。</p></div><AccountPanel returningToProjects={returningToProjects} user={user} selected={selected} favorites={favorites} history={history} onLogin={login} onRegister={register} onLogout={logout} onToggleFavorite={(item)=>void toggleFavorite(item)} onRunHistory={(item) => { navigateTo('/'); runHistory(item); }} onClearHistory={()=>void clearHistory()} onOpenSpecies={(slug)=>void loadDetail(slug)}/></section>}

      {routePage === 'designs' && <section className="subPage"><div className="pageIntro"><h1>设计项目</h1><p>把一个研究问题和相关资料放在一起。先存一份草稿，下次回来接着整理。</p></div><DesignProjectsPanel key={user?.id} user={user} /></section>}

      {routePage === 'pathways' && <section className="subPage"><div className="pageIntro"><h1>代谢通路库</h1><p>代谢通路记录了细胞内一系列物质变化。想知道一种物质从哪里来、会变成什么，可以从这里查起。</p></div><PathwayLibrary /></section>}

    </main>
  );
}
