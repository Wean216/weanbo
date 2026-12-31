<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
<title>梁未安 · 网页版</title>
<style>
  :root{
    --pink:#f7a8d8;
    --purple:#b997f5;
    --ink:#222;
    --gray:#777;
    --card:#ffffffcc;
    --line:#e8d5f2;
    --radius:22px;
    --img-cover-h:190px;
    --img-card-h:150px;
    --img-avatar:42px;
    --img-icon:56px;
  }

  *{box-sizing:border-box}
  html,body{margin:0;padding:0}
  body{
    font-family:-apple-system,BlinkMacSystemFont,"PingFang SC","Microsoft YaHei",sans-serif;
    color:var(--ink);
    background:
      radial-gradient(circle at 20% 10%, #ffe3f4 0, transparent 35%),
      radial-gradient(circle at 85% 20%, #e7d8ff 0, transparent 40%),
      linear-gradient(180deg,#fdeff9 0%,#eee6ff 55%,#e8f4f0 100%);
    min-height:100vh;
    padding-bottom:86px;
  }

  button,input,textarea,select{font:inherit}
  button{cursor:pointer;border:0;background:none;color:inherit}
  input,textarea,select{outline:none}
  .app{max-width:480px;margin:0 auto;min-height:100vh;position:relative}

  .topbar{
    position:sticky;top:0;z-index:20;
    display:flex;align-items:center;gap:10px;
    padding:14px 16px;
    background:#ffffff55;
    backdrop-filter:blur(14px);
  }
  .back{font-size:26px;line-height:1;padding:4px}
  .brand{font-size:22px;font-weight:800;white-space:nowrap}
  .topbar .spacer{flex:1}
  .pill{
    padding:8px 14px;border-radius:999px;color:#fff;font-size:14px;
    background:linear-gradient(90deg,#f487c8,#a78bfa);
    box-shadow:0 6px 16px #d9a7f555;
  }
  .me{
    display:flex;align-items:center;gap:6px;
    padding:6px 10px 6px 7px;border-radius:999px;
    background:#fff;box-shadow:0 4px 14px #e7b8ef66;
  }
  .heart{
    width:30px;height:30px;border-radius:50%;
    display:grid;place-items:center;color:#f062a8;
    background:linear-gradient(135deg,#ffd1e8,#e6d6ff);
  }

  .page{display:none;padding:18px 16px 24px}
  .page.active{display:block}

  .card{
    background:var(--card);
    border-radius:var(--radius);
    padding:18px;
    box-shadow:0 10px 30px #c9a8ee33;
    margin:14px 0;
  }
  .gradient-text{
    background:linear-gradient(90deg,#e985c6,#8b5cf6);
    -webkit-background-clip:text;background-clip:text;color:transparent;
  }
  .big-title{text-align:center;font-size:34px;font-weight:900;margin:8px 0}
  .sub-title{text-align:center;color:var(--gray);margin:4px 0 16px}

  .seg{display:flex;gap:10px;margin:14px 0}
  .seg button{
    flex:1;padding:10px;border-radius:14px;background:#fff;color:#555;
    border:1px solid #eee;
  }
  .seg button.active{
    color:#fff;background:linear-gradient(90deg,#f487c8,#a78bfa);
    border-color:transparent;
  }

  .post-title{font-size:20px;font-weight:800}
  .post-en{color:#8b5cf6;font-size:14px;margin:4px 0 10px}
  .post-body{line-height:1.7;color:#333}
  .post-meta{
    display:flex;align-items:center;justify-content:space-between;
    margin-top:14px;color:#777;font-size:13px;
  }
  .actions{display:flex;gap:8px;flex-wrap:wrap;margin-top:12px}
  .actions button{
    padding:7px 12px;border-radius:999px;background:#faf5ff;border:1px solid #eadcf8;
  }

  .stats{display:flex;justify-content:space-around;text-align:center;margin-top:16px}
  .stats b{display:block;font-size:18px}
  .stats span{font-size:12px;color:#777}

  .field{margin:12px 0}
  .field label{display:block;font-size:13px;color:#7c5cbf;margin-bottom:6px}
  .field input,.field textarea,.field select{
    width:100%;padding:12px 14px;border-radius:14px;
    border:1px solid #e9dff5;background:#fff;
  }
  .field textarea{min-height:90px;resize:vertical}
  .row{display:flex;gap:10px}
  .row > *{flex:1}

  .btn{
    display:inline-flex;align-items:center;justify-content:center;gap:8px;
    padding:13px 18px;border-radius:999px;color:#fff;
    background:linear-gradient(90deg,#f487c8,#a78bfa);
    box-shadow:0 8px 20px #d9a7f555;
  }
  .btn.secondary{background:#fff;color:#7c5cbf;border:1px solid #e9dff5;box-shadow:none}
  .btn.small{padding:7px 12px;font-size:13px}
  .btn.danger{background:#fff0f4;color:#e5487d;border:1px solid #ffd1e1}
  .btn.ghost{background:#f7f3ff;color:#6b46c1}

  .img-box{
    width:100%;overflow:hidden;border-radius:16px;
    background:#f3e8ff;display:block;
  }
  .img-box img{
    width:100%;height:100%;display:block;
    object-fit:cover;object-position:center;
  }
  .cover{height:var(--img-cover-h)}
  .card-img{height:var(--img-card-h)}
  .avatar{
    width:var(--img-avatar);height:var(--img-avatar);
    border-radius:50%;flex:0 0 auto;
  }
  .icon-img{
    width:var(--img-icon);height:var(--img-icon);border-radius:18px;
  }
  .icon-img img{border-radius:inherit}

  .grid9{
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:14px;margin-top:16px;
  }
  .grid-item{
    position:relative;
    aspect-ratio:1/1;
    border-radius:22px;
    padding:14px;
    display:flex;align-items:center;justify-content:center;
    font-size:28px;font-weight:800;color:#333;
    box-shadow:0 8px 22px #c9a8ee44;
    overflow:hidden;
  }
  .grid-item .edit{
    position:absolute;right:8px;top:8px;
    width:24px;height:24px;border-radius:50%;
    background:#fff;color:#7c5cbf;font-size:13px;
  }
  .grid-item .label{position:relative;z-index:1}
  .grid-item .img-box{position:absolute;inset:0;border-radius:inherit}
  .grid-item .img-box img{object-fit:cover}

  .player-hero{text-align:center;padding:26px 16px}
  .disc{
    width:110px;height:110px;border-radius:50%;
    margin:0 auto 14px;
    display:grid;place-items:center;
    background:conic-gradient(#ffd6ec,#d9c7ff,#c8f0e4,#ffd6ec);
    font-size:42px;color:#7c3aed;
  }
  .play-row{display:flex;align-items:center;justify-content:center;gap:12px;margin-top:12px}
  .play-btn{
    width:42px;height:42px;border-radius:50%;
    background:#111;color:#fff;font-size:18px;
  }
  .wave{display:flex;gap:4px;align-items:center;height:34px}
  .wave i{
    width:5px;height:18px;border-radius:3px;background:#f472b6;
    animation:pulse 1s ease-in-out infinite;
  }
  .wave i:nth-child(2){height:26px;animation-delay:.1s}
  .wave i:nth-child(3){height:14px;animation-delay:.2s}
  .wave i:nth-child(4){height:30px;animation-delay:.3s}
  .wave i:nth-child(5){height:20px;animation-delay:.4s}
  @keyframes pulse{
    0%,100%{transform:scaleY(.7)}
    50%{transform:scaleY(1.1)}
  }

  .music-row{
    display:flex;align-items:center;gap:12px;
    padding:12px;border-radius:16px;background:#fff;margin:10px 0;
  }
  .music-row .info{flex:1;min-width:0}
  .music-row .name{font-weight:700}
  .music-row .time{font-size:12px;color:#888;margin-top:3px}

  .dashed{
    border:2px dashed #d8b8f0;
    border-radius:22px;
    padding:26px 18px;
    text-align:center;color:#666;line-height:1.8;
    background:#ffffff66;
  }
  .lock-input{
    width:100%;padding:16px;border-radius:16px;border:0;background:#fff;
    margin:18px 0;
  }

  .msg-form{display:flex;gap:10px;align-items:center}
  .msg-form input{
    min-width:0;flex:1;padding:14px;border-radius:16px;border:0;background:#fff;
  }
  .msg-card{
    background:#fff;border-radius:22px;padding:18px;margin:14px 0;
    box-shadow:0 8px 24px #c9a8ee33;
  }
  .msg-name{color:#c056a8;font-weight:800}
  .msg-text{margin:10px 0;line-height:1.7}
  .msg-time{font-size:12px;color:#999}

  .tabbar{
    position:fixed;bottom:0;left:50%;transform:translateX(-50%);
    width:100%;max-width:480px;
    display:grid;grid-template-columns:repeat(5,1fr);
    background:#ffffffdd;
    backdrop-filter:blur(16px);
    border-top:1px solid #eee;
    padding:10px 6px calc(10px + env(safe-area-inset-bottom));
    z-index:30;
  }
  .tab{text-align:center;font-size:12px;color:#666}
  .tab .ico{font-size:22px;display:block;margin-bottom:3px}
  .tab.active{color:#d946a8;font-weight:700}

  .toast{
    position:fixed;left:50%;bottom:100px;
    transform:translateX(-50%) translateY(10px);
    background:#222d;color:#fff;padding:10px 16px;border-radius:999px;
    opacity:0;pointer-events:none;transition:.25s;z-index:99;
  }
  .toast.show{opacity:1;transform:translateX(-50%) translateY(0)}

  .muted{color:#888;font-size:12px}
  .flex{display:flex;align-items:center;gap:10px}
  .between{justify-content:space-between}
  .mt{margin-top:14px}
  .hidden{display:none!important}
  .preview-img{max-width:100%;border-radius:14px;margin-top:8px}
</style>
</head>
<body>
<div class="app">
  <header class="topbar">
    <button class="back" onclick="history.back()">‹</button>
    <div class="brand">梁未安 · 网页版</div>
    <div class="spacer"></div>
    <button class="pill" onclick="toast('网页内体验')">网页内体验</button>
    <button class="me" onclick="toast('我')">
      <span class="heart">♡</span>我
    </button>
  </header>

  <section class="page active" id="page-home">
    <div class="card" style="text-align:center">
      <div class="big-title gradient-text" data-bind="homeTitle">梁未安</div>
      <div data-bind="homeSign">你✿我 · 今天也要亮亮的</div>
      <div style="height:6px;border-radius:99px;margin-top:16px;background:linear-gradient(90deg,#f9a8d4,#c4b5fd,#a7f3d0)"></div>
    </div>

    <div class="seg">
      <button data-theme="emo" onclick="setTheme('emo')">emo 版</button>
      <button data-theme="heal" onclick="setTheme('heal')">治愈版</button>
      <button data-theme="liang" class="active" onclick="setTheme('liang')">梁未安</button>
    </div>

    <div id="postList"></div>

    <div class="card">
      <div style="border-left:4px solid #a78bfa;padding-left:12px">
        <b>作者随手写</b>
        <p class="post-body" data-bind="randomText">旁人再优秀都和我无关，你永远是我眼里最闪的那束光。你不用和任何人比，在我这里你永远是独一无二。</p>
      </div>
    </div>

    <div class="card">
      <div class="stats">
        <div><b>99</b><span>总浏览</span></div>
        <div><b>99</b><span>今日到访</span></div>
        <div><b>99</b><span>赞藏</span></div>
        <div><b>99</b><span>留言</span></div>
      </div>
    </div>
  </section>

  <section class="page" id="page-grid">
    <div class="card">
      <div class="post-title" data-bind="gridTitle">梁未安</div>
      <div class="post-en" data-bind="workTitle">作品</div>
      <div class="grid9" id="grid9"></div>
    </div>

    <div class="card">
      <div class="post-title">今天也要亮亮的</div>
      <div class="post-en">Shine today too</div>
      <p class="post-body">你✿我 · 今天也要亮亮的。把喜欢的事做久一点，把不值得的事放轻一点。</p>
      <div class="img-box card-img mt">
        <img data-cover="cover1" alt="今天也要亮亮的">
      </div>
    </div>
  </section>

  <section class="page" id="page-sub">
    <button class="btn secondary small" onclick="showPage('grid')">← 返回九宫格</button>
    <div class="card mt">
      <div class="big-title" id="subTitle"></div>
      <div class="img-box cover" id="subImgWrap">
        <img id="subImg" alt="">
      </div>
      <p class="post-body mt" id="subBody"></p>
    </div>
  </section>

  <section class="page" id="page-sound">
    <div class="card player-hero">
      <div class="disc">♪</div>
      <div style="font-size:22px;font-weight:800">
        <span style="color:#c9962b">梁未安</span>
        <span> · </span>
        <span data-bind="soundPlayer">梁未安的作品原声</span>
      </div>
      <div class="play-row">
        <button class="play-btn" id="playBtn" onclick="togglePlay()">▶</button>
        <div class="wave"><i></i><i></i><i></i><i></i><i></i></div>
      </div>
      <audio id="audio" controls style="width:100%;margin-top:14px;display:none">
    </div>

    <div class="post-title" data-bind="soundTitle">作品原声</div>
    <div class="sub-title" id="soundCount">作品原声 1</div>
    <div id="musicList"></div>

    <div class="card" id="authorSoundPanel">
      <div class="flex between">
        <div class="flex">
          <div class="icon-img" style="background:#222;color:#fbbf24;display:grid;place-items:center;font-size:26px">♫</div>
          <div>
            <div style="font-weight:800">发布原声</div>
            <div class="muted">梁未安的作品原声</div>
          </div>
        </div>
        <button onclick="toggleSoundForm()">⌄</button>
      </div>

      <div id="soundForm" class="mt">
        <div class="field">
          <label>歌名</label>
          <input id="mName" placeholder="梁未安的作品原声">
        </div>
        <div class="field">
          <label>音频</label>
          <input type="file" id="mFile" accept="audio/*">
          <input id="mUrl" placeholder="或粘贴 mp3 直链" class="mt">
          <div class="muted">支持 mp3 / wav / m4a</div>
        </div>
        <div class="field">
          <label>视频</label>
          <input id="vUrl" placeholder="粘贴 mp4 直链（推荐 GitHub Release / 图床）">
          <div class="muted">视频只走直链，不会存手机、不会丢；本地视频栏已隐藏</div>
        </div>
        <div class="field">
          <label>视频封面</label>
          <input type="file" id="cFile" accept="image/*">
          <input id="cUrl" placeholder="或粘贴封面图直链（可不填）" class="mt">
          <div class="muted">选填</div>
        </div>
        <div class="field">
          <label>模板</label>
          <div class="seg">
            <button type="button">☀ 今天也要亮亮的</button>
            <button type="button">☾ 写给夜晚</button>
            <button type="button">✎ 读诗</button>
          </div>
        </div>
        <div class="row">
          <button class="btn" onclick="addMusic()">♫ 发布到原声</button>
          <button class="btn secondary" onclick="resetSoundForm()">重填</button>
        </div>
      </div>
    </div>
  </section>

  <section class="page" id="page-lock">
    <div class="dashed">
      <div data-bind="lockTip">这是作者更新页<br>请输入作者密码解锁</div>
    </div>
    <input class="lock-input" id="pwd" type="password" placeholder="作者密码">
    <button class="btn" style="width:100%" onclick="unlockAuthor()">解锁</button>
  </section>

  <section class="page" id="page-author">
    <div class="big-title" data-bind="authorTitle">作者更新</div>

    <div class="card">
      <div class="post-title">全站标题 / 文案设置</div>
      <div class="row">
        <div class="field"><label>网站 / 顶栏标题</label><input data-key="siteTitle"></div>
        <div class="field"><label>首页大标题</label><input data-key="homeTitle"></div>
      </div>
      <div class="row">
        <div class="field"><label>首页签名</label><input data-key="homeSign"></div>
        <div class="field"><label>右上角小标签</label><input data-key="topTag"></div>
      </div>
      <div class="row">
        <div class="field"><label>切换栏 1 / emo 版</label><input data-key="tabEmo"></div>
        <div class="field"><label>切换栏 2 / 治愈版</label><input data-key="tabHeal"></div>
      </div>
      <div class="row">
        <div class="field"><label>切换栏 3 / 梁未安</label><input data-key="tabLiang"></div>
        <div class="field"><label>作者随手写标题</label><input data-key="randomTitle"></div>
      </div>
      <div class="row">
        <div class="field"><label>九宫格页标题</label><input data-key="gridTitle"></div>
        <div class="field"><label>作品列表标题</label><input data-key="workTitle"></div>
      </div>
      <div class="row">
        <div class="field"><label>原声页标题</label><input data-key="soundTitle"></div>
        <div class="field"><label>原声播放器名</label><input data-key="soundPlayer"></div>
      </div>
      <div class="row">
        <div class="field"><label>我的收藏标题</label><input data-key="myTitle"></div>
        <div class="field"><label>作者页标题</label><input data-key="authorTitle"></div>
      </div>
      <div class="row">
        <div class="field"><label>留言墙标题</label><input data-key="msgWallTitle"></div>
        <div class="field"><label>底栏 · 主页</label><input data-key="navHome"></div>
      </div>
      <div class="row">
        <div class="field"><label>底栏 · 页面</label><input data-key="navGrid"></div>
        <div class="field"><label>底栏 · 原声</label><input data-key="navSound"></div>
      </div>
      <div class="row">
        <div class="field"><label>底栏 · 作者</label><input data-key="navAuthor"></div>
        <div class="field"><label>底栏 · 留言</label><input data-key="navMsg"></div>
      </div>
      <div class="row">
        <div class="field"><label>作者解锁提示</label><input data-key="lockTip"></div>
        <div class="field"><label>游客发歌提示</label><input data-key="guestMusicTip"></div>
      </div>
      <div class="row">
        <div class="field"><label>游客发歌副提示</label><input data-key="guestMusicSub"></div>
        <div class="field"><label>海报底部签名</label><input data-key="posterSign"></div>
      </div>
      <button class="btn" style="width:100%" onclick="saveSettings()">保存全部文案</button>
    </div>

    <div class="card">
      <div class="post-title">九宫格图片 / 文字</div>
      <p class="muted">游客不能修改；这里和「页面」里的九宫格共用同一份数据。</p>
      <button class="btn secondary" style="width:100%" onclick="editGrid()">去九宫格编辑</button>
    </div>

    <div class="card">
      <div class="post-title">发布新内容</div>
      <div class="field"><label>标题</label><input id="pTitle" value="今天也要亮亮的"></div>
      <div class="field"><label>英文小标</label><input id="pEn" value="Shine today too"></div>
      <div class="field">
        <label>分类</label>
        <div class="seg">
          <button type="button" onclick="setPostType('emo')">emo 版</button>
          <button type="button" onclick="setPostType('heal')">治愈版</button>
          <button type="button" class="active" onclick="setPostType('liang')">梁未安</button>
        </div>
      </div>
      <div class="field">
        <label>置顶</label>
        <div class="seg">
          <button type="button" onclick="setPin(false)">置顶</button>
          <button type="button" class="active" onclick="setPin(true)">不置顶</button>
        </div>
      </div>
      <div class="field">
        <label>正文</label>
        <textarea id="pBody">你✿我 · 今天也要亮亮的。
把喜欢的事做久一点，把不值得的事放轻一点。</textarea>
      </div>
      <div class="field"><label>英文正文</label><textarea id="pBodyEn">You & me · shine a little today.</textarea></div>
      <div class="field">
        <label>封面直链</label>
        <input id="pCover" placeholder="http://">
        <input type="file" id="pCoverFile" accept="image/*" class="mt">
        <div class="img-box card-img mt" id="pCoverPreviewWrap" style="display:none">
          <img id="pCoverPreview" alt="封面预览">
        </div>
      </div>
      <div class="field">
        <label>配乐直链</label>
        <input id="pMusic" placeholder="http://">
      </div>
      <button class="btn" style="width:100%" onclick="savePost()">保存修改</button>
    </div>

    <div class="card">
      <div class="post-title" id="publishedTitle">已发布 11</div>
      <div id="postAdminList"></div>
      <button class="btn secondary" style="width:100%;margin-top:12px" onclick="exitAuthor()">退出作者模式</button>
    </div>
  </section>

  <section class="page" id="page-msg">
    <div class="msg-form">
      <input id="msgName" placeholder="名字">
      <input id="msgText" placeholder="写一句就好">
      <button class="btn" onclick="sendMsg()">发送</button>
    </div>

    <div class="post-title mt" id="msgWallTitle">留言墙 1</div>
    <div id="msgList"></div>
  </section>

  <nav class="tabbar">
    <button class="tab active" data-page="home"><span class="ico">⌂</span><span data-bind="navHome">主页</span></button>
    <button class="tab" data-page="grid"><span class="ico">▦</span><span data-bind="navGrid">页面</span></button>
    <button class="tab" data-page="sound"><span class="ico">♫</span><span data-bind="navSound">原声</span></button>
    <button class="tab" data-page="author" id="authorTab"><span class="ico">✎</span><span data-bind="navAuthor">作者</span></button>
    <button class="tab" data-page="msg"><span class="ico">✉</span><span data-bind="navMsg">留言</span></button>
  </nav>
</div>

<div class="toast" id="toast"></div>

<script>
const STORE_KEY = "liangweian_web_v1";
const DEFAULT_AUTHOR_PASSWORD = "liangweian";

const defaultData = {
  settings:{
    siteTitle:"梁未安 · 网页版",
    homeTitle:"梁未安",
    homeSign:"你✿我 · 今天也要亮亮的",
    topTag:"网页内体验",
    tabEmo:"emo 版",
    tabHeal:"治愈版",
    tabLiang:"梁未安",
    randomTitle:"作者随手写",
    gridTitle:"梁未安",
    workTitle:"作品",
    soundTitle:"作品原声",
    soundPlayer:"梁未安的作品原声",
    myTitle:"我的",
    authorTitle:"作者更新",
    msgWallTitle:"留言墙",
    navHome:"主页",
    navGrid:"页面",
    navSound:"原声",
    navAuthor:"作者",
    navMsg:"留言",
    lockTip:"这是作者更新页<br>请输入作者密码解锁",
    guestMusicTip:"只有作者可以发布 / 上传歌曲",
    guestMusicSub:"游客可浏览 点赞 收藏 留言",
    posterSign:"你✿我 · 今天也要亮亮的"
  },
  posts:[
    {
      id:"new-emo-1",
      type:"图文",
      category:"emo",
      title:"emo版",
      en:"I love you",
      body:"明知道故事早就到了尾声\n我知道故事已经写到最后一页了.",
      bodyEn:"",
      time:"2026-12-31 23:27",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-emo-2",
      type:"图文",
      category:"emo",
      title:"emo版",
      en:"I love you",
      body:"比谁都懂没以后\n我明白前方没有未来.",
      bodyEn:"",
      time:"2026-12-31 23:26",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-emo-3",
      type:"图文",
      category:"emo",
      title:"emo版",
      en:"I love you",
      body:"我早算好了分开的结局\n我已经计算过离别的结局了。",
      bodyEn:"",
      time:"2026-12-31 23:26",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-emo-4",
      type:"图文",
      category:"emo",
      title:"emo版",
      en:"I love you",
      body:"却还是舍不得松开牵了太久的手\n仍然不忍松开握了这么久的手.",
      bodyEn:"",
      time:"2026-12-31 23:26",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-heal-1",
      type:"图文",
      category:"heal",
      title:"治愈版",
      en:"I love you",
      body:"清醒看着结局早就写死\n我一眼就看出了结局.",
      bodyEn:"",
      time:"2026-12-31 23:10",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-heal-2",
      type:"图文",
      category:"heal",
      title:"治愈版",
      en:"I love you",
      body:"偏要攥着回忆多撑一阵子\n然而，我又紧紧抓住这些回忆一晚。",
      bodyEn:"",
      time:"2026-12-31 23:10",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-heal-3",
      type:"图文",
      category:"heal",
      title:"治愈版",
      en:"I love you",
      body:"早看清走不到最后\n我早就知道我们不会走到尽头.",
      bodyEn:"",
      time:"2026-12-31 23:09",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-liang-1",
      type:"图文",
      category:"liang",
      title:"作者版",
      en:"liangwean",
      body:"比谁都清楚没结果\n我比任何人都清楚没有幸福的结局。",
      bodyEn:"",
      time:"2026-12-31 22:40",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-liang-2",
      type:"图文",
      category:"liang",
      title:"作者版",
      en:"liangwean",
      body:"唯独舍不得把你归还人海茫茫\n只是不忍心把你送回人群中.",
      bodyEn:"",
      time:"2026-12-31 22:39",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-liang-3",
      type:"图文",
      category:"liang",
      title:"作者版",
      en:"liangwean",
      body:"清醒地看着我们走向散场\n我睁大眼睛看着我们渐行渐远.",
      bodyEn:"",
      time:"2026-12-31 22:39",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    },
    {
      id:"new-liang-4",
      type:"图文",
      category:"liang",
      title:"作者版",
      en:"liangwean",
      body:"可我舍不得把你从我的人生里清空\n但我不忍心把你从我的生命中抹去。",
      bodyEn:"",
      time:"2026-12-31 22:37",
      pinned:false,
      cover:"",
      music:"",
      likes:1,
      stars:1
    }
  ],
  grid:[
    {name:"晴",icon:"☀",bg:"#f9d77e",img:"",body:"晴。今天也要亮亮的。"},
    {name:"慢",icon:"☕",bg:"#f6e7a8",img:"",body:"慢一点，也没关系。"},
    {name:"写",icon:"✎",bg:"#fbd1e8",img:"",body:"把想说的话慢慢写下来。"},
    {name:"雨",icon:"☂",bg:"#c9b6f7",img:"",body:"雨落下来的时候，适合安静。"},
    {name:"书",icon:"✿",bg:"#e2d6ff",img:"",body:"翻一页，再翻一页。"},
    {name:"夜",icon:"☾",bg:"#cfe4ff",img:"",body:"夜晚适合听一点声音。"},
    {name:"歌",icon:"♪",bg:"#c8f0e4",img:"",body:"歌会替人记住一些时刻。"},
    {name:"信",icon:"✉",bg:"#d7f5e3",img:"",body:"写一封信，不必急着寄出。"},
    {name:"星",icon:"★",bg:"#fff0b8",img:"",body:"你永远是我眼里最闪的那束光。"}
  ],
  music:[
    {
      id:"m1",
      name:"梁未安的作品原声",
      url:"",
      cover:"",
      time:"2026-12-31 20:08",
      likes:1
    }
  ],
  messages:[
    {
      id:"msg1",
      name:"梁未安",
      text:"写一句就好，这里留给你。",
      time:"2026-12-28 20:10"
    }
  ],
  versions:[],
  author:false,
  postType:"liang",
  pinned:true
};

let data = loadData();
let currentMusicId = data.music[0]?.id;
let currentTheme = "liang";

function loadData(){
  try{
    const raw = localStorage.getItem(STORE_KEY);
    if(raw){
      const parsed = JSON.parse(raw);
      return {
        ...defaultData,
        ...parsed,
        settings:{...defaultData.settings,...(parsed.settings||{})},
        grid:Array.isArray(parsed.grid)&&parsed.grid.length===9 ? parsed.grid : defaultData.grid,
        posts:Array.isArray(parsed.posts) ? parsed.posts : defaultData.posts,
        music:Array.isArray(parsed.music) ? parsed.music : defaultData.music,
        messages:Array.isArray(parsed.messages) ? parsed.messages : defaultData.messages,
        versions:Array.isArray(parsed.versions) ? parsed.versions : []
      };
    }
  }catch(e){}
  return structuredClone(defaultData);
}

function saveData(){
  localStorage.setItem(STORE_KEY, JSON.stringify(data));
}

function toast(text){
  const t = document.getElementById("toast");
  t.textContent = text;
  t.classList.add("show");
  clearTimeout(t.timer);
  t.timer = setTimeout(()=>t.classList.remove("show"),1800);
}

function showPage(name){
  document.querySelectorAll(".page").forEach(p=>p.classList.remove("active"));
  document.getElementById("page-" + name)?.classList.add("active");
  document.querySelectorAll(".tab").forEach(t=>{
    t.classList.toggle("active", t.dataset.page === name);
  });
  window.scrollTo({top:0});
}

document.querySelectorAll(".tab").forEach(tab=>{
  tab.onclick = ()=>{
    const name = tab.dataset.page;
    if(name === "author"){
      if(data.author) showPage("author");
      else showPage("lock");
      return;
    }
    showPage(name);
  };
});

function applySettings(){
  const s = data.settings;
  document.title = s.siteTitle;
  document.querySelector(".brand").textContent = s.siteTitle;

  document.querySelectorAll("[data-bind]").forEach(el=>{
    const key = el.dataset.bind;
    if(s[key] !== undefined){
      if(el.tagName === "INPUT" || el.tagName === "TEXTAREA"){
        el.value = s[key];
      }else{
        el.innerHTML = s[key];
      }
    }
  });

  document.querySelectorAll("[data-key]").forEach(el=>{
    el.value = s[el.dataset.key] ?? "";
  });

  document.querySelectorAll(".seg button").forEach(btn=>{
    if(btn.dataset.theme){
      btn.textContent = btn.dataset.theme === "emo" ? s.tabEmo :
                       btn.dataset.theme === "heal" ? s.tabHeal : s.tabLiang;
    }
  });
}

function saveSettings(){
  document.querySelectorAll("[data-key]").forEach(el=>{
    data.settings[el.dataset.key] = el.value;
  });
  saveData();
  applySettings();
  renderAll();
  toast("已保存，访客端同步更新");
}

function setTheme(theme){
  currentTheme = theme;
  document.querySelectorAll(".seg button[data-theme]").forEach(b=>{
    b.classList.toggle("active", b.dataset.theme === theme);
  });
  renderPosts();
}

function renderPosts(){
  const wrap = document.getElementById("postList");
  wrap.innerHTML = "";

  let list = [...data.posts];
  if(currentTheme === "emo"){
    list = list.filter(p => p.category === "emo");
  }else if(currentTheme === "heal"){
    list = list.filter(p => p.category === "heal");
  }else{
    list = list.filter(p => p.category === "liang" || !p.category);
  }

  list.forEach(p=>{
    const card = document.createElement("div");
    card.className = "card";
    card.innerHTML = `
      <div class="post-title">${escapeHtml(p.title)}</div>
      <div class="post-en">${escapeHtml(p.en || "")}</div>
      <div class="post-body">${escapeHtml(p.body).replace(/\n/g,"<br>")}</div>
      ${p.cover ? `<div class="img-box card-img mt"><img src="${p.cover}" alt=""></div>` : ""}
      <div class="post-meta">
        <span>${p.type} · ${p.time}</span>
        <span>♡ ${p.likes || 1}</span>
      </div>
      <div class="actions">
        <button onclick="toast('阅读')">阅读</button>
        <button onclick="toast('已点赞')">♡ ${p.likes || 1}</button>
        <button onclick="toast('已收藏')">☆ ${p.stars || 1}</button>
        <button onclick="toast('已分享')">分享</button>
      </div>
    `;
    wrap.appendChild(card);
  });
}

function renderGrid(){
  const grid = document.getElementById("grid9");
  grid.innerHTML = "";

  data.grid.forEach((item,index)=>{
    const box = document.createElement("div");
    box.className = "grid-item";
    box.style.background = item.bg;
    box.innerHTML = `
      ${item.img ? `<div class="img-box"><img src="${item.img}" alt=""></div>` : ""}
      <span class="label">${item.icon} ${escapeHtml(item.name)}</span>
      ${data.author ? `<button class="edit" onclick="event.stopPropagation();editGridItem(${index})">✎</button>` : ""}
    `;
    box.onclick = ()=>openSub(index);
    grid.appendChild(box);
  });
}

function openSub(index){
  const item = data.grid[index];
  document.getElementById("subTitle").textContent = item.name;
  document.getElementById("subBody").textContent = item.body || "";

  const img = document.getElementById("subImg");
  if(item.img){
    img.src = item.img;
    document.getElementById("subImgWrap").style.display = "block";
  }else{
    img.src = "";
    document.getElementById("subImgWrap").style.display = "none";
  }
  showPage("sub");
}

function renderMusic(){
  const list = document.getElementById("musicList");
  list.innerHTML = "";

  data.music.forEach(m=>{
    const row = document.createElement("div");
    row.className = "music-row";
    row.innerHTML = `
      <div class="icon-img" style="background:#f3e8ff;display:grid;place-items:center;font-size:24px">✿</div>
      <div class="info">
        <div class="name">梁未安 · ${escapeHtml(m.name)}</div>
        <div class="time">${m.time}</div>
      </div>
      <button class="btn small" onclick="likeMusic('${m.id}')">♡ ${m.likes || 0}</button>
      ${data.author ? `<button class="btn danger small" onclick="deleteMusic('${m.id}')">×</button>` : ""}
    `;
    list.appendChild(row);
  });

  document.getElementById("soundCount").textContent =
    `${data.settings.soundTitle} ${data.music.length}`;

  const current = data.music.find(m=>m.id === currentMusicId) || data.music[0];
  const audio = document.getElementById("audio");

  if(current?.url){
    audio.src = current.url;
    audio.style.display = "block";
  }else{
    audio.removeAttribute("src");
    audio.style.display = "none";
  }
}

function togglePlay(){
  const audio = document.getElementById("audio");
  if(!audio.src){
    toast("这首还没有可播放的音频链接");
    return;
  }
  if(audio.paused){
    audio.play();
    document.getElementById("playBtn").textContent = "❚❚";
  }else{
    audio.pause();
    document.getElementById("playBtn").textContent = "▶";
  }
}

function addMusic(){
  const name = document.getElementById("mName").value.trim() || "梁未安的作品原声";
  const url = document.getElementById("mUrl").value.trim();
  const file = document.getElementById("mFile").files[0];

  if(!url && !file){
    toast("请选择本地音频或填写 MP3 直链");
    return;
  }

  const music = {
    id:"m" + Date.now(),
    name,
    url: url || URL.createObjectURL(file),
    cover: document.getElementById("cUrl").value.trim(),
    time: nowText(),
    likes:1
  };

  data.music.unshift(music);
  currentMusicId = music.id;
  saveData();
  renderMusic();
  resetSoundForm();
  toast("已发布到原声");
}

function deleteMusic(id){
  if(!confirm("确定删除这条原声？")) return;
  data.music = data.music.filter(m=>m.id !== id);
  saveData();
  renderMusic();
}

function likeMusic(id){
  const m = data.music.find(x=>x.id === id);
  if(m){
    m.likes = (m.likes || 0) + 1;
    saveData();
    renderMusic();
  }
}

function toggleSoundForm(){
  document.getElementById("soundForm").classList.toggle("hidden");
}

function resetSoundForm(){
  ["mName","mUrl","vUrl","cUrl"].forEach(id=>document.getElementById(id).value = "");
  document.getElementById("mFile").value = "";
  document.getElementById("cFile").value = "";
}

function unlockAuthor(){
  const pwd = document.getElementById("pwd").value;
  if(pwd === DEFAULT_AUTHOR_PASSWORD){
    data.author = true;
    saveData();
    renderAll();
    showPage("author");
    toast("解锁成功");
  }else{
    toast("密码不正确");
  }
}

function exitAuthor(){
  data.author = false;
  saveData();
  renderAll();
  showPage("lock");
}

function renderAdminPosts(){
  const wrap = document.getElementById("postAdminList");
  wrap.innerHTML = "";

  data.posts.forEach(p=>{
    const row = document.createElement("div");
    row.className = "music-row";
    row.innerHTML = `
      <div class="info">
        <div class="name">${escapeHtml(p.title)}</div>
        <div class="time">${p.time}</div>
      </div>
      <button class="btn small" onclick="editPost('${p.id}')">改</button>
      <button class="btn danger small" onclick="deletePost('${p.id}')">删</button>
    `;
    wrap.appendChild(row);
  });

  document.getElementById("publishedTitle").textContent = `已发布 ${data.posts.length}`;
}

function setPostType(type){
  data.postType = type;
  document.querySelectorAll("#page-author .seg button").forEach(b=>{
    b.classList.toggle("active", b.textContent.trim() ===
      (type === "emo" ? "emo 版" : type === "heal" ? "治愈版" : "梁未安"));
  });
}

function setPin(pinned){
  data.pinned = pinned;
  document.querySelectorAll("#page-author .field:nth-child(4) .seg button").forEach((b,i)=>{
    b.classList.toggle("active", (i === 0 && !pinned) || (i === 1 && pinned));
  });
}

function savePost(){
  const title = document.getElementById("pTitle").value.trim();
  if(!title){
    toast("标题不能为空");
    return;
  }

  const coverInput = document.getElementById("pCover");
  const coverFile = document.getElementById("pCoverFile").files[0];
  const cover = coverInput.value.trim() || (coverFile ? URL.createObjectURL(coverFile) : "");

  const post = {
    id:"p" + Date.now(),
    title,
    en:document.getElementById("pEn").value.trim(),
    type:"图文",
    category:data.postType,
    body:document.getElementById("pBody").value,
    bodyEn:document.getElementById("pBodyEn").value,
    time:nowText(),
    pinned:data.pinned,
    cover,
    music:document.getElementById("pMusic").value.trim(),
    likes:1,
    stars:1
  };

  data.versions.push({time:nowText(), posts:structuredClone(data.posts)});
  data.posts.unshift(post);
  saveData();
  renderPosts();
  renderAdminPosts();
  toast("已保存，主页同步更新");
}

function deletePost(id){
  if(!confirm("确定删除这条内容？")) return;
  data.posts = data.posts.filter(p=>p.id !== id);
  saveData();
  renderPosts();
  renderAdminPosts();
}

function editPost(id){
  const p = data.posts.find(x=>x.id === id);
  if(!p) return;

  document.getElementById("pTitle").value = p.title;
  document.getElementById("pEn").value = p.en || "";
  document.getElementById("pBody").value = p.body || "";
  document.getElementById("pBodyEn").value = p.bodyEn || "";
  document.getElementById("pCover").value = p.cover || "";
  document.getElementById("pMusic").value = p.music || "";
  setPostType(p.category || "liang");
  setPin(p.pinned);
  toast("已填入编辑框，保存后生成新版本");
}

function editGrid(){
  toast("点九宫格右上角的小铅笔编辑");
  showPage("grid");
}

function editGridItem(index){
  const item = data.grid[index];
  const name = prompt("格子名称", item.name);
  if(name === null) return;

  const body = prompt("格子内容", item.body || "");
  if(body === null) return;

  const img = prompt("图片直链，留空则不换图", item.img || "");
  if(img === null) return;

  data.grid[index] = {...item, name, body, img};
  saveData();
  renderGrid();
  toast("九宫格已更新");
}

function sendMsg(){
  const name = document.getElementById("msgName").value.trim() || "匿名";
  const text = document.getElementById("msgText").value.trim();

  if(!text){
    toast("写一句再发送");
    return;
  }

  data.messages.push({
    id:"msg" + Date.now(),
    name,
    text,
    time:nowText()
  });

  saveData();
  renderMessages();
  document.getElementById("msgText").value = "";
  toast("已发送");
}

function renderMessages(){
  const wrap = document.getElementById("msgList");
  wrap.innerHTML = "";

  data.messages.forEach(m=>{
    const card = document.createElement("div");
    card.className = "msg-card";
    card.innerHTML = `
      <div class="msg-name">${escapeHtml(m.name)}</div>
      <div class="msg-text">${escapeHtml(m.text)}</div>
      <div class="msg-time">${m.time}</div>
    `;
    wrap.appendChild(card);
  });

  document.getElementById("msgWallTitle").textContent =
    `${data.settings.msgWallTitle} ${data.messages.length}`;
}

function nowText(){
  const d = new Date();
  const pad = n => String(n).padStart(2,"0");
  return `${d.getFullYear()}-${pad(d.getMonth()+1)}-${pad(d.getDate())} ${pad(d.getHours())}:${pad(d.getMinutes())}`;
}

function escapeHtml(str){
  return String(str ?? "").replace(/[&<>"']/g, s=>({
    "&":"&amp;",
    "<":"&lt;",
    ">":"&gt;",
    '"':"&quot;",
    "'":"&#39;"
  }[s]));
}

function renderAll(){
  applySettings();
  renderPosts();
  renderGrid();
  renderMusic();
  renderMessages();
  renderAdminPosts();
  document.getElementById("authorSoundPanel").style.display = data.author ? "block" : "none";
}

renderAll();
</script>
</body>
</html>
