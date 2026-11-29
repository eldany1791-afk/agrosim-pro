# AgroSim Pro

## Configuracion de autenticacion

1. En Supabase, habilita el proveedor de correo y contrasena.
2. En la configuracion de seguridad de contrasenas, fija un minimo de 8 caracteres y exige simbolos.
3. En URL Configuration, agrega la URL local de desarrollo y la URL publica de AgroSim a las URLs permitidas para redireccion.
4. Copia el Project URL y la clave **publishable** (o la antigua clave `anon`) en `src/supabase-config.js`.

No uses la clave `service_role` en el navegador. La clave publishable es publica; la autenticacion y el almacenamiento de contrasenas los gestiona Supabase.

## Persistencia del cultivo

1. En el proyecto de Supabase, ejecuta el SQL de `supabase/migrations/20261128000000_create_cultivation_profiles.sql` desde el SQL Editor.
2. Configura el Project URL y la clave publishable en `src/supabase-config.js`, como se describe arriba.
3. Inicia sesion y modifica el cultivo para comprobar que el perfil se sincroniza. Los cambios se guardan en la nube automaticamente; `localStorage` conserva una copia local y permite migrar el progreso anterior al primer inicio de sesion.

El nombre y la parcela se guardan como metadatos de la cuenta. Los datos del cultivo se guardan en `cultivation_profiles`, con politicas RLS que limitan lectura y escritura a la cuenta autenticada propietaria del registro.

El boton de monitoreo usa videos de YouTube Shorts embebidos con el dominio de privacidad mejorada; se requiere conexion a internet para reproducirlos.

En la simulacion, al superar el maximo optimo del cultivo se abre el domo y los ventiladores reducen la temperatura; al bajar del minimo, el domo se cierra y se encienden las bombillas de calefaccion. La temperatura cambia 1°C cada 2 segundos hasta el valor optimo del cultivo y la alerta de regulacion se mantiene hasta alcanzarlo. Es una representacion de interfaz; no controla hardware real.

Ejecuta la aplicacion desde un servidor local, no abriendo el HTML directamente como `file://`. Por ejemplo:

```powershell
python -m http.server 8000
```

Luego abre `http://localhost:8000`.
