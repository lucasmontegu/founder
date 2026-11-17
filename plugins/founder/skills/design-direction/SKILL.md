---
name: design-direction
description: >-
  Define la marca y el diseño propios de cada cliente antes de construir cualquier pantalla, los
  deja escritos en BRAND.md y DESIGN.md, y los aplica a través del sistema de componentes. Úsalo al empezar la interfaz de un proyecto, al elegir
  tipografías, colores o librería de componentes, y cuando algo "se ve genérico" o "parece hecho
  por IA". Se activa con "diseño", "cómo se va a ver", "colores", "tipografía", "landing", "look
  and feel", "se ve genérico".
---

# Dirección de diseño

Dos negocios distintos no deben recibir la misma interfaz. Si no decides el diseño antes de
escribir componentes, sale el promedio: la misma tipografía, el mismo degradado, las mismas
tarjetas. Este skill obliga a decidir primero y a dejarlo escrito.

**Las referencias de la persona mandan.** Si trae marca, sitios que le gustan o una idea clara de
cómo quiere verse, eso define la dirección, aunque sea muy distinto del criterio de la casa.

`${CLAUDE_PLUGIN_ROOT}/reference/taste.md` es el criterio de la casa. Léelo antes de proponer. Sirve
para dos cosas: como nivel de calidad que toda dirección debe alcanzar, y como punto de partida
cuando la persona no trae referencias. No es una plantilla: dos proyectos no tienen por qué
parecerse entre sí ni parecerse a él.

## 1. Pregunta lo mínimo (una sola ronda)

- ¿Tienes logo, colores o alguna pieza de marca? Pide el archivo o el enlace.
- Dos o tres sitios o apps que te gusten, y uno que no. Importa más el porqué que el sitio.
- Tres palabras para cómo debe sentirse (por ejemplo: serio, cercano, técnico).

Si no tiene nada, deriva la dirección del rubro y de sus clientes, y dilo.

Abre los sitios que mencione y mira qué tienen en común (tipografía, color, forma, densidad) antes
de proponer. No trabajes de memoria sobre cómo crees que se ven.

## 2. Muestra dos o tres caminos y deja que elija

Las personas eligen mejor viendo que leyendo. Antes de decidir nada, arma una vista previa con dos
o tres direcciones realmente distintas, lado a lado.

- **Mismo contenido en todas, y que sea suyo.** Una pieza real de su negocio: la tarjeta de un
  pedido, de un cliente, de una cita, con datos creíbles. Nunca texto de relleno.
- **Que se note la diferencia.** Cada camino cambia tipografía, color, radio y densidad, no solo
  un tono. Si dudas entre librerías, que un camino use shadcn y otro HeroUI para que vea cómo se
  siente cada una.
- **Un camino sale de sus referencias, otro del criterio de la casa aplicado a su rubro**, y un
  tercero más atrevido si aporta. Ponle a cada uno un nombre corto y una línea que explique la idea.
- **Claro y oscuro** en cada camino si el proyecto va a tener los dos.

Formato de la página:

- Arriba, el nombre del negocio y una frase: es lo mismo visto de varias formas, y se puede mezclar.
- Los caminos en columnas iguales (una debajo de otra en el celular), cada uno sobre su propio fondo.
- Encima de cada tarjeta, el nombre del camino y una línea que diga a qué se parece y para quién es.
- Debajo, cuatro líneas en lenguaje simple: letra, color, forma y librería. Sin vocabulario de diseño.
- Un control para ver todos los caminos en claro o en oscuro.
- Al pie, una nota: es una vista previa, los botones no hacen nada y los datos son de ejemplo.

Cómo mostrarla:

- Si tienes una herramienta para publicar páginas (Artifact), publica la vista previa ahí.
- Si no, escribe `design-preview.html` en la carpeta del proyecto y ábrelo en el navegador.
- Es una sola página con Tailwind, que reproduce el aspecto de cada librería con sus valores
  reales. Dile a la persona que es una vista previa y que los componentes finales serán los de la
  librería elegida.
- Si el proyecto ya existe y corre, usa `variant` para mostrar los caminos con componentes reales
  dentro de la página.

Pregunta cuál le resuena más y qué cambiaría. Puede mezclar: "la tipografía del primero con el
color del segundo" es una respuesta válida. Con eso escribes la dirección final.

## 3. Escribe `BRAND.md` y `DESIGN.md` en la raíz del proyecto

Siempre los dos, en todo proyecto con interfaz, por pequeño que sea. Son lo que mantiene el
resultado consistente entre sesiones y entre agentes: quien construya o revise una pantalla los lee
antes de empezar. Si ya existen, actualízalos en vez de reescribirlos.

### `BRAND.md` — quién es el negocio y cómo habla

- **Qué es y para quién:** el negocio en dos frases y quién lo usa.
- **Personalidad:** las tres palabras que dio la persona, cada una con lo que significa en la práctica.
- **Voz:** cómo trata a la gente (tú o usted), nivel de formalidad, y tres ejemplos de frases bien
  escritas junto a su versión mal escrita.
- **Palabras propias:** cómo llama el negocio a sus cosas (orden, visita, cliente, presupuesto).
  Esos términos se usan igual en toda la interfaz.
- **Marca:** nombre, logo y sus usos, colores de marca si existen, y qué no hacer con ellos.
- **Referencias:** los sitios que le gustan y el que no, con el porqué.

### `DESIGN.md` — cómo se ve

Corto, concreto, con valores reales. Nada de adjetivos sin número.

- **Carácter:** una frase que lo distinga de otro negocio del mismo rubro.
- **Tipografía:** una familia para títulos y una para texto, con el motivo. Escala y pesos.
  Apóyate en `better-typography`.
- **Color:** un color de marca derivado de su identidad, una escala de neutros con temperatura
  elegida a propósito, y colores de estado. En OKLCH, con contraste comprobado, claro y oscuro.
  Apóyate en `better-colors`.
- **Forma:** radios, bordes o sombras (elige uno como recurso principal), densidad y espaciado.
- **Un detalle propio:** un solo recurso reconocible y repetido con disciplina (un tratamiento de
  números, una forma de ilustrar estados vacíos, un patrón de marca). Uno, no cinco.
- **Lo que no va:** qué recursos quedan prohibidos en este proyecto.

Registra también qué camino eligió. Confirma los dos archivos en lenguaje simple y espera su sí.

## 4. Elige una sola librería de componentes

| Situación | Librería |
|---|---|
| Por defecto | shadcn/ui |
| Piezas complejas: tablas de datos, kanban, filtros, calendarios | shadcn/ui + ReUI (se instala con la misma herramienta: registro `@reui`) |
| Se necesita un resultado pulido rápido, o una app móvil que combine con la web | HeroUI, como única librería del proyecto |

**shadcn y HeroUI no se mezclan en el mismo proyecto.** Usan los mismos nombres de variables con
significados distintos y dos bases de componentes diferentes; el resultado es frágil. ReUI sí está
pensado para convivir con shadcn. Todo con Tailwind.

Para buscar e instalar componentes usa la conexión de shadcn que trae este plugin, que también lee
el registro de ReUI cuando está configurado. Si un componente de ReUI es de pago, avísalo antes.

## 5. Aplica el diseño en el sistema, no pantalla por pantalla

- Los textos de la interfaz siguen la voz y las palabras de `BRAND.md`.
- Los valores de `DESIGN.md` van a las variables del tema (colores, radios, tipografías). Los
  componentes los heredan; ninguno lleva colores o tamaños escritos a mano.
- Carga las tipografías elegidas de verdad. Si el proyecto sigue con la tipografía que venía por
  defecto, la dirección no se aplicó.
- Usa los componentes de la librería como base y ajústalos al carácter definido; no los dejes como
  vienen de fábrica.

## 6. Revisa antes de mostrar

Pasa `interface-review` sobre cada pantalla nueva y corrige lo que encuentre. Comprueba contra
`BRAND.md`, contra "Lo que no va" de `DESIGN.md`, y contra el nivel de calidad de `reference/taste.md`. Si la pantalla podría ser de cualquier
otro negocio cambiándole el logo, no está terminada.
