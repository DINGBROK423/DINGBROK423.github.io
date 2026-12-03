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
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400..800&amp;family=IBM+Plex+Mono:wght@400;500;600&amp;display=swap">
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
        <a class="desktop-nav" href="#notes">工作与学习记录</a>
        <a class="github-link" href="https://github.com/DINGBROK423">GitHub <span aria-hidden="true">↗</span></a>
      </nav>
    </div>
  </header>

  <main id="main" class="shell">
    <section class="hero" aria-labelledby="hero-title">
      <div class="hero-copy">
        <p class="eyebrow">你好，我是</p>
        <h1 id="hero-title">{{ config.author }}<span aria-hidden="true">.</span></h1>
        <p class="lead">我关注操作系统与底层软件，在这里记录做过的项目、学到的知识，以及解决问题的过程。</p>
      </div>

      <div class="hero-mark" aria-hidden="true">
        <span>D<span>.</span></span>
      </div>
    </section>

    <section class="notes" id="notes" aria-labelledby="notes-title">
      <h2 id="notes-title">工作与学习记录</h2>
      <ul class="notes-grid">
        {% for note in site.data.home_notes %}
          <li>
            <a class="note-card" href="{{ config.root }}{{ note.path }}">
              <span class="card-kind">{{ note.category }}</span>
              <span class="card-arrow" aria-hidden="true">→</span>
              <h3>{{ note.title }}</h3>
              <p>{{ note.description }}</p>
            </a>
          </li>
        {% endfor %}
      </ul>
    </section>
  </main>

  <footer class="site-footer shell">
    <span>{{ config.author }}</span>
    <a href="https://github.com/DINGBROK423">@DINGBROK423 <span aria-hidden="true">↗</span></a>
  </footer>
</body>
</html>
