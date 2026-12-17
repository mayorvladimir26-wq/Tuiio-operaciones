# Tuiio Control — instalación privada

## Qué incluye
- PWA instalable en celular, tablet y computadora.
- Login por correo y contraseña con Supabase Auth.
- Prospectos, clientes, agenda, notas y edición/eliminación.
- Dashboard, simulador configurable, porcentaje, descuento, comisión y meta.
- Exportación de respaldo JSON y agendas CSV.
- Sincronización en nube al guardar y al iniciar sesión.

## Antes de usar con datos reales
Esta entrega es el proyecto listo para configurar, no una cuenta de nube ya creada. Para que el acceso sea privado y los datos se sincronicen en varios dispositivos debes conectar TU proyecto de Supabase. No uses datos reales hasta completar estos pasos.

1. Crea un proyecto en https://supabase.com/ y guarda sus credenciales.
2. En Supabase > SQL Editor, ejecuta todo el archivo `supabase.sql`.
3. En Authentication > Settings, desactiva los registros públicos.
4. En Authentication > Users, crea manualmente dos usuarios: el correo de tu esposa y tu correo. Cada uno tendrá su propia contraseña. No compartan contraseñas.
5. En Project Settings > API copia Project URL y la clave `anon` / publishable. Pégalas en `config.js`. **Nunca pegues la `service_role` key en la app.**
6. Sube la carpeta completa a un repositorio privado de GitHub o despliega la carpeta en Netlify Drop. Para actualizaciones, vuelve a desplegar la carpeta.
7. Abre el dominio HTTPS desde cada dispositivo, inicia sesión e instala/agrega a pantalla de inicio.

## Seguridad y respaldo
- Las políticas RLS de `supabase.sql` hacen que cada cuenta vea únicamente sus propios registros. Si desean compartir la misma cartera entre ambos, esta plantilla necesita un ajuste de permisos: por ahora cada usuario ve su propia cartera, no la del otro. No elimines RLS.
- Activa y revisa los respaldos de base de datos disponibles en tu plan de Supabase. Además, descarga periódicamente el JSON desde Respaldo.
- Protege los dispositivos con bloqueo de pantalla y no compartas exportaciones: contienen datos personales.
- La PWA guarda archivos de interfaz para abrirse más rápido; los registros se consultan en la nube. Sin conexión no se garantiza captura ni sincronización offline.
- No guardes identificaciones oficiales, datos bancarios, contraseñas ni información sensible de clientes salvo que Tuiio lo autorice y exista una base legal y controles adecuados.

## Alcance financiero
El simulador usa una tasa total simple estimada dividida entre el número de pagos. No es tabla de amortización, cotización oficial ni cálculo contractual. Los productos, montos, tasas, comisiones, periodicidades y requisitos deben verificarse con las políticas vigentes de Tuiio. Los campos de producto/modalidad son editables para registrar servicios individuales y grupales sin inventar condiciones comerciales.
