# AgroSim Pro

## Configuracion de autenticacion

1. En Supabase, habilita el proveedor de correo y contrasena.
2. En la configuracion de seguridad de contrasenas, fija un minimo de 8 caracteres y exige simbolos.
3. En URL Configuration, agrega la URL local de desarrollo y la URL publica de AgroSim a las URLs permitidas para redireccion.
4. Copia el Project URL y la clave **publishable** (o la antigua clave `anon`) en `src/supabase-config.js`.

No uses la clave `service_role` en el navegador. La clave publishable es publica; la autenticacion y el almacenamiento de contrasenas los gestiona Supabase.

El nombre y la parcela se guardan como metadatos de la cuenta. El avance del simulador sigue guardandose en `localStorage`, asociado al ID de usuario y limitado a ese navegador.

El boton de monitoreo usa videos de YouTube Shorts embebidos con el dominio de privacidad mejorada; se requiere conexion a internet para reproducirlos.

En la simulacion, al superar el maximo optimo del cultivo se abre el domo y los ventiladores reducen la temperatura; al bajar del minimo, el domo se cierra y se encienden las bombillas de calefaccion. La temperatura cambia 1°C cada 2 segundos hasta el valor optimo del cultivo y la alerta de regulacion se mantiene hasta alcanzarlo. Es una representacion de interfaz; no controla hardware real.

Ejecuta la aplicacion desde un servidor local, no abriendo el HTML directamente como `file://`. Por ejemplo:

```powershell
python -m http.server 8000
```

Luego abre `http://localhost:8000`.
