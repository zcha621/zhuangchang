---
permalink: /
title: "Human-centred AI in mixed reality"
author_profile: true
redirect_from:
  - /about/
  - /about.html
---

<p class="eyebrow">Zhuang Chang · Research Fellow · University of Auckland</p>
<p class="page-intro">I study how intelligent agents can understand and respond to people in immersive environments.</p>

I am a **Research Fellow at the Auckland Bioengineering Institute, University of Auckland**, where I work on **agentic AI**, **mixed reality agents**, and **biosensing**. My research brings together empathic computing and human-agent interaction. I design and develop interactive systems, then evaluate how agents' communication and behaviour shape social perception, engagement, and collaboration.

<div class="profile-links">
  <a class="academic-button" href="{{ '/publications/' | relative_url }}">Explore publications</a>
  <a href="{{ '/projects/' | relative_url }}">Research projects ↗</a>
  <a href="mailto:{{ site.author.email }}">Get in touch ↗</a>
</div>

## Research interests

<div class="research-grid">
  <section><span class="research-number">01</span><h3>Agentic AI &amp; empathic agents</h3><p>Conversational virtual characters, context-aware adaptation, and human-agent collaboration.</p></section>
  <section><span class="research-number">02</span><h3>Mixed reality</h3><p>Immersive interfaces that connect people, virtual characters, and the physical world.</p></section>
  <section><span class="research-number">03</span><h3>Physiological sensing</h3><p>EEG and biosignals as tools for understanding and supporting human-agent interaction.</p></section>
</div>

## Featured publication

{% assign featured_papers = site.publications | where: 'featured', true %}
{% for post in featured_papers %}
  {% include publication-entry.html %}
{% endfor %}

## Background

My PhD research at the Auckland Bioengineering Institute (May 2021 to March 2026) focused on **EMiRAs: Empathic Mixed Reality Agents**. [Read my doctoral thesis](https://hdl.handle.net/2292/75028).

My current work includes refining [Tōku Hoa]({{ '/project/TokuHoa' | relative_url }}), a personalised agent for mental health, and providing technical support for a longitudinal study. My projects also span [gynaecological procedural stress management]({{ '/project/GynaecologyStressManagement' | relative_url }}), [mixed reality surgery guidance]({{ '/project/MRSurgeryGuidance' | relative_url }}), and [virtual characters for traumatic brain injury rehabilitation]({{ '/project/TBI_LLM' | relative_url }}).

I bring experience in research, software development, and leading a seven-person R&D team. See my [curriculum vitae]({{ '/cv/' | relative_url }}) for education, experience, and technical skills.
