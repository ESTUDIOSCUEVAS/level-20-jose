# LEVEL 20 – José Guadalupe | Eventos Digitales MX

## Activar conexión
1. `config.js` ya contiene la URL pública proporcionada para el proyecto existente. Se conserva la clave publishable del paquete anterior; verificar que corresponde a esa URL. Nunca usar service_role.
2. Mantener los archivos en la raíz del repositorio `level-20-jose`. Publicar en Cloudflare Pages (sin comando de build; directorio de salida raíz). Si se publica con otro dominio, actualizar og:image en index.html.
3. Ejecutar `configurar_url_panel.sql` cuando el dominio definitivo sea `https://level-20-jose.pages.dev/`. Esto solo actualiza el campo de URL del evento, que ya usa el panel existente.
4. Copiar un enlace personalizado desde el panel. La página acepta `?invitacion=TOKEN` y, por compatibilidad, `?id=TOKEN` o `?token=TOKEN`.

## Prueba
- Abrir `index.html?demo=1` para jugar sin Supabase y ver el diseño. El modo demo es local, no confirma asistencia ni modifica la base de datos. No es un mecanismo de acceso seguro al contenido; la invitación es estática y sus datos están en el HTML.
- En producción, abrir un enlace real: verificar perfil, conseguir 3 diamantes, verificar score y confirmación en panel, recargar y consultar ranking. El intento posterior conserva el menor tiempo. La prueba real sí confirma la asistencia.
- RPC usadas: `level20_perfil(p_enlace_id)`, `level20_registrar_score(p_enlace_id,p_score_ms)`, `level20_ranking(p_enlace_id)`. Los parámetros coinciden con el SQL de confirmación automática ejecutado previamente.
- Ranking top 5 y posición propia; actualiza cada 15 segundos y manualmente. Sin datos ficticios en producción. Foto única extraída de la maqueta aprobada.
- Pendiente: prueba de integración real. El SQL previo confía en un tiempo enviado por el cliente, por lo que no impide trampas avanzadas. La página no contiene claves privadas. El desbloqueo es visual, no un control de acceso a los datos estáticos.

- Miniatura de WhatsApp actualizada con el diseño aprobado (cabello recogido). Metadatos OG actualizados.

## Revisión móvil v5
- Al validar una invitación pendiente, aparece la misión animada, seguida de 3, 2, 1; el juego comienza automáticamente. El tiempo no incluye la animación.
- Controles en cruz (arriba, abajo, izquierda, derecha) y gestos sobre el tablero. Si se pierde, se ofrece reintentar. Si la invitación ya se desbloqueó, abre directamente; mejorar el récord inicia una nueva partida automática.
- Se incorporó la nueva portada vertical con trenzas, sin recortes ni duplicar sus textos.
- No requiere cambios SQL: conserva las funciones RPC, la configuración y la miniatura aprobada.
- La prueba local en modo demo no escribe en Supabase. Falta validar la nueva versión en producción con un enlace individual.

## Revisión v6
- Rediseño visual de las secciones posteriores a la portada; portada, miniatura, configuración y mecánica Snake intactas. Récord y ranking integrados en el mismo bloque.
- Se conservan los enlaces, los IDs de la interfaz y las tres RPC de Supabase. No requiere SQL nuevo.
- Validado el render local con datos de demostración y sin desbordamiento horizontal a 320 y 390 px. Pendiente prueba de producción.

## V8 — Ranked Mode
- Elimina la sección de bienvenida; portada seguida de cuenta regresiva.
- Ranking de cinco puestos (los vacíos se indican como disponibles), récord y posición propia en una sola sección. Avatares genéricos, medallas y actualización automática cada 15 segundos.
- Pantalla de carga integrada, conexión anticipada al dominio Supabase y portada diferida hasta desbloquear la invitación; el cronómetro no empieza hasta que empieza el juego. La duración de la consulta real depende de la red y del servidor.
- No se modifican las funciones RPC, los tokens, el SQL, las confirmaciones ni las reglas del juego. La URL y clave pública se conservan. No es necesario ejecutar SQL adicional.

## V9 — Misión final / Bonus Loot
- Rediseño exclusivo de las secciones de ubicación y regalos. Ilustraciones recortadas de la maqueta aprobada y controles HTML funcionales. Se eliminan los números de sección de esos dos bloques.
- Ranking V8, juego, portada, miniatura, configuración y RPC sin cambios. Subir también mision.webp y loot.webp en la raíz.


V10: cuenta regresiva estilo HUD gamer, sin numeración editorial. Se mantienen sin cambios la lógica del contador, ranking, videojuego, Supabase y demás secciones.

## V11 — Top 10
- Ranking de diez jugadores, con colores individuales por posición, medallas del podio y resaltado del jugador actual. Los lugares vacantes conservan su etiqueta.
- La función level20_ranking existente devuelve todos los scores; únicamente cambia el límite visual. Se mantiene la posición personal calculada sobre todos los jugadores.
- Sin SQL adicional. Conserva las demás secciones, el juego, el panel, las confirmaciones y los activos de V10.
