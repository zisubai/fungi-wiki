import { memo } from 'react';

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
      <g id="deck">
        <rect x="-183" y="-183" width="366" height="366" rx="24" transform="translate(0 14) scale(1 .49) rotate(45)" fill="url(#glass)" stroke="#9bdac0"/>
        <rect x="-183" y="-183" width="366" height="366" rx="24" transform="scale(1 .49) rotate(45)" fill="url(#glass)" stroke="#b3e7d4" strokeWidth="2"/>
      </g>
    </defs>
    <ellipse cx="300" cy="398" rx="176" ry="74" filter="url(#blur)" fill="#63b397" opacity=".18"/>
    <use href="#deck" x="300" y="356"/>
    <ellipse cx="300" cy="359" rx="145" ry="53" fill="#20a873" opacity=".32" filter="url(#blur)"/>
    {[-2,-1,0,1,2].map(i=><g key={i} transform={`translate(${300+i*57} ${389-Math.abs(i)*28})`}>
      <path d="M-47 0v26l47 24 47-24V0" fill="url(#glass)" stroke="#b5deca"/>
      <path d="M-47 0 0-24 47 0 0 24Z" fill="white"/>
      <g transform="scale(1 .53) rotate(-45)" fill="none" stroke={i%2?'#37ac85':'#076c50'} strokeWidth="3">
        <path d={['M-16 0h32M0-16v32','M-16 7V-5l16-9 16 9V7L0 16Z','M-20-8C0-8 0 8 20 8M-20 8C0 8 0-8 20-8M-15-7V7M15-7V7','M-13 13V0M0 13v-26M13 13V-5','M-15 0h30M0-15v30'][i+2]}/>
      </g>
    </g>)}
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
