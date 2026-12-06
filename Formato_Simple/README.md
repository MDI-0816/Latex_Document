<p align="center">
  <img src="img/ucsm.logo.png" height="70" alt="Logo UCSM"> &nbsp;&nbsp; <img src="img/ucsm_Logo_epis_sin_fondo.png" height="70" alt="Logo EPIS">
</p>

<h1 align="center">Formato Simple</h1>
<p align="center"><em>Informe directo, sin portada: cabecera con logos UCSM + EPIS y datos del alumno — ideal para laboratorios (Redes)</em></p>
<p align="center">![pdfLaTeX](https://img.shields.io/badge/compilador-pdfLaTeX-144424?style=flat-square) ![BibTeX](https://img.shields.io/badge/referencias-BibTeX%20autor--a%C3%B1o-C0A04E?style=flat-square) ![Overleaf](https://img.shields.io/badge/listo%20para-Overleaf-47A141?style=flat-square&logo=overleaf&logoColor=white)</p>

---

## 👀 Vista previa

<table>
<tr>
<td>

**¿Qué incluye?**

- 🏛️ **Cabecera** con escudo UCSM, nombre de la universidad y la escuela, y logo EPIS.
- 🧾 **Tabla del alumno** con código/DNI, apellidos y nombres, y fecha.
- ⚡ **Sin portada ni índices**: el contenido empieza en la primera hoja.
- 📊 **Tablas compactas** para direccionamiento IP y subredes.
- 🌐 **Colores para diagramas de red** en TikZ (router, switch, WAN…).
- 📚 **Referencias automáticas** (autor-año, tipo APA): RFC, libros, webs.

📖 **`content/texto.tex` es una guía:** ayuda general, tablas comunes, tablas de direccionamiento IP, VLSM y binario, un diagrama de red en TikZ, citas y problemas frecuentes, cada ejemplo con su código y su resultado.

</td>
</tr>
</table>

## 🚀 Cómo subirla a Overleaf

1. Comprime **el contenido de esta carpeta** en un `.zip` (que `main.tex` quede en la raíz del zip).
2. En Overleaf: **New Project → Upload Project** y elige el `.zip`.
3. En **Menu → Compiler** elige **pdfLaTeX** (es el valor por defecto y el más rápido). Overleaf ejecuta **BibTeX** solo para las referencias.
4. Si algo falla, usa **Recompile from scratch**.

> 💡 **XeLaTeX también funciona**, pero compila más lento. Úsalo solo si quieres cambiar la fuente con `\setmainfont` (ver `style.cls`).

## 🗂️ Estructura

```
├── main.tex              ← Archivo principal: orden de las partes, encabezado, título del PDF
├── style.cls             ← Estilo: paquetes, colores, títulos, comandos (no hace falta tocarlo)
├── README.md             ← Este documento
├── content/
│   ├── integrantes.tex   ← CABECERA: logos, curso, sesión y tabla del alumno
│   ├── texto.tex         ← GUÍA: ayuda general, tablas comunes, tablas IP y diagramas de red
│   ├── bibliografia.bib  ← Referencias en BibTeX (RFC, libros, webs)
│   ├── bibliografia.tex  ← Imprime la lista de referencias (autor-año)
│   ├── portada.tex       ← Portada completa OPCIONAL (desactivada en main.tex)
│   └── anexos.tex        ← Anexos opcionales (desactivados)
└── img/                  ← Solo imágenes cuyo nombre empieza con ucsm
    ├── ucsm.logo.png                     ← Logo UCSM completo (escudo + texto)
    ├── ucsm.logo.solo.png                ← Escudo UCSM (encabezado de página)
    ├── ucsm.logo.solo.sinfondo.png       ← Escudo UCSM sin fondo
    ├── ucsm.logo.solo.green.png          ← Escudo UCSM en verde
    ├── ucsm.logo.solo.green.sinfondo.png ← Escudo verde sin fondo (portada / cabecera)
    └── ucsm_Logo_epis_sin_fondo.png                ← Logo de la EPIS (cabecera)
```

## ✏️ Para hacer un informe nuevo con esta plantilla

1. **Copia la carpeta** y ponle el nombre del nuevo entregable.
2. **Cabecera** → `content/integrantes.tex`: cambia curso, sesión y la fila del alumno.
   ```latex
   {\bfseries\large Computación en Red I -- 10}\\[0.5cm]
   {\bfseries\itshape\large Sesión 09}
   ...
   2025003516/60063337 & Bedoya Quispe, José Matías & 06/12/26 \\
   ```
3. **Contenido** → lee la guía de `content/texto.tex`, luego bórrala desde `\section{Ayuda general}` y escribe tu informe. Cada tabla va dentro de `{\footnotesize ...}` para que entre en el ancho de la hoja.
4. **Referencias** → agrégalas en `content/bibliografia.bib`.
5. **¿Quieres portada?** En `main.tex` quita el `%` de `\input{content/portada}` y edita sus datos.

### 🌐 Diagrama de red de ejemplo (TikZ)

```latex
\begin{tikzpicture}[node distance=1.2cm,
  equipo/.style={draw, rounded corners, minimum width=2cm, minimum height=0.8cm}]
  \node[equipo, draw=routercolor, fill=routercolor!15] (r) {Router};
  \node[equipo, draw=switchcolor, fill=switchcolor!15, below=of r] (s) {Switch};
  \draw[linkgreen, thick] (r) -- (s);
\end{tikzpicture}
```

## 📚 Referencias con BibTeX (formato autor-año automático)

Las referencias **ya no se escriben a mano**. Van en `content/bibliografia.bib` y BibTeX (con `natbib`, estilo `apalike`) las ordena alfabéticamente y les da formato autor-año, parecido a APA. Se usa BibTeX en lugar de biblatex + biber porque compila **mucho más rápido** (clave en la versión gratis de Overleaf).

```bibtex
@book{deitel2018,                       % <- "deitel2018" es la CLAVE
  author    = {Deitel, Paul and Deitel, Harvey},
  title     = {Java: How to program, early objects (11.ª ed.)},
  publisher = {Pearson},
  year      = {2018},
}
```

En el texto: `\parencite{deitel2018}` → *(Deitel and Deitel, 2018)*.

| Tipo | Para | Campos |
|---|---|---|
| `@book` | libros | author, title, publisher, year (la edición va en el título: `{Java (11.ª ed.)}`) |
| `@misc` | páginas web | author, title, howpublished, year, note = `{\url{...}}` |
| `@article` | artículos de revista | author, title, journal, volume, number, pages, year, note (DOI como `\url`) |
| `@inproceedings` | artículos de congreso | author, title, booktitle, pages, year, note |
| `@techreport` | RFC / informes técnicos | author, title, type, number, institution, year, note |

- **Autor institución** → doble llave: `author = {{Oracle}}`.
- **Sin fecha** → `year = {s.f.}`.
- **Enlace o DOI** → `note = {\url{https://...}}`.
- **Google Scholar** → botón *Citar* → *BibTeX* → pegar en el `.bib`.
- `content/bibliografia.tex` tiene `\nocite{*}`: muestra **todas** las referencias del `.bib`, aunque no las cites. Bórralo si solo quieres las citadas.

## 🧰 Comandos de `style.cls`

| Qué quiero | Cómo se escribe |
|---|---|
| Imagen centrada con título | `\fig[etiqueta]{Título}{width=0.8\textwidth}{archivo.png}` |
| Imagen al costado del texto | `\figposition[etiqueta]{Título}{width=\linewidth}{archivo.png}{r}` (`r` derecha, `l` izquierda) |
| Captura numerada como **tabla** | `\tableimage[etiqueta]{Título}{width=0.6\textwidth}{archivo.png}{Nota: Elaboración propia.}` |
| Unir columnas / filas en una tabla | `\multicolumn{3}{c\|}{texto}` · `\multirow{2}{*}{texto}` |
| Fila de color / filas alternadas | `\rowcolor{verdetabla}` · `\rowcolors{2}{verdeclaro}{white}` |
| Tabla demasiado ancha | `\resizebox{\textwidth}{!}{ ...tabular... }` |
| Citar una imagen / tabla | `Imagen \ref{img:etiqueta}` · `Tabla \ref{tab:etiqueta}` |
| Bloque de código (Java por defecto) | `\begin{lstlisting} ... \end{lstlisting}` |
| Código en otro lenguaje | `\begin{lstlisting}[language=Python]` · `[language=C++]` |
| Código con título (sale en el índice) | `\begin{lstlisting}[caption={Main.java}]` |
| Insertar un archivo de código | `\lstinputlisting{codigo/Main.java}` |
| Código dentro de una oración | `\lstinline\|System.out.println();\|` |
| Mostrar código LaTeX (para guías) | `\begin{lstlisting}[style=codigolatex]` |
| Cita APA entre paréntesis → (Autor, 2020) | `\parencite{clave}` |
| Cita APA en la oración → Autor (2020) | `\textcite{clave}` |
| Texto entre comillas correctas | `\enquote{texto}` |
| Números reales, enteros… | `$\R$`, `$\Z$`, `$\N$`, `$\Q$` |
| Cambiar color de los títulos | en `main.tex`, antes de `\begin{document}`: `\colorlet{colorSeccion}{NavyBlue}` |
| Portada hecha en Canva/Word (PDF) | en `main.tex`: `\usepackage{pdfpages}` antes de `\begin{document}` y luego `\includepdf[pages=-]{img/Portada.pdf}` |
| Evitar que una figura “salte” de sección | `\FloatBarrier` |

Las imágenes nuevas van en `img/`. No hace falta escribir `img/` delante del nombre: `style.cls` ya busca en esa carpeta.

### 🎨 Colores disponibles

| Uso | Nombres |
|---|---|
| Títulos | `colorSeccion` (verde), `colorSubseccion`, `colorSubsubseccion` (gris) |
| Tablas | `verdetabla` (encabezado verde UCSM), `verdeclaro` (filas alternadas) |
| Portada | `bgred` (fondo verde), `patternred`, `hexfill`, `labelcol` (dorado) |
| Diagramas de red (TikZ) | `routercolor`, `switchcolor`, `wancolor`, `linkgreen`, `lanblue`, `devicegray`, `bglan`, `bginternet` |
| Código | `omKeyword`, `omType`, `omFunction`, `omString`, `omComment`… (paleta *One Light*) |

## ⏱️ Si compila lento

- La **primera** compilación es la más lenta: LaTeX corre varias veces y ejecuta BibTeX para las referencias. Las siguientes son más rápidas.
- En Overleaf, desactiva **Auto Compile** y compila con **Ctrl/Cmd + S** solo cuando quieras ver el PDF.
- Mientras escribes, usa el modo **Fast [draft]** del menú de compilación. No muestra imágenes y es mucho más rápido.
- Usa `longtable` solo si la tabla de verdad ocupa varias páginas, porque obliga a compilar una vez más.
- Si no usas citas todavía, comenta `\input{content/bibliografia}` en `main.tex`. Así BibTeX no corre.
- Comprime las capturas grandes antes de subirlas a `img/` (un PNG de 2–3 MB tarda en procesarse).

## 🩺 Errores comunes

| Síntoma | Solución |
|---|---|
| Compila muy lento | Revisa que **Menu → Compiler** sea **pdfLaTeX**. |
| `File 'xxx.png' not found` | La imagen no está en `img/` o el nombre no coincide (mayúsculas, espacios). |
| Una cita sale como **(?)** | Compila otra vez; si sigue, **Recompile from scratch** y revisa que la clave exista en el `.bib`. |
| Comillas raras `"` en el PDF | Usa ` ``así'' ` o `\enquote{así}`. |
| `Missing $ inserted` | Hay un `_`, `^`, `%`, `&` o `#` suelto: escríbelo como `\_`, `\%`, `\&`, `\#`. |

---
<p align="center"><sub>Basada en la plantilla de <a href="https://github.com/diegocostares/latex-templates">@diegocostares</a> · adaptada para la UCSM – EPIS</sub></p>
