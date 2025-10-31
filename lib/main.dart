import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Caja de Herramientas',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Caja de Herramientas')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1530124566582-a618bc2615dc?w=400',
              height: 200,
            ),
            SizedBox(height: 20),
            Text('Aplicación Multiherramienta',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => GenderScreen())),
              child: Text('Predicción de Género'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => AgeScreen())),
              child: Text('Predicción de Edad'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => UniversityScreen())),
              child: Text('Universidades por País'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => WeatherScreen())),
              child: Text('Clima en RD'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => PokemonScreen())),
              child: Text('Información de Pokémon'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => NewsScreen())),
              child: Text('Noticias WordPress'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => AboutScreen())),
              child: Text('Acerca De'),
            ),
          ],
        ),
      ),
    );
  }
}

class GenderScreen extends StatefulWidget {
  @override
  _GenderScreenState createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  TextEditingController nameController = TextEditingController();
  String gender = '';
  Color backgroundColor = Colors.white;

  Future<void> predictGender(String name) async {
    final response =
    await http.get(Uri.parse('https://api.genderize.io/?name=$name'));
    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        gender = data['gender'] ?? 'desconocido';
        backgroundColor = gender == 'male' ? Colors.blue[100]! : Colors.pink[100]!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(title: Text('Predicción de Género')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Ingrese un nombre',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => predictGender(nameController.text),
              child: Text('Predecir Género'),
            ),
            SizedBox(height: 20),
            Text(
              gender.isNotEmpty ? 'Género: ${gender.toUpperCase()}' : '',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class AgeScreen extends StatefulWidget {
  @override
  _AgeScreenState createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  TextEditingController nameController = TextEditingController();
  int age = 0;
  String ageCategory = '';
  String imageUrl = '';

  Future<void> predictAge(String name) async {
    final response =
    await http.get(Uri.parse('https://api.agify.io/?name=$name'));
    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        age = data['age'] ?? 0;
        if (age < 30) {
          ageCategory = 'Joven';
          imageUrl = 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=300';
        } else if (age < 60) {
          ageCategory = 'Adulto';
          imageUrl = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300';
        } else {
          ageCategory = 'Anciano';
          imageUrl = 'https://images.unsplash.com/photo-1566616213894-2d4e1baee5d8?w=300';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Predicción de Edad')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Ingrese un nombre',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => predictAge(nameController.text),
              child: Text('Predecir Edad'),
            ),
            SizedBox(height: 20),
            if (age > 0) ...[
              Image.network(imageUrl, height: 150),
              SizedBox(height: 10),
              Text('Edad: $age años', style: TextStyle(fontSize: 22)),
              Text('Categoría: $ageCategory',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ],
        ),
      ),
    );
  }
}

class UniversityScreen extends StatefulWidget {
  @override
  _UniversityScreenState createState() => _UniversityScreenState();
}

class _UniversityScreenState extends State<UniversityScreen> {
  TextEditingController countryController = TextEditingController();
  List universities = [];

  Future<void> fetchUniversities(String country) async {
    final response = await http.get(Uri.parse(
        'http://universities.hipolabs.com/search?country=$country'));
    if (response.statusCode == 200) {
      setState(() {
        universities = json.decode(response.body);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Universidades')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: TextField(
              controller: countryController,
              decoration: InputDecoration(
                labelText: 'Nombre del país (en inglés)',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => fetchUniversities(countryController.text),
            child: Text('Buscar Universidades'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: universities.length,
              itemBuilder: (context, index) {
                var uni = universities[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(uni['name']),
                    subtitle: Text('Dominio: ${uni['domains'][0]}'),
                    trailing: IconButton(
                      icon: Icon(Icons.link),
                      onPressed: () async {
                        final url = Uri.parse(uni['web_pages'][0]);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String weather = '';
  String temperature = '';
  String description = '';

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    final apiKey = 'bdb7665dcc0123180db3a36d9d2f35a5';
    final response = await http.get(Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=Santo%20Domingo,DO&appid=$apiKey&units=metric&lang=es'));

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        temperature = '${data['main']['temp']}°C';
        description = data['weather'][0]['description'];
        weather = 'Temperatura: $temperature\nCondiciones: $description';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Clima en República Dominicana')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wb_sunny, size: 100, color: Colors.orange),
            SizedBox(height: 20),
            Text(weather, style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// Screen 5: Pokémon
class PokemonScreen extends StatefulWidget {
  @override
  _PokemonScreenState createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  TextEditingController pokemonController = TextEditingController();
  String imageUrl = '';
  int baseExperience = 0;
  List abilities = [];
  String soundUrl = '';
  final AudioPlayer audioPlayer = AudioPlayer();

  Future<void> fetchPokemon(String name) async {
    final response = await http
        .get(Uri.parse('https://pokeapi.co/api/v2/pokemon/${name.toLowerCase()}'));
    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        imageUrl = data['sprites']['front_default'];
        baseExperience = data['base_experience'];
        abilities = data['abilities']
            .map((ability) => ability['ability']['name'])
            .toList();
        soundUrl = data['cries']['latest'];
      });
    }
  }

  void playSound() async {
    if (soundUrl.isNotEmpty) {
      await audioPlayer.play(UrlSource(soundUrl));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Información de Pokémon')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: pokemonController,
              decoration: InputDecoration(
                labelText: 'Nombre del Pokémon',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => fetchPokemon(pokemonController.text),
              child: Text('Buscar Pokémon'),
            ),
            SizedBox(height: 20),
            if (imageUrl.isNotEmpty) ...[
              Image.network(imageUrl, height: 150),
              Text('Experiencia Base: $baseExperience',
                  style: TextStyle(fontSize: 18)),
              Text('Habilidades: ${abilities.join(", ")}',
                  style: TextStyle(fontSize: 16)),
              SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: playSound,
                icon: Icon(Icons.volume_up),
                label: Text('Reproducir Sonido'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class NewsScreen extends StatefulWidget {
  @override
  _NewsScreenState createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  List posts = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchNews();
  }

  Future<void> fetchNews() async {
    try {

      final response = await http.get(
        Uri.parse('https://kinsta.com/wp-json/wp/v2/posts?per_page=3&_embed'),
      ).timeout(Duration(seconds: 10));

      if (response.statusCode == 200) {
        setState(() {
          posts = json.decode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Error al cargar las noticias: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error de conexión: $e';
        isLoading = false;
      });
    }
  }

  String cleanHtml(String htmlText) {
    return htmlText
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&#8217;', "'")
        .replaceAll('&#8220;', '"')
        .replaceAll('&#8221;', '"')
        .trim();
  }

  String? getImageUrl(dynamic post) {
    try {
      if (post['_embedded'] != null &&
          post['_embedded']['wp:featuredmedia'] != null &&
          post['_embedded']['wp:featuredmedia'].isNotEmpty) {
        return post['_embedded']['wp:featuredmedia'][0]['source_url'];
      }
    } catch (e) {
      print('Error obteniendo imagen: $e');
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Noticias WordPress'),
        backgroundColor: Colors.deepPurple,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 60, color: Colors.red),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                errorMessage,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isLoading = true;
                  errorMessage = '';
                });
                fetchNews();
              },
              child: Text('Reintentar'),
            ),
          ],
        ),
      )
          : Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.deepPurple.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.wordpress, size: 40, color: Colors.deepPurple),
                SizedBox(width: 10),
                Text(
                  'Kinsta Blog',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1),

          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                var post = posts[index];
                String? imageUrl = getImageUrl(post);
                String title = cleanHtml(post['title']['rendered']);
                String excerpt = cleanHtml(post['excerpt']['rendered']);
                String link = post['link'];
                String date = post['date'];

                DateTime postDate = DateTime.parse(date);
                String formattedDate =
                    '${postDate.day}/${postDate.month}/${postDate.year}';

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (imageUrl != null)
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            imageUrl,
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 200,
                                color: Colors.grey[300],
                                child: Icon(Icons.image_not_supported,
                                    size: 50, color: Colors.grey),
                              );
                            },
                          ),
                        ),

                      Padding(
                        padding: EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.calendar_today,
                                    size: 14, color: Colors.grey),
                                SizedBox(width: 5),
                                Text(
                                  formattedDate,
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),

                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 10),

                            Text(
                              excerpt,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                                height: 1.5,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 15),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  final url = Uri.parse(link);
                                  if (await canLaunchUrl(url)) {
                                    await launchUrl(
                                      url,
                                      mode: LaunchMode.externalApplication,
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('No se pudo abrir el enlace'),
                                      ),
                                    );
                                  }
                                },
                                icon: Icon(Icons.open_in_new, size: 18),
                                label: Text('Leer Artículo Completo'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple,
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Acerca De'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.deepPurple, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 80,
                  backgroundImage: NetworkImage(
                    'https://i.ibb.co/jkJxGd8q/mi-foto.jpg',
                  ),
                ),
              ),
              SizedBox(height: 25),

              Text(
                'Carlos Daniel Tejada Marte',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 10),

              Text(
                'Desarrollador Flutter',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 30),

              Divider(thickness: 2),
              SizedBox(height: 20),

              Text(
                'Información de Contacto',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              SizedBox(height: 20),

              _buildContactCard(
                icon: Icons.email,
                title: 'Email',
                content: 'carlosdanieltm04@gmail.com',
                color: Colors.red,
              ),

              // Teléfono
              _buildContactCard(
                icon: Icons.phone,
                title: 'Teléfono',
                content: '+1 (829) 457-2971',
                color: Colors.green,
              ),

              _buildContactCard(
                icon: Icons.code,
                title: 'GitHub',
                content: 'github.com/CDTM0904',
                color: Colors.black87,
              ),

              SizedBox(height: 20),

              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 30),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Disponible para proyectos freelance',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String content,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        subtitle: Text(
          content,
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
