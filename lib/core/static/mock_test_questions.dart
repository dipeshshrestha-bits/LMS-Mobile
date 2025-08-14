import 'package:lms_mobile/model/mock_model/mock_test_model.dart';

final quizList = [
  QuizModel(
    image: "assets/books.png",
    quizTitle: 'App Development',
    questions: [
      QuestionModel(
        questionText:
            'Which language is primarily used for developing Android apps?',
        options: ['Swift', 'Kotlin', 'JavaScript', 'C#'],
        correctAnswerIndex: 1,
        description:
            'Kotlin is the official language for Android app development, although Java is also widely used.',
      ),
      QuestionModel(
        questionText: 'What is Flutter?',
        options: [
          'A database system',
          'A programming language',
          'A UI toolkit for building cross-platform apps',
          'An operating system',
        ],
        correctAnswerIndex: 2,
        description:
            'Flutter is an open-source UI toolkit by Google for building natively compiled applications for mobile, web, and desktop from a single codebase.',
      ),
      QuestionModel(
        questionText: 'Which programming language does Flutter use?',
        options: ['Java', 'Kotlin', 'Dart', 'Python'],
        correctAnswerIndex: 2,
        description:
            'Flutter uses the Dart programming language, which was also developed by Google.',
      ),
      QuestionModel(
        questionText:
            'What is the main purpose of a “StatefulWidget” in Flutter?',
        options: [
          'To display images',
          'To create a fixed layout',
          'To manage and update UI based on state changes',
          'To store user data permanently',
        ],
        correctAnswerIndex: 2,
        description:
            'A StatefulWidget is used when the UI can change dynamically during runtime based on the app state.',
      ),
      QuestionModel(
        questionText: 'Which platform is used to publish Android apps?',
        options: ['App Store', 'Google Cloud', 'Firebase', 'Google Play Store'],
        correctAnswerIndex: 3,
        description:
            'Android apps are published and distributed through the Google Play Store.',
      ),
      QuestionModel(
        questionText: 'What is an IDE commonly used for Flutter development?',
        options: ['Eclipse', 'Visual Studio', 'Android Studio', 'NetBeans'],
        correctAnswerIndex: 2,
        description:
            'Android Studio, along with plugins for Flutter and Dart, is one of the most popular IDEs used for Flutter app development.',
      ),
      QuestionModel(
        questionText: 'Which file contains the metadata of a Flutter app?',
        options: [
          'main.dart',
          'pubspec.yaml',
          'build.gradle',
          'AndroidManifest.xml',
        ],
        correctAnswerIndex: 1,
        description:
            'The pubspec.yaml file contains metadata about the Flutter app, such as its name, version, dependencies, and assets.',
      ),
      QuestionModel(
        questionText: 'What is the purpose of “hot reload” in Flutter?',
        options: [
          'To restart the app',
          'To recompile the code from scratch',
          'To update the app UI without restarting the app',
          'To increase app performance',
        ],
        correctAnswerIndex: 2,
        description:
            'Hot reload allows developers to quickly see changes in the UI without restarting the entire application.',
      ),
      QuestionModel(
        questionText:
            'Which widget is used in Flutter to create scrollable lists?',
        options: ['Row', 'Column', 'ListView', 'Stack'],
        correctAnswerIndex: 2,
        description:
            'ListView is a scrollable list of widgets in Flutter and is commonly used to show dynamic or large lists.',
      ),
      QuestionModel(
        questionText:
            'Which database is commonly used for local data storage in Flutter apps?',
        options: ['MongoDB', 'SQLite', 'MySQL', 'Oracle'],
        correctAnswerIndex: 1,
        description:
            'SQLite is a lightweight database commonly used in mobile apps for local data storage. In Flutter, packages like sqflite are often used to interact with it.',
      ),
    ],

  ),
  QuizModel(
    image: "assets/career.png",
    quizTitle: "Graphic Designing",
    questions: [
      QuestionModel(
        questionText: 'What is the primary purpose of graphic design?',
        options: [
          'To make websites load faster',
          'To visually communicate ideas and messages',
          'To write programming code',
          'To increase internet speed',
        ],
        correctAnswerIndex: 1,
        description:
            'Graphic design is the art of visually communicating ideas, messages, and information through elements like typography, color, and imagery.',
      ),
      QuestionModel(
        questionText:
            'Which software is most commonly used for raster image editing?',
        options: ['Adobe Illustrator', 'Adobe Photoshop', 'CorelDRAW', 'Figma'],
        correctAnswerIndex: 1,
        description:
            'Adobe Photoshop is widely used for editing raster (pixel-based) images such as photos and digital artwork.',
      ),
      QuestionModel(
        questionText: 'Which color model is primarily used for print design?',
        options: ['RGB', 'CMYK', 'HEX', 'HSB'],
        correctAnswerIndex: 1,
        description:
            'CMYK (Cyan, Magenta, Yellow, Black) is the standard color model used in print materials.',
      ),
      QuestionModel(
        questionText: 'What does DPI stand for in graphic design?',
        options: [
          'Dots Per Inch',
          'Design Per Interface',
          'Data Point Index',
          'Display Pixel Intensity',
        ],
        correctAnswerIndex: 0,
        description:
            'DPI stands for Dots Per Inch and refers to the resolution of a printed image. Higher DPI results in sharper prints.',
      ),
      QuestionModel(
        questionText:
            'Which of the following is a vector-based graphic software?',
        options: ['Adobe Photoshop', 'GIMP', 'Adobe Illustrator', 'Pixlr'],
        correctAnswerIndex: 2,
        description:
            'Adobe Illustrator is a vector-based design tool used to create scalable graphics like logos and illustrations.',
      ),
      QuestionModel(
        questionText:
            'Which font type is best suited for body text in long documents?',
        options: ['Serif', 'Script', 'Display', 'Decorative'],
        correctAnswerIndex: 0,
        description:
            'Serif fonts, such as Times New Roman, are easier to read in large blocks of text and are commonly used for body content.',
      ),
      QuestionModel(
        questionText:
            'What principle of design helps create a sense of motion and guides the viewer’s eye?',
        options: ['Contrast', 'Balance', 'Rhythm', 'Unity'],
        correctAnswerIndex: 2,
        description:
            'Rhythm creates a visual tempo and guides the viewer’s eye across the design, giving it a sense of motion.',
      ),
      QuestionModel(
        questionText:
            'Which file format is best for saving transparent images?',
        options: ['JPG', 'GIF', 'TIFF', 'PNG'],
        correctAnswerIndex: 3,
        description:
            'PNG (Portable Network Graphics) supports transparent backgrounds and is commonly used for web graphics and logos.',
      ),
      QuestionModel(
        questionText: 'What is the “Golden Ratio” in design?',
        options: [
          'A type of filter used in editing',
          'A color correction technique',
          'A mathematical ratio for aesthetically pleasing compositions',
          'A type of file compression',
        ],
        correctAnswerIndex: 2,
        description:
            'The Golden Ratio is a mathematical ratio (approximately 1:1.618) often used in design and art to create visually pleasing compositions.',
      ),
      QuestionModel(
        questionText:
            'Which of these tools is primarily used for UI/UX design?',
        options: ['CorelDRAW', 'Canva', 'Figma', 'Paint'],
        correctAnswerIndex: 2,
        description:
            'Figma is a collaborative, cloud-based design tool primarily used for UI/UX design, prototyping, and wireframing.',
      ),
    ],
  ),

  QuizModel(
    image: "assets/demo1.jpg",
    quizTitle: "Mern Stack",
    questions: [
      QuestionModel(
        questionText: 'What does MERN stand for?',
        options: [
          'Mongo, Ember, React, Node',
          'Mongo, Express, React, Node',
          'Mongo, Express, Redux, Node',
          'MySQL, Express, React, Node',
        ],
        correctAnswerIndex: 1,
        description:
            'MERN stands for MongoDB, Express.js, React.js, and Node.js — a popular stack for full-stack JavaScript development.',
      ),
      QuestionModel(
        questionText: 'Which part of the MERN stack handles the frontend?',
        options: ['MongoDB', 'Node.js', 'Express.js', 'React.js'],
        correctAnswerIndex: 3,
        description:
            'React.js is used to build user interfaces and handle the frontend in a MERN stack application.',
      ),
      QuestionModel(
        questionText: 'What is MongoDB primarily used for in the MERN stack?',
        options: [
          'Styling webpages',
          'Managing server routes',
          'Storing and retrieving data',
          'Rendering frontend components',
        ],
        correctAnswerIndex: 2,
        description:
            'MongoDB is a NoSQL database used to store and manage application data in the MERN stack.',
      ),
      QuestionModel(
        questionText: 'Which HTTP method is typically used to update data?',
        options: ['GET', 'POST', 'DELETE', 'PUT'],
        correctAnswerIndex: 3,
        description:
            'PUT is the HTTP method used to update existing data on the server.',
      ),
      QuestionModel(
        questionText: 'What role does Express.js play in the MERN stack?',
        options: [
          'It’s a database',
          'It’s a frontend framework',
          'It handles server-side logic and APIs',
          'It is used for styling components',
        ],
        correctAnswerIndex: 2,
        description:
            'Express.js is a backend web application framework for Node.js, used to build APIs and handle routing.',
      ),
      QuestionModel(
        questionText: 'Which hook in React is used to handle component state?',
        options: ['useRef()', 'useContext()', 'useState()', 'useEffect()'],
        correctAnswerIndex: 2,
        description:
            'The useState() hook allows you to add and manage state in functional React components.',
      ),
      QuestionModel(
        questionText: 'Which MongoDB method is used to retrieve documents?',
        options: ['get()', 'retrieve()', 'find()', 'search()'],
        correctAnswerIndex: 2,
        description:
            'The find() method in MongoDB is used to query and retrieve documents from a collection.',
      ),
      QuestionModel(
        questionText:
            'How is data usually sent from frontend to backend in MERN apps?',
        options: [
          'Through WebSockets',
          'Through HTTP requests (like fetch or axios)',
          'Through SQL',
          'Through Firebase',
        ],
        correctAnswerIndex: 1,
        description:
            'Frontend apps typically send data to the backend using HTTP requests via libraries like fetch or axios.',
      ),
      QuestionModel(
        questionText:
            'Which Node.js module is commonly used to handle file paths?',
        options: ['fs', 'url', 'path', 'http'],
        correctAnswerIndex: 2,
        description:
            'The "path" module in Node.js is used to work with file and directory paths.',
      ),
      QuestionModel(
        questionText: 'What is JSX in React?',
        options: [
          'A database query language',
          'A server framework',
          'A syntax extension for writing HTML in JavaScript',
          'A styling language',
        ],
        correctAnswerIndex: 2,
        description:
            'JSX (JavaScript XML) is a syntax extension that allows you to write HTML-like code within JavaScript in React components.',
      ),
    ],
  ),

  QuizModel(
    image: "assets/demo2.jpg",
    quizTitle: "Cyber Security",
    questions: [
      QuestionModel(
        questionText: 'What does cyber security refer to?',
        options: [
          'The process of increasing internet speed',
          'Protecting data and systems from unauthorized access',
          'Updating computer software',
          'Improving mobile networks',
        ],
        correctAnswerIndex: 1,
        description:
            'Cyber security is the practice of protecting systems, networks, and data from digital attacks, unauthorized access, or damage.',
      ),
      QuestionModel(
        questionText:
            'Which of the following is a good password management practice?',
        options: [
          'Using the same password for every account',
          'Using easy-to-guess passwords',
          'Using complex and unique passwords for each account',
          'Writing passwords on paper',
        ],
        correctAnswerIndex: 2,
        description:
            'Using complex passwords (with letters, numbers, and special characters) and having a unique password for each account is the safest practice.',
      ),
      QuestionModel(
        questionText: 'What is a phishing attack?',
        options: [
          'An attack that crashes your web browser',
          'An attempt to steal information via fake emails or messages',
          'A hardware destruction attack',
          'A way to slow down internet speed',
        ],
        correctAnswerIndex: 1,
        description:
            'Phishing is a type of cyber attack where attackers impersonate trustworthy sources through emails or messages to steal sensitive information.',
      ),
      QuestionModel(
        questionText: 'Which of these is an example of malware?',
        options: ['Firewall', 'Antivirus', 'Ransomware', 'VPN'],
        correctAnswerIndex: 2,
        description:
            'Ransomware is a type of malware that encrypts a user’s data and demands payment to restore access.',
      ),
      QuestionModel(
        questionText: 'What is the function of a firewall?',
        options: [
          'Speeding up your internet',
          'Protecting against unauthorized access to or from a network',
          'Deleting all viruses',
          'Backing up your files',
        ],
        correctAnswerIndex: 1,
        description:
            'A firewall is a security system that monitors and controls incoming and outgoing network traffic based on predetermined security rules.',
      ),
      QuestionModel(
        questionText:
            'What does 2FA (Two-Factor Authentication) add to your account?',
        options: [
          'A second password',
          'A backup email',
          'An extra layer of security',
          'A public profile',
        ],
        correctAnswerIndex: 2,
        description:
            'Two-Factor Authentication adds an extra layer of security by requiring a second verification step (like a code sent to your phone) after entering your password.',
      ),
      QuestionModel(
        questionText: 'Which one is considered a strong password?',
        options: ['123456', 'password', 'John1990', 'S#8g!zLp@1'],
        correctAnswerIndex: 3,
        description:
            'A strong password includes a mix of uppercase and lowercase letters, numbers, and special characters, making it hard to guess or crack.',
      ),
      QuestionModel(
        questionText:
            'What should you do if you receive a suspicious email with a link?',
        options: [
          'Click the link to see what it is',
          'Reply to the sender',
          'Ignore or delete the email',
          'Forward it to friends',
        ],
        correctAnswerIndex: 2,
        description:
            'Suspicious emails should be ignored or deleted. Clicking unknown links can lead to phishing or malware attacks.',
      ),
      QuestionModel(
        questionText:
            'What is the main goal of a Denial-of-Service (DoS) attack?',
        options: [
          'Steal usernames and passwords',
          'Destroy user data',
          'Shut down a system by overwhelming it with traffic',
          'Encrypt files and demand ransom',
        ],
        correctAnswerIndex: 2,
        description:
            'A Denial-of-Service (DoS) attack overwhelms a system or network with traffic to make it unavailable to users.',
      ),
      QuestionModel(
        questionText: 'Why is it important to keep your software updated?',
        options: [
          'To increase the size of the software',
          'To make your device slower',
          'To fix security vulnerabilities and bugs',
          'To change the color of the interface',
        ],
        correctAnswerIndex: 2,
        description:
            'Software updates often contain security patches that fix vulnerabilities hackers might exploit. Keeping software updated is key to staying secure.',
      ),
    ],
  ),

  QuizModel(
    image: "assets/dipesh.jpg",
    quizTitle: "Dipesh Shrestha",
    questions: [
      QuestionModel(
        questionText: 'What is Dipesh favourite Nickname',
        options: ['Ghaney', 'Kodey', 'Idiot', 'Dipesh'],
        correctAnswerIndex: 2,
        description:
            'Dipesh feels touching the heart while called him as Idiot',
      ),
      QuestionModel(
        questionText: 'Which of the following is a bike of Dipesh',
        options: [
          'Pulsar NS 200',
          'FZ Version 3.0 bs4',
          'FZ Version 3.0 bs6',
          'FZ Version 2.0 bs4',
        ],
        correctAnswerIndex: 1,
        description: 'Dipesh is currently riding Fz version 3.0 bs4',
      ),
      QuestionModel(
        questionText: 'Which of following is favourite jatra of Dipesh',
        options: ['Lakhey', 'Indra Jatra', 'Gai Jatra', 'Ropai Jatra'],
        correctAnswerIndex: 3,
        description:
            'Dipesh like Ropai jatra because he loves the instrument that are played in that Jatra',
      ),
      QuestionModel(
        questionText: 'When did Dipesh completed his class 12',
        options: ['2020', '2021', '2022', '2025'],
        correctAnswerIndex: 2,
        description:
            'Dipesh passed his class 12 from Gandaki Boarding School in 2022 AD',
      ),
      QuestionModel(
        questionText: 'Which Laptop is used by Dipesh',
        options: ['Acer', 'Dell', 'Hp', 'Apple'],
        correctAnswerIndex: 2,
        description: 'Dipesh is currently using Hp victus 15.',
      ),
      QuestionModel(
        questionText: 'In which year Dipesh is currently Reading',
        options: [
          'Bachelor 1st year',
          'Bachelor 2nd year',
          'Bachelor 3rd year',
          'Bachelor 4th year',
        ],
        correctAnswerIndex: 1,
        description:
            'Dipesh is currently reading BSC.CSIT in MAC in Second year',
      ),
      QuestionModel(
        questionText: 'Where is Dipesh HomeTown',
        options: ['Parbat', 'Thapathana', 'Syangja', 'Pokhara'],
        correctAnswerIndex: 1,
        description: 'Dipesh hometown is phalewas_02 , thapathana',
      ),
      QuestionModel(
        questionText: 'What is Dipesh gmail',
        options: [
          'dipeshshrestha618@gmail.com',
          'dipeshshrestha619@gmail.com',
          'Idipeshshrestha616@gmail.com',
          'dipeshshrestha617@gmail.com',
        ],
        correctAnswerIndex: 3,
        description: 'Dipesh is currently using dipeshshrestha617@gmail.com',
      ),
      QuestionModel(
        questionText: 'From Where did Dipesh passed his class 10',
        options: [
          'Gandaki Boarding School',
          'Karkineta Ma.Vi',
          'Shree Thapathana Ma.Vi',
          'Mount Annapurna Campus',
        ],
        correctAnswerIndex: 2,
        description:
            'Dipesh passed his class 10 from Shree Thapathana Ma.Vi with gpa 3.75',
      ),
      QuestionModel(
        questionText: 'Which car is Dipesh favourite',
        options: ['Fortuner', 'BMW', 'Creta', 'None of the above'],
        correctAnswerIndex: 3,
        description: 'Dipesh favourite car is HILux ',
      ),
    ],
  ),
];
