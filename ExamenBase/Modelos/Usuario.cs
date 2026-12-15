namespace ExamenBase.Modelos
{
    // Usuario que inició sesión. Hash y Sal solo se usan al validar la clave.
    public class Usuario
    {
        public int UsuarioId { get; set; }
        public int RolId { get; set; }
        public string Rol { get; set; }
        public string Correo { get; set; }
        public string NombreCompleto { get; set; }
        public bool Activo { get; set; }
        public byte[] Hash { get; set; }
        public byte[] Sal { get; set; }
    }
}
