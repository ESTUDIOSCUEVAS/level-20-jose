-- Ejecutar únicamente cuando la URL de publicación definitiva sea esta.
UPDATE public.eventos
SET url_invitacion = 'https://level-20-jose.pages.dev/'
WHERE codigo = 'LEVEL-20-JOSE'
RETURNING codigo, nombre, url_invitacion;
