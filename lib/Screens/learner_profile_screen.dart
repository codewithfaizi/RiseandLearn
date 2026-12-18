
import 'package:flutter/material.dart';

class LearnerProfileScreen extends StatefulWidget {
  const LearnerProfileScreen({super.key});

  @override
  State<LearnerProfileScreen> createState() =>
      _LearnerProfileScreenState();
}

class _LearnerProfileScreenState extends State<LearnerProfileScreen> {
  final TextEditingController nameController = TextEditingController();

  int? selectedAge;
  String selectedAvatar = 'Owl';
  String selectedLanguage = 'English';

  final List<String> avatars = [
    'Owl',
    'Fox',
    'Bear',
    'Rabbit',
  ];

  final List<IconData> avatarIcons = [
    Icons.smart_toy,
    Icons.pets,
    Icons.emoji_nature,
    Icons.cruelty_free,
  ];

  final List<String> interests = [
    'Animals',
    'Food',
    'Colors',
    'Numbers',
    'Music',
    'Stories',
  ];

  final Set<String> selectedInterests = {};

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void createProfile() {
    if (nameController.text.trim().isEmpty) {
      showMessage('Please enter the learner\'s name.');
      return;
    }

    if (selectedAge == null) {
      showMessage('Please select the learner\'s age.');
      return;
    }

    if (selectedInterests.isEmpty) {
      showMessage('Please select at least one interest.');
      return;
    }

    showMessage('Learner profile completed! Backend will be connected later.');
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF5B7CFA);

    return Scaffold(
      backgroundColor: const Color(0xFFEAF8FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEAF8FF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Learner Profile',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Center(
                child: Image.asset(
                  'assets/images/rise_and_learn_logo.png',
                  height: 115,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 15),

              const Center(
                child: Text(
                  'Create Learner Profile',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263B70),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Center(
                child: Text(
                  'Let\'s set up your child\'s learning space!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Learner\'s Name',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 9),

              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: 'Enter child\'s name',
                  prefixIcon: const Icon(Icons.person_outline),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Learner\'s Age',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 9),

              DropdownButtonFormField<int>(
                value: selectedAge,
                decoration: InputDecoration(
                  hintText: 'Select age',
                  prefixIcon: const Icon(Icons.cake_outlined),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: List.generate(13, (index) => index + 4)
                    .map((age) {
                  return DropdownMenuItem<int>(
                    value: age,
                    child: Text('$age years'),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedAge = value;
                  });
                },
              ),

              const SizedBox(height: 25),

              const Text(
                'Choose an Avatar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(avatars.length, (index) {
                  final avatar = avatars[index];
                  final isSelected = selectedAvatar == avatar;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAvatar = avatar;
                      });
                    },
                    child: Container(
                      width: 68,
                      height: 78,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFDCE5FF)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? primaryBlue
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            avatarIcons[index],
                            size: 30,
                            color: primaryBlue,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            avatar,
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 25),

              const Text(
                'Learning Language',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 9),

              DropdownButtonFormField<String>(
                value: selectedLanguage,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.language),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: ['English', 'Urdu', 'Both']
                    .map((language) {
                  return DropdownMenuItem<String>(
                    value: language,
                    child: Text(language),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedLanguage = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 25),

              const Text(
                'Learning Interests',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Choose the topics your child enjoys.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 9,
                runSpacing: 9,
                children: interests.map((interest) {
                  final isSelected =
                      selectedInterests.contains(interest);

                  return FilterChip(
                    label: Text(interest),
                    selected: isSelected,
                    selectedColor: const Color(0xFFDCE5FF),
                    checkmarkColor: primaryBlue,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          selectedInterests.add(interest);
                        } else {
                          selectedInterests.remove(interest);
                        }
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: createProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Create Learner Profile',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
