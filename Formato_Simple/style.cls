%% =====================================================================
%%  style.cls  -  Clase de documento para informes UCSM / EPIS
%% ---------------------------------------------------------------------
%%  Basada en la plantilla de @diegocostares (open-source-uc), adaptada
%%  y limpiada para los informes de la Escuela Profesional de Ingeniería
%%  de Sistemas (EPIS) de la Universidad Católica de Santa María (UCSM).
%%
%%  COMPILADOR: pdfLaTeX (RECOMENDADO, es el más rápido).
%%    - En Overleaf: Menu -> Settings -> Compiler -> pdfLaTeX
%%      (es el que viene por defecto en un proyecto nuevo).
%%    - También funciona con XeLaTeX o LuaLaTeX, pero compilan más lento.
%%
%%  Este archivo NO se necesita tocar para escribir el informe. Todo lo
%%  que cambia de un informe a otro está en main.tex y en content/.
%%
%%  Índice de secciones de este archivo:
%%    1. Idioma y página
%%    2. Fuentes y texto
%%    3. Matemáticas
%%    4. Imágenes, figuras, tablas y TikZ
%%    5. Colores (títulos, portada, generales, redes y código)
%%    6. Encabezado de página
%%    7. Formato de títulos (section / subsection / subsubsection)
%%    8. Comandos rápidos para imágenes (\fig, \figposition, \tableimage)
%%    9. Estilo de código (listings, Java por defecto)
%%   10. Ajustes finales (nombres en español, bibliografía APA, enlaces, avisos)
%% =====================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{style}[2026/12/06 Informes UCSM-EPIS]
\LoadClass[11pt]{article}

%% ---------------------------------------------------------------------
%% 1. IDIOMA Y PÁGINA
%% ---------------------------------------------------------------------
\RequirePackage[spanish, es-noshorthands]{babel}   % Español (guiones, fechas...)
\RequirePackage{csquotes}                          % Comillas según el idioma
\RequirePackage[letterpaper, margin=2cm]{geometry} % Hoja carta, márgenes de 2 cm

%% ---------------------------------------------------------------------
%% 2. FUENTES Y TEXTO
%% ---------------------------------------------------------------------
% La clase detecta el compilador y carga lo necesario para cada uno.
\RequirePackage{iftex}
\ifPDFTeX
  \RequirePackage[T1]{fontenc} % pdfLaTeX: tildes y ñ correctas (y copiables del PDF)
  \RequirePackage{lmodern}     % Fuente Latin Modern
\else
  \RequirePackage{fontspec}    % XeLaTeX/LuaLaTeX: fuentes OpenType
  % \setmainfont{Montserrat}   % <- (solo XeLaTeX) cambiar la fuente principal
\fi
\RequirePackage{inconsolata}   % Fuente monoespaciada usada en los bloques de código
\RequirePackage{parskip}       % Separa párrafos con espacio en lugar de sangría
\RequirePackage{setspace}      % Interlineado (\setstretch)
\setstretch{1.15}
\RequirePackage[shortlabels]{enumitem} % Personalizar itemize / enumerate
\RequirePackage{multicol}      % Texto en columnas: \begin{multicols}{2} ... \end{multicols}

%% ---------------------------------------------------------------------
%% 3. MATEMÁTICAS
%% ---------------------------------------------------------------------
\RequirePackage{amsmath, amssymb}
\newcommand{\R}{\mathbb{R}}    % Atajos: \R \Z \N \Q
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\N}{\mathbb{N}}
\newcommand{\Q}{\mathbb{Q}}

%% ---------------------------------------------------------------------
%% 4. IMÁGENES, FIGURAS, TABLAS Y TIKZ
%% ---------------------------------------------------------------------
\RequirePackage{graphicx}       % \includegraphics
\graphicspath{{./img/}}         % Las imágenes se buscan en la carpeta img/
\RequirePackage{float}          % Opción [H]: la figura va exactamente "aquí"
\RequirePackage{placeins}       % \FloatBarrier: evita que una figura salte de sección
\RequirePackage{caption}        % Formato de los títulos de figuras y tablas
\RequirePackage{subcaption}     % Subfiguras (a), (b)...
\RequirePackage{threeparttable} % Entorno measuredfigure (usado por \fig)
\RequirePackage{wrapfig}        % Imagen con texto alrededor (usado por \figposition)
\RequirePackage{array}          % Columnas m{}, p{} y >{...} en tablas
\RequirePackage{tabularx}       % Tablas a todo el ancho (columna X)
\RequirePackage{booktabs}       % Líneas bonitas: \toprule \midrule \bottomrule
\RequirePackage{longtable}      % Tablas que continúan en la página siguiente
\RequirePackage{multirow}       % Celdas que ocupan varias filas: \multirow{2}{*}{texto}
% Para insertar un PDF (p. ej. portada hecha en Canva) agregar en main.tex,
% antes de \begin{document}: \usepackage{pdfpages}  (no se carga siempre: es pesado)

% Títulos de figuras y tablas: "Imagen 1" en negrita, salto de línea y texto en cursiva
\captionsetup[figure]{format=plain, textfont=it, font=small, justification=raggedright,
                      labelfont=bf, labelsep=newline, skip=1pt, singlelinecheck=false}
\captionsetup[table]{format=plain, textfont=it, font=small, justification=raggedright,
                     labelfont=bf, labelsep=newline, skip=1pt, singlelinecheck=false}

% Colores y dibujos. xcolor se carga UNA sola vez, antes de TikZ.
% Opción "table": permite colorear filas/celdas con \rowcolor y \cellcolor.
\RequirePackage[dvipsnames, table]{xcolor}
\RequirePackage{tikz}
% Solo las librerías que se usan (cada una suma tiempo de compilación).
% Si un diagrama necesita otra, agregarla aquí, p. ej.: \usetikzlibrary{fit}
\usetikzlibrary{positioning, arrows.meta, shapes.geometric}

%% ---------------------------------------------------------------------
%% 5. COLORES
%% ---------------------------------------------------------------------
% -- Títulos. Para cambiarlos, en main.tex: \colorlet{colorSeccion}{blue}
\colorlet{colorSeccion}{ForestGreen}
\definecolor{colorSubseccion}{RGB}{128,128,128}
\definecolor{colorSubsubseccion}{RGB}{128,128,128}

% -- Portada (content/portada.tex) - verde institucional
\definecolor{bgred}{RGB}{20,68,36}        % Fondo de la portada
\definecolor{patternred}{RGB}{34,88,52}   % Hexágonos decorativos
\definecolor{hexfill}{RGB}{42,95,58}      % Hexágono con el año
\definecolor{labelcol}{RGB}{192,160,78}   % Etiquetas doradas (FECHA, CARRERA...)

% -- Generales de apoyo
\definecolor{azulmedio}{RGB}{2,112,193}
\definecolor{azulclaro}{RGB}{199,234,253}
\definecolor{grisoscuro}{RGB}{118,113,113}
\definecolor{rojoclaro}{RGB}{211,47,47}
\definecolor{verdetabla}{RGB}{20,68,36}     % Encabezado de tablas (verde UCSM)
\definecolor{verdeclaro}{RGB}{232,242,235}  % Filas alternadas de tablas

% -- Diagramas de red en TikZ (cursos de Redes)
\definecolor{lanblue}{RGB}{30,100,200}
\definecolor{devicegray}{RGB}{60,70,90}
\definecolor{linkgreen}{RGB}{34,160,80}
\definecolor{wancolor}{RGB}{200,80,30}
\definecolor{bglan}{RGB}{220,235,255}
\definecolor{bginternet}{RGB}{255,235,215}
\definecolor{switchcolor}{RGB}{0,130,180}
\definecolor{routercolor}{RGB}{180,60,0}

% -- Paleta "One Light" para el código (ver sección 9)
\definecolor{omBackground}{HTML}{F2F2EE}  % Fondo del bloque
\definecolor{omText}      {HTML}{383A42}  % Texto normal
\definecolor{omComment}   {HTML}{A0A1A7}  % Comentarios (gris)
\definecolor{omString}    {HTML}{50A14F}  % Cadenas "texto" (verde)
\definecolor{omKeyword}   {HTML}{A626A4}  % if, for, return, new... (morado)
\definecolor{omBrace}     {HTML}{CA1243}  % Llaves { } (rojo)
\definecolor{omType}      {HTML}{986801}  % int, String, public... (dorado)
\definecolor{omFunction}  {HTML}{4078F2}  % println, main... (azul)
\definecolor{omPunct}     {HTML}{696C77}  % Números de línea
\definecolor{omFrame}     {HTML}{E1E4E8}  % Borde del bloque

%% ---------------------------------------------------------------------
%% 6. ENCABEZADO DE PÁGINA
%% ---------------------------------------------------------------------
% El CONTENIDO del encabezado (logo + nombre de la universidad) se escribe
% en main.tex con \fancyhead. Aquí solo va la configuración general.
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\renewcommand{\headrulewidth}{0pt}  % Sin línea bajo el encabezado
\renewcommand{\footrulewidth}{0pt}  % Sin línea sobre el pie de página
\setlength{\headheight}{61.3pt}     % Alto reservado para el encabezado con logo
\addtolength{\textheight}{-50pt}    % Compensa el espacio que ocupa el encabezado

%% ---------------------------------------------------------------------
%% 7. FORMATO DE TÍTULOS
%% ---------------------------------------------------------------------
\RequirePackage{titlesec}
\titleformat{\section}[hang]{}
  {\color{colorSeccion}\LARGE\bfseries\thesection.\ }{0pt}
  {\color{colorSeccion}\LARGE\bfseries}
\titleformat{\subsection}[hang]{}
  {\color{colorSubseccion}\Large\bfseries\thesubsection.\ }{0pt}
  {\color{colorSubseccion}\Large\bfseries}
\titleformat{\subsubsection}[hang]{}
  {\color{colorSubsubseccion}\large\bfseries\thesubsubsection.\ }{0pt}
  {\color{colorSubsubseccion}\large\bfseries}

%% ---------------------------------------------------------------------
%% 8. COMANDOS RÁPIDOS PARA IMÁGENES
%% ---------------------------------------------------------------------
% \fig[etiqueta]{Título}{opciones}{archivo}
%   Ej.: \fig[topologia]{Topología de la red}{width=0.8\textwidth}{topologia.png}
%   Para citarla en el texto: ver Imagen \ref{img:topologia}
\newcommand{\fig}[4][\relax]{%
  \begin{figure}[H]
    \centering
    \begin{measuredfigure}
      \ifx\relax#1\else\label{img:#1}\fi
      \ifx\relax#2\else\caption{#2}\fi
      \includegraphics[#3]{#4}%
    \end{measuredfigure}
  \end{figure}%
}

% \figposition[etiqueta]{Título}{opciones}{archivo}{r ó l}
%   Imagen a la derecha (r) o a la izquierda (l) con el texto alrededor.
\newcommand{\figposition}[5][\relax]{%
  \begin{wrapfigure}{#5}{0.25\textwidth}
    \centering
    \begin{measuredfigure}
      \ifx\relax#1\else\label{img:#1}\fi
      \ifx\relax#2\else\caption{#2}\fi
      \includegraphics[#3]{#4}%
    \end{measuredfigure}
  \end{wrapfigure}%
}

% \tableimage[etiqueta]{Título}{opciones}{archivo}{nota al pie}
%   Inserta una imagen numerada como TABLA (útil para capturas de tablas).
\newcommand{\tableimage}[5][\relax]{%
  \begin{table}[H]
    \centering
    \begin{measuredfigure}
      \ifx\relax#1\else\label{tab:#1}\fi
      \caption{#2}
      \includegraphics[#3]{#4}%
    \end{measuredfigure}
    \\ \textit{\scriptsize #5}
  \end{table}%
}

%% ---------------------------------------------------------------------
%% 9. ESTILO DE CÓDIGO (listings)
%% ---------------------------------------------------------------------
% Uso en el texto:
%   \begin{lstlisting} ... \end{lstlisting}            -> Java (por defecto)
%   \begin{lstlisting}[language=C++] ... \end{lstlisting}
%   \begin{lstlisting}[language=Python] ... \end{lstlisting}
%   \lstinputlisting{codigo/Main.java}                  -> inserta un archivo
\RequirePackage{listings}
\lstdefinestyle{onelight}{
  backgroundcolor   = \color{omBackground},
  basicstyle        = \ttfamily\fontsize{7.5}{8.5}\selectfont\color{omText},
  keywordstyle      = \bfseries\color{omKeyword},
  keywordstyle      = [2]\color{omType},
  keywordstyle      = [3]\color{omFunction},
  stringstyle       = \color{omString},
  commentstyle      = \itshape\color{omComment},
  numberstyle       = \small\ttfamily\color{omPunct},
  % Tipos y modificadores se pasan del nivel 1 (morado) al nivel 2 (dorado)
  deletekeywords    = [1]{int,void,boolean,char,float,double,long,short,byte,
                          true,false,null,final,static,abstract,
                          synchronized,native,transient,volatile,
                          public,private,protected,class,interface,
                          extends,implements,package,import},
  morekeywords      = [2]{int,void,boolean,char,float,double,long,short,byte,
                          true,false,null,final,static,abstract,
                          synchronized,native,transient,volatile,
                          public,private,protected,class,interface,
                          extends,implements,package,import,
                          String,Object,Integer,Double,Float,Boolean,
                          Character,Long,Short,Byte,
                          ArrayList,LinkedList,HashMap,HashSet,List,Map,Set},
  % Nivel 3 (azul): clases y métodos de uso frecuente
  morekeywords      = [3]{System,out,in,println,print,printf,
                          Scanner,Math,Arrays,Collections,Objects,
                          StringBuilder,main},
  numbers           = left,
  numbersep         = 8pt,
  frame             = lines,
  framesep          = 4pt,
  rulecolor         = \color{omFrame},
  tabsize           = 4,
  showstringspaces  = false,
  breaklines        = true,    % Parte las líneas demasiado largas
  breakatwhitespace = false,
  keepspaces        = true,
  columns           = fullflexible,
  % Colorea operadores y permite tildes y ñ dentro del código
  literate          =
      {==}{{\textcolor{omKeyword}{==}}}2
      {!=}{{\textcolor{omKeyword}{!=}}}2
      {<=}{{\textcolor{omFunction}{<=}}}2
      {>=}{{\textcolor{omFunction}{>=}}}2
      {&&}{{\textcolor{omKeyword}{\&\&}}}2
      {||}{{\textcolor{omKeyword}{||}}}2
      {++}{{\textcolor{omKeyword}{++}}}2
      {--}{{\textcolor{omKeyword}{--}}}2
      {\{}{{\textcolor{omBrace}{\{}}}1
      {\}}{{\textcolor{omBrace}{\}}}}1
      {á}{{\'a}}1 {é}{{\'e}}1 {í}{{\'i}}1 {ó}{{\'o}}1 {ú}{{\'u}}1
      {Á}{{\'A}}1 {É}{{\'E}}1 {Í}{{\'I}}1 {Ó}{{\'O}}1 {Ú}{{\'U}}1
      {ñ}{{\~n}}1 {Ñ}{{\~N}}1 {ü}{{\"u}}1 {Ü}{{\"U}}1
      {°}{{\textdegree}}1 {¿}{{\textquestiondown}}1 {¡}{{\textexclamdown}}1,
}
\lstset{style=onelight, language=Java}

% Estilo para mostrar código LaTeX (usado en la guía de ejemplos):
%   \begin{lstlisting}[style=codigolatex] ... \end{lstlisting}
\lstdefinestyle{codigolatex}{
  style        = onelight,
  language     = {[LaTeX]TeX},
  numbers      = none,
  texcsstyle   = *\color{omFunction},
  commentstyle = \itshape\color{omComment},
}

%% ---------------------------------------------------------------------
%% 10. AJUSTES FINALES
%% ---------------------------------------------------------------------
% Nombres en español de índices y títulos de figuras / tablas / código
\addto\captionsspanish{%
  \renewcommand{\contentsname}{Índice de contenido}%
  \renewcommand{\listfigurename}{Índice de figuras}%
  \renewcommand{\listtablename}{Índice de tablas}%
  \renewcommand{\tablename}{Tabla}%
  \renewcommand{\figurename}{Imagen}%
}
\renewcommand*{\lstlistingname}{Código}
\renewcommand*{\lstlistlistingname}{Índice de código}

% Bibliografía automática con BibTeX + natbib (estilo autor-año "apalike").
%   Se usa en lugar de biblatex + biber porque compila MUCHO más rápido,
%   y así entra en el límite de tiempo de la versión gratis de Overleaf.
%   - Las referencias se escriben en content/bibliografia.bib
%   - En el texto se cita con \parencite{clave} -> (Autor, Año)
%                          o con \textcite{clave}  -> Autor (Año)
%     (también sirven los comandos de natbib: \citep y \citet)
%   - content/bibliografia.tex imprime la lista con \bibliography{...}
%   Si una cita sale como [?] o (?), pulsar Recompile una vez más.
\RequirePackage[round]{natbib}
\bibliographystyle{apalike}
\setlength{\bibsep}{4pt}   % Espacio entre referencias
% Título de la lista: sección numerada "Referencias Bibliográficas"
\renewcommand{\bibsection}{\section{Referencias Bibliográficas}}
\newcommand{\parencite}{\citep}
\newcommand{\textcite}{\citet}

% Enlaces clicables (índice, \url, \ref). Se carga al final a propósito.
\RequirePackage{hyperref}
\hypersetup{colorlinks=true, linkcolor=black, citecolor=blue, urlcolor=blue}
\urlstyle{same}   % Las URL usan la misma fuente que el texto

% Oculta los avisos "Overfull/Underfull \hbox" (no son errores).
% Para verlos al depurar, comentar estas dos líneas.
\hfuzz=\maxdimen
\hbadness=10000

% Compatibilidad con texto convertido desde Markdown con Pandoc
\providecommand{\tightlist}{\setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}

\endinput
