<p align="center">
  <img src="Formato_Simple/img/ucsm.logo.png" height="80" alt="Logo UCSM">
  &nbsp;&nbsp;&nbsp;
  <img src="Formato_Simple/img/ucsm_Logo_epis_sin_fondo.png" height="80" alt="Logo EPIS">
</p>

<h1 align="center">Plantillas LaTeX · UCSM – EPIS</h1>

<p align="center">
  <em>Plantillas para informes de la Escuela Profesional de Ingeniería de Sistemas<br>
  de la Universidad Católica de Santa María, listas para Overleaf.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/compilador-pdfLaTeX-144424?style=flat-square" alt="pdfLaTeX">
  <img src="https://img.shields.io/badge/referencias-BibTeX%20autor--a%C3%B1o-C0A04E?style=flat-square" alt="BibTeX">
  <img src="https://img.shields.io/badge/listo%20para-Overleaf-47A141?style=flat-square&logo=overleaf&logoColor=white" alt="Overleaf">
  <img src="https://img.shields.io/badge/idioma-español-2E7D4F?style=flat-square" alt="Español">
</p>

---

## 📦 Las tres plantillas

<table>
<tr>
<th width="33%">🟩 <a href="Template_Codex/">Template Codex</a></th>
<th width="33%">📄 <a href="Formato_Simple/">Formato Simple</a></th>
<th width="33%">📘 <a href="Plantilla_UCSM_EPIS/">Plantilla UCSM – EPIS (Guía)</a></th>
</tr>
<tr>
<td valign="top">

**Informe completo.** Portada verde, hoja de integrantes, índices y código Java coloreado. Su `texto.tex` es una guía de **tablas comunes**, código y ayuda general.

*Ideal para:* cursos de programación (LP III).<br>
*Ejemplo:* Sesión 10 – Java Swing Avanzado.

</td>
<td valign="top">

**Informe directo.** Sin portada: cabecera con logos UCSM + EPIS, tabla del alumno y contenido en la misma hoja. Su `texto.tex` es una guía de **tablas comunes y de redes** (IP, VLSM, binario) con un diagrama TikZ.

*Ideal para:* laboratorios y entregables cortos (Redes).<br>
*Ejemplo:* Sesión 08 – Subneteo VLSM.

</td>
<td valign="top">

**Manual de uso.** Al compilarla, el PDF enseña **cada comando** con su código y su resultado.

*Ideal para:* aprender la plantilla o empezar un informe desde cero.

</td>
</tr>
</table>

Las tres comparten **el mismo `style.cls`**. Lo que se aprende en una sirve para las otras.

---

## 🚀 Uso rápido en Overleaf

1. Entra a la carpeta de la plantilla que quieras y **comprime su contenido** en un `.zip` (`main.tex` debe quedar en la raíz del zip).
2. En Overleaf: **New Project → Upload Project** y elige el `.zip`.
3. En **Menu → Compiler** elige **pdfLaTeX** (el valor por defecto y el más rápido) y compila. Overleaf ejecuta **BibTeX** solo para las referencias.

> 💡 **XeLaTeX también funciona**, pero compila más lento. Úsalo solo si quieres otra fuente con `\setmainfont`.

---

## 🗂️ Cómo está organizado cada proyecto

| Archivo | Para qué sirve | ¿Se edita? |
|---|---|---|
| `main.tex` | Archivo que se compila: orden de las partes, encabezado, título del PDF, opciones activas | Poco |
| `style.cls` | Todo el estilo: paquetes, colores, títulos, comandos `\fig`, código, APA | No hace falta |
| `content/portada.tex` | Portada; sus **datos** están arriba, en un bloque aparte | ✅ Sí |
| `content/integrantes.tex` | Integrantes o cabecera con los datos del alumno | ✅ Sí |
| `content/texto.tex` | **Cuerpo del informe.** Ahora trae una **guía de uso**: ayuda general y tablas comunes, cada una con su código y su resultado | ✅ Sí: lee la guía y luego reemplázala |
| `content/bibliografia.bib` | Referencias en BibTeX | ✅ Sí |
| `content/bibliografia.tex` | Imprime la lista de referencias (autor-año) | No |
| `content/anexos.tex` | Anexos opcionales | Opcional |
| `img/` | Solo imágenes cuyo nombre empieza con `ucsm` (logos UCSM y `ucsm_Logo_epis_sin_fondo.png`) | Agrega tus imágenes aquí |

Cada archivo empieza con un **bloque de comentarios** que explica qué hace y cómo editarlo. `style.cls` además tiene un índice de sus 10 secciones.

---

## ✍️ Ejemplos rápidos

<details>
<summary><b>🖼️ Imágenes</b></summary>

```latex
% Imagen centrada con título (la etiqueta sirve para \ref)
\fig[topologia]{Topología de la red}{width=0.8\textwidth}{topologia.png}
Como se ve en la Imagen \ref{img:topologia}, ...

% Imagen a la derecha (r) o izquierda (l) del texto
\figposition[logo]{Logo}{width=\linewidth}{ucsm.logo.solo.png}{r}

% Captura de pantalla numerada como TABLA, con nota
\tableimage[ping]{Resultado del ping}{width=0.6\textwidth}{ping.png}{Nota: Elaboración propia.}
```
</details>

<details>
<summary><b>💻 Código</b></summary>

```latex
\begin{lstlisting}[caption={Main.java}]      % Java por defecto
public class Main { ... }
\end{lstlisting}

\begin{lstlisting}[language=Python]          % otro lenguaje
print("Hola")
\end{lstlisting}

\lstinputlisting{codigo/Main.java}           % archivo completo
\lstinline|System.out.println();|            % dentro de una oración
```
</details>

<details>
<summary><b>📊 Tablas</b></summary>

```latex
\begin{table}[H]
  \caption{Subredes asignadas} \label{tab:subredes}
  \begin{tabular}{lll}
    \toprule
    Red & Máscara & Hosts \\
    \midrule
    192.168.1.0 & /26 & 62 \\
    \bottomrule
  \end{tabular}
  \\ \textit{\scriptsize Nota: Elaboración propia.}
\end{table}
```
</details>

<details>
<summary><b>📚 Referencias APA (BibTeX)</b></summary>

En `content/bibliografia.bib`:

```bibtex
@book{deitel2018,
  author    = {Deitel, Paul and Deitel, Harvey},
  title     = {Java: How to program, early objects (11.ª ed.)},
  publisher = {Pearson},
  year      = {2018},
}
```

En el texto:

```latex
Java es orientado a objetos \parencite{deitel2018}.   % (Deitel and Deitel, 2018)
\textcite{deitel2018} explican que ...                 % Deitel and Deitel (2018)
```

La lista se ordena sola y sale en formato autor-año (tipo APA). Una institución como autor se escribe con doble llave: `author = {{Oracle}}`.
</details>

<details>
<summary><b>🎨 Colores de los títulos</b></summary>

```latex
% En main.tex, antes de \begin{document}
\colorlet{colorSeccion}{NavyBlue}
\colorlet{colorSubsubseccion}{black}
```
</details>

La lista completa de comandos, colores y errores comunes está en el README de cada plantilla y, con ejemplos compilados, en **[Plantilla UCSM – EPIS](Plantilla_UCSM_EPIS/)**.

---

## ⏱️ Si compila lento

- La **primera** compilación es la más lenta: LaTeX corre varias veces y ejecuta BibTeX para las referencias. Las siguientes son más rápidas.
- En Overleaf, desactiva **Auto Compile** y compila con **Ctrl/Cmd + S** solo cuando quieras ver el PDF.
- Mientras escribes, usa el modo **Fast [draft]** del menú de compilación. No muestra imágenes y es mucho más rápido.
- Usa `longtable` solo si la tabla de verdad ocupa varias páginas, porque obliga a compilar una vez más.
- Si no usas citas todavía, comenta `\input{content/bibliografia}` en `main.tex`. Así BibTeX no corre.
- Comprime las capturas grandes antes de subirlas a `img/` (un PNG de 2–3 MB tarda en procesarse).

---

## 🧹 Qué se revisó y se cambió

<details open>
<summary><b>Auditoría del código</b></summary>

**Errores corregidos**
- 🔴 *Formato Simple* usaba `img/image-Photoroom-3.png`, que **no existía** (Overleaf daba error). Ahora la cabecera no lleva esa imagen y usa `img/ucsm_Logo_epis_sin_fondo.png`.
- 🔴 En *Template Codex* quedaba un ```` ``` ```` suelto al final de `texto.tex` que salía impreso en el PDF.
- 🔴 `xcolor` se cargaba 3 veces con opciones distintas. Ahora se carga una sola vez.
- 🔴 `\[ \]` y `\( \)` estaban redefinidos y rompían las ecuaciones.
- 🔴 Las URL de la bibliografía con `_` daban error. Ahora van dentro de `\url{}` en el campo `note`.
- 🟠 El código de *AppMusica* estaba fuera del punto de la lista que le corresponde.
- 🟠 Se quitó `minted`, que no se usaba y necesita una configuración especial en Overleaf.
- 🟠 Se quitó el comando `\heading`, que tenía un error y usaba una imagen inexistente.

**Limpieza**
- `style.cls` se reescribió: quedó **igual en todas las plantillas**, ordenado en 10 secciones comentadas. Se quitaron unos 25 paquetes sin uso y todo el código comentado que ya no servía.
- Se borró el código comentado de otros informes: ejercicios de C++/Python, encuestas y referencias IEEE viejas.
- Las **imágenes** se redujeron a los logos que empiezan con `ucsm` (incluido `ucsm_Logo_epis_sin_fondo.png`). Se borraron las capturas, las fotos de WhatsApp, `Portada.pdf` y `logo-uc-*`, que era el logo de la UC de **Chile**, de la plantilla original.
- En `img/` solo quedan archivos cuyo nombre empieza con `ucsm`. El logo de la EPIS se llama `ucsm_Logo_epis_sin_fondo.png`.

**Mejoras**
- La portada tiene sus **datos en un bloque aparte** (`\portadaTitulo`, `\portadaFecha`…), así no hay que tocar el diseño.
- Las **referencias** pasaron de texto escrito a mano a **BibTeX + natbib** (autor-año). Primero se usó biblatex APA 7, pero se cambió porque biblatex + biber hacían la compilación demasiado lenta para la versión gratis de Overleaf.
- `style.cls` ahora funciona con **pdfLaTeX** (más rápido) y también con XeLaTeX. Se quitó `latexmkrc`, porque Overleaf usa el compilador elegido en su menú.
- Se agregó la **plantilla guía** con ejemplos de todos los comandos.
- Para compilar más rápido se quitaron `microtype`, `pdfpages` (se carga solo si hace falta) y 6 librerías de TikZ sin uso, y la guía ya no compila un `longtable`.
- Se agregó el estilo `codigolatex` para mostrar código LaTeX coloreado.
- El `texto.tex` de *Codex* y de *Simple* ahora es una **guía de uso**: ayuda general, 10 tipos de tablas (con bordes, APA, ancho completo, ancho fijo, celdas combinadas, con color, anchas, largas y las propias de cada plantilla) y problemas frecuentes.
- `style.cls` ahora carga `multirow` y `xcolor` con la opción `table` (para `\multirow`, `\rowcolor` y `\rowcolors`), y trae los colores de tabla `verdetabla` y `verdeclaro`.
- Cada archivo tiene **comentarios de ayuda** para la próxima persona que lo use.
</details>

---

## 🙌 Créditos

Basado en la plantilla de informes de [@diegocostares](https://github.com/diegocostares/latex-templates) (open-source-uc), adaptada para la **UCSM – EPIS**.
Los logos pertenecen a la Universidad Católica de Santa María y a su Escuela Profesional de Ingeniería de Sistemas.
