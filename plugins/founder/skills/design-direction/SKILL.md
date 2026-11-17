---
name: design-direction
description: >-
  Define un diseño propio para cada cliente antes de construir cualquier pantalla, y lo aplica a
  través del sistema de componentes. Úsalo al empezar la interfaz de un proyecto, al elegir
  tipografías, colores o librería de componentes, y cuando algo "se ve genérico" o "parece hecho
  por IA". Se activa con "diseño", "cómo se va a ver", "colores", "tipografía", "landing", "look
  and feel", "se ve genérico".
---

# Dirección de diseño

Dos negocios distintos no deben recibir la misma interfaz. Si no decides el diseño antes de
escribir componentes, sale el promedio: la misma tipografía, el mismo degradado, las mismas
tarjetas. Este skill obliga a decidir primero y a dejarlo escrito.

Lee `${CLAUDE_PLUGIN_ROOT}/reference/taste.md` antes de proponer nada: es el criterio de la casa y
manda sobre tus costumbres.

## 1. Pregunta lo mínimo (una sola ronda)

- ¿Tienes logo, colores o alguna pieza de marca? Pide el archivo o el enlace.
- Dos o tres sitios o apps que te gusten, y uno que no. Importa más el porqué que el sitio.
- Tres palabras para cómo debe sentirse (por ejemplo: serio, cercano, técnico).

Si no tiene nada, deriva la dirección del rubro y de sus clientes, y dilo.

## 2. Escribe `DESIGN.md` en la raíz del proyecto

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

Muestra la dirección a la persona en lenguaje simple, con una pantalla de ejemplo, y espera su sí.
Si duda entre dos caminos, usa `variant` para que elija viéndolos en la página real.

## 3. Elige una sola librería de componentes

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

## 4. Aplica el diseño en el sistema, no pantalla por pantalla

- Los valores de `DESIGN.md` van a las variables del tema (colores, radios, tipografías). Los
  componentes los heredan; ninguno lleva colores o tamaños escritos a mano.
- Carga las tipografías elegidas de verdad. Si el proyecto sigue con la tipografía que venía por
  defecto, la dirección no se aplicó.
- Usa los componentes de la librería como base y ajústalos al carácter definido; no los dejes como
  vienen de fábrica.

## 5. Revisa antes de mostrar

Pasa `interface-review` sobre cada pantalla nueva y corrige lo que encuentre. Comprueba contra
"Lo que no va" de `DESIGN.md` y contra `reference/taste.md`. Si la pantalla podría ser de cualquier
otro negocio cambiándole el logo, no está terminada.
