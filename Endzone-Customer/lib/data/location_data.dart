/// Hierarchical location data: country code → states → cities.
/// Each entry: { 'name': 'State Name', 'cities': ['City1', 'City2', ...] }
/// Countries without predefined data return an empty list (free-text fallback).

const Map<String, List<Map<String, dynamic>>> kLocationData = {
  // ── United States ──────────────────────────────────────────────────
  'US': [
    {'name': 'California',  'cities': ['Los Angeles','San Francisco','San Diego','Sacramento','Fresno']},
    {'name': 'Texas',       'cities': ['Houston','Dallas','Austin','San Antonio','Fort Worth']},
    {'name': 'Florida',     'cities': ['Miami','Orlando','Tampa','Jacksonville','Fort Lauderdale']},
    {'name': 'New York',    'cities': ['New York City','Buffalo','Rochester','Albany','Syracuse']},
    {'name': 'Illinois',    'cities': ['Chicago','Aurora','Naperville','Joliet','Rockford']},
    {'name': 'Arizona',     'cities': ['Phoenix','Tucson','Mesa','Chandler','Scottsdale']},
    {'name': 'Georgia',     'cities': ['Atlanta','Augusta','Columbus','Savannah','Athens']},
    {'name': 'Washington',  'cities': ['Seattle','Spokane','Tacoma','Bellevue','Olympia']},
    {'name': 'Colorado',    'cities': ['Denver','Colorado Springs','Aurora','Fort Collins','Lakewood']},
    {'name': 'Nevada',      'cities': ['Las Vegas','Henderson','Reno','North Las Vegas','Sparks']},
  ],
  // ── Mexico ─────────────────────────────────────────────────────────
  'MX': [
    {'name': 'Ciudad de México',   'cities': ['Ciudad de México']},
    {'name': 'Jalisco',            'cities': ['Guadalajara','Zapopan','Tlaquepaque','Tonalá']},
    {'name': 'Nuevo León',         'cities': ['Monterrey','San Nicolás','Guadalupe','Apodaca']},
    {'name': 'Estado de México',   'cities': ['Toluca','Ecatepec','Naucalpan','Nezahualcóyotl']},
    {'name': 'Puebla',             'cities': ['Puebla','Tehuacán','Cholula','Atlixco']},
    {'name': 'Quintana Roo',       'cities': ['Cancún','Playa del Carmen','Tulum','Chetumal']},
    {'name': 'Veracruz',           'cities': ['Veracruz','Xalapa','Coatzacoalcos','Orizaba']},
    {'name': 'Yucatán',            'cities': ['Mérida','Valladolid','Progreso','Tizimín']},
    {'name': 'Baja California',    'cities': ['Tijuana','Mexicali','Ensenada','Rosarito']},
    {'name': 'Chihuahua',          'cities': ['Chihuahua','Ciudad Juárez','Delicias','Cuauhtémoc']},
  ],
  // ── Honduras ───────────────────────────────────────────────────────
  'HN': [
    {'name': 'Francisco Morazán', 'cities': ['Tegucigalpa','Comayagüela','Valle de Ángeles','Santa Lucía']},
    {'name': 'Cortés',            'cities': ['San Pedro Sula','Choloma','La Lima','El Progreso']},
    {'name': 'Atlántida',         'cities': ['La Ceiba','El Porvenir','Tela','Jutiapa']},
    {'name': 'Comayagua',         'cities': ['Comayagua','Siguatepeque','Taulabé','Lamaní']},
    {'name': 'Olancho',           'cities': ['Juticalpa','Catacamas','San Francisco','Campamento']},
    {'name': 'Choluteca',         'cities': ['Choluteca','El Triunfo','Pespire','Namasigüe']},
  ],
  // ── Bolivia ────────────────────────────────────────────────────────
  'BO': [
    {'name': 'La Paz',         'cities': ['La Paz','El Alto','Viacha','Achacachi','Caranavi']},
    {'name': 'Santa Cruz',     'cities': ['Santa Cruz de la Sierra','Montero','Warnes','Cotoca','La Guardia']},
    {'name': 'Cochabamba',     'cities': ['Cochabamba','Sacaba','Quillacollo','Colcapirhua','Tiquipaya']},
    {'name': 'Chuquisaca',     'cities': ['Sucre','Camargo','Monteagudo','Villa Serrano']},
    {'name': 'Oruro',          'cities': ['Oruro','Caracollo','Huanuni','Challapata']},
    {'name': 'Potosí',         'cities': ['Potosí','Villazón','Uyuni','Tupiza']},
    {'name': 'Tarija',         'cities': ['Tarija','Yacuiba','Villamontes','Bermejo']},
    {'name': 'Beni',           'cities': ['Trinidad','Riberalta','Guayaramerín','San Borja']},
    {'name': 'Pando',          'cities': ['Cobija','Porvenir','Puerto Rico','Bella Flor']},
  ],
  // ── Colombia ───────────────────────────────────────────────────────
  'CO': [
    {'name': 'Bogotá D.C.',       'cities': ['Bogotá']},
    {'name': 'Antioquia',         'cities': ['Medellín','Bello','Itagüí','Envigado','Rionegro']},
    {'name': 'Valle del Cauca',   'cities': ['Cali','Buenaventura','Palmira','Buga','Tuluá']},
    {'name': 'Atlántico',         'cities': ['Barranquilla','Soledad','Malambo','Galapa']},
    {'name': 'Cundinamarca',      'cities': ['Soacha','Facatativá','Zipaquirá','Chía','Fusagasugá']},
    {'name': 'Santander',         'cities': ['Bucaramanga','Floridablanca','Girón','Piedecuesta']},
    {'name': 'Bolívar',           'cities': ['Cartagena','Magangué','Turbaco','Arjona']},
  ],
  // ── Peru ───────────────────────────────────────────────────────────
  'PE': [
    {'name': 'Lima',       'cities': ['Lima','Callao','San Juan de Lurigancho','Villa El Salvador']},
    {'name': 'Arequipa',   'cities': ['Arequipa','Cayma','Cerro Colorado','Mariano Melgar']},
    {'name': 'Cusco',      'cities': ['Cusco','Wanchaq','San Sebastián','Santiago','San Jerónimo']},
    {'name': 'La Libertad','cities': ['Trujillo','Víctor Larco','El Porvenir','Florencia de Mora']},
    {'name': 'Piura',      'cities': ['Piura','Sullana','Talara','Paita','Castilla']},
    {'name': 'Lambayeque', 'cities': ['Chiclayo','Lambayeque','La Victoria','José L. Ortiz']},
  ],
  // ── Argentina ──────────────────────────────────────────────────────
  'AR': [
    {'name': 'Buenos Aires',      'cities': ['Buenos Aires','Mar del Plata','La Plata','Quilmes','Lanús']},
    {'name': 'Córdoba',           'cities': ['Córdoba','Villa María','San Francisco','Río Cuarto']},
    {'name': 'Santa Fe',          'cities': ['Rosario','Santa Fe','Rafaela','Venado Tuerto']},
    {'name': 'Mendoza',           'cities': ['Mendoza','Godoy Cruz','Las Heras','Luján de Cuyo']},
    {'name': 'Tucumán',           'cities': ['San Miguel de Tucumán','Yerba Buena','Banda del Río Salí']},
  ],
  // ── Chile ──────────────────────────────────────────────────────────
  'CL': [
    {'name': 'Metropolitana',  'cities': ['Santiago','Puente Alto','Maipú','Las Condes','La Florida']},
    {'name': 'Valparaíso',     'cities': ['Valparaíso','Viña del Mar','Quilpué','Villa Alemana']},
    {'name': 'Biobío',         'cities': ['Concepción','Talcahuano','Chiguayante','San Pedro de la Paz']},
    {'name': 'Araucanía',      'cities': ['Temuco','Padre Las Casas','Villarrica','Pucón']},
    {'name': 'Antofagasta',    'cities': ['Antofagasta','Calama','Tocopilla','Mejillones']},
  ],
  // ── Ecuador ────────────────────────────────────────────────────────
  'EC': [
    {'name': 'Pichincha',   'cities': ['Quito','Cayambe','Mejía','Pedro Moncayo']},
    {'name': 'Guayas',      'cities': ['Guayaquil','Samborondón','Daule','Milagro','Durán']},
    {'name': 'Azuay',       'cities': ['Cuenca','Girón','Gualaceo','Paute','Sigsig']},
    {'name': 'Manabí',      'cities': ['Portoviejo','Manta','Chone','El Carmen','Pedernales']},
  ],
  // ── Guatemala ──────────────────────────────────────────────────────
  'GT': [
    {'name': 'Guatemala',     'cities': ['Ciudad de Guatemala','Mixco','Villa Nueva','Petapa','San Miguel Petapa']},
    {'name': 'Quetzaltenango','cities': ['Quetzaltenango','Salcajá','Almolonga','Cantel']},
    {'name': 'Sacatepéquez',  'cities': ['Antigua Guatemala','Ciudad Vieja','Jocotenango','Santa Lucía']},
    {'name': 'Escuintla',     'cities': ['Escuintla','Santa Lucía Cotzumalguapa','La Gomera','Tiquisate']},
  ],
  // ── Panama ─────────────────────────────────────────────────────────
  'PA': [
    {'name': 'Panamá',       'cities': ['Ciudad de Panamá','San Miguelito','Tocumen','Las Mañanitas']},
    {'name': 'Colón',        'cities': ['Colón','La Chorrera','Arraiján','Capira']},
    {'name': 'Chiriquí',     'cities': ['David','La Concepción','Puerto Armuelles','Volcán']},
  ],
  // ── Costa Rica ─────────────────────────────────────────────────────
  'CR': [
    {'name': 'San José',   'cities': ['San José','Desamparados','Alajuelita','Aserrí','Tibás']},
    {'name': 'Alajuela',   'cities': ['Alajuela','San Carlos','Grecia','Palmares','Naranjo']},
    {'name': 'Heredia',    'cities': ['Heredia','Barva','Santo Domingo','San Rafael']},
    {'name': 'Cartago',    'cities': ['Cartago','El Guarco','La Unión','Turrialba']},
  ],
  // ── Dominican Republic ─────────────────────────────────────────────
  'DO': [
    {'name': 'Distrito Nacional', 'cities': ['Santo Domingo']},
    {'name': 'Santiago',          'cities': ['Santiago de los Caballeros','Moca','La Vega','Bonao']},
    {'name': 'La Altagracia',     'cities': ['Higüey','San Rafael del Yuma','Salvalión de Higüey']},
    {'name': 'San Cristóbal',     'cities': ['San Cristóbal','Baní','Villa Altagracia','Yaguate']},
  ],
  // ── Spain ──────────────────────────────────────────────────────────
  'ES': [
    {'name': 'Madrid',      'cities': ['Madrid','Leganés','Alcalá de Henares','Fuenlabrada']},
    {'name': 'Cataluña',    'cities': ['Barcelona','Hospitalet','Badalona','Terrassa','Sabadell']},
    {'name': 'Andalucía',   'cities': ['Sevilla','Málaga','Córdoba','Granada','Almería']},
    {'name': 'Valencia',    'cities': ['Valencia','Alicante','Elche','Castellón','Torrent']},
  ],
};

/// Returns states for a given country code. Empty if no data available.
List<String> getStates(String countryCode) {
  final data = kLocationData[countryCode];
  if (data == null) return [];
  return data.map((e) => e['name'] as String).toList();
}

/// Returns cities for a given country code and state name. Empty if no data.
List<String> getCities(String countryCode, String stateName) {
  final data = kLocationData[countryCode];
  if (data == null) return [];
  final stateData = data.firstWhere(
    (e) => e['name'] == stateName,
    orElse: () => {},
  );
  return List<String>.from(stateData['cities'] ?? []);
}
