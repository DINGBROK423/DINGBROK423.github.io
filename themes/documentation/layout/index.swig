<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="{{ config.description }}">
  <meta name="theme-color" content="#f7f8f2">
  <title>{{ config.title }} · 个人主页</title>
  <link rel="canonical" href="{{ config.url }}/">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700;800&amp;family=IBM+Plex+Mono:wght@400;500;600&amp;display=swap">
  <link rel="stylesheet" href="{{ url_for('css/home.css') }}">
</head>
<body>
  <a class="skip-link" href="#main">跳转到正文</a>
  <header class="site-header">
    <div class="shell header-inner">
      <a class="brand" href="{{ url_for('/') }}">
        <span class="brand-mark" aria-hidden="true">D.</span>
        <span>{{ config.author }}</span>
      </a>
      <nav class="site-nav" aria-label="主导航">
        <a class="desktop-nav" href="#work">开发记录</a>
        <a class="github-link" href="https://github.com/DINGBROK423">GitHub <span aria-hidden="true">↗</span></a>
      </nav>
    </div>
  </header>

  <main id="main" class="shell">
    <section class="hero" aria-labelledby="hero-title">
      <div class="hero-copy">
        <p class="eyebrow">操作系统 / 底层软件</p>
        <h1 id="hero-title">{{ config.author }}<span aria-hidden="true">.</span></h1>
        <p class="lead">我关注操作系统与底层软件，在这里记录 StarryOS 的开发过程、技术笔记和开源项目。</p>
        <div class="hero-actions">
          <a class="primary-link" href="{{ config.root }}development_log.html">清华StarryOS开发日志 <span aria-hidden="true">→</span></a>
          <a class="text-link" href="#work">浏览项目 <span aria-hidden="true">↓</span></a>
        </div>
      </div>

      <div class="feature" aria-hidden="true">
        <div class="feature-orbit"><span></span></div>
        <p class="feature-path"><span></span> DINGBROK423 / StarryOS</p>
        <div class="feature-copy">
          <p class="feature-title">Starry<span>OS</span></p>
          <p class="feature-subtitle">内核模块与用户态文件系统</p>
        </div>
        <div class="feature-bottom"><span>KERNEL MODULES</span><span>FUSE</span></div>
      </div>
    </section>

    <section class="work" id="work" aria-labelledby="work-title">
      <h2 id="work-title">开发与技术笔记</h2>
      <div class="work-grid">
        <a class="work-card work-card-log" href="{{ config.root }}development_log.html">
          <span class="card-kind">周报 · Week 1–9</span>
          <span class="card-arrow" aria-hidden="true">→</span>
          <h3>清华StarryOS开发日志</h3>
          <p>记录从启动流程分析到内核模块按需加载的每周进展。</p>
        </a>
        <a class="work-card" href="{{ config.root }}Technical_Report.html">
          <span class="card-kind">技术报告</span>
          <span class="card-arrow" aria-hidden="true">→</span>
          <h3>内核模块按需加载与 FUSE</h3>
          <p>介绍 StarryOS 中内核模块与用户态文件系统的设计与实现。</p>
        </a>
        <a class="work-card" href="https://github.com/DINGBROK423/ondemand-kmod">
          <span class="card-kind">开源项目</span>
          <span class="card-arrow" aria-hidden="true">↗</span>
          <h3>ondemand-kmod</h3>
          <p>StarryOS 的按需加载库，包含实现代码和项目文档。</p>
        </a>
      </div>
    </section>
  </main>

  <footer class="site-footer shell">
    <span>{{ config.author }}</span>
    <a href="https://github.com/DINGBROK423">@DINGBROK423 <span aria-hidden="true">↗</span></a>
  </footer>
</body>
</html>
