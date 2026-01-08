import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Khmer & English Fonts',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'អក្សរខ្មែរ និង English',
          style: TextStyle(
            fontFamily: 'Moul',
            fontSize: 20,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image 1 - Khmer Culture
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple.shade300, Colors.blue.shade300],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(Icons.image, size: 64, color: Colors.white),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // Khmer Fonts Section
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.purple.shade50,
              child: const Text(
                '📝 ប្រភេទអក្សរខ្មែរ (Khmer Fonts)',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildFontExample(
              '១. សួស្តី ជំរាបសួរ',
              'Battambang',
              Colors.red.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '២. សួស្តី ជំរាបសួរ',
              'Kantumruy',
              Colors.blue.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '៣. សួស្តី ជំរាបសួរ',
              'Chenla',
              Colors.green.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '៤. សួស្តី ជំរាបសួរ',
              'Moul',
              Colors.orange.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '៥. សួស្តី ជំរាបសួរ',
              'Moulpali',
              Colors.purple.shade50,
            ),

            const SizedBox(height: 40),
            const Divider(thickness: 2),
            const SizedBox(height: 20),

            // Hero Image 2 - Typography/Design
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.orange.shade300, Colors.pink.shade300],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(Icons.text_fields,
                          size: 64, color: Colors.white),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // English Fonts Section
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.orange.shade50,
              child: const Text(
                '📝 English Font Styles',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildFontExample(
              '1. Hello Flutter',
              'Poppins',
              Colors.red.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '2. Hello Flutter',
              'Inter',
              Colors.blue.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '3. Hello Flutter',
              'Montserrat',
              Colors.green.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '4. Hello Flutter',
              'OpenSans',
              Colors.orange.shade50,
            ),
            const SizedBox(height: 12),

            _buildFontExample(
              '5. Hello Flutter',
              'Roboto',
              Colors.purple.shade50,
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  static Widget _buildFontExample(
      String text, String fontFamily, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: fontFamily,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '- $fontFamily',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
