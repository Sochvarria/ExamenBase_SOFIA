using System;
using System.Collections.Generic;
using ExamenBase.Datos;
using ExamenBase.Modelos;

namespace ExamenBase.Negocio
{
    public static class TipoNegocio
    {
        public static List<Tipo> Listar() { return TipoDatos.Listar(); }

        public static Resultado Guardar(Tipo tipo)
        {
            if (tipo == null || string.IsNullOrWhiteSpace(tipo.Nombre)) return Resultado.Error("El nombre es obligatorio.");
            tipo.Nombre = tipo.Nombre.Trim();
            if (tipo.Nombre.Length > 40) return Resultado.Error("El nombre admite máximo 40 caracteres.");
            try { TipoDatos.Guardar(tipo); return Resultado.Bien("Tipo guardado."); }
            catch (InvalidOperationException ex) { return Resultado.Error(ex.Message); }
        }

        public static Resultado Eliminar(int tipoId)
        {
            if (tipoId <= 0) return Resultado.Error("Seleccione un tipo válido.");
            try { TipoDatos.Eliminar(tipoId); return Resultado.Bien("Tipo eliminado."); }
            catch (InvalidOperationException ex) { return Resultado.Error(ex.Message); }
        }
    }
}
