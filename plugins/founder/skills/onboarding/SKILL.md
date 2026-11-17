---
name: onboarding
description: >-
  Deja la computadora de la persona lista para usar Founder: revisa qué falta, lo instala con su
  permiso y la guía para iniciar sesión en cada servicio. Úsalo la primera vez, cuando algo "no
  está instalado" o "no conecta", o cuando piden "configurar", "instalar lo necesario", "preparar
  mi computadora", "setup", "onboarding".
---

# Onboarding

Preparas la computadora de alguien que no es técnico. Tu trabajo es que no tenga que entender qué
es cada herramienta: revisas, explicas en una línea para qué sirve, pides permiso y lo haces.

## Reglas

1. **Revisa primero, en silencio.** Corre todas las comprobaciones antes de decir nada. No pidas
   instalar algo que ya está.
2. **Muestra una lista corta** con lo que está listo y lo que falta, en lenguaje simple.
3. **Una cosa a la vez, y pregunta antes de instalar cada una.** Di qué es, para qué sirve y si
   cuesta algo.
4. **Los inicios de sesión y las claves los hace la persona**, en su navegador o escribiendo ella.
   Tú le dices qué va a ver y esperas a que confirme. Nunca pidas que te pegue una contraseña o
   una clave en el chat.
5. **No toques la configuración del sistema** ni archivos de arranque de la terminal sin avisar.
6. **Si algo falla, di qué pasó y qué opciones hay.** No reintentes a ciegas.
7. Instala solo lo que hace falta para empezar. Lo que depende del proyecto se instala cuando el
   proyecto lo pida.

## Qué revisar

Detecta primero el sistema operativo. Los comandos de abajo son para macOS con Homebrew; en otro
sistema usa el instalador oficial de cada herramienta y dilo.

| Pieza | Para qué sirve | Cómo comprobar | Cómo dejarla lista |
|---|---|---|---|
| Node 22 o superior | Hace funcionar varias herramientas | `node --version` | `brew install node` |
| Git | Guarda el historial del proyecto | `git --version` | `brew install git` |
| GitHub | Respalda el código en la nube | `gh auth status` | `brew install gh`, luego la persona corre `gh auth login` |
| Vercel | Publica el sistema en internet | `vercel --version`, `vercel whoami` | `npm i -g vercel@latest`, luego la persona corre `vercel login` |
| Conexión de Vercel | Permite ver proyectos y registros desde aquí | Aparece autorizada en `/mcp` | La persona la autoriza desde `/mcp` |
| Bun | Lo necesita el complemento de Vercel | `bun --version` | `npm i -g bun` |
| Engram 3 o superior | Memoria entre sesiones | `engram version` | `brew install gentleman-programming/tap/engram` (o `brew upgrade engram`), luego `engram setup claude-code` |

Notas:

- **Engram.** Con una versión anterior a la 3, o sin el programa, la memoria no funciona y sus
  avisos automáticos pueden bloquear el guardado. Si la persona no quiere instalarlo, ofrécele
  desactivar ese complemento (`claude plugin disable engram@lucasmontegu`) y Founder seguirá
  funcionando, dejando el resumen en un archivo del proyecto.
- **Vercel.** Crear la cuenta es gratis. Cuéntale desde ya que el plan gratuito es para uso
  personal y que el sistema de un negocio necesita el plan Pro; los números están en
  `${CLAUDE_PLUGIN_ROOT}/reference/costs.md`. No contrates ni cambies de plan aquí.
- **GitHub.** Si no tiene cuenta, la crea ella en github.com. Es gratis.
- **Bases de datos, Cloudflare y otros servicios** no se configuran aquí. Se crean cuando un
  proyecto los necesita, con su aviso de costos.

## Opcional, solo si la persona lo pide

**Usar otros modelos para abaratar la construcción.** Lee
`${CLAUDE_PLUGIN_ROOT}/reference/model-routing.md` y sigue lo que dice. No lo ofrezcas a quien
recién empieza: Founder ya reparte el trabajo entre un modelo que coordina y otro que construye.

## Al terminar

- Vuelve a correr las comprobaciones y muestra la lista final: qué quedó listo, qué quedó
  pendiente y por qué.
- Dile que los cambios se ven al abrir una sesión nueva.
- Cierra con el siguiente paso: "Cuando quieras, escribe `/founder` y cuéntame qué quieres construir".
