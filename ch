<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>강의 일정 캘린더 2026</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Noto Sans KR',sans-serif;background:#f5f5f7;color:#1a1a1a;font-size:14px}
a{text-decoration:none}
:root{
  --c1:#7F77DD;--c1l:#EEEDFE;--c1t:#3C3489;
  --c2:#1D9E75;--c2l:#E1F5EE;--c2t:#085041;
  --c3:#D85A30;--c3l:#FAECE7;--c3t:#712B13;
  --c4:#D4537E;--c4l:#FBEAF0;--c4t:#72243E;
  --c5:#378ADD;--c5l:#E6F1FB;--c5t:#0C447C;
  --c6:#639922;--c6l:#EAF3DE;--c6t:#27500A;
}
#wrap{max-width:960px;margin:0 auto;padding:16px}
.top-bar{display:flex;align-items:center;justify-content:space-between;margin-bottom:14px;flex-wrap:wrap;gap:8px;background:#fff;padding:12px 16px;border-radius:12px;border:1px solid #e0e0e0}
.cal-title{font-size:17px;font-weight:700;color:#1a1a1a;display:flex;align-items:center;gap:6px}
.cal-title span{font-size:20px}
.top-right{display:flex;gap:8px;align-items:center;flex-wrap:wrap}
.today-btn{padding:6px 16px;border:1px solid #ddd;border-radius:8px;background:#fff;cursor:pointer;font-size:13px;color:#333;font-family:inherit}
.today-btn:hover{background:#f0f0f0}
.sync-badge{font-size:11px;padding:4px 12px;border-radius:20px;border:1px solid #ddd;color:#888;background:#f9f9f9;display:flex;align-items:center;gap:5px}
.sync-badge.live{color:#085041;background:#E1F5EE;border-color:#1D9E75}
.sync-dot{width:7px;height:7px;border-radius:50%;background:currentColor;display:inline-block}
.month-section{margin-bottom:20px;background:#fff;border-radius:12px;border:1px solid #e0e0e0;overflow:hidden}
.month-heading{font-size:15px;font-weight:700;color:#1a1a1a;padding:10px 14px 8px;background:#fafafa;border-bottom:1px solid #eee;display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.holi-note{font-size:11px;font-weight:400;color:#888}
.cal-grid{display:grid;grid-template-columns:repeat(7,1fr)}
.day-header{padding:6px 4px;text-align:center;font-size:11px;font-weight:600;color:#888;background:#fafafa;border-right:1px solid #eee;border-bottom:1px solid #eee}
.day-header:last-child{border-right:none}
.day-header.sun{color:#e53935}.day-header.sat{color:#1565C0}
.day-cell{min-height:88px;padding:4px;border-right:1px solid #eee;border-bottom:1px solid #eee;position:relative;cursor:pointer;background:#fff;transition:background 0.1s;vertical-align:top}
.day-cell:nth-child(7n){border-right:none}
.day-cell:hover{background:#fafafa}
.day-cell.other-month{background:#f9f9f9}
.day-cell.other-month .day-num-inner{color:#ccc}
.day-cell.today .day-num-inner{background:#7F77DD;color:#fff!important;border-radius:50%}
.day-num{display:flex;align-items:center;margin-bottom:3px;min-height:22px}
.day-num-inner{font-size:12px;font-weight:600;color:#1a1a1a;width:22px;height:22px;display:flex;align-items:center;justify-content:center}
.sun-num .day-num-inner{color:#e53935}
.sat-num .day-num-inner{color:#1565C0}
.chip{font-size:10px;padding:2px 6px;border-radius:4px;margin-bottom:2px;cursor:pointer;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;display:block;line-height:1.5;font-weight:500}
.chip:hover{filter:brightness(0.92)}
.holiday-chip{font-size:10px;padding:1px 5px;border-radius:3px;margin-bottom:2px;background:#FBEAF0;color:#72243E;display:block;font-weight:500}
.add-hint{font-size:18px;color:#ccc;position:absolute;bottom:3px;right:5px;opacity:0;line-height:1}
.day-cell:hover .add-hint{opacity:1}
.copy-bar{display:flex;align-items:center;gap:8px;padding:8px 14px;background:#EEEDFE;border-radius:10px;margin-bottom:12px;font-size:13px;color:#3C3489;flex-wrap:wrap}
.copy-bar button{padding:4px 14px;border-radius:8px;border:none;background:#7F77DD;color:#fff;cursor:pointer;font-size:12px;font-family:inherit}
.modal-backdrop{position:fixed;inset:0;background:rgba(0,0,0,0.45);display:flex;align-items:center;justify-content:center;z-index:500}
.modal{background:#fff;border-radius:14px;padding:1.3rem;width:330px;max-width:95vw;box-shadow:0 8px 32px rgba(0,0,0,0.18);max-height:90vh;overflow-y:auto}
.modal h3{font-size:15px;font-weight:700;margin-bottom:1rem;color:#1a1a1a}
.modal label{font-size:12px;color:#888;display:block;margin:8px 0 3px}
.modal input,.modal textarea{width:100%;padding:7px 10px;border:1px solid #ddd;border-radius:8px;font-size:13px;color:#1a1a1a;font-family:inherit;outline:none}
.modal input:focus,.modal textarea:focus{border-color:#7F77DD}
.modal textarea{min-height:56px;resize:vertical}
.color-row{display:flex;gap:7px;margin-top:5px;flex-wrap:wrap}
.cdot{width:24px;height:24px;border-radius:50%;cursor:pointer;border:3px solid transparent;transition:border-color 0.15s}
.cdot.sel{border-color:#1a1a1a}
.mactions{display:flex;gap:7px;margin-top:1rem;justify-content:flex-end;flex-wrap:wrap}
.mactions button{padding:6px 14px;border-radius:8px;border:1px solid #ddd;cursor:pointer;font-size:13px;background:#fff;color:#333;font-family:inherit}
.mactions button:hover{background:#f5f5f5}
.btn-save{background:#7F77DD!important;border-color:#7F77DD!important;color:#fff!important}
.btn-save:hover{background:#6a62cc!important}
.btn-del{background:#FCEBEB!important;border-color:transparent!important;color:#791F1F!important}
.loading{text-align:center;padding:40px;font-size:14px;color:#888}
</style>
<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
<div id="wrap">
  <div class="top-bar">
    <div class="cal-title"><span>📅</span> 강의 일정 캘린더 2026</div>
    <div class="top-right">
      <button class="today-btn" onclick="scrollToToday()">오늘</button>
      <div class="sync-badge" id="sync-badge">
        <span class="sync-dot"></span>
        <span id="sync-txt">연결 중...</span>
      </div>
    </div>
  </div>
  <div id="copy-bar-area"></div>
  <div id="calendar-body">
    <div class="loading">📡 Firebase에서 일정 불러오는 중...</div>
  </div>
</div>

<div id="modal-area"></div>

<script src="https://cdn.jsdelivr.net/npm/firebase@9.23.0/firebase-app-compat.js"></script>
<script src="https://cdn.jsdelivr.net/npm/firebase@9.23.0/firebase-database-compat.js"></script>
<script>
const FB_CONFIG={
  apiKey:"AIzaSyBcji-9tuli-XnTNEQRDUZsKsbVL24OR2o",
  authDomain:"calendar-5c112.firebaseapp.com",
  databaseURL:"https://calendar-5c112-default-rtdb.firebaseio.com",
  projectId:"calendar-5c112",
  storageBucket:"calendar-5c112.firebasestorage.app",
  messagingSenderId:"510972267622",
  appId:"1:510972267622:web:d64d3f2214bc96900931a7"
};

const COLORS=[
  {id:'c1',bg:'#7F77DD',light:'#EEEDFE',dark:'#3C3489'},
  {id:'c2',bg:'#1D9E75',light:'#E1F5EE',dark:'#085041'},
  {id:'c3',bg:'#D85A30',light:'#FAECE7',dark:'#712B13'},
  {id:'c4',bg:'#D4537E',light:'#FBEAF0',dark:'#72243E'},
  {id:'c5',bg:'#378ADD',light:'#E6F1FB',dark:'#0C447C'},
  {id:'c6',bg:'#639922',light:'#EAF3DE',dark:'#27500A'},
];
const HOLIDAYS={
  '2026-06-03':'지방선거일','2026-06-06':'현충일',
  '2026-07-17':'제헌절','2026-08-15':'광복절',
};
const MONTHS=[
  {year:2026,month:5,label:'2026년 6월'},
  {year:2026,month:6,label:'2026년 7월'},
  {year:2026,month:7,label:'2026년 8월'},
];
const DEFAULT_EVENTS=[
  {id:'e01',date:'2026-06-13',title:'네페스 (금쪽이)',instructor:'',time:'',memo:'',color:'c3'},
  {id:'e02',date:'2026-06-14',title:'에너지 가디언 연수',instructor:'',time:'',memo:'',color:'c1'},
  {id:'e03',date:'2026-06-17',title:'제주대 (마인크)-연수',instructor:'',time:'',memo:'',color:'c2'},
  {id:'e04',date:'2026-06-20',title:'건대 연수',instructor:'',time:'',memo:'',color:'c5'},
  {id:'e05',date:'2026-06-20',title:'네페스 (금쪽이)',instructor:'',time:'',memo:'',color:'c3'},
  {id:'e06',date:'2026-06-24',title:'제주대(마인크_)',instructor:'',time:'',memo:'',color:'c2'},
  {id:'e07',date:'2026-06-27',title:'에너지 가디언(마인크)',instructor:'',time:'',memo:'',color:'c1'},
  {id:'e08',date:'2026-06-27',title:'제주대(마인크)',instructor:'',time:'',memo:'',color:'c2'},
  {id:'e09',date:'2026-07-01',title:'에너지 가디언(마인크)',instructor:'',time:'',memo:'',color:'c1'},
  {id:'e10',date:'2026-07-04',title:'에너지 가디언(마인크)',instructor:'',time:'',memo:'',color:'c1'},
  {id:'e11',date:'2026-07-11',title:'에너지 가디언',instructor:'',time:'',memo:'',color:'c1'},
  {id:'e12',date:'2026-07-18',title:'에너지 가디언',instructor:'',time:'',memo:'',color:'c1'},
  {id:'e13',date:'2026-07-23',title:'순천향-6월 13일???',instructor:'',time:'',memo:'',color:'c4'},
  {id:'e14',date:'2026-07-23',title:'조은 (바코드)',instructor:'',time:'',memo:'',color:'c5'},
  {id:'e15',date:'2026-07-24',title:'순천향',instructor:'',time:'',memo:'',color:'c4'},
  {id:'e16',date:'2026-07-24',title:'조은(바코드)',instructor:'',time:'',memo:'',color:'c5'},
  {id:'e17',date:'2026-07-25',title:'에너지 가디언',instructor:'',time:'',memo:'',color:'c1'},
  {id:'e18',date:'2026-07-27',title:'서경(큐로)',instructor:'',time:'',memo:'',color:'c2'},
  {id:'e19',date:'2026-07-27',title:'순천향',instructor:'',time:'',memo:'',color:'c4'},
  {id:'e20',date:'2026-07-28',title:'순천향',instructor:'',time:'',memo:'',color:'c4'},
  {id:'e21',date:'2026-07-28',title:'큐로',instructor:'',time:'',memo:'',color:'c2'},
  {id:'e22',date:'2026-07-29',title:'건대-6월 20일',instructor:'',time:'',memo:'',color:'c5'},
];

let events={};
let copied=null;
let dbRef=null;

function getColor(id){return COLORS.find(c=>c.id===id)||COLORS[0];}
function getByDate(d){return Object.values(events).filter(e=>e.date===d);}
function toDateStr(y,m,d){return`${y}-${String(m+1).padStart(2,'0')}-${String(d).padStart(2,'0')}`;}
function esc(s){return String(s||'').replace(/&/g,'&amp;').replace(/"/g,'&quot;').replace(/</g,'&lt;');}

function setSyncStatus(state){
  const badge=document.getElementById('sync-badge');
  const txt=document.getElementById('sync-txt');
  if(state==='live'){badge.className='sync-badge live';txt.textContent='실시간 연결됨 ✓';}
  else if(state==='error'){badge.className='sync-badge';txt.textContent='연결 오류 — 오프라인';}
  else{badge.className='sync-badge';txt.textContent='연결 중...';}
}

function initFirebase(){
  try{
    if(!firebase.apps.length) firebase.initializeApp(FB_CONFIG);
    const db=firebase.database();
    dbRef=db.ref('events');
    dbRef.once('value',snap=>{
      if(!snap.val()) DEFAULT_EVENTS.forEach(e=>dbRef.child(e.id).set(e));
    });
    dbRef.on('value',snap=>{
      events=snap.val()||{};
      setSyncStatus('live');
      renderAll();
    },()=>{
      setSyncStatus('error');
      DEFAULT_EVENTS.forEach(e=>{events[e.id]=e;});
      renderAll();
    });
  }catch(e){
    setSyncStatus('error');
    DEFAULT_EVENTS.forEach(ev=>{events[ev.id]=ev;});
    renderAll();
  }
}

function writeEv(ev){if(dbRef)dbRef.child(ev.id).set(ev);else{events[ev.id]=ev;renderAll();}}
function removeEv(id){if(dbRef)dbRef.child(id).remove();else{delete events[id];renderAll();}}

function buildMonth(y,m,label){
  const wrap=document.createElement('div');
  wrap.className='month-section';
  wrap.id=`month-${y}-${m}`;
  const hkeys=Object.keys(HOLIDAYS).filter(k=>k.startsWith(`${y}-${String(m+1).padStart(2,'0')}`));
  const hNote=hkeys.length?`<span class="holi-note">🏳 ${hkeys.map(k=>HOLIDAYS[k]).join(' · ')}</span>`:'';
  wrap.innerHTML=`<div class="month-heading"><span>${label}</span>${hNote}</div>`;
  const grid=document.createElement('div');
  grid.className='cal-grid';
  ['일','월','화','수','목','금','토'].forEach((d,i)=>{
    const h=document.createElement('div');
    h.className='day-header'+(i===0?' sun':i===6?' sat':'');
    h.textContent=d;
    grid.appendChild(h);
  });
  const firstDow=new Date(y,m,1).getDay();
  const daysInMonth=new Date(y,m+1,0).getDate();
  const prevDays=new Date(y,m,0).getDate();
  const today=new Date();
  const todayStr=toDateStr(today.getFullYear(),today.getMonth(),today.getDate());
  let cells=[];
  for(let i=firstDow-1;i>=0;i--) cells.push({d:prevDays-i,mo:m-1,yr:y,other:true});
  for(let d=1;d<=daysInMonth;d++) cells.push({d,mo:m,yr:y,other:false});
  while(cells.length%7!==0) cells.push({d:cells.length-daysInMonth-firstDow+1,mo:m+1,yr:y,other:true});
  cells.forEach(c=>{
    const rm=c.mo<0?11:c.mo>11?0:c.mo;
    const ry=c.mo<0?c.yr-1:c.mo>11?c.yr+1:c.yr;
    const ds=toDateStr(ry,rm,c.d);
    const dow=new Date(ry,rm,c.d).getDay();
    const isToday=ds===todayStr;
    const isHol=!!HOLIDAYS[ds];
    const cell=document.createElement('div');
    cell.className='day-cell'+(c.other?' other-month':'')+(isToday?' today':'');
    const numRow=document.createElement('div');
    numRow.className='day-num'+(dow===0?' sun-num':dow===6?' sat-num':'');
    const numInner=document.createElement('div');
    numInner.className='day-num-inner';
    numInner.textContent=c.d;
    numRow.appendChild(numInner);
    cell.appendChild(numRow);
    if(isHol&&!c.other){
      const hc=document.createElement('span');
      hc.className='holiday-chip';
      hc.textContent=HOLIDAYS[ds];
      cell.appendChild(hc);
    }
    if(!c.other){
      getByDate(ds).forEach(ev=>{
        const col=getColor(ev.color);
        const chip=document.createElement('span');
        chip.className='chip';
        chip.style.background=col.light;
        chip.style.color=col.dark;
        chip.title=(ev.instructor?`[${ev.instructor}] `:'')+ev.title+(ev.time?` (${ev.time})`:'')+( ev.memo?`\n메모: ${ev.memo}`:'');
        chip.textContent=(ev.instructor?`[${ev.instructor}] `:'')+ev.title+(ev.time?` ${ev.time}`:'');
        chip.onclick=e=>{e.stopPropagation();openEdit({...ev});};
        cell.appendChild(chip);
      });
      const hint=document.createElement('span');
      hint.className='add-hint';
      hint.textContent='+';
      cell.appendChild(hint);
    }
    cell.onclick=()=>{
      if(c.other)return;
      if(copied)paste(ds);
      else openAdd(ds);
    };
    grid.appendChild(cell);
  });
  wrap.appendChild(grid);
  return wrap;
}

function renderAll(){
  const body=document.getElementById('calendar-body');
  body.innerHTML='';
  MONTHS.forEach(({year,month,label})=>body.appendChild(buildMonth(year,month,label)));
  renderCopyBar();
}

function renderCopyBar(){
  const a=document.getElementById('copy-bar-area');
  if(copied){
    a.innerHTML=`<div class="copy-bar">📋 복사됨: <b>${esc(copied.title)}</b> — 붙여넣을 날짜를 클릭하세요!<button onclick="clearCopy()">취소</button></div>`;
  }else{a.innerHTML='';}
}

function scrollToToday(){
  const t=new Date();
  const el=document.getElementById(`month-${t.getFullYear()}-${t.getMonth()}`);
  if(el)el.scrollIntoView({behavior:'smooth',block:'start'});
}

function openAdd(ds){showModal({id:null,date:ds,title:'',instructor:'',time:'',memo:'',color:'c1'},false);}
function openEdit(ev){showModal(ev,true);}

function showModal(ev,isEdit){
  const dots=COLORS.map(c=>`<div class="cdot${ev.color===c.id?' sel':''}" style="background:${c.bg}" data-cid="${c.id}" onclick="pickColor('${c.id}')"></div>`).join('');
  document.getElementById('modal-area').innerHTML=`
  <div class="modal-backdrop" onclick="if(event.target===this)closeModal()">
    <div class="modal">
      <h3>${isEdit?'✏️ 일정 수정':'➕ 새 일정 추가'} — ${ev.date}</h3>
      <label>수업명 *</label>
      <input id="m-title" value="${esc(ev.title)}" placeholder="예) 에너지 가디언 연수">
      <label>강사 이름</label>
      <input id="m-inst" value="${esc(ev.instructor)}" placeholder="예) 홍길동">
      <label>수업 시간</label>
      <input id="m-time" value="${esc(ev.time)}" placeholder="예) 09:00~12:00">
      <label>메모</label>
      <textarea id="m-memo" placeholder="추가 내용을 적어주세요">${esc(ev.memo)}</textarea>
      <label>색상 선택</label>
      <div class="color-row" id="crows">${dots}</div>
      <div class="mactions">
        ${isEdit?`<button class="btn-del" onclick="delEvent('${ev.id}')">🗑 삭제</button><button onclick="copyEv('${ev.id}')">📋 복사</button>`:''}
        <button onclick="closeModal()">취소</button>
        <button class="btn-save" onclick="saveEv('${ev.id||''}','${ev.date}')">저장</button>
      </div>
    </div>
  </div>`;
  window._mc=ev.color||'c1';
}

function pickColor(cid){
  window._mc=cid;
  document.querySelectorAll('.cdot').forEach(d=>d.classList.toggle('sel',d.dataset.cid===cid));
}
function saveEv(id,date){
  const t=document.getElementById('m-title').value.trim();
  if(!t){alert('수업명을 입력해주세요!');return;}
  const ev={id:id||('e'+Date.now()),date,title:t,
    instructor:document.getElementById('m-inst').value.trim(),
    time:document.getElementById('m-time').value.trim(),
    memo:document.getElementById('m-memo').value.trim(),
    color:window._mc||'c1'};
  writeEv(ev);
  closeModal();
}
function delEvent(id){
  if(!confirm('이 일정을 삭제할까요?'))return;
  removeEv(id);closeModal();
}
function copyEv(id){copied={...events[id]};closeModal();renderCopyBar();}
function clearCopy(){copied=null;renderCopyBar();}
function paste(ds){
  const ne={...copied,id:'e'+Date.now(),date:ds};
  writeEv(ne);copied=null;renderCopyBar();
}
function closeModal(){document.getElementById('modal-area').innerHTML='';}

window.addEventListener('load',()=>{
  initFirebase();
  setTimeout(()=>{
    const t=new Date();
    if(t.getFullYear()===2026&&t.getMonth()>=5&&t.getMonth()<=7)scrollToToday();
  },800);
});
</script>
</body>
</html>
