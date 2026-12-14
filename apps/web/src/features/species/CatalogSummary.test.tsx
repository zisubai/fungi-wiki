import {render, screen} from '@testing-library/react';
import {expect, it} from 'vitest';
import {CatalogSummary} from './SpeciesPanels';

it('区分名录来源和分类文献，跳过非来源地址', () => {
  render(<CatalogSummary summary={['基础百科 · Demo','分类','https://doi.org/10.15156/BIO/SH123','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=1','https://www.inaturalist.org/taxa/2','https://doi.org/10.1000/demo','javascript:void(0)'].join('\n')} />);
  expect(screen.getAllByRole('link')).toHaveLength(4);
  expect(screen.getByText(/10.1000/)).toHaveAttribute('href', 'https://doi.org/10.1000/demo');
});
