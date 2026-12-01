
(function(){
  var KEY='exhibit:theme';
  try{var t=JSON.parse(localStorage.getItem(KEY));if(t==='dark'||t==='light')document.documentElement.setAttribute('data-theme',t);}catch(e){}
  document.addEventListener('click',function(e){
    var b=e.target.closest('.js-theme'); if(!b) return;
    var cur=document.documentElement.getAttribute('data-theme')==='dark'?'dark':'light';
    var next=cur==='dark'?'light':'dark';
    document.documentElement.setAttribute('data-theme',next);
    try{localStorage.setItem(KEY,JSON.stringify(next));}catch(e){}
  });
})();
