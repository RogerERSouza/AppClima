class CidadeClima {
  final String nome;
  final int temperatura;
  final String condicao;
  final String icone;
  final String imagemUrl;

  CidadeClima({
    required this.nome,
    required this.temperatura,
    required this.condicao,
    required this.icone,
    required this.imagemUrl,
  });
}

final List<CidadeClima> cidades = [
  CidadeClima(
    nome: 'Belo Horizonte',
    temperatura: 28,
    condicao: 'Ensolarado',
    icone: '☀️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e3/BeloHorizonte_Skyline.jpg/320px-BeloHorizonte_Skyline.jpg',
  ),
  CidadeClima(
    nome: 'Curitiba',
    temperatura: 17,
    condicao: 'Chuvoso',
    icone: '🌧️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/96/Curitiba_-_panoramio_%2818%29.jpg/320px-Curitiba_-_panoramio_%2818%29.jpg',
  ),
  CidadeClima(
    nome: 'São Paulo',
    temperatura: 22,
    condicao: 'Nublado',
    icone: '☁️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/08/S%C3%A3o_Paulo_-_Avenida_Paulista_-_20150508.jpg/320px-S%C3%A3o_Paulo_-_Avenida_Paulista_-_20150508.jpg',
  ),
  CidadeClima(
    nome: 'Rio de Janeiro',
    temperatura: 32,
    condicao: 'Quente',
    icone: '🌤️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/Rio_de_Janeiro_2010.jpg/320px-Rio_de_Janeiro_2010.jpg',
  ),
  CidadeClima(
    nome: 'Manaus',
    temperatura: 35,
    condicao: 'Tempestade',
    icone: '⛈️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/19/Manaus-Aerial.jpg/320px-Manaus-Aerial.jpg',
  ),
  CidadeClima(
    nome: 'Porto Alegre',
    temperatura: 14,
    condicao: 'Frio',
    icone: '🧊',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/07/Porto_Alegre_-_Vista_a%C3%A9rea_%282008%29.jpg/320px-Porto_Alegre_-_Vista_a%C3%A9rea_%282008%29.jpg',
  ),
  CidadeClima(
    nome: 'Salvador',
    temperatura: 30,
    condicao: 'Ensolarado',
    icone: '☀️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7c/Salvador_Bahia_Brazil.jpg/320px-Salvador_Bahia_Brazil.jpg',
  ),
  CidadeClima(
    nome: 'Fortaleza',
    temperatura: 33,
    condicao: 'Vento Forte',
    icone: '💨',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b2/Fortaleza-CE.jpg/320px-Fortaleza-CE.jpg',
  ),
  CidadeClima(
    nome: 'Brasília',
    temperatura: 25,
    condicao: 'Nublado',
    icone: '⛅',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Esplanada_dos_Ministerios_Brasilia_edit.jpg/320px-Esplanada_dos_Ministerios_Brasilia_edit.jpg',
  ),
  CidadeClima(
    nome: 'Recife',
    temperatura: 31,
    condicao: 'Chuvoso',
    icone: '🌦️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/60/Recife_by_night.jpg/320px-Recife_by_night.jpg',
  ),
];