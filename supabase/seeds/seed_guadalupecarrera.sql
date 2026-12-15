-- Seed de demostracion para Guadalupe Carrera.
-- Ejecutar desde Supabase SQL Editor despues de crear/confirmar la cuenta.
-- La moto y las rodadas son datos DEMO: editar/eliminar por informacion real.
-- Este script no crea Auth users ni establece o modifica contrasenas.

begin;

do $seed$
declare
  v_perfil_id uuid;
  v_username text;
  v_motocicleta_id constant uuid := '8c141521-d95e-4e29-927c-59d9c420e101';
  v_evento_1_id constant uuid := '8c141521-d95e-4e29-927c-59d9c420e102';
  v_evento_2_id constant uuid := '8c141521-d95e-4e29-927c-59d9c420e103';
  v_bitacora_1_id constant uuid := '8c141521-d95e-4e29-927c-59d9c420e104';
  v_bitacora_2_id constant uuid := '8c141521-d95e-4e29-927c-59d9c420e105';
  v_diario_1_id constant uuid := '8c141521-d95e-4e29-927c-59d9c420e106';
  v_diario_2_id constant uuid := '8c141521-d95e-4e29-927c-59d9c420e107';
begin
  select u.id,
         coalesce(
           nullif(u.raw_user_meta_data ->> 'username', ''),
           split_part(u.email, '@', 1)
         )
    into v_perfil_id, v_username
    from auth.users as u
   where lower(u.email) = lower('guadalupecarrera8987@gmail.com')
   limit 1;

  if v_perfil_id is null then
    raise exception
      'No existe la cuenta de Auth para guadalupecarrera8987@gmail.com. Creala primero desde la app o Supabase Auth.';
  end if;

  insert into public.perfiles (id, username, nombre_completo)
  values (v_perfil_id, v_username, 'Guadalupe Carrera')
  on conflict (id) do nothing;

  insert into public.motocicletas (
    id, perfil_id, alias, tipo, marca, modelo, kilometraje_actual
  )
  values (
    v_motocicleta_id, v_perfil_id, 'Moto demo (editar)', 'Por definir',
    'Por definir', 'Por definir', 0
  )
  on conflict (id) do nothing;

  insert into public.eventos (
    id, perfil_id, fecha, titulo, tipo, hora, descripcion, moto_asociada,
    completado, estado, estado_review, recurrencia, rodada_punto_reunion,
    rodada_destino, rodada_distancia_km, rodada_dificultad
  )
  values
    (
      v_evento_1_id, v_perfil_id, current_date - 14,
      'Rodada demo para editar 1', 'rodada', '08:00',
      'Registro de demostracion; reemplaza estos datos por una rodada real.',
      'Moto demo (editar)', true, 'Completada', 'completado', 'none',
      'Punto de reunion de prueba', 'Destino de prueba', 42.5, 'Tranquila'
    ),
    (
      v_evento_2_id, v_perfil_id, current_date - 7,
      'Rodada demo para editar 2', 'rodada', '08:00',
      'Registro de demostracion; reemplaza estos datos por una rodada real.',
      'Moto demo (editar)', true, 'Completada', 'completado', 'none',
      'Punto de reunion de prueba', 'Destino de prueba', 85, 'Intermedia'
    )
  on conflict (id) do nothing;

  insert into public.bitacoras_rodadas (
    id, evento_id, perfil_id, motocicleta_id, distancia_km,
    duracion_minutos, calificacion, comentarios_review, clima,
    tipo_terreno, gastos_ruta
  )
  values
    (
      v_bitacora_1_id, v_evento_1_id, v_perfil_id, v_motocicleta_id,
      42.5, 90, 5, 'Resena demo; reemplazar por comentarios reales.',
      'Soleado (demo)', 'Mixto (demo)', 0
    ),
    (
      v_bitacora_2_id, v_evento_2_id, v_perfil_id, v_motocicleta_id,
      85, 150, 5, 'Resena demo; reemplazar por comentarios reales.',
      'Nublado (demo)', 'Mixto (demo)', 0
    )
  on conflict (id) do nothing;

  insert into public.diario_rutas (
    id, perfil_id, bitacora_id, tipo_registro, nombre, tipo_camino,
    notas_asfalto, notas_clima
  )
  values
    (
      v_diario_1_id, v_perfil_id, v_bitacora_1_id, 'ruta',
      'Ruta demo 1 (editar)', 'mixto',
      'Dato de demostracion.', 'Dato de demostracion.'
    ),
    (
      v_diario_2_id, v_perfil_id, v_bitacora_2_id, 'ruta',
      'Ruta demo 2 (editar)', 'mixto',
      'Dato de demostracion.', 'Dato de demostracion.'
    )
  on conflict (id) do nothing;
end;
$seed$;

commit;
