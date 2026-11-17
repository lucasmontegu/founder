# Founder

Cuéntale a Claude qué necesita tu negocio y constrúyelo con él, paso a paso.

Founder es un complemento para [Claude Code](https://claude.com/claude-code). Te hace pocas
preguntas sobre tu negocio, te muestra qué va a construir y cuánto cuesta mantenerlo, y lo arma por
partes que puedes probar. Las decisiones técnicas las toma él y te las explica en una línea; tú
decides qué se construye, cuánto se gasta y cuándo se publica.

> Estado: versión temprana (0.4). Funciona, pero todavía se está probando con casos reales.

- [Si no eres técnico](#si-no-eres-técnico)
- [Si eres técnico](#si-eres-técnico)

---

## Si no eres técnico

### Qué puedes hacer con esto

Decirle algo como:

> Quiero un sistema para mi empresa de instalación de cámaras: llevar clientes, cotizaciones y la
> agenda de mis técnicos.

Y Founder sigue seis momentos contigo:

1. **Prepara** tu computadora, instalando lo que falte con tu permiso.
2. **Entiende** tu negocio con dos o tres preguntas, sin palabras raras.
3. **Propone** qué vas a tener, qué queda fuera por ahora, cómo se va a ver y cuánto cuesta.
4. **Crea** el proyecto sobre una base ya probada.
5. **Construye** por partes. Al terminar cada una te pide que la pruebes: "Entra y crea un cliente".
6. **Publica** en internet, después de revisar la seguridad.

No todo necesita un sistema completo. Si lo que quieres es una página simple o una presentación,
te lo dice y te arma algo más rápido y más barato.

### Qué necesitas

- Una computadora con Mac, Windows o Linux.
- [Claude Code](https://claude.com/claude-code) instalado, con un plan de Claude.
- Ganas de probar. No hace falta saber programar.

### Cómo empezar

Abre Claude Code y escribe estas tres cosas, de a una:

```
/plugin marketplace add lucasmontegu/founder
```

```
/plugin install founder@lucasmontegu
```

```
/founder:onboarding
```

La tercera revisa tu computadora y te guía para dejar todo listo. Te pregunta antes de instalar
cada cosa, y los inicios de sesión los haces tú en tu navegador. Nunca te va a pedir que pegues una
contraseña en el chat.

Cuando termine, escribe:

```
/founder
```

y cuéntale qué quieres construir.

### Lo que Founder siempre te pregunta antes

- Crear cuentas, proyectos o bases de datos.
- Cualquier cosa que cueste dinero o pueda llegar a costarlo.
- Publicar en internet o cambiar lo que ya está publicado.
- Borrar algo.
- Instalar programas en tu computadora.
- Todo lo que toque cobros, contraseñas o datos de tus clientes.

### Cuánto cuesta

Founder es gratis. Lo que puede costar son los servicios donde vive tu sistema, y siempre aparecen
en la propuesta antes de empezar. Como referencia, a noviembre de 2026:

| Para qué | Servicio | Costo |
|---|---|---|
| Construir y hacer cambios | Claude | Tu plan de Claude |
| Tener tu sistema en internet | Vercel | Gratis para uso personal; 20 USD al mes para un negocio |
| Guardar tus datos | Turso | Gratis al empezar |

Los precios cambian. Founder los confirma en la página oficial antes de mostrártelos.

### Se va a ver como tu negocio, no como todos

Antes de construir la primera pantalla, Founder te muestra dos o tres formas distintas de cómo
puede verse, con datos de tu propio negocio, para que elijas la que más te representa. Tus
referencias mandan: si traes tu logo, tus colores o sitios que te gustan, se parte de ahí.

---

## Si eres técnico

### Qué es

Un marketplace de Claude Code con un plugin, `founder`, que declara como dependencias 15 plugins de
terceros. Ninguno se copia a este repo: `marketplace.json` apunta a cada repo original con un `sha`
fijo, así que nada cambia hasta que se revisa y se sube aquí.

```
.claude-plugin/marketplace.json     las fuentes, cada una fijada a un commit
plugins/founder/
  .claude-plugin/plugin.json        versión y dependencias
  .mcp.json                         servidor MCP de shadcn
  skills/founder/                   el flujo de seis momentos
  skills/onboarding/                configuración del equipo, por sistema operativo
  skills/design-direction/          vista previa, BRAND.md y DESIGN.md
  agents/builder.md                 implementa una parte (Sonnet)
  agents/reviewer.md                revisa sin modificar (Sonnet)
  reference/costs.md                precios y límites verificados, con fecha
  reference/taste.md                criterio de diseño de la casa
  reference/model-routing.md        Claude Code Router, opcional
scripts/bump.sh                     sube cada fuente a su último commit
```

### Cómo trabaja

- **Un modelo coordina, otros construyen.** El skill principal pide Opus y delega toda la
  implementación a `builder`, con revisión de `reviewer`; ambos declaran Sonnet. Un plugin no puede
  forzar el modelo de la sesión: el reparto depende de esas declaraciones y de las instrucciones.
- **Proyecto nuevo con better-t-stack.** Se planifica con `bts_plan_project` y, tras un sí, se crea
  con `bts_create_project`. Para landings y presentaciones no se usa.
- **Construcción con el lifecycle de [agent-skills](https://github.com/addyosmani/agent-skills):**
  spec, plan, build, test, review, por dentro y sin nombrarlo a la persona.
- **Marca y diseño escritos.** Todo proyecto con interfaz tiene `BRAND.md` y `DESIGN.md` en la
  raíz. Los subagentes los leen antes de tocar una pantalla y el revisor comprueba que se respeten.
- **Costos a la vista.** Ninguna propuesta sale sin su tabla. Turso por defecto; Neon cuando hace
  falta, comprobando que el cómputo se suspende solo (`suspend_timeout_seconds`).
- **Seguridad antes de publicar,** con los plugins de Trail of Bits.

### Qué instala

| Área | Plugins | Fuente |
|---|---|---|
| Flujo | `agent-skills` | addyosmani/agent-skills |
| Proyecto base | `better-t-stack` | AmanVarshney01/create-better-t-stack |
| Memoria | `engram` | Gentleman-Programming/engram |
| Plataforma | `vercel-plugin`, `cloudflare` | vercel/vercel-plugin, cloudflare/skills |
| Auth | `better-auth` | better-auth/skills |
| Interfaz | `shadcn`, `heroui`, `interfaces`, `vercel-web`, `emil-design` | shadcn/ui, heroui-inc/heroui, jakubkrehel/skills, vercel-labs/agent-skills, emilkowalski/skills |
| Seguridad | `insecure-defaults`, `sharp-edges`, `differential-review`, `supply-chain-risk-auditor` | trailofbits/skills |

Cada skill conserva la licencia de su autor. Donde el repo original no es un plugin, la entrada usa
`strict: false` y lista solo las skills elegidas.

### Requisitos

- Node 22 o superior.
- `engram` 3 o superior. Con una versión anterior, los hooks del plugin fallan y bloquean el
  guardado de memoria.
- Bun, que usa el plugin de Vercel.
- CLI de Vercel. El servidor MCP de Vercel viene con su plugin y se autoriza con OAuth desde `/mcp`.

`/founder:onboarding` comprueba e instala todo esto, y para Vercel sigue la guía oficial en
`https://vercel.com/get-started.md`.

### Probar en local

```bash
claude plugin validate .
```

```bash
claude plugin marketplace add ./
```

```bash
claude plugin install founder@lucasmontegu
```

Para probar sin tocar tu configuración, apunta `CLAUDE_CONFIG_DIR` a una carpeta vacía antes de
esos comandos.

### Actualizar

`scripts/bump.sh` sube cada fuente a su último commit e imprime el enlace de comparación. Revisa el
diff, sube `version` en `plugins/founder/.claude-plugin/plugin.json` y haz push.

Quien ya tiene el plugin lo actualiza así:

```bash
claude plugin marketplace update lucasmontegu
```

```bash
claude plugin update founder@lucasmontegu
```

Si la versión nueva agrega dependencias, Claude Code no las instala al actualizar: hay que instalar
cada una con `claude plugin install <nombre>@lucasmontegu`, o desinstalar y volver a instalar
`founder`.

### Adaptarlo

- **Tu criterio de diseño:** edita `plugins/founder/reference/taste.md`. Es el punto de partida
  cuando la persona no trae referencias; las suyas siempre van primero.
- **Tu stack:** agrega o quita entradas en `marketplace.json` y en `dependencies`.
- **Otros modelos:** `plugins/founder/reference/model-routing.md` explica cómo usar Claude Code
  Router. Es opcional y tiene costos y riesgos propios.

### Limitaciones conocidas

- Las instrucciones de los skills se pueden diluir en sesiones muy largas.
- Los pasos de onboarding para Windows y Linux no están probados en esos sistemas.
- La vista previa de diseño reproduce el aspecto de cada librería; los componentes reales aparecen
  al crear el proyecto.

## Licencia

MIT para el contenido de este repo. Los plugins de terceros mantienen sus propias licencias.
