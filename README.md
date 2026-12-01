# Workshop CI/CD con GitHub Actions

App de práctica: Next.js muestra las tareas pendientes de una API ASP.NET Core.
No requiere base de datos, cuentas de nube ni secretos.

## Estación 1: verificar localmente

Requisitos: Node.js 22, npm y SDK de .NET 10. Desde la raíz del repositorio:

```bash
npm --prefix web ci
npm --prefix web run build
dotnet test api/Workshop.Api.Tests -c Release
```

Para ver la app, abre dos terminales desde esa misma carpeta:

```bash
# Terminal 1
dotnet run --project api/Workshop.Api -- --urls http://127.0.0.1:5080
```

```bash
# Terminal 2
npm --prefix web run dev
```

Abre `http://localhost:3000`. Deberías ver dos tareas pendientes. Si necesitas usar otro puerto para la API, ajusta `API_URL` al iniciar Next.js.

Todavía no hay workflow: en la próxima estación moveremos los comandos de verificación a GitHub Actions y observaremos qué ocurre cuando un test falla en una PR.
