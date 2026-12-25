import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:speech_to_text/speech_to_text.dart';

void main() {
  runApp(const AgriSmartApp());
}

const Color primaryGreen = Color(0xFF218838);
const Color darkGreen = Color(0xFF14532D);

const String backendUrl = 'http://10.14.213.73:8000';

class AgriSmartApp extends StatelessWidget {
  const AgriSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgriSmart AI',
      theme: ThemeData(
        primaryColor: primaryGreen,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen),
        scaffoldBackgroundColor: const Color(0xFFF5F8F4),
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// HOME SCREEN

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardPage(),
    FarmingPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.agriculture_outlined),
            selectedIcon: Icon(Icons.agriculture),
            label: 'Farming',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// DASHBOARD

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      {
        'title': 'AI Plant Doctor',
        'subtitle': 'Detect crop diseases',
        'icon': Icons.local_florist,
        'color': Colors.green,
      },
      {
        'title': 'Crop Profit',
        'subtitle': 'Calculate crop profits',
        'icon': Icons.calculate,
        'color': Colors.orange,
      },
      {
        'title': 'Smart Irrigation',
        'subtitle': 'Manage water usage',
        'icon': Icons.water_drop,
        'color': Colors.blue,
      },
      {
        'title': 'Soil Health',
        'subtitle': 'Check soil condition',
        'icon': Icons.landscape,
        'color': Colors.brown,
      },
      {
        'title': 'Market Prices',
        'subtitle': 'Check crop prices',
        'icon': Icons.store,
        'color': Colors.purple,
      },
      {
        'title': 'Voice Assistant',
        'subtitle': 'Ask farming questions',
        'icon': Icons.mic,
        'color': Colors.teal,
      },
      {
        'title': 'Weather',
        'subtitle': 'Weather information',
        'icon': Icons.wb_sunny,
        'color': Colors.orange,
      },
      {
        'title': 'Crop Planner',
        'subtitle': 'Plan cultivation',
        'icon': Icons.calendar_month,
        'color': Colors.deepOrange,
      },
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.eco, color: primaryGreen, size: 35),
                SizedBox(width: 10),
                Text(
                  'AgriSmart AI',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [primaryGreen, darkGreen],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome, Farmer!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your intelligent farming companion.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Farming Services',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: features.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.08,
              ),
              itemBuilder: (context, index) {
                final feature = features[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    final title = feature['title'] as String;

                    if (title == 'AI Plant Doctor') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AIPlantDoctorScreen(),
                        ),
                      );
                    } else if (title == 'Voice Assistant') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const VoiceAssistantScreen(),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FeatureScreen(title: title),
                        ),
                      );
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 7,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          feature['icon'] as IconData,
                          size: 32,
                          color: feature['color'] as Color,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          feature['title'] as String,

                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          feature['subtitle'] as String,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// VOICE ASSISTANT

class VoiceAssistantScreen extends StatefulWidget {
  const VoiceAssistantScreen({super.key});

  @override
  State<VoiceAssistantScreen> createState() => _VoiceAssistantScreenState();
}

class _VoiceAssistantScreenState extends State<VoiceAssistantScreen> {
  final SpeechToText speech = SpeechToText();
  final FlutterTts tts = FlutterTts();
  final TextEditingController questionController = TextEditingController();

  bool speechAvailable = false;
  bool isListening = false;
  bool isLoading = false;
  bool isSpeaking = false;

  String selectedLanguage = 'English';
  String answer = '';

  String get speechLocale {
    switch (selectedLanguage) {
      case 'Telugu':
        return 'te_IN';
      case 'Hindi':
        return 'hi_IN';
      default:
        return 'en_IN';
    }
  }

  String get ttsLocale {
    switch (selectedLanguage) {
      case 'Telugu':
        return 'te-IN';
      case 'Hindi':
        return 'hi-IN';
      default:
        return 'en-IN';
    }
  }

  @override
  void initState() {
    super.initState();
    initializeVoice();
  }

  Future<void> initializeVoice() async {
    try {
      speechAvailable = await speech.initialize(
        onStatus: (status) {
          if (!mounted) return;

          if (status == 'notListening' || status == 'done') {
            setState(() => isListening = false);
          }
        },
        onError: (error) {
          if (!mounted) return;

          setState(() => isListening = false);

          if (error.errorMsg != 'error_speech_timeout') {
            showMessage('Speech error: ${error.errorMsg}');
          }
        },
      );

      await tts.setLanguage(ttsLocale);
      await tts.setSpeechRate(0.45);
      await tts.setVolume(1.0);
      await tts.setPitch(1.0);

      tts.setStartHandler(() {
        if (mounted) setState(() => isSpeaking = true);
      });

      tts.setCompletionHandler(() {
        if (mounted) setState(() => isSpeaking = false);
      });

      tts.setErrorHandler((message) {
        if (mounted) {
          setState(() => isSpeaking = false);
          showMessage('Speech output error: $message');
        }
      });

      if (mounted) setState(() {});
    } catch (e) {
      showMessage('Voice initialization failed: $e');
    }
  }

  Future<void> startListening() async {
    if (!speechAvailable) {
      showMessage('Speech recognition is unavailable.');
      return;
    }

    await stopSpeaking();

    questionController.clear();

    setState(() {
      answer = '';
      isListening = true;
    });

    try {
      await speech.listen(
        localeId: speechLocale,
        listenFor: const Duration(seconds: 45),
        pauseFor: const Duration(seconds: 5),
        partialResults: true,
        cancelOnError: false,
        onResult: (result) {
          if (!mounted) return;

          setState(() {
            questionController.text = result.recognizedWords;
          });
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() => isListening = false);
        showMessage('Unable to start microphone: $e');
      }
    }
  }

  Future<void> stopListening() async {
    await speech.stop();

    if (mounted) {
      setState(() => isListening = false);
    }
  }

  Future<void> sendQuestion() async {
    final question = questionController.text.trim();

    if (question.isEmpty) {
      showMessage('Please speak or type a farming question.');
      return;
    }

    if (isLoading) return;

    await stopListening();
    await stopSpeaking();

    setState(() {
      isLoading = true;
      answer = '';
    });

    try {
      final response = await http
          .post(
            Uri.parse('$backendUrl/chat'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'question': question,
              'language': selectedLanguage,
            }),
          )
          .timeout(const Duration(seconds: 90));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final result = data['answer']?.toString() ?? '';

        if (result.isEmpty) {
          throw Exception('Gemini returned an empty answer.');
        }

        if (!mounted) return;

        setState(() => answer = result);

        await speakAnswer(result);
      } else {
        String message = 'Server error: ${response.statusCode}';

        try {
          final data = jsonDecode(response.body);
          message = data['detail']?.toString() ?? message;
        } catch (_) {}

        throw Exception(message);
      }
    } catch (e) {
      if (mounted) {
        showMessage(
          'Unable to contact AgriSmart AI. Check the Python backend.\n$e',
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> speakAnswer(String text) async {
    try {
      await tts.stop();
      await tts.setLanguage(ttsLocale);
      await tts.speak(text);
    } catch (e) {
      showMessage('Unable to speak the answer: $e');
    }
  }

  Future<void> stopSpeaking() async {
    await tts.stop();

    if (mounted) {
      setState(() => isSpeaking = false);
    }
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    speech.stop();
    tts.stop();
    questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AgriSmart Voice Assistant')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.support_agent, size: 65, color: primaryGreen),
            const SizedBox(height: 10),
            const Text(
              'Your Farming Assistant',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),

            DropdownButtonFormField<String>(
              value: selectedLanguage,
              decoration: InputDecoration(
                labelText: 'Choose Language',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              items: const [
                DropdownMenuItem(value: 'English', child: Text('English')),
                DropdownMenuItem(value: 'Telugu', child: Text('Telugu')),
                DropdownMenuItem(value: 'Hindi', child: Text('Hindi')),
              ],
              onChanged: (value) async {
                if (value == null) return;

                await stopListening();
                await stopSpeaking();

                setState(() {
                  selectedLanguage = value;
                  answer = '';
                  questionController.clear();
                });

                try {
                  await tts.setLanguage(ttsLocale);
                } catch (_) {}
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Your Question',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: questionController,
              minLines: 2,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Tap the microphone or type your question...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 22),

            Center(
              child: GestureDetector(
                onTap: isListening ? stopListening : startListening,
                child: CircleAvatar(
                  radius: 38,
                  backgroundColor: isListening ? Colors.red : primaryGreen,
                  child: Icon(
                    isListening ? Icons.stop : Icons.mic,
                    size: 43,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              isListening ? 'Listening... Speak now' : 'Tap to speak',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 22),

            ElevatedButton.icon(
              onPressed: isLoading ? null : sendQuestion,
              icon: const Icon(Icons.send),
              label: const Text('Ask AgriSmart AI'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Assistant Response',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            if (isLoading)
              const Column(
                children: [
                  CircularProgressIndicator(color: primaryGreen),
                  SizedBox(height: 12),
                  Text('AgriSmart AI is thinking...'),
                ],
              ),

            if (answer.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(
                      answer,
                      style: const TextStyle(fontSize: 15, height: 1.5),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        ElevatedButton.icon(
                          onPressed: isSpeaking
                              ? stopSpeaking
                              : () => speakAnswer(answer),
                          icon: Icon(isSpeaking ? Icons.stop : Icons.volume_up),
                          label: Text(
                            isSpeaking ? 'Stop speaking' : 'Speak answer',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryGreen,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            Text(
              speechAvailable
                  ? 'Speech recognition: Available'
                  : 'Speech recognition: Unavailable',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: speechAvailable ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// AI PLANT DOCTOR

class AIPlantDoctorScreen extends StatefulWidget {
  const AIPlantDoctorScreen({super.key});

  @override
  State<AIPlantDoctorScreen> createState() => _AIPlantDoctorScreenState();
}

class _AIPlantDoctorScreenState extends State<AIPlantDoctorScreen> {
  final ImagePicker picker = ImagePicker();

  // The voice assistant uses port 8000. Plant disease prediction uses port 8001.
  static const String plantDoctorUrl = 'http://10.14.213.73:8001';

  File? selectedImage;
  bool isAnalyzing = false;
  String? diseaseName;
  double? confidence;
  Map<String, dynamic> advice = {};
  String? warning;
  String? analysisMessage;

  Future<void> pickImage(ImageSource source) async {
    try {
      final image = await picker.pickImage(source: source, imageQuality: 85);
      if (image != null && mounted) {
        setState(() {
          selectedImage = File(image.path);
          diseaseName = null;
          confidence = null;
          advice = {};
          warning = null;
          analysisMessage = null;
        });
      }
    } catch (e) {
      showMessage('Unable to select image: $e');
    }
  }

  Future<void> analyzeCrop() async {
    if (selectedImage == null || isAnalyzing) return;

    setState(() {
      isAnalyzing = true;
      diseaseName = null;
      confidence = null;
      advice = {};
      warning = null;
      analysisMessage = null;
    });

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$plantDoctorUrl/predict'),
      );
      request.files.add(
        await http.MultipartFile.fromPath('file', selectedImage!.path),
      );

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 120),
      );
      final response = await http.Response.fromStream(streamedResponse);

      Map<String, dynamic> data = {};
      try {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) data = decoded;
      } catch (_) {
        throw Exception('The server returned an unreadable response.');
      }

      if (response.statusCode != 200) {
        throw Exception(
          data['detail']?.toString() ??
              data['message']?.toString() ??
              'Server error ${response.statusCode}',
        );
      }

      // Handle images rejected by Gemini validation (for example, people or objects).
      if (data['success'] == false) {
        if (mounted) {
          setState(() {
            analysisMessage =
                data['message']?.toString() ??
                'Please upload a clear plant leaf image.';
          });
        }
        return;
      }

      // Accept the common response field names used by the prediction API.
      final predicted =
          data['prediction'] ??
          data['predicted_class'] ??
          data['disease'] ??
          data['class_name'];

      if (predicted == null) {
        throw Exception('Prediction name was missing from the API response.');
      }

      final rawConfidence =
          data['confidence'] ?? data['confidence_score'] ?? data['probability'];
      double? parsedConfidence;
      if (rawConfidence is num) {
        parsedConfidence = rawConfidence.toDouble();
        if (parsedConfidence <= 1) parsedConfidence *= 100;
      } else if (rawConfidence != null) {
        parsedConfidence = double.tryParse(rawConfidence.toString());
        if (parsedConfidence != null && parsedConfidence <= 1) {
          parsedConfidence *= 100;
        }
      }

      final rawAdvice = data['advice'] ?? data['treatment'] ?? data['details'];
      final parsedAdvice = rawAdvice is Map
          ? Map<String, dynamic>.from(rawAdvice)
          : <String, dynamic>{};

      if (mounted) {
        setState(() {
          diseaseName = predicted.toString();
          confidence = parsedConfidence;
          advice = parsedAdvice;
          warning = data['warning']?.toString() ?? 'AI result is a preliminary indication. Confirm the diagnosis with a local agriculture expert before treatment.';
        });
      }
    } catch (e) {
      showMessage('Disease analysis failed: $e');
    } finally {
      if (mounted) setState(() => isAnalyzing = false);
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  String _prettyLabel(String key) {
    return key
        .replaceAll('_', ' ')
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

  Widget _adviceSection(String title, dynamic value) {
    if (value == null || value.toString().trim().isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value.toString(),
            style: const TextStyle(fontSize: 14, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _resultCard() {
    if (diseaseName == null) return const SizedBox.shrink();

    final hiddenKeys = {'crop', 'type', 'disease_name'};
    final adviceWidgets = advice.entries
        .where(
          (entry) =>
              !hiddenKeys.contains(entry.key) &&
              entry.value != null &&
              entry.value.toString().trim().isNotEmpty,
        )
        .map((entry) => _adviceSection(_prettyLabel(entry.key), entry.value))
        .toList();

    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primaryGreen),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.health_and_safety, color: primaryGreen),
              SizedBox(width: 8),
              Text(
                'Analysis Result',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            diseaseName!,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),
          if (confidence != null) ...[
            const SizedBox(height: 6),
            Text('Model confidence: ${confidence!.toStringAsFixed(2)}%'),
          ],
          if (adviceWidgets.isNotEmpty) ...[
            const Divider(height: 24),
            ...adviceWidgets,
          ],
          if (warning != null) ...[
            const Divider(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, color: Colors.orange),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    warning!,
                    style: const TextStyle(fontSize: 12, height: 1.4),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Plant Doctor')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.local_florist, size: 65, color: primaryGreen),
            const SizedBox(height: 12),
            const Text(
              'Crop Disease Detection',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Take a picture or upload a crop leaf image.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 22),
            Container(
              height: 260,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: primaryGreen),
              ),
              child: selectedImage == null
                  ? const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_a_photo, size: 60, color: Colors.green),
                        SizedBox(height: 12),
                        Text('No image selected'),
                      ],
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(selectedImage!, fit: BoxFit.contain),
                    ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: isAnalyzing
                  ? null
                  : () => pickImage(ImageSource.camera),
              icon: const Icon(Icons.camera_alt),
              label: const Text('Take Photo'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(14),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: isAnalyzing
                  ? null
                  : () => pickImage(ImageSource.gallery),
              icon: const Icon(Icons.photo_library),
              label: const Text('Choose from Gallery'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(14),
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: selectedImage == null || isAnalyzing
                  ? null
                  : analyzeCrop,
              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
              child: isAnalyzing
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text('Analyzing leaf...'),
                      ],
                    )
                  : const Text('Analyze Crop'),
            ),
            if (analysisMessage != null)
              Container(
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.warning_amber, color: Colors.deepOrange),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        analysisMessage!,
                        style: const TextStyle(fontSize: 14, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            _resultCard(),
            const SizedBox(height: 14),
            const Text(
              'For guidance only. Confirm disease identification with an agricultural expert before applying any treatment.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// FARMING PAGE

class FarmingPage extends StatelessWidget {
  const FarmingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farming Services')),
      body: const Center(
        child: Text(
          'Your farming tools and services will appear here.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

// PROFILE PAGE

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 45,
              backgroundColor: primaryGreen,
              child: Icon(Icons.person, color: Colors.white, size: 50),
            ),
            SizedBox(height: 15),
            Text(
              'AgriSmart AI Farmer',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Your smart farming companion'),
          ],
        ),
      ),
    );
  }
}

// OTHER FEATURE SCREENS

class FeatureScreen extends StatelessWidget {
  final String title;

  const FeatureScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            '$title module is under development.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
