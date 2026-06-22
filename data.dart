// lib/models/data.dart
import 'article.dart';

final List<Article> sampleArticles = [
  Article(
    id: '1',
    title: "Umma University Launches Kenya's First AI-Powered Academic Research Portal",
    subtitle:
        'The new platform gives students and faculty real-time access to over 2 million peer-reviewed journals and AI-assisted citation tools — entirely free.',
    body: '''Umma University has officially launched what officials are calling the first AI-powered academic research portal at a Kenyan university — a milestone that could reshape how students and lecturers across the country access scholarly literature.

The platform, developed over 14 months in partnership with three Nairobi-based technology firms, provides authenticated access to more than 2 million peer-reviewed journals, conference papers, and academic theses. An integrated AI assistant can generate citation suggestions, summarise lengthy papers, and flag related work — all within the browser.

"We have been watching institutions in Europe and North America roll out tools like this for years," said Dr. Halima Abdi, Director of Academic Affairs. "Today, Umma closes that gap. Every student with a registration number has access — no subscription fees, no paywalls."

The portal is accessible from any device with a university login. Students in the Faculty of Computer Science, who piloted the system last semester, reported a measurable reduction in time spent sourcing references — from an average of 4.2 hours per assignment to under 45 minutes.''',
    author: 'Aisha Wanjiku',
    section: 'Academics',
    publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
    readMinutes: 4,
    imageColor: '0F3460',
  ),
  Article(
    id: '2',
    title: 'Student Council Votes to Extend Library Hours Through Finals Season',
    subtitle: 'The motion passed 14–3. Library now open until 2 a.m. daily, June 25 through July 12.',
    body: '''The Umma University Student Council passed a motion on Thursday evening to extend library operating hours during the upcoming final examinations period.

The vote, which concluded 14–3, means the main library on Block C will remain open until 2 a.m. daily between June 25 and July 12. Study rooms will also be available on a first-come, first-served basis, with no bookings required after 10 p.m.

Student Council President Yasmin Abdi said the change was driven directly by student petitions. "Hundreds of students signed. The data was clear — people need the space at night," she told Campus Times.

Library management confirmed that security staff will be increased during the extended hours and that quiet study floors will remain strictly enforced.''',
    author: 'Khalid Mwangi',
    section: 'Student Life',
    publishedAt: DateTime.now().subtract(const Duration(hours: 3)),
    readMinutes: 3,
    imageColor: '0D6E6E',
  ),
  Article(
    id: '3',
    title: 'Umma FC Advance to East Africa Inter-University Championship Finals',
    subtitle: 'A 3–1 victory over KU Falcons secures the club\'s first cup finals berth in six years.',
    body: '''Umma University's football club, Umma FC, have qualified for the East Africa Inter-University Championship final after a commanding 3–1 win over Kenyatta University Falcons on Wednesday afternoon.

Goals from striker Hassan Yusuf (2) and midfielder Abdi Farah sealed the result before a crowd of over 800 at the university grounds. The Falcons pulled one back in the 78th minute, but Umma's defence held firm.

Head coach Moses Kariuki praised his squad's discipline. "We have been building to this moment all season. The boys believed, and tonight they showed it," he said.

Umma FC will face the University of Nairobi Giants in the final, scheduled for July 5 at Kasarani Stadium. Tickets will be available through the Campus Times app.''',
    author: 'Sadia Omondi',
    section: 'Sports',
    publishedAt: DateTime.now().subtract(const Duration(hours: 5)),
    readMinutes: 3,
    imageColor: '4A0E0E',
  ),
  Article(
    id: '4',
    title: 'Year-One Students Build a Fintech Startup Serving 40 Businesses',
    subtitle: 'Three CS students from Garissa are already processing mobile payments before finishing semester two.',
    body: '''Three first-year computer science students at Umma University have built a mobile payments platform that is already being used by 40 small businesses in Nairobi's Eastleigh market — and they haven't yet completed their second semester.

Farah Abdullahi, Nasrin Wario, and Bilal Hassan launched UmmaVault in March as a group project for their Introduction to Software Engineering course. Within a month, local shop owners began asking to use it for real transactions.

The platform processes M-Pesa and card payments, generates digital receipts, and provides basic sales analytics — all for a flat fee of Ksh 500 per month per merchant.

"We built what we wished existed. The project rubric asked for a working prototype. We just didn't stop there," said Farah. Their supervisor, Dr. Yusuf Abdi, nominated the team for the university's Student Innovation Award.''',
    author: 'James Otieno',
    section: 'Features',
    publishedAt: DateTime.now().subtract(const Duration(hours: 20)),
    readMinutes: 5,
    imageColor: '1A3A1A',
  ),
  Article(
    id: '5',
    title: 'Why the Cafeteria Redesign Is About More Than Just Food',
    subtitle: 'A student essay on community, identity, and the politics of shared campus spaces.',
    body: '''When the university announced last month that the main cafeteria would be redesigned over the summer break, most of the conversation focused on menus and queuing times. That's understandable. But I think we're missing the bigger picture.

Shared dining spaces are among the most democratic places on a university campus. They are where first-year students from Mombasa sit across from postgraduate researchers from Kisumu. Where students who would never otherwise meet find common ground over tea and mandazi.

Design choices carry meaning. A cafeteria that pushes students toward individual booths and screen-facing seats is making a statement about what university life should look like. I'd argue it should look like conversation.

The redesign committee is currently collecting student input. Please fill in the survey — the link is on the university portal. What we decide for that room shapes how we understand ourselves as a community.''',
    author: 'Fatuma Hassan',
    section: 'Opinion',
    publishedAt: DateTime.now().subtract(const Duration(days: 1)),
    readMinutes: 4,
    imageColor: '1A1A4A',
  ),
  Article(
    id: '6',
    title: 'ICT Dept. Wins Ksh 5M Hackathon Grant from Safaricom Foundation',
    subtitle: 'Funds will support three new student innovation labs opening before the end of the year.',
    body: '''The Umma University Information and Communications Technology Department has been awarded a Ksh 5 million grant by the Safaricom Foundation following its winning entry at the National University Hackathon held in Nairobi last weekend.

The department's team — comprising five final-year students and two faculty members — built a low-bandwidth telemedicine platform designed for rural community health workers. The solution impressed judges for its offline capability and integration with NHIF records.

Department Chair Dr. Amina Osei confirmed the funds will be used to establish three student-run innovation labs, each equipped with development workstations, 3D printers, and IoT prototyping kits.

"This is exactly the kind of outcome we built this department to produce," Dr. Osei said. The labs are expected to open before December.''',
    author: 'Campus Times Staff',
    section: 'Campus News',
    publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
    readMinutes: 3,
    imageColor: '3D1A00',
  ),
];

final List<Map<String, String>> todayEvents = [
  {'time': '9:00 AM – 4:00 PM', 'title': 'Annual Science Fair — Block D Grounds'},
  {'time': '11:00 AM', 'title': 'MBA Open Day — Senate Building'},
  {'time': '3:00 PM', 'title': 'Debate Club Finals — Main Hall'},
  {'time': '8:00 PM', 'title': 'Evening Tarawih Lectures — Mosque Annex'},
];

final List<String> navSections = [
  'Home', 'Campus', 'Academics', 'Student Life', 'Sports', 'Opinion', 'Events',
];
