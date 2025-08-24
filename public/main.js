// Main JavaScript - Reto Micro Frontend
// Versión: 1.0.0 - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')

(function () {
  const { AUTH_URL, API_URL, CLIENT_ID } = window.APP_CONFIG || {};
  const logEl = document.getElementById('log');
  const respEl = document.getElementById('respuesta');
  const testRespEl = document.getElementById('testRespuesta');
  const tokenStatusEl = document.getElementById('tokenStatus');

  let accessToken = null;

  // Función para verificar que los elementos existen antes de usarlos
  function safeAddEventListener(elementId, event, handler) {
    const element = document.getElementById(elementId);
    if (element) {
      element.addEventListener(event, handler);
    } else {
      console.warn(`Elemento con ID '${elementId}' no encontrado`);
    }
  }

  const log = (msg, obj) => {
    const line = obj ? `${msg} ${JSON.stringify(obj, null, 2)}` : String(msg);
    console.log(line);
    if (logEl) logEl.textContent += line + "\n";
  };

  // Obtener token
  safeAddEventListener('btnToken', 'click', async () => {
    const username = document.getElementById('username')?.value?.trim() || 'admin';
    const password = document.getElementById('password')?.value || 'admin';

    try {
      const body = new URLSearchParams({
        username: username,
        password: password,
        grant_type: 'password',
        client_id: CLIENT_ID
      });

      log('Solicitando token a:', AUTH_URL);
      
      const response = await fetch(AUTH_URL, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: body
      });

      if (!response.ok) {
        const errorText = await response.text();
        throw new Error(`HTTP ${response.status}: ${errorText}`);
      }

      const data = await response.json();
      accessToken = data.access_token;
      
      log('Token recibido (primeros 24 chars):', accessToken.substring(0, 24) + '...');
      
      if (tokenStatusEl) {
        tokenStatusEl.textContent = '✅ Token válido';
        tokenStatusEl.className = 'status valid';
      }

    } catch (error) {
      log('Excepción token:', error.message);
      if (tokenStatusEl) {
        tokenStatusEl.textContent = '❌ Error obteniendo token';
        tokenStatusEl.className = 'status error';
      }
    }
  });

  // Probar autenticación
  safeAddEventListener('btnTest', 'click', async () => {
    if (!accessToken) {
      log('❌ No hay token disponible. Obtén uno primero.');
      return;
    }

    try {
      log('Probando autenticación en:', `${API_URL}/health`);
      
      const response = await fetch(`${API_URL}/health`, {
        headers: {
          'Authorization': `Bearer ${accessToken}`
        }
      });

      if (!response.ok) {
        throw new Error(`HTTP ${response.status}: ${response.statusText}`);
      }

      const data = await response.text();
      log('✅ Autenticación exitosa:', data);
      
      if (testRespEl) {
        testRespEl.textContent = `✅ Autenticación exitosa: ${data}`;
      }

    } catch (error) {
      log('❌ Error en autenticación:', error.message);
      if (testRespEl) {
        testRespEl.textContent = `❌ Error: ${error.message}`;
      }
    }
  });

  // Enviar saludo
  safeAddEventListener('btnSaludo', 'click', async () => {
    if (!accessToken) {
      log('❌ No hay token disponible. Obtén uno primero.');
      return;
    }

    const nombre = document.getElementById('nombre')?.value?.trim() || 'admin';
    
    try {
      log('Enviando Authorization (preview):', `Bearer ${accessToken.substring(0, 24)}...`);
      log('Invocando:', `${API_URL}/saludo?nombre=${nombre}`);
      
      const response = await fetch(`${API_URL}/saludo?nombre=${nombre}`, {
        headers: {
          'Authorization': `Bearer ${accessToken}`
        }
      });

      if (!response.ok) {
        const errorText = await response.text();
        throw new Error(`HTTP ${response.status}: ${errorText}`);
      }

      // Verificar el tipo de contenido de la respuesta
      const contentType = response.headers.get('content-type');
      let data;
      
      if (contentType && contentType.includes('application/json')) {
        // Si es JSON, parsearlo
        data = await response.json();
        log('Respuesta JSON /saludo:', data);
      } else {
        // Si es texto plano, leerlo como texto
        data = await response.text();
        log('Respuesta texto /saludo:', data);
      }
      
      if (respEl) {
        respEl.textContent = `✅ Respuesta: ${typeof data === 'string' ? data : JSON.stringify(data, null, 2)}`;
      }

    } catch (error) {
      log('❌ Error en /saludo:', error.message);
      if (respEl) {
        respEl.textContent = `❌ Error: ${error.message}`;
      }
    }
  });

  // Limpiar log
  safeAddEventListener('btnLimpiar', 'click', () => {
    if (logEl) logEl.textContent = '';
    if (respEl) respEl.textContent = '';
    if (testRespEl) testRespEl.textContent = '';
    if (tokenStatusEl) {
      tokenStatusEl.textContent = '⏳ Sin token';
      tokenStatusEl.className = 'status pending';
    }
    accessToken = null;
  });

  // Inicializar estado
  if (tokenStatusEl) {
    tokenStatusEl.textContent = '⏳ Sin token';
    tokenStatusEl.className = 'status pending';
  }

  // Log de inicialización
  log('Frontend inicializado correctamente');
  log('Configuración cargada:', { AUTH_URL, API_URL, CLIENT_ID });

})();
