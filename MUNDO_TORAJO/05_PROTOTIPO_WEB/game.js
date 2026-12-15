(() => {
  const canvas = document.getElementById("game");
  const ctx = canvas.getContext("2d");
  const W = canvas.width, H = canvas.height;
  const keys = new Set();
  const player = {x:110,y:430,r:13,speed:2.8};
  const world = {powered:false,doorOpen:false,won:false,records:0,integrity:100,near:null,terminalSolved:false};
  const walls = [
    {x:0,y:0,w:W,h:24},{x:0,y:H-24,w:W,h:24},{x:0,y:0,w:24,h:H},{x:W-24,y:0,w:24,h:H},
    {x:210,y:24,w:24,h:210},{x:210,y:330,w:24,h:186},{x:400,y:24,w:24,h:150},{x:400,y:270,w:24,h:246},
    {x:590,y:24,w:24,h:230},{x:590,y:350,w:24,h:166},{x:760,y:24,w:24,h:180}
  ];
  const records = [{x:320,y:110,got:false,text:"REGISTRO 01: O material reage a estímulos elétricos."},{x:510,y:420,got:false,text:"REGISTRO 02: A equipe relatou ruídos no setor isolado."}];
  const terminal = {x:310,y:340,w:42,h:42};
  const door = {x:850,y:250,w:24,h:100};
  const entity = {x:690,y:110,dx:1,dy:0,speed:1.05};
  const modal = document.getElementById("modal");
  const answer = document.getElementById("answer");
  const toast = document.getElementById("toast");
  const message = document.getElementById("message");
  const objective = document.getElementById("objective");
  const bar = document.getElementById("integrity-bar");
  const integrity = document.getElementById("integrity");
  const recordCount = document.getElementById("records");
  let last = 0, toastTimer = 0;

  function notify(text){toast.textContent=text;toastTimer=240;}
  function rectHit(x,y,r,box){const cx=Math.max(box.x,Math.min(x,box.x+box.w));const cy=Math.max(box.y,Math.min(y,box.y+box.h));return Math.hypot(x-cx,y-cy)<r;}
  function blocked(x,y){return walls.some(w=>rectHit(x,y,player.r,w))||(!world.doorOpen&&rectHit(x,y,player.r,door));}
  function move(dx,dy){const nx=player.x+dx,ny=player.y+dy;if(!blocked(nx,player.y))player.x=nx;if(!blocked(player.x,ny))player.y=ny;}
  function update(dt){
    const s=player.speed*dt;
    let dx=0,dy=0;
    if(keys.has("arrowleft")||keys.has("a"))dx--;if(keys.has("arrowright")||keys.has("d"))dx++;
    if(keys.has("arrowup")||keys.has("w"))dy--;if(keys.has("arrowdown")||keys.has("s"))dy++;
    if(dx&&dy){dx*=.707;dy*=.707;}move(dx*s,dy*s);
    if(world.powered&&!world.won){
      const target=player.x<entity.x?-1:1;entity.x+=target*entity.speed*dt;
      entity.y+=Math.sin(performance.now()/500)*.65*dt;
      if(Math.hypot(player.x-entity.x,player.y-entity.y)<34){world.integrity=Math.max(0,world.integrity-.22*dt);if(world.integrity===0){world.integrity=55;player.x=120;player.y=430;notify("SINAL PERDIDO — VOCÊ RETORNOU AO ÚLTIMO PONTO.");}}
    }
    world.near=null;
    if(!world.terminalSolved&&Math.hypot(player.x-(terminal.x+21),player.y-(terminal.y+21))<58)world.near="terminal";
    records.forEach((r,i)=>{if(!r.got&&Math.hypot(player.x-r.x,player.y-r.y)<28)world.near="record"+i;});
    if(world.doorOpen&&player.x>W-65){world.won=true;objective.textContent="Capítulo 1 — Primeiro contato concluído.";message.textContent="CONEXÃO LOCAL: 02 USUÁRIOS. FIM DA DEMO.";notify("CAPÍTULO CONCLUÍDO");}
    bar.style.width=world.integrity+"%";integrity.textContent=Math.ceil(world.integrity)+"%";recordCount.textContent=world.records+" / 2";
    if(world.terminalSolved)objective.textContent=world.records<2?"Encontre os dois registros de pesquisa.":"Atravesse a porta de segurança.";
    if(world.records===2&&world.terminalSolved)world.doorOpen=true;
    if(world.near==="terminal")message.textContent="Pressione E para acessar o terminal.";
    else if(world.near&&world.near.startsWith("record"))message.textContent="Pressione E para coletar o registro.";
    else if(world.powered&&!world.won)message.textContent="A presença está ativa. Mantenha distância.";
    else if(!world.won)message.textContent="O complexo está sem energia. Algo se move nos corredores.";
  }
  function draw(){
    ctx.clearRect(0,0,W,H);
    ctx.fillStyle="#101020";ctx.fillRect(0,0,W,H);
    ctx.strokeStyle="#252544";ctx.lineWidth=1;
    for(let x=24;x<W;x+=48){ctx.beginPath();ctx.moveTo(x,24);ctx.lineTo(x,H-24);ctx.stroke();}
    for(let y=24;y<H;y+=48){ctx.beginPath();ctx.moveTo(24,y);ctx.lineTo(W-24,y);ctx.stroke();}
    ctx.fillStyle="#282747";walls.forEach(w=>ctx.fillRect(w.x,w.y,w.w,w.h));
    ctx.fillStyle="#4e4777";ctx.fillRect(terminal.x,terminal.y,terminal.w,terminal.h);
    ctx.fillStyle=world.terminalSolved?"#64e5ed":"#a58cff";ctx.fillRect(terminal.x+9,terminal.y+8,24,7);
    ctx.fillStyle="#c9c5ef";ctx.font="11px monospace";ctx.fillText("TERMINAL",terminal.x-7,terminal.y+58);
    records.forEach(r=>{if(!r.got){ctx.fillStyle="#65e5ed";ctx.beginPath();ctx.arc(r.x,r.y,7,0,Math.PI*2);ctx.fill();ctx.fillStyle="#65e5ed55";ctx.beginPath();ctx.arc(r.x,r.y,15,0,Math.PI*2);ctx.fill();}});
    ctx.fillStyle=world.doorOpen?"#65e5ed":"#6b3d75";ctx.fillRect(door.x,door.y,door.w,door.h);
    if(world.powered&&!world.won){ctx.fillStyle="#ff557c";ctx.shadowColor="#ff557c";ctx.shadowBlur=22;ctx.beginPath();ctx.arc(entity.x,entity.y,16,0,Math.PI*2);ctx.fill();ctx.shadowBlur=0;ctx.fillStyle="#160b20";ctx.fillRect(entity.x-5,entity.y-3,3,3);ctx.fillRect(entity.x+4,entity.y-3,3,3);}
    ctx.fillStyle="#a98cff";ctx.shadowColor="#9b78ff";ctx.shadowBlur=18;ctx.beginPath();ctx.arc(player.x,player.y,player.r,0,Math.PI*2);ctx.fill();ctx.shadowBlur=0;
    ctx.fillStyle="#fff";ctx.beginPath();ctx.arc(player.x+4,player.y-3,2,0,Math.PI*2);ctx.fill();
    if(world.near){ctx.fillStyle="#fff";ctx.font="bold 13px monospace";ctx.textAlign="center";ctx.fillText("E",player.x,player.y-25);ctx.textAlign="left";}
    if(world.won){ctx.fillStyle="#050510bb";ctx.fillRect(0,0,W,H);ctx.fillStyle="#8feef2";ctx.textAlign="center";ctx.font="bold 32px monospace";ctx.fillText("CONEXÃO LOCAL: 02 USUÁRIOS",W/2,H/2);ctx.font="16px monospace";ctx.fillText("FIM DO PROTÓTIPO — PREPARE-SE PARA O PRÓXIMO CAPÍTULO",W/2,H/2+38);ctx.textAlign="left";}
  }
  function interact(){
    if(world.near==="terminal"){modal.classList.remove("hidden");answer.value="";document.getElementById("terminal-feedback").textContent="";answer.focus();}
    else if(world.near&&world.near.startsWith("record")){const i=Number(world.near.slice(-1));const r=records[i];if(r&&!r.got){r.got=true;world.records++;notify(r.text);}}
  }
  function submit(){if(answer.value.trim()==="208"){world.terminalSolved=true;world.powered=true;modal.classList.add("hidden");notify("ENERGIA RESTAURADA. MOVIMENTO DETECTADO.");objective.textContent="Encontre os dois registros de pesquisa.";message.textContent="Você ouviu alguma coisa no corredor."; }else{document.getElementById("terminal-feedback").textContent="SEQUÊNCIA INCORRETA. TENTE NOVAMENTE.";}}
  function reset(){player.x=110;player.y=430;world.powered=false;world.doorOpen=false;world.won=false;world.records=0;world.integrity=100;world.terminalSolved=false;records.forEach(r=>r.got=false);entity.x=690;modal.classList.add("hidden");objective.textContent="Encontre o terminal e restaure a energia.";notify("LOCAL: COMPLEXO DE PESQUISAS");}
  window.addEventListener("keydown",e=>{const k=e.key.toLowerCase();if(["arrowup","arrowdown","arrowleft","arrowright"," "].includes(k))e.preventDefault();keys.add(k);if(k==="e"&&!e.repeat&&!world.won&&!modal.classList.contains("hidden")===false)interact();if(k==="escape")modal.classList.add("hidden");if(k==="r")reset();});
  window.addEventListener("keyup",e=>keys.delete(e.key.toLowerCase()));
  window.addEventListener("blur",()=>keys.clear());
  document.getElementById("submit").addEventListener("click",submit);
  answer.addEventListener("keydown",e=>{if(e.key==="Enter")submit();});
  document.getElementById("close-modal").addEventListener("click",()=>modal.classList.add("hidden"));
  function frame(t){const dt=Math.min((t-last)/16.67||1,2);last=t;update(dt);draw();if(toastTimer>0)toastTimer--;requestAnimationFrame(frame);}
  notify("LOCAL: COMPLEXO DE PESQUISAS");requestAnimationFrame(frame);
})();