<p align="center">
  <img src="ucsm_logo_verde.png" height="90" alt="Logo UCSM">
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

## Las tres plantillas

<table>
<tr>
<th width="33%"><a href="Template_Codex/">Template Codex</a></th>
<th width="33%"><a href="Formato_Simple/">Formato Simple</a></th>
<th width="33%"><a href="Plantilla_UCSM_EPIS/">Plantilla UCSM – EPIS (Guía)</a></th>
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

## Uso rápido en Overleaf

1. Entra a la carpeta de la plantilla que quieras y **comprime su contenido** en un `.zip` (`main.tex` debe quedar en la raíz del zip).
2. En Overleaf: **New Project → Upload Project** y elige el `.zip`.
3. En **Menu → Compiler** elige **pdfLaTeX** (el valor por defecto y el más rápido) y compila. Overleaf ejecuta **BibTeX** solo para las referencias.

> **XeLaTeX también funciona**, pero compila más lento. Úsalo solo si quieres otra fuente con `\setmainfont` Para el uso del formato simple funciona mejor por la fuente que tiene el XeLaTeX.

---

## Cómo está organizado cada proyecto

| Archivo                    | Para qué sirve                                                                                                                | ¿Se edita?                          |
| -------------------------- | ----------------------------------------------------------------------------------------------------------------------------- | ----------------------------------- |
| `main.tex`                 | Archivo que se compila: orden de las partes, encabezado, título del PDF, opciones activas                                     | Poco                                |
| `style.cls`                | Todo el estilo: paquetes, colores, títulos, comandos `\fig`, código, APA                                                      | No hace falta                       |
| `content/portada.tex`      | Portada; sus **datos** están arriba, en un bloque aparte                                                                      | Sí                                  |
| `content/integrantes.tex`  | Integrantes o cabecera con los datos del alumno                                                                               | Sí                                  |
| `content/texto.tex`        | **Cuerpo del informe.** Ahora trae una **guía de uso**: ayuda general y tablas comunes, cada una con su código y su resultado | Sí: lee la guía y luego reemplázala |
| `content/bibliografia.bib` | Referencias en BibTeX                                                                                                         |  Sí                                 |
| `content/bibliografia.tex` | Imprime la lista de referencias (autor-año)                                                                                   | No                                  |
| `content/anexos.tex`       | Anexos opcionales                                                                                                             | Opcional                            |
| `img/`                     | Solo imágenes cuyo nombre empieza con `ucsm` (logos UCSM y `ucsm_Logo_epis_sin_fondo.png`)                                    | Agrega tus imágenes aquí            |

Cada archivo empieza con un **bloque de comentarios** que explica qué hace y cómo editarlo. `style.cls` además tiene un índice de sus 10 secciones.

## Si compila lento

- La **primera** compilación es la más lenta: LaTeX corre varias veces y ejecuta BibTeX para las referencias. Las siguientes son más rápidas.
- En Overleaf, desactiva **Auto Compile** y compila con **Ctrl/Cmd + S** solo cuando quieras ver el PDF.
- Mientras escribes, usa el modo **Fast [draft]** del menú de compilación. No muestra imágenes y es mucho más rápido.
- Usa `longtable` solo si la tabla de verdad ocupa varias páginas, porque obliga a compilar una vez más.
- Si no usas citas todavía, comenta `\input{content/bibliografia}` en `main.tex`. Así BibTeX no corre.
- Comprime las capturas grandes antes de subirlas a `img/` (un PNG de 2–3 MB tarda en procesarse).

## Objetivos
Se busca mejorar la calidad de los documentos presentados en la Escuela Profesional de Ingeniería de Sistemas, tomando como base las plantillas públicas de la UC.

Asimismo, se busca facilitar a los estudiantes de Ingeniería la elaboración de documentos que incluyan código de programación y, en una etapa posterior, incorporar soporte para documentos que utilicen fórmulas matemáticas.

Se pretende ofrecer distintas opciones de formato para que los estudiantes puedan elegir la que mejor se adapte a sus necesidades. Actualmente, la UCSM no permite el uso de LaTeX para la presentación de tesis; por ello, esta herramienta estará orientada únicamente a laboratorios e informes sencillos y técnicos, cuyos formatos todavía no están contemplados dentro de las plantillas principales.

## Créditos

Basado en la plantilla de informes de diegocostares (open-source-uc), adaptada para la **UCSM – EPIS**.
Los logos pertenecen a la Universidad Católica de Santa María y a su Escuela Profesional de Ingeniería de Sistemas.
