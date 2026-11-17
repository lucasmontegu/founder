# Usar otros modelos

Verificado: 2026-11-17, en https://github.com/musistudio/claude-code-router

## Lo que Founder ya hace sin instalar nada

Coordina con el modelo más capaz y construye con subagentes en Sonnet. Para la mayoría de los
proyectos esto alcanza y no requiere configuración.

## Claude Code Router

Es un programa aparte (no un complemento de Claude Code) que se pone en medio: recibe los pedidos
de Claude Code y de otros agentes, y los envía al proveedor y modelo que se configure. Sirve para
mandar parte del trabajo a modelos más baratos, por ejemplo DeepSeek, y para tener modelos de
respaldo si uno falla. Licencia MIT.

Antes de instalarlo, la persona tiene que saber tres cosas:

- **Sus pedidos y su código pasan por ese programa y llegan a los proveedores que elija.** Cada
  proveedor tiene sus propias condiciones sobre qué hace con esos datos.
- **Cada proveedor se paga aparte**, con una clave propia. El plan de Claude no cubre otros modelos.
- **Es una herramienta avanzada**, con cientos de reportes abiertos en su repositorio. Si algo
  falla ahí, Claude Code deja de responder hasta que se apague o se arregle.

### Instalación (solo con un sí explícito)

- Recomendado: la aplicación de escritorio, que se descarga desde su repositorio.
- Alternativa por terminal, con Node 22 o superior:
  `npm install -g @musistudio/claude-code-router` y luego `ccr ui`, que abre el panel en
  `http://127.0.0.1:3458`.

Dentro del panel, la persona hace estos pasos ella misma:

1. **Providers → Add Provider:** elige el proveedor y pega su clave. La clave la escribe ella.
2. **Server → Start:** deja el programa escuchando en `http://127.0.0.1:3456`.
3. **Agent Config:** elige Claude Code, selecciona el modelo y aplica el perfil.
4. **Logs:** confirma que los pedidos llegan al proveedor y modelo esperados.

### Cómo repartir el trabajo

- Coordinación, propuesta, revisión de seguridad y todo lo que toque dinero o datos de clientes:
  en Claude, con el modelo más capaz.
- Construcción de partes ya definidas y con pruebas: puede ir a un modelo más barato.
- Si la calidad baja o las pruebas empiezan a fallar, vuelve a Sonnet para esa parte y dilo.

No está confirmado cómo se combina el plan de suscripción de Claude con el router para dejar a
Claude como coordinador y otro modelo como constructor. Compruébalo en su documentación
(https://ccrdesk.top) antes de prometerlo.
