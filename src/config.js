// Contenido editable de la landing. Todo el texto visible sale de aquí.

export const company = {
  name: 'Pudú Games',
  product: 'Pudú Arena',
  tagline: 'Acción 5 contra 5, partidas de 10 minutos.',
  description:
    'Pudú Arena es un juego de acción casual por equipos, hecho en Chile para jugadores de Chile, Perú y Argentina. Entras, juegas una partida corta y vuelves a la fila, sin esperas largas ni lag.',
};

// Feature dummy para la demostración en vivo:
// cambiar enabled a true (o editar el texto), hacer commit y abrir el PR.
export const banner = {
  enabled: false,
  text: '🦌 Nueva temporada de Pudú Arena: ¡ya disponible!',
};

export const features = [
  {
    icon: '⚡',
    title: 'Partidas de 10 minutos',
    text: 'Pensado para jugar en un recreo, en el metro o entre clases. Cada partida empieza y termina rápido.',
  },
  {
    icon: '🎯',
    title: '5 contra 5',
    text: 'Equipos parejos y roles simples. Fácil de aprender, difícil de dominar.',
  },
  {
    icon: '🛡️',
    title: 'Servidor autoritativo',
    text: 'El servidor decide el resultado de cada acción, así que las partidas son justas y las trampas no tienen espacio.',
  },
  {
    icon: '📡',
    title: 'Baja latencia regional',
    text: 'Diseñado para responder en menos de 80 ms en Chile, Perú y Argentina.',
  },
];

export const services = [
  {
    title: 'Pudú Arena',
    text: 'Nuestro juego principal: partidas casuales 5v5 con emparejamiento automático.',
  },
  {
    title: 'Partidas rápidas en la nube',
    text: 'Infraestructura en AWS que crece según la cantidad de jugadores conectados, hasta 10.000 simultáneos en hora punta.',
  },
  {
    title: 'Comunidad y soporte',
    text: 'Canal de ayuda para jugadores, reporte de errores y novedades de cada actualización.',
  },
];

// TODO (grupo): reemplazar por los datos reales de contacto.
export const contact = {
  email: 'contacto@pudugames.example',
  city: 'Santiago, Chile',
  note: 'Escríbenos para soporte, alianzas o prensa.',
};
