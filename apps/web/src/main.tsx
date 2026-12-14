import { createRoot } from 'react-dom/client';
import { App } from './App';
import { prepareEntry } from './entry';
import './styles.css';

const navigation = performance.getEntriesByType('navigation')[0] as PerformanceNavigationTiming | undefined;
prepareEntry(navigation?.type, document.referrer);

createRoot(document.getElementById('root')!).render(<App />);
