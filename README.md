# Fundador

Mi stack por defecto para Claude Code. Un solo plugin instala todas las skills que elegí para
construir proyectos serios y seguros, cada una fijada al commit que revisé.

## Instalar

```
/plugin marketplace add lucasmontegu/founder
/plugin install founder@lucasmontegu
```

`founder` declara como dependencias el resto de plugins de este marketplace, así que se instalan con él.

## Usar

```
/founder quiero un sistema para mi empresa de instalación de cámaras
```

Fundador entiende lo que necesitas, propone qué construir con sus costos, y lo arma por partes
pidiendo tu aprobación en cada paso importante. Coordina en Opus y construye con subagentes en Sonnet.

## Qué trae

| Área | Plugins |
|---|---|
| Núcleo | `agent-skills` (lifecycle de Addy Osmani), `better-t-stack`, `engram` |
| Plataforma | `vercel-plugin`, `cloudflare` |
| Auth | `better-auth` |
| Frontend | `shadcn`, `heroui`, `interfaces` (Jakub Krehel), `vercel-web`, `emil-design` |
| Seguridad | `insecure-defaults`, `sharp-edges`, `differential-review`, `supply-chain-risk-auditor` (Trail of Bits) |

Nada de terceros se copia a este repo: `.claude-plugin/marketplace.json` apunta a cada repo original
con un `sha` fijo. Cada skill conserva la licencia de su autor.

## Primera vez

```
/founder:onboarding
```

Revisa la computadora, instala lo que falta pidiendo permiso y guía los inicios de sesión (GitHub,
Vercel, memoria). Usar otros modelos con Claude Code Router es opcional y está explicado en
`plugins/founder/reference/model-routing.md`.

## Diseño propio para cada cliente

El skill `design-direction` muestra dos o tres caminos para elegir y deja la marca en `BRAND.md` y
el diseño en `DESIGN.md`, que todos los agentes leen antes de tocar una pantalla. Base: shadcn/ui con Tailwind, ReUI para piezas complejas, o HeroUI como única
librería del proyecto. El criterio de la casa está en `plugins/founder/reference/taste.md`.

## Requisitos

- `engram` necesita su binario en versión 3 o superior: `brew install gentleman-programming/tap/engram` y luego `engram setup claude-code`. Con una versión anterior los hooks fallan y bloquean el guardado de memoria.
- La conexión de shadcn usa `npx`, así que hace falta Node.
- `vercel-plugin` necesita Bun.

## Actualizar

Si una versión nueva agrega dependencias, Claude Code no las instala al actualizar: instala cada
una con `claude plugin install <nombre>@lucasmontegu`, o desinstala y vuelve a instalar `founder`.

`scripts/bump.sh` sube cada fuente a su último commit e imprime el enlace de comparación. Revisa el
diff, sube `version` en `plugins/founder/.claude-plugin/plugin.json`, haz push. Quien tenga el plugin
recibe el cambio al actualizar el marketplace.

Para agregar o quitar una skill: edita la entrada en `marketplace.json` y la lista `dependencies`
del plugin `founder`.
