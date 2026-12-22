---
title: "${title}"
author: "${author}"
date: "${builddate}"
institute: "${institute}"
theme: "white"
bibliography: "bibliography.bib"
csl: apa.csl
lang: de-DE
slideNumber: true
---


## <!-- No title -->

**${title}**

<small>
${author} (<${authormail}>)

| Git Hash | Date |
|---------|-----------|
| #${githash} | ${buildtime} |
</small>

<video controls style="width: 25%; max-width: 256; height: auto;" autoplay loop muted>
  <source src="img/moorevoronoi_etienne_jacob.mp4" type="video/mp4">
</video>
```{=html}
<span style="font-size: 0.3em;"><br>Animation: Etienne Jacob</span>
```

<!-- Alternative zur Animation (wie in SWE und MIT):
<iframe data-src="tetromino.html" tabindex="-1"
        style="border:0; width:150px; height:280px; pointer-events:none">
</iframe>
-->

Übersicht
======

## <!-- Kein Titel für Slide mit Video -->

```{=latex}
\begin{figure}
    \centering
    \includegraphics[width=0.25\textwidth]{img/novideo.png}
    \caption*{Video not embedded in PDF. \url{https://videourl}. }
\end{figure}
```
<!-- <video controls width="640" autoplay loop muted> -->
<video controls style="width: 75%; max-width: 700px; height: auto;" autoplay loop muted>
  <source src="img/moorevoronoi_etienne_jacob.mp4" type="video/mp4">
</video>

Referenzen
----------

Siehe @sec:latex für *eine* **Latex**-Formel. UTF-8 wird unterstützt, z.B. "äöüßÄÖÜ".

::: {.box}
Lorem final ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod
:::

::: {.fragment}
 * Eine
 * einfache
 * Liste
:::

::: incremental
 1. Erster Eintrag
 2. Zweiter Eintrag
 3. Dritter Eintrag
:::

Viel Text
---------

Lorem final ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod
tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua. At
vero eos et accusam et justo duo dolores et ea rebum.

Unicode
-------

← → ↑ ↓ ⇐ ⇒ ⇑ ⇓ ⇔ ⟵ ⟶ ⟷ ⟹ ⟺

± × ÷ ≠ ≈ ≤ ≥ ∞ ∑ ∏ ∫ √ ∂ ∇ ∈ ∉ ∪ ∩ ⊂ ⊃ ⊆ ⊇ ∧ ∨ ⊕ ⊗ ⊥

α β γ δ ε ζ η θ ι κ λ μ ν ξ ο π ρ σ τ υ φ χ ψ ω

Α Β Γ Δ Ε Ζ Η Θ Ι Κ Λ Μ Ν Ξ Ο Π Ρ Σ Τ Υ Φ Χ Ψ Ω

Emojis
------

😃 😄 😁 😅 😂 😘 😴 😷

👋 👍 👎 👏 💪 👀

🐶 🐱 🐸 🐢 🐙 🐘

🍏 🍔 🍣 🍕 🍰 ☕ 🍷 🍺

💡 💻 🚀 📱

✅ ❌ ⚠️ 🚫 🔺 🔻

Latex Equation
--------------

Etwas Mathematik:

$$
\begin{aligned}
t'   &= \gamma \left( t - \frac{vx}{c^2} \right) \\
x'   &= \gamma \left( x - vt \right) \\
y'   &= y \\
z'   &= z
\end{aligned}
$$ {#eq:lorentz}

Siehe @eq:lorentz.


Referenzen {#sec:latex}
-------------

Wie in @knuth1984 beschreiben, ist es wichtig, Referenzen korrekt zu setzen.

Tabelle
-------------

| Bereich           | Inhalt                                    | Git-Befehl                         |
|-------------------|-------------------------------------------|-------------------------------------|
| Working Directory | Aktuelle Dateien im Verzeichnis           | —                                   |
| Staging Area      | Änderungen, die für den nächsten Commit bereit sind | `git add <datei>`         |
| Repository        | Dauerhaft gespeicherte Versionen          | `git commit -m "Nachricht"`        |
: Git Bereiche {#tbl:git}

Siehe @tbl:git.

Code
-------------

C Code (max. 80 Spalten und 16 Zeilen):
```C
#include <stdio.h>
int main() {
    printf("Hello, World!\n");
    return 0;
}
```

Bild
==========

![Bild](img/hdalogo.png){#fig:hdalogo width=50%}

Sume figur et justo duo dolores et ea rebum in @fig:hdalogo.

Ein Link
--------

Download Link:
[https://git-scm.com/book/en/v2](https://git-scm.com/book/en/v2)

Latex Math Test
===============

Basis
-----

Inline: $E = mc^2$ und $\alpha, \beta, \gamma, \pi, \infty$

Block:
$$
\frac{d}{dx} \left( \sin x \right) = \cos x
$$ {#eq:basic1}

Brüche, Wurzeln, Matrizen
-------------------------

$$
\sqrt[n]{1+x+x^2+x^3+\dots} = \frac{\pi}{2}
$$ {#eq:basic2}

$$
A = \begin{bmatrix}
a_{11} & a_{12} & a_{13} \\
a_{21} & a_{22} & a_{23} \\
a_{31} & a_{32} & a_{33}
\end{bmatrix}
$$ {#eq:matrix1}

Ausgerichtete Gleichungen (amsmath)
-----------------------------------

$$
\begin{aligned}
a^2 + b^2 &= c^2 \\
e^{i\pi} + 1 &= 0
\end{aligned}
$$

Summen und Integrale
--------------------

$$
\sum_{n=1}^{\infty} \frac{1}{n^2} = \frac{\pi^2}{6}
$$

$$
\int_0^\infty e^{-x^2} \, dx = \frac{\sqrt{\pi}}{2}
$$

Griechisch, Vektoren, Operatoren
--------------------------------

$$
\vec{F} = m \vec{a}, \quad \nabla \cdot \vec{E} = \frac{\rho}{\varepsilon_0}
$$

$$
\hat{H} \Psi = E \Psi
$$

Spezielle Fälle
---------------

$$
\lim_{x \to 0} \frac{\sin x}{x} = 1
$$

$$
\binom{n}{k} = \frac{n!}{k!(n-k)!}
$$

Lange Brüche und Klammern
-------------------------

$$
\left( \frac{ \frac{a}{b} }{ \frac{c}{d} } \right)
$$

Piecewise
---------

$$
f(x) =
\begin{cases}
x^2 & \text{if } x \ge 0, \\
-x & \text{if } x < 0
\end{cases}
$$

Quellen {.allowframebreaks}
=======
<!-- Literaturverzeichnis wird automatisch eingefügt -->

