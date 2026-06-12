class Producto {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String imagenUrl;
  final String categoria;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagenUrl,
    required this.categoria,
  });
}

// Datos de ejemplo 
List<Producto> productosEjemplo = [
  Producto(
    id: '1',
    nombre: 'Laptop Pro',
    descripcion: 'Laptop de alto rendimiento',
    precio: 1299.99,
    imagenUrl:
        'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=600',
    categoria: 'Electrónica',
  ),
  Producto(
    id: '2',
    nombre: 'Auriculares BT',
    descripcion: 'Auriculares inalámbricos',
    precio: 89.99,
    imagenUrl:
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600',
    categoria: 'Electrónica',
  ),
  Producto(
    id: '3',
    nombre: 'Smartwatch',
    descripcion: 'Reloj inteligente deportivo',
    precio: 249.99,
    imagenUrl:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600',
    categoria: 'Electrónica',
  ),
  Producto(
    id: '4',
    nombre: 'Cámara Digital',
    descripcion: 'Cámara profesional 4K',
    precio: 599.99,
    imagenUrl:
        'https://images.unsplash.com/photo-1495707902641-75cac588d2e9?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Fotografía',
  ),
  Producto(
    id: '5',
    nombre: 'Teclado Mecánico',
    descripcion: 'Teclado gaming RGB',
    precio: 129.99,
    imagenUrl:
        'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600',
    categoria: 'Accesorios',
  ),
  Producto(
    id: '6',
    nombre: 'Mouse Inalámbrico',
    descripcion: 'Mouse ergonómico',
    precio: 49.99,
    imagenUrl:
        'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=600',
    categoria: 'Accesorios',
  ),
];
