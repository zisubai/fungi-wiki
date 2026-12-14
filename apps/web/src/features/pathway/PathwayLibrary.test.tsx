import{fireEvent,render,screen,waitFor,within}from'@testing-library/react';import{describe,expect,it,vi}from'vitest';
const{requestMock}=vi.hoisted(()=>({requestMock:vi.fn()}));vi.mock('../../api',()=>({request:requestMock}));import{PathwayLibrary}from'./PathwayLibrary';
describe('PathwayLibrary',()=>{it('展示、展开并搜索公开代谢通路',async()=>{requestMock.mockResolvedValue({items:[{id:'p1',code:'glycolysis',name:'糖酵解途径',category:'中心碳代谢',description:'转化葡萄糖',inputCompounds:['葡萄糖'],outputCompounds:['丙酮酸'],externalDatabase:'KEGG',externalId:'map00010',sourceUrl:'https://example.com',evidenceSummary:'需要宿主验证',status:'published'}]});render(<PathwayLibrary/>);expect(await screen.findByText('糖酵解途径')).toBeInTheDocument();expect(within(screen.getByRole('button',{name:/糖酵解途径/})).getByText('葡萄糖')).toBeInTheDocument();fireEvent.click(screen.getByRole('button',{name:/糖酵解途径/}));expect(screen.getByText('需要宿主验证')).toBeInTheDocument();fireEvent.change(screen.getByLabelText('搜索代谢通路'),{target:{value:'乳酸'}});fireEvent.click(screen.getByRole('button',{name:'搜索通路'}));await waitFor(()=>expect(requestMock).toHaveBeenLastCalledWith('/api/pathways?q=%E4%B9%B3%E9%85%B8'))})});

it('使用公开记录讲解通路，并展开同一条记录的证据', async () => {
  requestMock.mockResolvedValue({ items: [
    { id: '1', name: '资料不全', inputCompounds: [], outputCompounds: [] },
    { id: '2', name: '示例通路', inputCompounds: ['甲'], outputCompounds: ['乙'], evidenceSummary: '原文说明' },
  ] });
  render(<PathwayLibrary />);
  fireEvent.click(await screen.findByText('第一次看？用「示例通路」读懂通路图'));
  fireEvent.click(screen.getByRole('button', { name: /查看这条通路的证据/ }));
  expect(screen.getByText('原文说明')).toBeVisible();
});
