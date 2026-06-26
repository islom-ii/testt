import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('О нас'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Image.network(
              'https://n1s1.hsmedia.ru/2e/04/09/2e04093d31e312864baf87e0b0d28565/1200x630_0xac120003_1919290891651772121.jpeg',
              
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            const Text(
              'О группе TWICE',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'TWICE — это южнокорейская гёрл-группа, созданная компанией JYP Entertainment. Они дебютировали в 2015 году и с тех пор стали одной из наиболее успешных групп K-pop с многочисленными хитами и международными турами Группа постоянно развивается: если в начале карьеры у них были более «милые» концепции, то со временем образы стали зрелее и увереннее, при этом сохранилась та самая искренность и энергия. TWICE также активно выпускают релизы на японском языке и развивают японский юнит MISAMO (Момо, Сана, Мина). ',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
