import '../models/user_model.dart';
import '../models/job_model.dart';
import '../models/resume_model.dart';
import '../models/chat_model.dart';

class MockDataService {
  // User Data
  static List<User> getUsers() {
    return [
      User(
        id: '1',
        name: 'Sahasransu Acharjya',
        email: 'skacharjya@example.com',
        photoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        role: UserRole.student,
      ),
      User(
        id: '2',
        name: 'Stutee Sarangi',
        email: 'stutee.s@example.com',
        photoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        role: UserRole.student,
      ),
      User(
        id: '3',
        name: 'Biju Patnaik University of Technology',
        email: 'bputadmin@stanford.edu',
        photoUrl: 'assets/images/stanford_logo.png',
        role: UserRole.university,
      ),
      User(
        id: '4',
        name: 'Rama Devi University',
        email: 'rduadmin@mit.edu',
        photoUrl: 'assets/images/mit_logo.png',
        role: UserRole.university,
      ),
      User(
        id: '5',
        name: 'Google Inc',
        email: 'recruiting@google.com',
        photoUrl: 'assets/images/google_logo.png',
        role: UserRole.employer,
      ),
      User(
        id: '6',
        name: 'Microsoft',
        email: 'careers@microsoft.com',
        photoUrl: 'assets/images/microsoft_logo.png',
        role: UserRole.employer,
      ),
    ];
  }

  // Student Profiles
  static List<StudentProfile> getStudentProfiles() {
    return [
      StudentProfile(
        id: '1',
        name: 'Sahasransu Acharjya',
        email: 'skacharjya@example.com',
        phone: '(+91) 7847884876',
        university: 'Biju Patnaik University of Technology',
        degree: 'Bachelor of Science',
        major: 'Computer Science',
        skills: ['Flutter', 'Dart', 'Firebase', 'React', 'JavaScript'],
        certifications: ['AWS Certified Developer', 'Google Cloud Associate'],
        gpa: 3.8,
        graduationDate: DateTime(2024, 5, 15),
        photoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        about: 'Passionate software developer with interest in mobile applications and cloud technologies.',
        education: [
          Education(
            institution: 'Biju Patnaik University of Technology',
            degree: 'Bachelor of Science in Computer Science',
            startDate: DateTime(2020, 9, 1),
            endDate: DateTime(2024, 5, 15),
            gpa: 3.8,
          ),
        ],
        experience: [
          Experience(
            company: 'Google',
            role: 'Software Engineering Intern',
            startDate: DateTime(2023, 6, 1),
            endDate: DateTime(2023, 8, 31),
            description: 'Worked on developing features for the Google Maps app using Flutter.',
            skills: ['Flutter', 'Dart', 'Google Maps API'],
          ),
        ],
        projects: [
          Project(
            title: 'Personal Finance App',
            description: 'A mobile application to track personal expenses and provide insights.',
            startDate: DateTime(2022, 10, 1),
            endDate: DateTime(2023, 3, 15),
            technologies: ['Flutter', 'Firebase', 'Charts'],
            url: 'https://github.com/sahasransu-acharjya/finance-app',
          ),
        ],
        profileCompletionPercentage: 85,
      ),
      StudentProfile(
        id: '2',
        name: 'Stutee Sarangi',
        email: 'stutee.s@example.com',
        phone: '(+91) 8260766614',
        university: 'Rama Devi University',
        degree: 'Bachelor of Computer Application',
        major: 'Frontend Development',
        skills: ['Flutter', 'Dart', 'Firebase', 'React', 'JavaScript'],
        certifications: ['AWS Certified Developer', 'Google Cloud Associate'],
        gpa: 3.9,
        graduationDate: DateTime(2023, 12, 20),
        photoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        about: 'AI enthusiast with a strong background in machine learning and natural language processing.',
        education: [
          Education(
            institution: 'Rama Devi University',
            degree: 'Bachelor of Computer Application',
            startDate: DateTime(2020, 9, 1),
            endDate: DateTime(2023, 12, 20),
            gpa: 3.9,
          ),
          Education(
            institution: 'Biju Patnaik University of Technology',
            degree: 'Bachelor of Science in Computer Science',
            startDate: DateTime(2017, 9, 1),
            endDate: DateTime(2021, 5, 15),
            gpa: 3.7,
          ),
        ],
        experience: [
          Experience(
            company: 'OpenAI',
            role: 'Research Assistant',
            startDate: DateTime(2022, 6, 1),
            endDate: DateTime(2022, 12, 31),
            description: 'Assisted in the development and testing of natural language processing models.',
            skills: ['Python', 'TensorFlow', 'NLP'],
          ),
        ],
        projects: [
          Project(
            title: 'Sentiment Analysis Tool',
            description: 'A machine learning model to analyze sentiment in customer reviews.',
            startDate: DateTime(2021, 2, 1),
            endDate: DateTime(2021, 8, 15),
            technologies: ['Python', 'TensorFlow', 'NLTK'],
            url: 'https://github.com/stutee-sarangi/sentiment-analysis',
          ),
        ],
        profileCompletionPercentage: 92,
      ),
    ];
  }

  // University Profiles
  static List<UniversityProfile> getUniversityProfiles() {
    return [
      UniversityProfile(
        id: '3',
        name: 'Stanford University',
        location: 'Stanford, CA',
        totalStudents: 16520,
        placedStudents: 15200,
        placementRate: 92.0,
        topSkills: ['Computer Science', 'Data Science', 'Artificial Intelligence', 'Business Management'],
        topCompanies: ['Google', 'Microsoft', 'Apple', 'Amazon', 'Facebook'],
      ),
      UniversityProfile(
        id: '4',
        name: 'MIT',
        location: 'Cambridge, MA',
        totalStudents: 11520,
        placedStudents: 10980,
        placementRate: 95.3,
        topSkills: ['Engineering', 'Computer Science', 'Robotics', 'Physics', 'Mathematics'],
        topCompanies: ['Google', 'Microsoft', 'SpaceX', 'NASA', 'Tesla'],
      ),
    ];
  }

  // Employer Profiles
  static List<EmployerProfile> getEmployerProfiles() {
    return [
      EmployerProfile(
        id: '5',
        companyName: 'Google Inc',
        industry: 'Technology',
        description: 'Google is a global technology leader focused on improving the ways people connect with information.',
        website: 'https://google.com',
        location: 'Mountain View, CA',
        logoUrl: 'assets/images/google_logo.png',
        jobsPosted: 42,
        applicationsReceived: 3250,
      ),
      EmployerProfile(
        id: '6',
        companyName: 'Microsoft',
        industry: 'Technology',
        description: 'Microsoft is a leading global provider of software, services, devices and solutions.',
        website: 'https://microsoft.com',
        location: 'Redmond, WA',
        logoUrl: 'assets/images/microsoft_logo.png',
        jobsPosted: 38,
        applicationsReceived: 2980,
      ),
    ];
  }

  // Jobs
  static List<Job> getJobs() {
    return [
      Job(
        id: '1',
        title: 'Flutter Developer',
        company: 'Google Inc',
        companyLogoUrl: 'assets/images/google_logo.png',
        location: 'Mountain View, CA',
        employmentType: 'Full-time',
        description:
            'We are looking for a Flutter Developer to join our team and help build cross-platform mobile applications. You will be responsible for developing and maintaining high-quality Flutter applications.',
        requirements: [
          'Bachelor\'s degree in Computer Science or related field',
          'Experience with Flutter and Dart',
          'Understanding of the full mobile development lifecycle',
          'Familiarity with RESTful APIs and third-party libraries'
        ],
        responsibilities: [
          'Design and build advanced applications for the Android and iOS platform using Flutter',
          'Collaborate with cross-functional teams to define, design, and ship new features',
          'Work with outside data sources and APIs',
          'Unit-test code for robustness, including edge cases, usability, and general reliability'
        ],
        salaryMin: 90000,
        salaryMax: 130000,
        postedDate: DateTime.now().subtract(const Duration(days: 5)),
        deadline: DateTime.now().add(const Duration(days: 25)),
        skills: ['Flutter', 'Dart', 'Mobile Development', 'API Integration', 'Firebase'],
        applicants: 47,
        remote: true,
        industry: 'Technology',
        experienceLevel: 'Mid-level',
        educationLevel: 'Bachelor\'s',
      ),
      Job(
        id: '2',
        title: 'Frontend Engineer',
        company: 'Microsoft',
        companyLogoUrl: 'assets/images/microsoft_logo.png',
        location: 'Redmond, WA',
        employmentType: 'Full-time',
        description:
            'Microsoft is seeking a talented Frontend Engineer to join our team. You will be responsible for building efficient and reusable front-end systems and components.',
        requirements: [
          'Bachelor\'s degree in Computer Science or related field',
          'Strong proficiency in JavaScript and React',
          'Experience with responsive web design',
          'Familiarity with modern frontend build pipelines and tools'
        ],
        responsibilities: [
          'Develop new user-facing features using React.js',
          'Build reusable components and libraries for future use',
          'Translate designs and wireframes into high-quality code',
          'Optimize components for maximum performance across a vast array of web-capable devices and browsers'
        ],
        salaryMin: 95000,
        salaryMax: 140000,
        postedDate: DateTime.now().subtract(const Duration(days: 8)),
        deadline: DateTime.now().add(const Duration(days: 22)),
        skills: ['JavaScript', 'React', 'HTML', 'CSS', 'Git'],
        applicants: 53,
        remote: false,
        industry: 'Technology',
        experienceLevel: 'Mid-level',
        educationLevel: 'Bachelor\'s',
      ),
      Job(
        id: '3',
        title: 'Data Scientist',
        company: 'Amazon',
        companyLogoUrl: 'assets/images/amazon_logo.png',
        location: 'Seattle, WA',
        employmentType: 'Full-time',
        description:
            'Amazon is looking for a Data Scientist to help build innovative solutions for our customers. You will work with large datasets and apply machine learning techniques to solve complex business problems.',
        requirements: [
          'Master\'s or PhD in Computer Science, Statistics, or related field',
          'Strong programming skills in Python',
          'Experience with machine learning libraries and frameworks',
          'Excellent communication skills'
        ],
        responsibilities: [
          'Design, develop and evaluate highly innovative machine learning models',
          'Work closely with product and engineering teams to understand business requirements',
          'Build data pipelines for model training and evaluation',
          'Communicate results and insights to stakeholders'
        ],
        salaryMin: 115000,
        salaryMax: 160000,
        postedDate: DateTime.now().subtract(const Duration(days: 3)),
        deadline: DateTime.now().add(const Duration(days: 27)),
        skills: ['Python', 'Machine Learning', 'Data Analysis', 'SQL', 'Statistics'],
        applicants: 35,
        remote: true,
        industry: 'Technology',
        experienceLevel: 'Senior',
        educationLevel: 'Master\'s or PhD',
      ),
      Job(
        id: '4',
        title: 'UX/UI Designer',
        company: 'Apple',
        companyLogoUrl: 'assets/images/apple_logo.png',
        location: 'Cupertino, CA',
        employmentType: 'Full-time',
        description:
            'Apple is seeking a creative UX/UI Designer to join our team. You will be responsible for designing intuitive and engaging user experiences for our products.',
        requirements: [
          'Bachelor\'s degree in Design, HCI, or related field',
          'Strong portfolio demonstrating UX/UI design expertise',
          'Experience with design tools like Figma, Sketch, Adobe XD',
          'Understanding of user-centered design principles'
        ],
        responsibilities: [
          'Create wireframes, prototypes, and high-fidelity designs',
          'Conduct user research and usability testing',
          'Collaborate with product managers and engineers to define feature specifications',
          'Ensure the design system is consistently applied across products'
        ],
        salaryMin: 85000,
        salaryMax: 130000,
        postedDate: DateTime.now().subtract(const Duration(days: 10)),
        deadline: DateTime.now().add(const Duration(days: 20)),
        skills: ['UX Design', 'UI Design', 'Figma', 'Wireframing', 'Prototyping'],
        applicants: 42,
        remote: false,
        industry: 'Technology',
        experienceLevel: 'Mid-level',
        educationLevel: 'Bachelor\'s',
      ),
      Job(
        id: '5',
        title: 'DevOps Engineer',
        company: 'Netflix',
        companyLogoUrl: 'assets/images/netflix_logo.png',
        location: 'Los Gatos, CA',
        employmentType: 'Full-time',
        description:
            'Netflix is looking for a DevOps Engineer to help build and maintain our cloud infrastructure. You will be responsible for automating deployment processes and ensuring system reliability.',
        requirements: [
          'Bachelor\'s degree in Computer Science or related field',
          'Experience with cloud platforms like AWS, GCP, or Azure',
          'Knowledge of infrastructure as code (Terraform, CloudFormation)',
          'Experience with containerization technologies (Docker, Kubernetes)'
        ],
        responsibilities: [
          'Design, implement and maintain CI/CD pipelines',
          'Automate infrastructure provisioning and configuration',
          'Monitor system performance and availability',
          'Troubleshoot and resolve infrastructure issues'
        ],
        salaryMin: 100000,
        salaryMax: 150000,
        postedDate: DateTime.now().subtract(const Duration(days: 6)),
        deadline: DateTime.now().add(const Duration(days: 24)),
        skills: ['AWS', 'Docker', 'Kubernetes', 'Terraform', 'CI/CD'],
        applicants: 28,
        remote: true,
        industry: 'Technology',
        experienceLevel: 'Mid-Senior',
        educationLevel: 'Bachelor\'s',
      ),
    ];
  }

  // Job Applications
  static List<JobApplication> getJobApplications() {
    return [
      JobApplication(
        id: '1',
        jobId: '1',
        jobTitle: 'Data Scientist',
        companyName: 'Google Inc',
        userId: '1',
        userName: 'Sahasransu Acharjya',
        appliedDate: DateTime.now().subtract(const Duration(days: 3)),
        status: 'under review',
        resumeUrl: 'assets/documents/sahasransu_acharjya_resume.pdf',
        coverLetter:
            'I am excited to apply for the Flutter Developer position at Google. With my experience in mobile development and passion for creating user-friendly applications, I believe I would be a great fit for your team.',
        matchPercentage: 87,
      ),
      JobApplication(
        id: '2',
        jobId: '3',
        jobTitle: 'Web Developer',
        companyName: 'Amazon',
        userId: '2',
        userName: 'Stutee Sarangi',
        appliedDate: DateTime.now().subtract(const Duration(days: 1)),
        status: 'pending',
        resumeUrl: 'assets/documents/stutee_sarangi_resume.pdf',
        coverLetter:
            'I am applying for the Data Scientist position at Amazon. My background in machine learning and experience with large datasets make me an ideal candidate for this role.',
        matchPercentage: 92,
      ),
    ];
  }

  // Resume Templates
  static List<ResumeTemplate> getResumeTemplates() {
    return [
      ResumeTemplate(
        id: '1',
        name: 'Modern',
        thumbnailUrl: 'assets/images/resume_template_modern.png',
        isPremium: false,
      ),
      ResumeTemplate(
        id: '2',
        name: 'Professional',
        thumbnailUrl: 'assets/images/resume_template_professional.png',
        isPremium: false,
      ),
      ResumeTemplate(
        id: '3',
        name: 'Creative',
        thumbnailUrl: 'assets/images/resume_template_creative.png',
        isPremium: true,
      ),
      ResumeTemplate(
        id: '4',
        name: 'Minimalist',
        thumbnailUrl: 'assets/images/resume_template_minimalist.png',
        isPremium: false,
      ),
      ResumeTemplate(
        id: '5',
        name: 'Executive',
        thumbnailUrl: 'assets/images/resume_template_executive.png',
        isPremium: true,
      ),
    ];
  }

  // AI Resume Recommendations
  static List<AIResumeRecommendation> getAIResumeRecommendations() {
    return [
      AIResumeRecommendation(
        section: 'Summary',
        currentContent:
            'Software developer with experience in Flutter and Dart. Worked on mobile applications and APIs.',
        suggestion:
            'Results-driven Flutter Developer with 3+ years of experience building cross-platform mobile applications. Proficient in Flutter, Dart, and Firebase, with a strong focus on creating responsive and intuitive user interfaces. Successfully delivered 10+ production applications with 4.5+ star ratings.',
        reason:
            'Quantifying your experience and achievements adds credibility. Including specific technologies and outcomes makes your summary more impactful.',
      ),
      AIResumeRecommendation(
        section: 'Experience',
        currentContent:
            'Developed features for mobile apps and fixed bugs.',
        suggestion:
            'Engineered and implemented a real-time chat feature that increased user engagement by 35%. Optimized app performance by refactoring legacy code, reducing load time by 40% and improving overall user experience.',
        reason:
            'Using strong action verbs and including measurable results demonstrates your impact. Being specific about your contributions helps employers understand your value.',
      ),
      AIResumeRecommendation(
        section: 'Skills',
        currentContent: 'Flutter, Dart, Firebase',
        suggestion:
            'Mobile Development: Flutter, Dart, Swift, Kotlin\nBackend Integration: Firebase, REST APIs, GraphQL\nState Management: Provider, Bloc, Redux\nUI/UX: Material Design, Responsive Layouts, Animations\nDevOps: CI/CD, Git, GitHub Actions',
        reason:
            'Organizing skills by category makes them more scannable. Including a broader but relevant skill set shows versatility and depth of knowledge.',
      ),
    ];
  }

  // Chat Data
  static List<ChatMessage> getChatMessages() {
    return [
      ChatMessage(
        id: '1',
        senderId: '1',
        senderName: 'Sahasransu Acharjya',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        receiverId: '0', // 0 for global chat
        message: 'Hello everyone! I\'m new to the platform. Looking forward to connecting with all of you.',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
        isRead: true,
      ),
      ChatMessage(
        id: '2',
        senderId: '2',
        senderName: 'Stutee Sarangi',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        receiverId: '0', // 0 for global chat
        message: 'Welcome, Sahasransu! I\'m also fairly new here. Have you applied to any jobs yet?',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2, minutes: 45)),
        isRead: true,
      ),
      ChatMessage(
        id: '3',
        senderId: '1',
        senderName: 'Sahasransu Acharjya',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        receiverId: '0', // 0 for global chat
        message: 'Yes, I applied for a Flutter Developer position at Google. The AI matching feature showed a 87% match!',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2, minutes: 30)),
        isRead: true,
      ),
      ChatMessage(
        id: '4',
        senderId: '5',
        senderName: 'Google Inc',
        senderPhotoUrl: 'assets/images/google_logo.png',
        receiverId: '0', // 0 for global chat
        message: 'We\'re excited to review all applications for our Flutter Developer position. Good luck to all applicants!',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 1)),
        isRead: true,
      ),
      ChatMessage(
        id: '5',
        senderId: '3',
        senderName: 'Stanford University',
        senderPhotoUrl: 'assets/images/stanford_logo.png',
        receiverId: '0', // 0 for global chat
        message: 'Reminder to all Stanford students: Our career fair is coming up next week. Make sure your profiles are updated!',
        timestamp: DateTime.now().subtract(const Duration(hours: 12)),
        isRead: true,
      ),
      ChatMessage(
        id: '6',
        senderId: '2',
        senderName: 'Stutee Sarangi',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        receiverId: '1', // Direct message to John
        message: 'Hey Sahasransu, I saw you applied to Google. I\'m thinking of applying too. How did you prepare your resume?',
        timestamp: DateTime.now().subtract(const Duration(hours: 6)),
        isRead: false,
      ),
      ChatMessage(
        id: '7',
        senderId: '1',
        senderName: 'Sahasransu Acharjya',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        receiverId: '2', // Direct message to Emily
        message: 'Hi Stutee! I used the AI Resume Builder on this platform. It gave me some great suggestions for improvements.',
        timestamp: DateTime.now().subtract(const Duration(hours: 5, minutes: 45)),
        isRead: false,
      ),
      ChatMessage(
        id: '8',
        senderId: '2',
        senderName: 'Stutee Sarangi',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        receiverId: '1', // Direct message to John
        message: 'That sounds helpful! I\'ll try it out. Would you mind if I connect with you on here? Maybe we can help each other with interview prep.',
        timestamp: DateTime.now().subtract(const Duration(hours: 5, minutes: 30)),
        isRead: false,
      ),
      ChatMessage(
        id: '9',
        senderId: '1',
        senderName: 'Sahasransu Acharjya',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        receiverId: '2', // Direct message to Emily
        message: 'Absolutely! I\'d be happy to connect. I could use some practice for technical interviews.',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        isRead: true,
      ),
      ChatMessage(
        id: '10',
        senderId: '6',
        senderName: 'Microsoft',
        senderPhotoUrl: 'assets/images/microsoft_logo.png',
        receiverId: '0', // 0 for global chat
        message: 'We\'ve just posted several new positions in software development and data science. Check them out!',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
      ),
    ];
  }

  // Connection Requests
  static List<ConnectionRequest> getConnectionRequests() {
    return [
      ConnectionRequest(
        id: '1',
        senderId: '2',
        senderName: 'Stutee Sarangi',
        senderPhotoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        receiverId: '1',
        receiverName: 'Sahasransu Acharjya',
        receiverPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        message: 'Hi Sahasransu, I noticed we have similar interests in Flutter development. Would love to connect!',
        sentAt: DateTime.now().subtract(const Duration(days: 1)),
        status: 'pending',
      ),
      ConnectionRequest(
        id: '2',
        senderId: '5',
        senderName: 'Google Inc',
        senderPhotoUrl: 'assets/images/google_logo.png',
        receiverId: '1',
        receiverName: 'Sahasransu Acharjya',
        receiverPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        message: 'Thanks for applying to our Flutter Developer position. We\'d like to connect with you.',
        sentAt: DateTime.now().subtract(const Duration(hours: 12)),
        status: 'accepted',
      ),
    ];
  }

  // Mock Tests
  static List<MockTest> getMockTests() {
    return [
      MockTest(
        id: '1',
        jobId: '1',
        title: 'Flutter Developer Skills Assessment',
        description: 'This test evaluates your knowledge of Flutter, Dart, and mobile development concepts.',
        questions: [
          MockTestQuestion(
            id: '1-1',
            question: 'What is the widget that allows you to create a scrollable list of widgets that can be repeated?',
            options: ['Container', 'Column', 'ListView', 'Expanded'],
            correctOption: 2,
            marks: 1,
          ),
          MockTestQuestion(
            id: '1-2',
            question: 'Which of the following is NOT a state management solution in Flutter?',
            options: ['Provider', 'Bloc', 'GetX', 'FlutterFire'],
            correctOption: 3,
            marks: 1,
          ),
          MockTestQuestion(
            id: '1-3',
            question: 'What is the purpose of the "async" and "await" keywords in Dart?',
            options: [
              'They are used for handling synchronous operations',
              'They are used for handling asynchronous operations',
              'They are used for database operations only',
              'They are used for UI animations'
            ],
            correctOption: 1,
            marks: 1,
          ),
        ],
        timeLimit: 15,
        passingScore: 70,
      ),
      MockTest(
        id: '2',
        jobId: '3',
        title: 'Data Science Fundamentals',
        description: 'This test assesses your knowledge of data science concepts, machine learning, and statistical analysis.',
        questions: [
          MockTestQuestion(
            id: '2-1',
            question: 'Which of the following is NOT a supervised learning algorithm?',
            options: ['Linear Regression', 'K-means Clustering', 'Support Vector Machines', 'Random Forest'],
            correctOption: 1,
            marks: 1,
          ),
          MockTestQuestion(
            id: '2-2',
            question: 'What is the purpose of feature scaling in machine learning?',
            options: [
              'To reduce the number of features',
              'To normalize features to a similar scale',
              'To increase model complexity',
              'To eliminate outliers'
            ],
            correctOption: 1,
            marks: 1,
          ),
          MockTestQuestion(
            id: '2-3',
            question: 'Which Python library is primarily used for data manipulation and analysis?',
            options: ['NumPy', 'Matplotlib', 'pandas', 'Scikit-learn'],
            correctOption: 2,
            marks: 1,
          ),
        ],
        timeLimit: 20,
        passingScore: 75,
      ),
    ];
  }

  // Posts
  static List<Post> getPosts() {
    return [
      Post(
        id: '1',
        userId: '1',
        userName: 'Sahasransu Acharjya',
        userPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        content: 'Just completed my AWS Certified Developer certification! #achievement #aws',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        images: ['assets/images/aws_certification.jpg'],
        likes: ['2', '3', '5'],
        comments: [
          Comment(
            id: '1-1',
            userId: '2',
            userName: 'Stutee Sarangi',
            userPhotoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
            content: 'Congratulations! That\'s a great achievement.',
            createdAt: DateTime.now().subtract(const Duration(days: 2, hours: 1)),
          ),
          Comment(
            id: '1-2',
            userId: '5',
            userName: 'Google Inc',
            userPhotoUrl: 'assets/images/google_logo.png',
            content: 'Impressive! We value cloud certifications.',
            createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 10)),
          ),
        ],
      ),
      Post(
        id: '2',
        userId: '2',
        userName: 'Stutee Sarangi',
        userPhotoUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        content:
            'Just published my research paper on "Advancements in Natural Language Processing" in the IEEE Journal of AI. Excited to share my work with the community! #NLP #AI #Research',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        images: ['assets/images/research_paper.jpg'],
        likes: ['1', '3', '4', '6'],
        comments: [
          Comment(
            id: '2-1',
            userId: '1',
            userName: 'Sahasransu Acharjya',
            userPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
            content: 'This is amazing work! Would love to discuss more about your research.',
            createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
          ),
        ],
      ),
    ];
  }

  // University Analytics Mock Data
  static Map<String, dynamic> getUniversityAnalytics() {
    return {
      'placementRate': [
        {'year': '2020', 'rate': 78},
        {'year': '2021', 'rate': 82},
        {'year': '2022', 'rate': 85},
        {'year': '2023', 'rate': 88},
        {'year': '2024', 'rate': 92},
      ],
      'topCompanies': [
        {'name': 'Google', 'students': 42},
        {'name': 'Microsoft', 'students': 38},
        {'name': 'Amazon', 'students': 35},
        {'name': 'Apple', 'students': 28},
        {'name': 'Facebook', 'students': 25},
      ],
      'skillGaps': [
        {'skill': 'Machine Learning', 'industryDemand': 85, 'studentProficiency': 65},
        {'skill': 'Cloud Computing', 'industryDemand': 80, 'studentProficiency': 55},
        {'skill': 'Data Analysis', 'industryDemand': 75, 'studentProficiency': 70},
        {'skill': 'Mobile Development', 'industryDemand': 70, 'studentProficiency': 60},
        {'skill': 'Cybersecurity', 'industryDemand': 90, 'studentProficiency': 50},
      ],
      'salaryRanges': [
        {'range': '< \$70k', 'percentage': 15},
        {'range': '\$70k - \$90k', 'percentage': 25},
        {'range': '\$90k - \$110k', 'percentage': 35},
        {'range': '\$110k - \$130k', 'percentage': 18},
        {'range': '> \$130k', 'percentage': 7},
      ],
      'employmentStatus': [
        {'status': 'Full-time', 'percentage': 82},
        {'status': 'Part-time', 'percentage': 8},
        {'status': 'Internship', 'percentage': 5},
        {'status': 'Unemployed', 'percentage': 3},
        {'status': 'Further Education', 'percentage': 2},
      ],
    };
  }

  // Employer Analytics Mock Data
  static Map<String, dynamic> getEmployerAnalytics() {
    return {
      'applicationTrends': [
        {'month': 'Jan', 'applications': 120},
        {'month': 'Feb', 'applications': 145},
        {'month': 'Mar', 'applications': 168},
        {'month': 'Apr', 'applications': 192},
        {'month': 'May', 'applications': 210},
        {'month': 'Jun', 'applications': 188},
      ],
      'topJobPositions': [
        {'position': 'Software Engineer', 'applications': 235},
        {'position': 'Data Scientist', 'applications': 185},
        {'position': 'Product Manager', 'applications': 142},
        {'position': 'UX Designer', 'applications': 118},
        {'position': 'DevOps Engineer', 'applications': 97},
      ],
      'applicantSkills': [
        {'skill': 'JavaScript', 'percentage': 65},
        {'skill': 'Python', 'percentage': 58},
        {'skill': 'React', 'percentage': 52},
        {'skill': 'Java', 'percentage': 45},
        {'skill': 'Flutter', 'percentage': 38},
        {'skill': 'Cloud', 'percentage': 35},
      ],
      'applicationSources': [
        {'source': 'Direct', 'percentage': 45},
        {'source': 'University Referrals', 'percentage': 25},
        {'source': 'AI Matching', 'percentage': 20},
        {'source': 'Other', 'percentage': 10},
      ],
      'hiringMetrics': {
        'avgTimeToHire': 21, // days
        'offerAcceptanceRate': 78, // percentage
        'totalHires': 58,
        'avgInterviewsPerHire': 3.2,
      },
    };
  }
}
