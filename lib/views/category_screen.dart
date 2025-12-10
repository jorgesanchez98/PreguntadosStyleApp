// lib/views/category_screen.dart
if (snapshot.hasError) {
return Center(child: Text('Error: ${snapshot.error}'));
}


final categories = snapshot.data ?? [];


if (categories.isEmpty) {
return const Center(child: Text('No categories found'));
}


return ListView.builder(
itemCount: categories.length,
padding: const EdgeInsets.all(12),
itemBuilder: (context, index) {
final c = categories[index];
return Padding(
padding: const EdgeInsets.symmetric(vertical: 6),
child: ElevatedButton(
style: ElevatedButton.styleFrom(
padding: const EdgeInsets.symmetric(vertical: 18),
backgroundColor: const Color(0xFF4993FA),
),
onPressed: () async {
// Fetch questions and then navigate to your existing QuizScreen
final questions = await repo.getQuestionsByCategory(c.id);


// Build optionsList like your old code used to (list of options arrays)
final optionsList = questions.map((q) => q.options).toList();


Navigator.push(
context,
MaterialPageRoute(
builder: (context) => QuizScreen(
questionlenght: questions,
optionsList: optionsList,
topicType: c.name,
),
),
);
},
child: Align(
alignment: Alignment.centerLeft,
child: Text(
c.name,
style: const TextStyle(fontSize: 18, color: Colors.white),
),
),
),
);
},
);
},
),
);
}
}