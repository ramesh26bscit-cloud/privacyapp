class PrivacyTopic {
  const PrivacyTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.summary,
    required this.points,
    required this.iconName,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String summary;
  final List<String> points;
  final String iconName;
}

class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class ChecklistItem {
  ChecklistItem({
    required this.id,
    required this.title,
    required this.description,
    this.completed = false,
  });

  final String id;
  final String title;
  final String description;
  bool completed;
}

class ArticleItem {
  const ArticleItem({
    required this.title,
    required this.readTime,
    required this.category,
    required this.content,
  });

  final String title;
  final String readTime;
  final String category;
  final String content;
}

class FaqItem {
  const FaqItem({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

class PrivacyData {
  static const List<PrivacyTopic> topics = [
    PrivacyTopic(
      id: 'rights',
      title: 'Basic Digital Privacy Rights',
      subtitle: 'Your rights explained in simple language',
      category: 'Rights',
      summary:
          'You have the right to know what personal data is collected, why it is used, and how it is protected. No app or company should collect your data secretly.',
      points: [
        'Right to Know: Ask what data an app or website holds about you.',
        'Right to Consent: Companies must ask clear permission before collecting data.',
        'Right to Correct: Fix inaccurate or outdated personal information.',
        'Right to Erase: Request deletion of data that is no longer needed.',
        'Right to Withdraw Consent: Stop sharing data anytime you choose.',
      ],
      iconName: 'shield',
    ),
    PrivacyTopic(
      id: 'protect-info',
      title: 'Protect Personal Information Online',
      subtitle: 'Practical tips to keep your data safe',
      category: 'Safety',
      summary:
          'Your phone number, Aadhaar, PAN, bank details, and home address are valuable. Sharing less online drastically lowers your risk of misuse.',
      points: [
        'Never share OTPs, PINs, CVVs, or passwords with anyone.',
        'Review app permissions and disable camera/location access when unused.',
        'Avoid posting sensitive IDs, boarding passes, or bills on social media.',
        'Use Two-Factor Authentication (2FA) on email and banking apps.',
        'Keep your phone OS and apps updated regularly.',
      ],
      iconName: 'lock',
    ),
    PrivacyTopic(
      id: 'indian-cyber-laws',
      title: 'Important Cyber Laws in India',
      subtitle: 'IT Act 2000, DPDP Act 2023 & IPC provisions',
      category: 'Legal',
      summary:
          'India has strong legal frameworks to protect citizens against cybercrime, online fraud, hacking, and misuse of personal data.',
      points: [
        'Information Technology Act, 2000: Primary law covering cybercrime and e-commerce.',
        'Section 43 & 66: Hacking, data theft, and unauthorized computer access.',
        'Section 66C: Punishment for identity theft (up to 3 years + fine).',
        'Section 66D: Cheating by personation using computer resources.',
        'DPDP Act, 2023: Protects digital personal data and enforces consent.',
      ],
      iconName: 'gavel',
    ),
    PrivacyTopic(
      id: 'internet-safety',
      title: 'Simple Internet Safety Guidelines',
      subtitle: 'Everyday habits for safe browsing',
      category: 'Safety',
      summary:
          'Staying safe online is mostly about consistent everyday habits. A few seconds of caution can prevent serious financial or privacy loss.',
      points: [
        'Always check for HTTPS and a padlock icon before entering sensitive info.',
        'Avoid banking or shopping on public/free Wi-Fi networks.',
        'Download apps only from official stores like Google Play or App Store.',
        'Log out of shared computers and clear browser sessions.',
        'Back up important files to an encrypted drive or trusted cloud.',
      ],
      iconName: 'wifi',
    ),
    PrivacyTopic(
      id: 'cybercrimes',
      title: 'Common Cybercrimes & Prevention',
      subtitle: 'Know the threats before they strike',
      category: 'Awareness',
      summary:
          'Cybercriminals target everyday users through deception, fake apps, and social engineering. Awareness is your strongest first line of defense.',
      points: [
        'Phishing: Fake emails/SMS trying to steal logins — verify sender URLs.',
        'Ransomware: Malware that locks files — keep offline backups.',
        'UPI & Banking Scams: Fake payment requests — remember, PIN is only to send money.',
        'Cyberbullying & Stalking: Block, screenshot evidence, and report immediately.',
        'Job & Loan Scams: Never pay upfront fees for guaranteed jobs or loans.',
      ],
      iconName: 'warning',
    ),
    PrivacyTopic(
      id: 'online-fraud',
      title: 'Identify & Avoid Online Fraud',
      subtitle: 'Spot red flags and stay protected',
      category: 'Awareness',
      summary:
          'Online scammers rely on urgency, fear, and greed to trick victims into acting quickly without verifying facts.',
      points: [
        'Urgent threats like "account will be blocked in 2 hours" are red flags.',
        'If an offer sounds too good to be true, it almost always is.',
        'Never scan a QR code to receive money.',
        'Do not install remote access apps (AnyDesk, TeamViewer) for strangers.',
        'Call the official bank helpline directly instead of numbers from SMS.',
      ],
      iconName: 'fraud',
    ),
    PrivacyTopic(
      id: 'strong-passwords',
      title: 'Creating Strong Passwords',
      subtitle: 'Build unbreakable account protection',
      category: 'Security',
      summary:
          'Weak or reused passwords are the #1 reason accounts get hacked. Strong, unique passwords keep every account isolated and safe.',
      points: [
        'Use at least 12–16 characters mixing uppercase, lowercase, numbers, and symbols.',
        'Never use your name, birthday, phone number, or "123456".',
        'Use a unique password for every important account.',
        'Consider a passphrase like "River!Cloud#79Mango".',
        'Use a trusted password manager and enable 2FA everywhere.',
      ],
      iconName: 'key',
    ),
    PrivacyTopic(
      id: 'social-media',
      title: 'Social Media Privacy Protection',
      subtitle: 'Control what the world sees about you',
      category: 'Safety',
      summary:
          'Oversharing on social media makes it easy for scammers to guess passwords, impersonate you, or track your location.',
      points: [
        'Set profiles to Private and approve only people you know.',
        'Turn off live location tagging on photos and posts.',
        'Limit who can view your friend list, phone number, and email.',
        'Be careful with quizzes or third-party apps asking for profile access.',
        'Periodically review logged-in devices in your account security settings.',
      ],
      iconName: 'share',
    ),
    PrivacyTopic(
      id: 'fake-links',
      title: 'Identify Fake Links & Messages',
      subtitle: 'Spot phishing URLs and scam texts',
      category: 'Awareness',
      summary:
          'Scammers copy official logos and create lookalike domains (e.g., bank-verify-login.xyz) to steal your credentials.',
      points: [
        'Check spelling carefully — look for subtle typos like "g00gle" or "amaz0n".',
        'Hover or long-press a link to preview the actual destination URL.',
        'Be wary of shortened links (bit.ly, tinyurl) from unknown senders.',
        'Official banks rarely ask you to click a link to update KYC.',
        'When in doubt, open the official app or website manually.',
      ],
      iconName: 'link',
    ),
    PrivacyTopic(
      id: 'identity-theft',
      title: 'Identity Theft & Prevention',
      subtitle: 'Protect your digital identity',
      category: 'Security',
      summary:
          'Identity theft happens when someone uses your personal info (like Aadhaar, PAN, or bank details) to commit fraud in your name.',
      points: [
        'Use Masked Aadhaar when sharing ID copies with third parties.',
        'Shred physical bank statements and bills before throwing them away.',
        'Monitor your bank statements and credit report regularly.',
        'Do not share ID photos over unverified WhatsApp chats.',
        'Report lost IDs or suspicious accounts immediately.',
      ],
      iconName: 'badge',
    ),
    PrivacyTopic(
      id: 'dpdp-2023',
      title: 'India DPDP Act 2023',
      subtitle: 'Digital Personal Data Protection Act overview',
      category: 'Legal',
      summary:
          'India\'s DPDP Act, 2023 establishes clear rules for how organizations collect, store, process, and protect your digital personal data.',
      points: [
        'Applies to digital personal data processed inside India (and outside if serving Indians).',
        'Data Fiduciaries must provide a clear notice and obtain free, informed consent.',
        'Users (Data Principals) can access, correct, erase data, and withdraw consent.',
        'Special protection for children\'s data — requires verifiable parental consent.',
        'Heavy penalties (up to ₹250 crore) for failing to safeguard personal data.',
      ],
      iconName: 'law',
    ),
    PrivacyTopic(
      id: 'consent-importance',
      title: 'Why Permission (Consent) Matters',
      subtitle: 'Understanding informed consent before data collection',
      category: 'Rights',
      summary:
          'Asking permission before collecting personal data respects your autonomy, prevents hidden surveillance, and ensures accountability.',
      points: [
        'Gives you control over who knows what about you.',
        'Ensures data is only used for the specific purpose you agreed to.',
        'Protects you from unwanted spam, profiling, and targeted scams.',
        'Builds trust between citizens and digital services.',
        'Enforced legally under India\'s DPDP Act, 2023.',
      ],
      iconName: 'check',
    ),
    PrivacyTopic(
      id: 'legal-rights',
      title: 'Basic Legal Rights for Digital Privacy',
      subtitle: 'Constitutional & statutory protections',
      category: 'Legal',
      summary:
          'In India, the Right to Privacy is a Fundamental Right guaranteed under Article 21 of the Constitution (Puttaswamy judgment, 2017).',
      points: [
        'Article 21: Privacy is a Fundamental Right of every citizen.',
        'Right to Grievance Redressal: Demand timely resolution from Data Fiduciaries.',
        'Right to Nominate: Appoint someone to exercise data rights on your behalf.',
        'Right to Legal Remedy: File complaints with the Data Protection Board or Cyber Cell.',
        'Protection against unauthorized surveillance and unlawful disclosure.',
      ],
      iconName: 'balance',
    ),
    PrivacyTopic(
      id: 'report-cybercrime',
      title: 'Reporting Cybercrime in India',
      subtitle: 'Step-by-step official guidance',
      category: 'Legal',
      summary:
          'Acting quickly after a cybercrime significantly improves your chance of recovering money and stopping the attacker.',
      points: [
        'Call the National Cyber Crime Helpline immediately: 1930.',
        'File an online complaint at cybercrime.gov.in.',
        'Keep screenshots of messages, URLs, transaction IDs, and phone numbers.',
        'Inform your bank immediately to block cards, UPI, or accounts.',
        'Do not delete chats or emails until evidence is recorded.',
      ],
      iconName: 'report',
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: 'Which helpline number should you call in India for financial cyber fraud?',
      options: ['100', '1930', '1098', '181'],
      correctIndex: 1,
      explanation: '1930 is India\'s National Cyber Crime Helpline for reporting financial cyber fraud.',
    ),
    QuizQuestion(
      question: 'What does India\'s DPDP Act 2023 primarily protect?',
      options: [
        'Physical property deeds',
        'Digital personal data',
        'Traffic regulations',
        'Copyrighted movies only',
      ],
      correctIndex: 1,
      explanation: 'The Digital Personal Data Protection Act, 2023 governs how digital personal data is collected and protected.',
    ),
    QuizQuestion(
      question: 'Which Article of the Indian Constitution recognizes the Right to Privacy?',
      options: ['Article 14', 'Article 19', 'Article 21', 'Article 32'],
      correctIndex: 2,
      explanation: 'The Supreme Court affirmed that the Right to Privacy is intrinsic to Article 21.',
    ),
    QuizQuestion(
      question: 'To receive money via UPI, do you need to enter your UPI PIN?',
      options: ['Yes, always', 'Only for amounts above ₹500', 'No, never', 'Only on weekends'],
      correctIndex: 2,
      explanation: 'A UPI PIN is only required to SEND money, never to receive it.',
    ),
    QuizQuestion(
      question: 'Which of the following is the strongest password?',
      options: ['rahul1999', 'password123', 'River!Cloud#79Mango', '12345678'],
      correctIndex: 2,
      explanation: 'Long passphrases mixing upper/lowercase letters, numbers, and symbols are hardest to crack.',
    ),
  ];

  static List<ChecklistItem> defaultChecklist() => [
        ChecklistItem(
          id: 'c1',
          title: 'Enable Two-Factor Authentication (2FA)',
          description: 'Turn on 2FA for email, banking, and social media accounts.',
        ),
        ChecklistItem(
          id: 'c2',
          title: 'Use Unique, Strong Passwords',
          description: 'Ensure no two important accounts share the same password.',
        ),
        ChecklistItem(
          id: 'c3',
          title: 'Review App Permissions',
          description: 'Disable unnecessary camera, mic, and location access.',
        ),
        ChecklistItem(
          id: 'c4',
          title: 'Lock Social Media Profiles',
          description: 'Set your accounts to private and hide personal contact info.',
        ),
        ChecklistItem(
          id: 'c5',
          title: 'Update Phone & Apps',
          description: 'Install the latest security patches on your device.',
        ),
        ChecklistItem(
          id: 'c6',
          title: 'Avoid Public Wi-Fi for Banking',
          description: 'Use mobile data or a trusted network for sensitive transactions.',
        ),
        ChecklistItem(
          id: 'c7',
          title: 'Bookmark Helpline 1930',
          description: 'Save 1930 and cybercrime.gov.in for emergencies.',
        ),
      ];

  static const List<ArticleItem> articles = [
    ArticleItem(
      title: 'Understanding Digital Consent in 3 Minutes',
      readTime: '3 min read',
      category: 'Rights',
      content:
          'Every time you tap "Allow" on an app popup, you are granting digital consent. Informed consent means you clearly understand what data is collected, why it is needed, and how long it is kept. Under India\'s DPDP Act, 2023, consent must be free, specific, informed, unconditional, and unambiguous.',
    ),
    ArticleItem(
      title: 'How Scammers Craft Phishing SMS Messages',
      readTime: '4 min read',
      category: 'Fraud Prevention',
      content:
          'Phishing messages often imitate banks, electricity boards, or courier services. They use urgent language like "Service will be suspended tonight" paired with a suspicious link. Always verify directly through official apps or customer care numbers.',
    ),
    ArticleItem(
      title: 'A Beginner\'s Guide to Masked Aadhaar',
      readTime: '3 min read',
      category: 'Identity Safety',
      content:
          'A Masked Aadhaar hides the first 8 digits of your Aadhaar number and displays only the last 4 digits. It is legally valid for verification where full Aadhaar is not mandatory and helps protect you from identity theft.',
    ),
    ArticleItem(
      title: 'What to Do in the First 15 Minutes of Online Fraud',
      readTime: '5 min read',
      category: 'Emergency',
      content:
          'Immediately call 1930 to freeze the fraudulent transaction trail, notify your bank to block cards/UPI, capture screenshots of all chats and payment references, and file a report on cybercrime.gov.in.',
    ),
  ];

  static const List<String> dailyReminders = [
    'Never share your OTP, UPI PIN, or CVV with anyone — not even callers claiming to be from your bank.',
    'Check your phone\'s app permissions once a week and revoke unused access.',
    'Always verify the sender URL before clicking links in SMS or email.',
    'Lock your screen with a strong PIN or biometric authentication.',
    'Avoid scanning unknown QR codes — PIN is never needed to receive money.',
    'Log out of shared devices after using email or social media.',
    'Keep your operating system and security apps up to date.',
  ];

  static const List<FaqItem> faqs = [
    FaqItem(
      question: 'What is Privora?',
      answer:
          'Privora is a privacy-first mobile app designed to help users understand digital privacy, Indian cyber laws, online safety, and practical steps to protect personal data.',
    ),
    FaqItem(
      question: 'Does Privora collect or sell my personal data?',
      answer:
          'No. Privora follows a privacy-by-design approach with no tracking and no data selling.',
    ),
    FaqItem(
      question: 'Where do I report cybercrime in India?',
      answer:
          'Call the National Cyber Crime Helpline at 1930 or submit a complaint online at https://cybercrime.gov.in.',
    ),
    FaqItem(
      question: 'How can I contact support?',
      answer:
          'For educational inquiries or feedback, reach out via the support email listed in the About Privora page or revisit the Cyber Laws & Reporting guide.',
    ),
  ];
}
