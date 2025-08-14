-- Crear el trigger para la tabla 'seccion'
CREATE TRIGGER guardar_acciones_bitacora_seccion
AFTER INSERT OR UPDATE OR DELETE ON seccion
FOR EACH ROW EXECUTE FUNCTION guardar_bitacora();

-- Crear el trigger para la tabla 'unidad_curricular'
CREATE TRIGGER guardar_acciones_bitacora_unidad_curricular
AFTER INSERT OR UPDATE OR DELETE ON unidad_curricular
FOR EACH ROW EXECUTE FUNCTION guardar_bitacora();

-- Crear el trigger para la tabla 'lapso'
CREATE TRIGGER guardar_acciones_bitacora_lapso
AFTER INSERT OR UPDATE OR DELETE ON lapso
FOR EACH ROW EXECUTE FUNCTION guardar_bitacora();

-- Crear el trigger para la tabla 'docente'
CREATE TRIGGER guardar_acciones_bitacora_docente
AFTER INSERT OR UPDATE OR DELETE ON docente
FOR EACH ROW EXECUTE FUNCTION guardar_bitacora();

-- Crear el trigger para la tabla 'departamento'
CREATE TRIGGER guardar_acciones_bitacora_departamento
AFTER INSERT OR UPDATE OR DELETE ON departamento
FOR EACH ROW EXECUTE FUNCTION guardar_bitacora();

-- Crear el trigger para la tabla 'nucleo'
CREATE TRIGGER guardar_acciones_bitacora_nucleo
AFTER INSERT OR UPDATE OR DELETE ON nucleo
FOR EACH ROW EXECUTE FUNCTION guardar_bitacora();

-- Crear el trigger para la tabla 'modalidad'
CREATE TRIGGER guardar_acciones_bitacora_modalidad
AFTER INSERT OR UPDATE OR DELETE ON modalidad
FOR EACH ROW EXECUTE FUNCTION guardar_bitacora();