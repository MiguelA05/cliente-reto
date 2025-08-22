(function () {
  const { AUTH_URL, API_URL, CLIENT_ID } = window.APP_CONFIG || {};
  const logEl = document.getElementById('log');
  const respEl = document.getElementById('respuesta');
  const tokenStatusEl = document.getElementById('tokenStatus');

  let accessToken = null;
//aa
  const log = (msg, obj) => {
    const line = obj ? `${msg} ${JSON.stringify(obj, null, 2)}` : String(msg);
    console.log(line);
    logEl.textContent += line + "\n";
  };

  document.getElementById('btnToken').addEventListener('click', async () => {
    const username = document.getElementById('username').value.trim();
    const password = document.getElementById('password').value;

    try {
      const body = new URLSearchParams({
        client_id: CLIENT_ID,
        grant_type: 'password', // Demo: Direct Access Grants (habilitar en Keycloak)
        username,
        password
      });

      log('Solicitando token a:', AUTH_URL);
      const r = await fetch(AUTH_URL, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body
      });

      if (!r.ok) {
        const err = await r.text();
        tokenStatusEl.textContent = `Error al obtener token (${r.status})`;
        log('Error token:', err);
        return;
        }

      const data = await r.json();
      accessToken = data.access_token;
      tokenStatusEl.textContent = accessToken ? 'Token listo ✅' : 'Sin token';
      log('Token recibido (primeros 24 chars):', accessToken?.slice(0, 24) + '...');
    } catch (e) {
      tokenStatusEl.textContent = 'Error al obtener token';
      log('Excepción token:', e);
    }
  });

  document.getElementById('btnSaludo').addEventListener('click', async () => {
    const nombre = document.getElementById('nombre').value.trim();
    if (!accessToken) {
      respEl.textContent = 'Primero obtiene un token.';
      return;
    }
    try {
      const url = `${API_URL}/saludo?nombre=${encodeURIComponent(nombre)}`;
      log('Invocando:', url);
      const r = await fetch(url, {
        headers: { 'Authorization': `Bearer ${accessToken}` }
      });
      const text = await r.text();
      respEl.textContent = `Status: ${r.status}\n${text}`;
      log('Respuesta /saludo:', {status: r.status, body: text});
    } catch (e) {
      respEl.textContent = 'Error llamando /saludo';
      log('Excepción saludo:', e);
    }
  });
})();
