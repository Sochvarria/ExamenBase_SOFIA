namespace ExamenBase.Modelos
{
    // Respuesta de la capa de negocio: si salió bien y qué mensaje mostrar.
    public class Resultado
    {
        public bool Exito { get; set; }
        public string Mensaje { get; set; }

        public static Resultado Bien(string mensaje) { return new Resultado { Exito = true, Mensaje = mensaje }; }
        public static Resultado Error(string mensaje) { return new Resultado { Exito = false, Mensaje = mensaje }; }
    }
}
