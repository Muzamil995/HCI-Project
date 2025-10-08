
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,
body: SafeArea(
child: SingleChildScrollView(
child: Column(
children: [
// Green Header
Container(
width: double.infinity,
padding:
const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
decoration: const BoxDecoration(
color: Colors.green,
borderRadius: BorderRadius.only(
bottomLeft: Radius.circular(20),
bottomRight: Radius.circular(20),
),
),
child: Row(
children: [
GestureDetector(
onTap: () {
Navigator.pop(context);
},
child: const Icon(Icons.arrow_back,
color: Colors.white, size: 26),
),
const SizedBox(width: 12),
const Text(
'Calendar',
style: TextStyle(
color: Colors.white,
fontSize: 22,
fontWeight: FontWeight.bold,
),
),
],
),
),

const SizedBox(height: 20),

// Month Navigation
Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
_arrowButton(Icons.arrow_back_ios),
const Text(
'October 2025',
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: Colors.black87,
),
),
_arrowButton(Icons.arrow_forward_ios),
],
),
),

const SizedBox(height: 16),

// Calendar Grid
Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),
child: Container(
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
boxShadow: [
BoxShadow(
color: Colors.grey.withOpacity(0.2),
blurRadius: 8,
offset: const Offset(0, 4),
),
],
),
padding: const EdgeInsets.all(16),
child: Column(
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: const [
Text('Sun'),
Text('Mon'),
Text('Tue'),
Text('Wed'),
Text('Thu'),
Text('Fri'),
Text('Sat'),
],
),
const SizedBox(height: 12),

// Dates with dots
Column(
children: [
_weekRow(['', '', '1', '2', '3', '4', '5'],
dots: [2, 3, 4]),
_weekRow(['6', '7', '8', '9', '10', '11', '12'],
dots: [0, 3, 5],
colors: [
Colors.green,
Colors.green,
Colors.green,
Colors.yellow,
Colors.green,
Colors.green,
Colors.yellow
]),
_weekRow(
['13', '14', '15', '16', '17', '18', '19']),
_weekRow(
['20', '21', '22', '23', '24', '25', '26']),
_weekRow(
['27', '28', '29', '30', '31', '', '']),
],
),
],
),
),
),

const SizedBox(height: 20),

// Legend Section
Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),
child: Container(
width: double.infinity,
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
boxShadow: [
BoxShadow(
color: Colors.grey.withOpacity(0.2),
blurRadius: 8,
offset: const Offset(0, 4),
),
],
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: const [
Text(
'Legend',
style: TextStyle(
fontWeight: FontWeight.bold,
fontSize: 16,
color: Colors.black87),
),
SizedBox(height: 12),
_legendItem(Colors.green,
'Good Level (70-140 mg/dL)'),
SizedBox(height: 8),
_legendItem(
Colors.orange, 'Warning (140-180 mg/dL)'),
SizedBox(height: 8),
_legendItem(
Colors.red, 'Alert (<70 or >180 mg/dL)'),
],
),
),
),
],
),
),
),
);
}

Widget _arrowButton(IconData icon) {
return Container(
height: 36,
width: 36,
decoration: BoxDecoration(
color: Colors.grey[100],
borderRadius: BorderRadius.circular(10),
),
child: Icon(icon, size: 18, color: Colors.black54),
);
}

static Widget _weekRow(List<String> days,
{List<int>? dots, List<Color>? colors}) {
return Padding(
padding: const EdgeInsets.symmetric(vertical: 6),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: List.generate(days.length, (index) {
String day = days[index];
Color? dotColor;

// ✅ FIXED LINE BELOW
if (dots != null && colors != null && index < colors.length) {
dotColor = colors[index];
}

return SizedBox(
width: 30,
child: Column(
children: [
Text(day,
style: TextStyle(
color: day.isEmpty ? Colors.transparent : Colors.black)),
if (day.isNotEmpty && dotColor != null)
Padding(
padding: const EdgeInsets.only(top: 3),
child: Icon(Icons.circle, size: 8, color: dotColor),
)
else if (day.isNotEmpty)
const SizedBox(height: 11),
],
),
);
}),
),
);
}

}

class _legendItem extends StatelessWidget {
final Color color;
final String text;
const _legendItem(this.color, this.text);

@override
Widget build(BuildContext context) {
return Row(
children: [
Icon(Icons.circle, color: color, size: 14),
const SizedBox(width: 8),
Text(
text,
style: const TextStyle(fontSize: 14, color: Colors.black87),
),
],
);
}
}