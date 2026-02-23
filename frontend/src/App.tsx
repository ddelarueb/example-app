import { useEffect, useState } from "react";

interface HelloResponse {
  message: string;
}

/**
 * Root application component.
 *
 * Fetches a greeting message from the backend API on mount and displays it.
 * Shows a loading indicator while the request is in flight and a fallback
 * message if the request fails.
 */
function App() {
  const [greeting, setGreeting] = useState<string | null>(null);

  useEffect(() => {
    fetch("/api/hello")
      .then((res) => res.json())
      .then((data: HelloResponse) => setGreeting(data.message))
      .catch(() => setGreeting("Could not connect to the backend."));
  }, []);

  if (greeting === null) {
    return <p>Loading...</p>;
  }

  return (
    <main>
      <h1>{greeting}</h1>
    </main>
  );
}

export default App;
