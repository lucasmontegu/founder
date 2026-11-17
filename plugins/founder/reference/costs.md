# Costos y límites

Verificado: 2026-11-17, en las páginas oficiales de cada servicio.

Estos números cambian. Antes de mostrárselos a alguien, confírmalos en la fuente enlazada. Si no
puedes confirmarlos, muéstralos diciendo la fecha de arriba.

## Vercel (donde se publica)

Fuentes: https://vercel.com/pricing · https://vercel.com/docs/plans/hobby ·
https://vercel.com/docs/plans/pro-plan · https://vercel.com/docs/spend-management

| Plan | Costo | Para quién | Si se pasa del límite |
|---|---|---|---|
| Hobby | $0 | Uso personal o no comercial. Sus términos no permiten uso comercial. | Se detiene, no cobra |
| Pro | $20 al mes, incluye $20 de uso y una persona que publica | Cualquier negocio | Cobra el exceso, sin tope por defecto |

Reglas:

- Un sistema para un negocio va en **Pro**. Hobby sirve para aprender, probar y proyectos personales.
  Dilo en la propuesta; no dejes que la persona lo descubra después.
- En Pro, cada persona adicional que publica cuesta $20 al mes. Quien solo mira es gratis.
- Proteger un sitio con contraseña desde Vercel cuesta $20 al mes por proyecto. No lo actives sin avisar.
- **Pon un tope de gasto apenas el proyecto esté en Pro**, con permiso de la persona. El presupuesto
  por defecto solo avisa; para que frene hay que pedirlo:
  `vercel billing budgets set --amount <monto> --pause`.
  El tope no cubre personas adicionales, complementos ni servicios contratados desde Vercel (por
  ejemplo una base de datos Neon).

No ofrezcas "Bring Your Own Cloud" ni "Vercel for Platforms" como forma de ahorrar. El primero es
solo para el plan Enterprise y corre en una cuenta de AWS propia; el segundo es para quien revende
hosting a sus propios clientes. Ninguno aplica a un negocio que arma su primer sistema.

### Manejar Vercel desde aquí

- La conexión de Vercel que trae el plugin (MCP, `https://mcp.vercel.com`) lee y también puede
  modificar: documentación, proyectos, publicaciones, registros y cambios de recursos. Actúa con
  los permisos de la cuenta que la autoriza, así que cada cambio hecho por esa vía se pregunta
  antes. La persona la autoriza una vez desde `/mcp`.
- La CLI sigue siendo la vía principal para publicar y configurar: `npm i -g vercel@latest`, y la
  persona inicia sesión con `vercel login` en su navegador.
- Comandos de uso diario: `vercel link`, `vercel deploy`, `vercel deploy --prod`, `vercel env add`,
  `vercel env pull`, `vercel logs`, `vercel billing usage`.

## Turso (datos, opción por defecto)

Fuente: https://turso.tech/pricing

| Plan | Costo | Incluye | Si se pasa del límite |
|---|---|---|---|
| Free | $0, sin tarjeta | 100 bases de datos, 5 GB, 500 millones de lecturas y 10 millones de escrituras al mes | Se bloquea, no cobra |
| Developer | $4.99 al mes | 9 GB, 2.500 millones de lecturas, 25 millones de escrituras | El cobro por exceso viene desactivado |

No tiene un servidor encendido que pagar: una base de datos sin uso solo ocupa espacio.

## Neon (datos, cuando haga falta más)

Fuentes: https://neon.com/pricing · https://neon.com/docs/introduction/scale-to-zero ·
https://neon.com/docs/guides/scale-to-zero-guide

| Plan | Costo | Apagado automático sin uso |
|---|---|---|
| Free | $0. 100 horas de cómputo y 1 GB por proyecto | A los 5 minutos. No se puede desactivar |
| Launch | Por uso: $0.106 por hora de cómputo, $0.35 por GB al mes | A los 5 minutos. **Se puede desactivar** |
| Scale | Por uso: $0.222 por hora de cómputo, $0.35 por GB al mes | Configurable, hasta siempre encendido |

Neon no tiene tope de gasto: en los planes pagos solo manda avisos por correo.

El riesgo es una base de datos en plan pago que nunca se apaga. Con el tamaño más chico encendido
todo el mes son unos $19 en Launch, por cada base de datos, aunque nadie la use.

### Comprobación obligatoria después de crear o tocar una base de datos Neon

1. Lee la configuración del cómputo (herramientas de Neon: `describe_project`,
   `list_branch_computes` o `get_postgres_endpoint`) y mira `suspend_timeout_seconds`:
   - `0` usa el valor del plan (5 minutos). Correcto.
   - Un número positivo son los segundos sin uso antes de apagarse. Correcto si es bajo.
   - `-1` significa que **nunca se apaga**. Corrígelo antes de seguir.
2. Mira el tamaño máximo de autoescalado y déjalo en el mínimo que el proyecto necesite.
3. Si la base se creó desde Vercel (Marketplace), el plan y el apagado automático se cambian en el
   panel de Vercel, y el cobro llega en la factura de Vercel, fuera del tope de gasto. No está
   confirmado cuál es el valor por defecto ahí: compruébalo siempre.
4. Cuenta el resultado a la persona en una línea.

## Lo que más seguido genera cobros sin querer

1. Una base de datos Neon en plan pago que no se apaga sola.
2. Vercel Pro sin tope de gasto que frene (bots, una función en bucle, optimización de imágenes).
3. Personas adicionales o complementos en Vercel Pro.
4. Bases de datos y proyectos de prueba que nadie borró.

## Tabla para la propuesta

Usa esta forma, con los servicios que el proyecto realmente use:

| Pieza | Para qué sirve | Costo hoy | Qué lo haría subir |
|---|---|---|---|
| Vercel Pro | Tener tu sistema en internet | $20 al mes | Más personas publicando, mucho tráfico |
| Turso Free | Guardar tus datos | $0 | Pasar de 5 GB o de los límites de uso |
| Claude | Construir y hacer cambios | Tu plan actual | Sesiones largas de construcción |
