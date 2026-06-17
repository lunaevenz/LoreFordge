import React, { useEffect, useState } from 'react';

function App() {
  const [message, setMessage] = useState('Loading...');

  useEffect(() => {
    fetch('/api/hello')
      .then((res) => res.json())
      .then((data) => setMessage(data.message))
      .catch((err) => setMessage('Error connecting to backend'));
  }, []);

  return (
    <div className="min-h-screen bg-gray-900 text-white flex flex-col items-center justify-center p-4">
      <h1 className="text-4xl font-bold mb-4 text-purple-400">LoreForge</h1>
      <p className="text-xl mb-8">Your AI-native worldbuilding platform.</p>
      <div className="bg-gray-800 p-6 rounded-lg shadow-xl border border-gray-700 w-full max-w-md">
        <h2 className="text-lg font-semibold mb-2 border-b border-gray-700 pb-2">Status</h2>
        <p className={message.includes('Error') ? 'text-red-400' : 'text-green-400'}>
          Backend: {message}
        </p>
      </div>
      <footer className="mt-12 text-gray-500 text-sm">
        Built with Vite + React + Express + Tailwind
      </footer>
    </div>
  );
}

export default App;
