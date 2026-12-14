import { memo } from 'react';

const tileScaleY = 0.49;
const tileSpacing = 66;
const tileProjection = `scale(1 ${tileScaleY})`;

// Draw the back row first so the centre tile is always in the foreground.
const tiles = [
  { column: -2, icon: <path d="M-15 14C-27-15 1-15 19-19C18 2 12 25-15 14ZM-20 20L7-7M-4 4H7" /> },
  { column: 2, icon: <path d="M-10-19H10M-6-19V-6L-18 13Q-21 19-14 19H14Q21 19 18 13L6-6V-19M-10 3H10" /> },
  { column: -1, icon: <>
    <path d="M0-18L16-9V9L0 18L-16 9V-9Z" />
    <g fill="currentColor" stroke="none">
      <circle cy="-18" r="5" /><circle cx="-16" cy="9" r="5" /><circle cx="16" cy="9" r="5" />
    </g>
  </> },
  { column: 1, icon: <path d="M-15 14V2M-5 14V-13M5 14V-5M15 14V-19" strokeWidth="6" /> },
  { column: 0, icon: <>
    <path d="M-25-11C-12-11-12 11 0 11S12-11 25-11M-25 11C-12 11-12-11 0-11S12 11 25 11" />
    <path d="M-21-10V10M-4-10V10M4-10V10M21-10V10" strokeWidth="3" />
  </> },
];

export const Frontispiece = memo(function Frontispiece() {
  return <svg viewBox="0 0 600 520" className="labArt" aria-hidden="true">
    <defs>
      <linearGradient id="glass" x2="0.8" y2="1">
        <stop stopColor="#fff" /><stop offset=".42" stopColor="#d6f3e8"/>
        <stop offset=".67" stopColor="#fff"/><stop offset="1" stopColor="#aee4d1"/>
      </linearGradient>
      <linearGradient id="rim">
        {['#087651','#87f2c6','#0eaa79','#045b3e','#27c287','#d4ffec','#0a815d'].map((color,i)=>
          <stop key={i} offset={i/6} stopColor={color}/>)}
      </linearGradient>
      <radialGradient id="drop" cx=".35" cy=".25" r=".8">
        <stop stopColor="white"/><stop offset=".24" stopColor="#98f6ce"/>
        <stop offset=".73" stopColor="#1bb77c"/><stop offset=".93" stopColor="#006b4d"/><stop offset="1" stopColor="#7cebb9"/>
      </radialGradient>
      <filter id="blur" x="-50%" y="-100%" width="200%" height="300%"><feGaussianBlur stdDeviation="13"/></filter>
      <linearGradient id="tileEdge">
        <stop stopColor="#bce8d8" /><stop offset=".22" stopColor="#effff9" />
        <stop offset=".46" stopColor="#b3ead6" /><stop offset=".54" stopColor="#7bcdb2" />
        <stop offset=".9" stopColor="#c4f4df" /><stop offset="1" stopColor="#97d8c1" />
      </linearGradient>
      <filter id="tileShadow" x="-30%" y="-40%" width="160%" height="200%">
        <feDropShadow dx="0" dy="5" stdDeviation="4" floodColor="#00684b" floodOpacity=".2" />
      </filter>
      <g id="tile" filter="url(#tileShadow)">
        <g transform={tileProjection}>
          <path d="M-46 0V28Q-46 31-42 35L-7 70Q0 77 7 70L42 35Q46 31 46 28V0Z"
            fill="url(#tileEdge)" stroke="#89d2b7" />
          <rect x="-34" y="-34" width="68" height="68" rx="8" transform="rotate(45)"
            fill="#f8fffc" stroke="white" strokeWidth="3" />
        </g>
      </g>
      <g id="deck">
        <rect x="-183" y="-183" width="366" height="366" rx="24" transform="translate(0 14) scale(1 .49) rotate(45)" fill="url(#glass)" stroke="#9bdac0"/>
        <rect x="-183" y="-183" width="366" height="366" rx="24" transform="scale(1 .49) rotate(45)" fill="url(#glass)" stroke="#b3e7d4" strokeWidth="2"/>
      </g>
    </defs>
    <ellipse cx="300" cy="398" rx="176" ry="74" filter="url(#blur)" fill="#63b397" opacity=".18"/>
    <use href="#deck" x="300" y="356"/>
    <ellipse cx="300" cy="359" rx="145" ry="53" fill="#20a873" opacity=".32" filter="url(#blur)"/>
    {tiles.map(({ column, icon }) => {
      const x = column * tileSpacing;
      return <g key={column} transform={`translate(${300 + x} ${398 - Math.abs(x) * tileScaleY})`}>
        <use href="#tile" />
        <g transform={`${tileProjection} rotate(-45)`} color={column % 2 ? '#1b9773' : '#076c50'}
          fill="none" stroke="currentColor" strokeWidth="4" strokeLinecap="round" strokeLinejoin="round">
          {icon}
        </g>
      </g>;
    })}
    <use href="#deck" x="300" y="176"/>
    <ellipse cx="300" cy="192" rx="131" ry="61" fill="#06985c" opacity=".4" filter="url(#blur)"/>
    <path d="M180 151v28a120 57 0 0 0 240 0v-28" fill="url(#rim)" stroke="#168957"/>
    <ellipse cx="300" cy="151" rx="120" ry="57" fill="url(#rim)" stroke="white" strokeWidth="2"/>
    <ellipse cx="300" cy="151" rx="111" ry="50" fill="url(#glass)" stroke="#8affd0" strokeWidth="4"/>
    <ellipse cx="300" cy="159" rx="107" ry="44" fill="#84e1b4" opacity=".33"/>
    <path d="M180 161a120 57 0 0 0 240 0" stroke="#abffda" fill="none"/>
    {Array.from({length:43},(_,i)=>{
      const a=i*2.4, r=Math.sqrt(i)*14;
      return <circle key={i} cx={300+Math.cos(a)*r} cy={152+Math.sin(a)*r*.43-(i%4===0?100-i:0)} r={2+i%7} fill="url(#drop)"/>;
    })}
    {[[121,176,30],[415,49,26],[422,218,-27]].map(([x,y,a],i)=>
      <g key={i} transform={`translate(${x} ${y}) skewY(${a})`}>
        <rect width="66" height="55" rx="8" fill="url(#glass)" stroke="#8ad7b4"/>
        <path d={['M9 30q7-20 14 0t14 0t16 0','M9 41l16-18 10 9 21-21','M15 44V33m12 11V23m12 21V29m12 15V12'][i]} fill="none" stroke="#42ac87" strokeWidth="4"/>
      </g>)}
  </svg>;
});
