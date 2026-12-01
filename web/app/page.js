export const dynamic = 'force-dynamic';

export default async function Home() {
  const apiUrl = process.env.API_URL ?? 'http://127.0.0.1:5080';
  let tasks;

  try {
    const response = await fetch(`${apiUrl}/api/tasks`, { cache: 'no-store' });
    if (!response.ok) throw new Error(`API: ${response.status}`);
    tasks = await response.json();
  } catch {
    return <main><h1>Workshop CI/CD</h1><p>No se pudo conectar con la API.</p></main>;
  }

  return (
    <main>
      <h1>Workshop CI/CD</h1>
      <p>Tareas de la API:</p>
      <ul>{tasks.map(task => <li key={task.id}>{task.title}</li>)}</ul>
    </main>
  );
}
