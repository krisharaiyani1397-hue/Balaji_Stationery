const hideLoader=()=>document.getElementById("loader").classList.add("gone");addEventListener("load",hideLoader);setTimeout(hideLoader,2500);
const slides=[...document.querySelectorAll(".slide")],dots=[...document.querySelectorAll(".dots span")];let n=0;
if(slides.length>1)setInterval(()=>{slides[n].classList.remove("on");dots[n].classList.remove("on");n=(n+1)%slides.length;slides[n].classList.add("on");dots[n].classList.add("on")},4500);
const io=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting){e.target.classList.add("in");io.unobserve(e.target)}}),{threshold:.1});
document.querySelectorAll(".reveal").forEach(e=>io.observe(e));
const upBtn=document.getElementById("top");addEventListener("scroll",()=>upBtn.classList.toggle("show",scrollY>400));
upBtn.onclick=e=>{e.preventDefault();scrollTo({top:0,behavior:"smooth"})};

const toast=m=>{const t=document.getElementById("toast");t.textContent=m;t.classList.add("show");clearTimeout(t.h);t.h=setTimeout(()=>t.classList.remove("show"),2200)};
const bump=(id,v)=>{const b=document.getElementById(id);if(b){b.textContent=v;b.classList.remove("bump");void b.offsetWidth;b.classList.add("bump")}};
document.addEventListener("submit",async e=>{const f=e.target;if(!f.classList.contains("ajax"))return;e.preventDefault();const b=e.submitter;
try{const r=await fetch((b&&b.formAction)||f.action,{method:"POST",body:new FormData(f),headers:{"X-Requested-With":"fetch"}});const d=await r.json();
if(d.login){location=d.login;return}
bump("cartBadge",d.cart);bump("wishBadge",d.wish);toast(d.msg);if(b&&d.wished!==undefined)b.classList.toggle("active",d.wished)}catch(x){toast("Something went wrong. Try again.")}});
