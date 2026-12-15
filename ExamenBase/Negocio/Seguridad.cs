using System.Security.Cryptography;

namespace ExamenBase.Negocio
{
    // Claves con PBKDF2: se aplica el hash miles de veces con una sal aleatoria,
    // lo que hace muy lento adivinar claves por fuerza bruta.
    public static class Seguridad
    {
        private const int Iteraciones = 10000;

        public static byte[] NuevaSal()
        {
            byte[] sal = new byte[16];
            using (RandomNumberGenerator rng = RandomNumberGenerator.Create()) { rng.GetBytes(sal); }
            return sal;
        }

        public static byte[] Hash(string clave, byte[] sal)
        {
            using (Rfc2898DeriveBytes pbkdf2 = new Rfc2898DeriveBytes(clave, sal, Iteraciones))
            {
                return pbkdf2.GetBytes(32);
            }
        }

        public static bool Verificar(string clave, byte[] sal, byte[] hashGuardado)
        {
            byte[] hash = Hash(clave, sal);
            if (hash.Length != hashGuardado.Length) return false;
            int diferencias = 0;
            for (int i = 0; i < hash.Length; i++) diferencias |= hash[i] ^ hashGuardado[i];
            return diferencias == 0;
        }
    }
}
