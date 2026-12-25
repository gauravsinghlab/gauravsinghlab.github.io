---
layout: default
title: News
description: News and updates from the GS Research Group.
permalink: /news/
---

<section class="page-hero">
  <div class="wrap members-intro page-intro">
    <h1>Latest updates from the group.</h1>
    <p>Publications, research milestones, talks, and opportunities from the Gaurav Singh Lab.</p>
  </div>
</section>

<section class="wrap section-accent">
  <div class="news-grid">
    {% for post in site.posts %}
      <article class="news-card">
        <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%B %-d, %Y" }}</time>
        <h3><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h3>
        {% if post.linked_excerpt %}
        {{ post.excerpt }}
        {% else %}
        <p>{{ post.excerpt | strip_html | truncate: 220 }}</p>
        {% endif %}
      </article>
    {% endfor %}
  </div>
</section>
