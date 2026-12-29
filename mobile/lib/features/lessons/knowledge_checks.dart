import 'package:safetyquest_mobile/features/lessons/lesson_models.dart';

/// The pre-test and post-test of each lesson, by `LessonContent.key`: the first
/// ten questions of the "Knowledge Check" in that module's PDF under
/// assets/lessons/, with the PDF's own choices, answers and explanations.
/// Both tests use the same ten, so the two scores can be compared.
/// The one change: Earthquake Safety's last item asks for the steps in order,
/// and is given here as a multiple-choice question.
const knowledgeChecks = <String, List<QuizQuestion>>{
  'emergency-basics': [
    QuizQuestion(
      prompt: 'Which best describes a hazard?',
      choices: [
        Choice('', 'A resource available to a community'),
        Choice('', 'A potentially harmful event or condition', correct: true),
        Choice('', 'A completed emergency response plan'),
        Choice('', 'A person trained in first aid'),
      ],
      explain: 'A hazard is a potentially damaging event or condition, such as an earthquake, flood, typhoon, or fire.',
    ),
    QuizQuestion(
      prompt: 'Which action is an example of disaster preparedness?',
      choices: [
        Choice('', 'Waiting for a disaster before making an evacuation plan'),
        Choice('', 'Ignoring emergency drills'),
        Choice('', 'Preparing emergency supplies and identifying evacuation routes', correct: true),
        Choice('', 'Sharing unverified information during an emergency'),
      ],
      explain: 'Preparedness occurs before an emergency and includes planning, acquiring resources, learning skills, and practicing procedures.',
    ),
    QuizQuestion(
      prompt: 'During an earthquake while inside a building, which action is generally appropriate?',
      choices: [
        Choice('', 'Immediately run toward the nearest window'),
        Choice('', 'Use an elevator'),
        Choice('', 'Drop, cover, and hold on', correct: true),
        Choice('', 'Stand beside tall furniture'),
      ],
      explain: 'During strong shaking, Drop, Cover, and Hold On helps protect against falling objects and debris.',
    ),
    QuizQuestion(
      prompt: 'Your local authorities issue an evacuation order because of flooding. What should you do?',
      choices: [
        Choice('', 'Wait until the water reaches your home'),
        Choice('', 'Follow the evacuation instruction and move to a safe location', correct: true),
        Choice('', 'Enter the floodwater to test its depth'),
        Choice('', 'Ignore the announcement'),
      ],
      explain: 'Evacuation orders are intended to move people away from identified danger before conditions become more hazardous.',
    ),
    QuizQuestion(
      prompt: 'Which is the safest response to a social-media post claiming that a major disaster is about to happen?',
      choices: [
        Choice('', 'Immediately forward it to everyone'),
        Choice('', 'Add additional information to make it more convincing'),
        Choice('', 'Verify it using reliable official sources', correct: true),
        Choice('', 'Assume it is true because many people shared it'),
      ],
      explain: 'Disaster information should be verified before it is shared.',
    ),
    QuizQuestion(
      prompt: 'Which item is most appropriate for an emergency kit?',
      choices: [
        Choice('', 'Decorative objects'),
        Choice('', 'Flashlight and extra batteries', correct: true),
        Choice('', 'Unnecessary electronic accessories'),
        Choice('', 'Perishable food that spoils quickly'),
      ],
      explain: 'A flashlight and batteries can provide essential lighting when electricity is unavailable.',
    ),
    QuizQuestion(
      prompt: 'True or false: Preparedness should begin only after an emergency warning has been issued.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Preparedness should happen before an emergency. Planning and practice are much more effective when completed in advance.',
    ),
    QuizQuestion(
      prompt: 'True or false: A person should follow official evacuation instructions when authorities identify an area as unsafe.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Following official evacuation instructions can reduce exposure to danger.',
    ),
    QuizQuestion(
      prompt: 'True or false: It is safe to touch a fallen electrical wire if the wire does not appear to be sparking.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Never touch fallen electrical wires. They can remain energized and extremely dangerous.',
    ),
    QuizQuestion(
      prompt: 'True or false: Disaster preparedness includes planning, practicing, and maintaining emergency supplies.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Preparedness is a continuous process rather than a one-time activity.',
    ),
  ],
  'earthquake': [
    QuizQuestion(
      prompt: 'What is the recommended immediate response when strong earthquake shaking begins?',
      choices: [
        Choice('', 'Run outside'),
        Choice('', 'Stand in a doorway'),
        Choice('', 'Drop, Cover, and Hold On', correct: true),
        Choice('', 'Run to the elevator'),
      ],
      explain: 'Drop, Cover, and Hold On helps protect you from falling and moving objects.',
    ),
    QuizQuestion(
      prompt: 'Why should you DROP during an earthquake?',
      choices: [
        Choice('', 'To hide from rescuers'),
        Choice('', 'To avoid being knocked down', correct: true),
        Choice('', 'To make the earthquake stop'),
        Choice('', 'To reach the exit faster'),
      ],
      explain: 'Dropping to your hands and knees helps prevent you from being knocked down by the shaking.',
    ),
    QuizQuestion(
      prompt: 'What should you protect during an earthquake?',
      choices: [
        Choice('', 'Your backpack only'),
        Choice('', 'Your shoes only'),
        Choice('', 'Your head and neck', correct: true),
        Choice('', 'Your cellphone'),
      ],
      explain: 'Protecting the head and neck is a key part of earthquake safety.',
    ),
    QuizQuestion(
      prompt: 'True or false: You should immediately run outside as soon as an earthquake begins.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'If you are indoors, the recommended response during shaking is to Drop, Cover, and Hold On rather than running outside.',
    ),
    QuizQuestion(
      prompt: 'You are in bed when an earthquake begins. What should you do?',
      choices: [
        Choice('', 'Run downstairs'),
        Choice('', 'Jump out of the window'),
        Choice('', 'Stay in bed and protect your head and neck with a pillow', correct: true),
        Choice('', 'Run to the elevator'),
      ],
      explain: 'Staying in bed and protecting your head and neck with a pillow is recommended.',
    ),
    QuizQuestion(
      prompt: 'You are outdoors when an earthquake begins. Which location is generally safer?',
      choices: [
        Choice('', 'Beside a building'),
        Choice('', 'Under a power line'),
        Choice('', 'Near a tall tree'),
        Choice('', 'A clear area away from falling hazards', correct: true),
      ],
      explain: 'Outdoors, move away from buildings, power lines, trees, and other objects that may fall.',
    ),
    QuizQuestion(
      prompt: 'What should you expect after a strong earthquake?',
      choices: [
        Choice('', 'Guaranteed immediate safety'),
        Choice('', 'Aftershocks', correct: true),
        Choice('', 'No further hazards'),
        Choice('', 'The building automatically becomes safe'),
      ],
      explain: 'Aftershocks can occur following an earthquake, so remain alert and be prepared to Drop, Cover, and Hold On again.',
    ),
    QuizQuestion(
      prompt: 'You are near the coast and experience very strong and prolonged earthquake shaking. Soon afterward, you notice that the sea level suddenly changes. What should you do?',
      choices: [
        Choice('', 'Go closer to the sea to investigate.'),
        Choice('', 'Wait at the shoreline for instructions.'),
        Choice('', 'Move immediately to higher ground or inland.', correct: true),
        Choice('', 'Return home for your belongings.'),
      ],
      explain: 'Strong shaking and sudden, unusual sea-level changes can be natural tsunami warning signs. Coastal communities should immediately move to higher ground or inland.',
    ),
    QuizQuestion(
      prompt: 'True or false: A visibly damaged building should be re-entered immediately after an earthquake to retrieve personal belongings.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Damaged structures may remain unsafe and should not be reoccupied until appropriately assessed and declared safe.',
    ),
    QuizQuestion(
      prompt: 'What is the correct order of the steps during an earthquake?',
      choices: [
        Choice('', 'Hold On, Drop, Cover'),
        Choice('', 'Cover, Hold On, Drop'),
        Choice('', 'Drop, Cover, Hold On', correct: true),
        Choice('', 'Drop, Hold On, Cover'),
      ],
      explain: 'Remember the sequence: Drop, Cover, Hold On.',
    ),
  ],
  'fire-safety': [
    QuizQuestion(
      prompt: 'Which statement BEST describes fire safety?',
      choices: [
        Choice('', 'Learning how to extinguish every type of fire'),
        Choice('', 'Preventing fires, preparing for emergencies, and responding safely', correct: true),
        Choice('', 'Protecting valuable belongings during a fire'),
        Choice('', 'Learning how firefighters operate'),
      ],
      explain: 'Fire safety includes prevention, preparedness, safe response, and evacuation.',
    ),
    QuizQuestion(
      prompt: 'Which is an example of a fire hazard?',
      choices: [
        Choice('', 'Keeping exits clear'),
        Choice('', 'Reporting damaged wiring'),
        Choice('', 'Overloading an electrical outlet', correct: true),
        Choice('', 'Participating in a fire drill'),
      ],
      explain: 'Overloaded electrical circuits can create a fire hazard.',
    ),
    QuizQuestion(
      prompt: 'What should a learner do when a fire alarm sounds?',
      choices: [
        Choice('', 'Finish the current activity'),
        Choice('', 'Collect personal belongings'),
        Choice('', 'Follow the emergency evacuation procedure', correct: true),
        Choice('', 'Wait until smoke becomes visible'),
      ],
      explain: 'Treat the alarm seriously and evacuate according to the established procedure.',
    ),
    QuizQuestion(
      prompt: 'What should you do if your clothes catch fire?',
      choices: [
        Choice('', 'Run outside'),
        Choice('', 'Stop, Drop, and Roll', correct: true),
        Choice('', 'Jump repeatedly'),
        Choice('', 'Fan the flames'),
      ],
      explain: 'Stop, Drop, and Roll is specifically used when clothing catches fire.',
    ),
    QuizQuestion(
      prompt: 'Why should you avoid running when your clothing catches fire?',
      choices: [
        Choice('', 'Running can fan the flames', correct: true),
        Choice('', 'Running makes the fire disappear'),
        Choice('', 'Running increases oxygen consumption only'),
        Choice('', 'Running prevents smoke from spreading'),
      ],
      explain: 'Running can increase airflow around the flames.',
    ),
    QuizQuestion(
      prompt: 'What should you do when smoke is present during evacuation?',
      choices: [
        Choice('', 'Stand upright and move quickly through the smoke'),
        Choice('', 'Hide in a room'),
        Choice('', 'Stay low and move toward a safe exit', correct: true),
        Choice('', 'Return to the classroom'),
      ],
      explain: 'Staying low can reduce exposure to smoke during evacuation.',
    ),
    QuizQuestion(
      prompt: 'Which should you NOT do during a fire evacuation?',
      choices: [
        Choice('', 'Follow emergency instructions'),
        Choice('', 'Proceed to the assembly area'),
        Choice('', 'Return inside for your belongings', correct: true),
        Choice('', 'Use the designated exit'),
      ],
      explain: 'Never return inside a burning building for belongings.',
    ),
    QuizQuestion(
      prompt: 'Why is an escape plan important?',
      choices: [
        Choice('', 'It helps people know what to do before an emergency occurs', correct: true),
        Choice('', 'It guarantees that a fire will never occur'),
        Choice('', 'It eliminates the need for fire drills'),
        Choice('', 'It allows learners to fight fires independently'),
      ],
      explain: 'Planning and practice improve preparedness.',
    ),
    QuizQuestion(
      prompt: 'Which item should be kept away from children?',
      choices: [
        Choice('', 'Fire exit sign'),
        Choice('', 'School evacuation map'),
        Choice('', 'Matches and lighters', correct: true),
        Choice('', 'Emergency instructions'),
      ],
      explain: 'Matches and lighters should be kept away from children.',
    ),
    QuizQuestion(
      prompt: 'When should a person stop attempting to control a fire with an extinguisher?',
      choices: [
        Choice('', 'When the fire is small'),
        Choice('', 'When a safe escape route is available'),
        Choice('', 'When the fire becomes unsafe or cannot be controlled', correct: true),
        Choice('', 'When the extinguisher is correctly selected'),
      ],
      explain: 'Personal safety comes first. If the situation becomes unsafe, evacuate.',
    ),
  ],
  'flood-safety': [
    QuizQuestion(
      prompt: 'Which statement BEST describes a flood?',
      choices: [
        Choice('', 'Any rainfall that occurs during the rainy season'),
        Choice('', 'Water covering land that is normally dry', correct: true),
        Choice('', 'Water stored in a household container'),
        Choice('', 'Water flowing through a normal river channel'),
      ],
      explain: 'A flood occurs when water covers normally dry land.',
    ),
    QuizQuestion(
      prompt: 'What is one of the MOST important things to do before a flood?',
      choices: [
        Choice('', 'Wait until water enters the house'),
        Choice('', 'Monitor official warnings and prepare an evacuation plan', correct: true),
        Choice('', 'Play outside to observe the rain'),
        Choice('', 'Cross a river to check its water level'),
      ],
      explain: 'Early preparation allows people to respond before conditions become dangerous.',
    ),
    QuizQuestion(
      prompt: 'Which organization provides official flood forecasts and warnings in the Philippines?',
      choices: [
        Choice('', 'PAGASA', correct: true),
        Choice('', 'DepEd only'),
        Choice('', 'Philippine Sports Commission'),
        Choice('', 'Local businesses'),
      ],
      explain: 'DOST-PAGASA provides flood forecasting and warning services.',
    ),
    QuizQuestion(
      prompt: 'Why should children avoid floodwater?',
      choices: [
        Choice('', 'It is always cold'),
        Choice('', 'It may contain contaminants, debris, hidden hazards, or dangerous currents', correct: true),
        Choice('', 'It is always deep'),
        Choice('', 'It prevents rain from falling'),
      ],
      explain: 'Floodwater can contain multiple hazards that are not visible.',
    ),
    QuizQuestion(
      prompt: 'You see rapidly moving water covering a road. What should you do?',
      choices: [
        Choice('', 'Cross quickly'),
        Choice('', 'Swim across'),
        Choice('', 'Find a safer route and avoid the water', correct: true),
        Choice('', 'Ask a younger child to cross first'),
      ],
      explain: 'Rapidly moving floodwater can be extremely dangerous.',
    ),
    QuizQuestion(
      prompt: 'What should you do if authorities order evacuation?',
      choices: [
        Choice('', 'Wait until the water enters the house'),
        Choice('', 'Evacuate according to the instructions', correct: true),
        Choice('', 'Ignore the warning'),
        Choice('', 'Return home for belongings'),
      ],
      explain: 'Evacuation orders should be followed promptly.',
    ),
    QuizQuestion(
      prompt: 'Which is appropriate for an emergency kit?',
      choices: [
        Choice('', 'Flashlight and extra batteries', correct: true),
        Choice('', 'Decorative objects'),
        Choice('', 'Heavy furniture'),
        Choice('', 'Unnecessary appliances'),
      ],
      explain: 'Lighting and backup batteries are useful during power interruptions and emergencies.',
    ),
    QuizQuestion(
      prompt: 'What should you do with important documents before a flood?',
      choices: [
        Choice('', 'Leave them on the floor'),
        Choice('', 'Place them where they can be protected from water', correct: true),
        Choice('', 'Put them beside a drain'),
        Choice('', 'Throw them away'),
      ],
      explain: 'Important documents should be protected from floodwater.',
    ),
    QuizQuestion(
      prompt: 'Why is floodwater near electrical equipment dangerous?',
      choices: [
        Choice('', 'It can cause electric shock', correct: true),
        Choice('', 'It always becomes hot'),
        Choice('', 'It makes electricity disappear'),
        Choice('', 'It improves electrical connections'),
      ],
      explain: 'Water and electricity can create a serious electrical hazard.',
    ),
    QuizQuestion(
      prompt: 'When should you return to a flooded home?',
      choices: [
        Choice('', 'Immediately after the rain stops'),
        Choice('', 'When you become curious'),
        Choice('', 'When authorities indicate that it is safe', correct: true),
        Choice('', 'When the water becomes ankle-deep'),
      ],
      explain: 'Hazards can remain after floodwater begins to recede.',
    ),
  ],
  'typhoon-safety': [
    QuizQuestion(
      prompt: 'What should you do when a typhoon is approaching?',
      choices: [
        Choice('', 'Wait until the storm arrives before preparing.'),
        Choice('', 'Prepare emergency supplies and monitor official advisories.', correct: true),
        Choice('', 'Go outside to observe the weather.'),
        Choice('', 'Ignore weather warnings.'),
      ],
      explain: 'Preparing early and monitoring reliable information help you respond safely to changing conditions.',
    ),
    QuizQuestion(
      prompt: 'Which is a possible hazard associated with heavy rainfall during a typhoon?',
      choices: [
        Choice('', 'Flooding', correct: true),
        Choice('', 'Clear skies'),
        Choice('', 'Reduced water levels'),
        Choice('', 'Dry roads'),
      ],
      explain: 'Heavy rainfall can cause flooding and may also contribute to landslides.',
    ),
    QuizQuestion(
      prompt: 'What should you do when floodwater is present?',
      choices: [
        Choice('', 'Walk through it if it looks shallow.'),
        Choice('', 'Swim through it.'),
        Choice('', 'Stay away from it.', correct: true),
        Choice('', 'Drive through it quickly.'),
      ],
      explain: 'Floodwater can hide dangerous objects, contamination, deep areas, and electrical hazards.',
    ),
    QuizQuestion(
      prompt: 'What should you do if you see a fallen electrical wire?',
      choices: [
        Choice('', 'Touch it to determine whether it is active.'),
        Choice('', 'Move it away from the road.'),
        Choice('', 'Stay away and warn others to stay away.', correct: true),
        Choice('', 'Step over it carefully.'),
      ],
      explain: 'Fallen electrical wires can remain dangerous even when no sparks are visible.',
    ),
    QuizQuestion(
      prompt: 'Why should emergency supplies be prepared before a typhoon?',
      choices: [
        Choice('', 'To make the house look organized'),
        Choice('', 'To have essential items available when normal services may be disrupted', correct: true),
        Choice('', 'To encourage people to go outside'),
        Choice('', 'To avoid listening to authorities'),
      ],
      explain: 'Emergency supplies can help families manage basic needs during disruptions.',
    ),
    QuizQuestion(
      prompt: 'True or false: It is safe to play in floodwater if the water looks clean.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Floodwater can contain contaminants, debris, hidden holes, and other hazards even when it appears clean.',
    ),
    QuizQuestion(
      prompt: 'True or false: Learners should monitor official weather and emergency advisories.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Reliable information helps people make safer decisions.',
    ),
    QuizQuestion(
      prompt: 'True or false: The danger is completely over as soon as the strong winds stop.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Flooding, damaged structures, landslides, electrical hazards, and other dangers may remain after the storm.',
    ),
    QuizQuestion(
      prompt: 'True or false: People should follow evacuation instructions from authorities.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Evacuation orders are intended to move people away from identified hazards.',
    ),
    QuizQuestion(
      prompt: 'True or false: It is safe to touch a fallen electrical wire if it is not producing sparks.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Never touch fallen electrical wires. They may still be energized.',
    ),
  ],
  'evacuation-drills': [
    QuizQuestion(
      prompt: 'What should you do first when an earthquake begins while you are indoors?',
      choices: [
        Choice('', 'Run immediately outside'),
        Choice('', 'Drop, Cover, and Hold On', correct: true),
        Choice('', 'Stand beside a window'),
        Choice('', 'Use the elevator'),
      ],
      explain: 'During earthquake shaking, the immediate priority is to protect yourself from falling objects and debris.',
    ),
    QuizQuestion(
      prompt: 'What is the purpose of an evacuation drill?',
      choices: [
        Choice('', 'To make learners compete with one another'),
        Choice('', 'To practice safe emergency procedures', correct: true),
        Choice('', 'To give learners a break from class'),
        Choice('', 'To test how fast learners can run'),
      ],
      explain: 'Drills allow people to practice safe and organized responses before a real emergency occurs.',
    ),
    QuizQuestion(
      prompt: 'What should you do when a fire alarm sounds?',
      choices: [
        Choice('', 'Ignore it if you do not see flames'),
        Choice('', 'Wait until someone confirms the fire'),
        Choice('', 'Follow the established evacuation procedure', correct: true),
        Choice('', 'Hide under your desk'),
      ],
      explain: 'Fire alarms should be taken seriously, and learners should follow the established evacuation procedure.',
    ),
    QuizQuestion(
      prompt: 'Where should learners go after evacuating?',
      choices: [
        Choice('', 'The nearest store'),
        Choice('', 'Their favorite meeting place'),
        Choice('', 'The designated assembly area', correct: true),
        Choice('', 'Back to the classroom'),
      ],
      explain: 'The assembly area allows people to gather safely and enables teachers or safety personnel to conduct accountability procedures.',
    ),
    QuizQuestion(
      prompt: 'What should you do if you forget your backpack during a fire evacuation?',
      choices: [
        Choice('', 'Go back immediately'),
        Choice('', 'Ask a friend to retrieve it'),
        Choice('', 'Leave it and continue evacuating', correct: true),
        Choice('', 'Wait inside the building'),
      ],
      explain: 'Personal belongings should never take priority over personal safety.',
    ),
    QuizQuestion(
      prompt: 'True or false: An earthquake drill should begin with running toward the exit.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'During earthquake shaking, the immediate protective action is Drop, Cover, and Hold On.',
    ),
    QuizQuestion(
      prompt: 'True or false: Learners should know where their school\'s assembly area is located.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Knowing the assembly area helps learners evacuate efficiently and participate in accountability procedures.',
    ),
    QuizQuestion(
      prompt: 'True or false: It is acceptable to push classmates if you want to reach the exit first.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Pushing can cause falls, injuries, and dangerous crowding.',
    ),
    QuizQuestion(
      prompt: 'True or false: Learners should participate in the headcount after reaching the assembly area.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Accountability helps determine whether everyone has safely evacuated.',
    ),
    QuizQuestion(
      prompt: 'True or false: After evacuating a building, learners may return whenever they want to retrieve their belongings.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Never re-enter an evacuated building unless authorized personnel have declared it safe.',
    ),
  ],
  'go-bag': [
    QuizQuestion(
      prompt: 'What is the main purpose of an emergency go-bag?',
      choices: [
        Choice('', 'To carry entertainment items'),
        Choice('', 'To store valuable possessions'),
        Choice('', 'To provide essential supplies during an emergency or evacuation', correct: true),
        Choice('', 'To replace a regular school bag'),
      ],
      explain: 'A go-bag contains essential supplies that may help during an emergency or evacuation.',
    ),
    QuizQuestion(
      prompt: 'Which item is especially useful when there is a power outage?',
      choices: [
        Choice('', 'Flashlight', correct: true),
        Choice('', 'Decoration'),
        Choice('', 'Large toy'),
        Choice('', 'Jewelry'),
      ],
      explain: 'A flashlight can provide light when normal electricity is unavailable.',
    ),
    QuizQuestion(
      prompt: 'Why should a go-bag be checked regularly?',
      choices: [
        Choice('', 'To make it heavier'),
        Choice('', 'To remove all food'),
        Choice('', 'To replace expired, damaged, or outdated supplies', correct: true),
        Choice('', 'To make it difficult to carry'),
      ],
      explain: 'Emergency supplies must remain usable and appropriate for current needs.',
    ),
    QuizQuestion(
      prompt: 'Which is an appropriate item to include in a go-bag?',
      choices: [
        Choice('', 'Drinking water', correct: true),
        Choice('', 'Glass decorations'),
        Choice('', 'Large entertainment equipment'),
        Choice('', 'Unnecessary valuables'),
      ],
      explain: 'Safe drinking water is an important emergency supply.',
    ),
    QuizQuestion(
      prompt: 'Where should a go-bag ideally be kept?',
      choices: [
        Choice('', 'Somewhere nobody knows about'),
        Choice('', 'In an inaccessible storage area'),
        Choice('', 'In an accessible location known to household members', correct: true),
        Choice('', 'Outside in an unsecured area'),
      ],
      explain: 'A go-bag should be easy to locate and access when needed.',
    ),
    QuizQuestion(
      prompt: 'True or false: A go-bag should be prepared only after an emergency begins.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'The purpose of a go-bag is to have essential supplies ready before an emergency.',
    ),
    QuizQuestion(
      prompt: 'True or false: Necessary medicines may be included in an emergency go-bag.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Necessary medicines and personal health supplies should be considered when preparing a household go-bag.',
    ),
    QuizQuestion(
      prompt: 'True or false: It is a good idea to make the go-bag as heavy as possible.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'The bag should contain essential items while remaining manageable and portable.',
    ),
    QuizQuestion(
      prompt: 'True or false: A go-bag should be updated as family members\' needs change.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Clothing sizes, medicines, food requirements, and other needs may change over time.',
    ),
    QuizQuestion(
      prompt: 'True or false: An emergency go-bag should contain every valuable item in the house.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'A go-bag is for essential emergency supplies, not for transporting all household valuables.',
    ),
  ],
  'emergency-comm': [
    QuizQuestion(
      prompt: 'What is the primary purpose of emergency communication?',
      choices: [
        Choice('', 'To make people panic quickly'),
        Choice('', 'To share important information that helps people respond safely', correct: true),
        Choice('', 'To increase social media activity'),
        Choice('', 'To communicate only with friends'),
      ],
      explain: 'Emergency communication helps people receive and share information needed for safety and appropriate response.',
    ),
    QuizQuestion(
      prompt: 'Which is the best emergency message?',
      choices: [
        Choice('', '“OMG!!! Something terrible happened!!!”'),
        Choice('', '“Everyone share this immediately!!!”'),
        Choice('', '“I am safe and at the designated evacuation center. I will update you when possible.”', correct: true),
        Choice('', '“I don\'t know what happened, but something bad is coming.”'),
      ],
      explain: 'The message is calm, clear, useful, and does not unnecessarily create panic.',
    ),
    QuizQuestion(
      prompt: 'True or false: A message being widely shared on social media means that it is automatically reliable.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Popularity does not guarantee accuracy. Emergency information should be verified through reliable sources.',
    ),
    QuizQuestion(
      prompt: 'Which should you do before forwarding an emergency message?',
      choices: [
        Choice('', 'Check its source', correct: true),
        Choice('', 'Make the message more alarming'),
        Choice('', 'Remove the source'),
        Choice('', 'Send it to everyone immediately'),
      ],
      explain: 'Checking the source helps prevent the spread of misinformation.',
    ),
    QuizQuestion(
      prompt: 'Which information is most important when reporting an emergency?',
      choices: [
        Choice('', 'Your favorite social media platform'),
        Choice('', 'The exact location and nature of the emergency', correct: true),
        Choice('', 'The number of followers you have'),
        Choice('', 'Your opinion about the emergency'),
      ],
      explain: 'Location and the nature of the emergency help responders understand where assistance is needed and what kind of response may be appropriate.',
    ),
    QuizQuestion(
      prompt: 'True or false: A learner should risk entering a dangerous area to obtain information before contacting authorities.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Personal safety comes first. Do not enter dangerous areas just to gather information.',
    ),
    QuizQuestion(
      prompt: 'Your phone is at 10% battery after a major disaster. What should you do?',
      choices: [
        Choice('', 'Spend the battery watching videos'),
        Choice('', 'Make unnecessary calls'),
        Choice('', 'Conserve the battery for important communication', correct: true),
        Choice('', 'Continuously refresh social media'),
      ],
      explain: 'Conserving battery power helps maintain access to important communication.',
    ),
    QuizQuestion(
      prompt: 'A friend sends you an unverified message saying that your community must evacuate immediately. What should you do first?',
      choices: [
        Choice('', 'Forward it to everyone'),
        Choice('', 'Verify the information through a reliable source', correct: true),
        Choice('', 'Add more alarming details'),
        Choice('', 'Ignore all official announcements'),
      ],
      explain: 'Verify the information before sharing or acting on an unverified claim.',
    ),
    QuizQuestion(
      prompt: 'Which is an example of a backup communication plan?',
      choices: [
        Choice('', 'Depending entirely on social media'),
        Choice('', 'Having an agreed family meeting place if phones do not work', correct: true),
        Choice('', 'Refusing to communicate with anyone'),
        Choice('', 'Waiting for rumors online'),
      ],
      explain: 'A predetermined meeting place can provide an alternative when communication technology fails.',
    ),
    QuizQuestion(
      prompt: 'An earthquake occurs at school. A student receives a message from a classmate saying, “Run outside immediately! The building will collapse!” The student does not know whether the information is true. What is the safest general response?',
      choices: [
        Choice('', 'Immediately run without following school procedures'),
        Choice('', 'Post the message publicly'),
        Choice('', 'Follow established emergency procedures and listen to responsible authorities', correct: true),
        Choice('', 'Ignore everyone and continue studying'),
      ],
      explain: 'During an emergency, learners should follow established safety procedures and instructions from responsible authorities rather than acting on an unverified rumor.',
    ),
  ],
  'stranger-danger': [
    QuizQuestion(
      prompt: 'What is the main purpose of stranger-danger education?',
      choices: [
        Choice('', 'To make children afraid of everyone they do not know'),
        Choice('', 'To teach children practical skills for recognizing and responding to unsafe situations', correct: true),
        Choice('', 'To prevent children from talking to anyone'),
        Choice('', 'To teach children to avoid all adults'),
      ],
      explain: 'The goal is to develop practical safety skills rather than make children afraid of everyone.',
    ),
    QuizQuestion(
      prompt: 'True or false: Every unfamiliar person is dangerous.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Being unfamiliar does not automatically mean someone is dangerous. Children should focus on unsafe behaviors and situations.',
    ),
    QuizQuestion(
      prompt: 'What should a child do if an unfamiliar person asks them to go somewhere?',
      choices: [
        Choice('', 'Go with them immediately'),
        Choice('', 'Accept because the person is an adult'),
        Choice('', 'Check with a trusted adult first', correct: true),
        Choice('', 'Keep it secret'),
      ],
      explain: 'Children should verify the request with a trusted adult before going anywhere.',
    ),
    QuizQuestion(
      prompt: 'What does "No–Go–Tell" mean?',
      choices: [
        Choice('', 'No talking, go home, tell nobody'),
        Choice('', 'Say no, move away, and tell a trusted adult', correct: true),
        Choice('', 'Say yes, follow the person, and stay quiet'),
        Choice('', 'Ignore every person'),
      ],
      explain: 'No–Go–Tell is a simple strategy for responding to potentially unsafe situations.',
    ),
    QuizQuestion(
      prompt: 'True or false: A child should keep an unsafe secret if an adult promises them a gift.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Children should tell a trusted adult about unsafe secrets or inappropriate requests.',
    ),
    QuizQuestion(
      prompt: 'Which is an example of a trusted adult?',
      choices: [
        Choice('', 'An unknown person online'),
        Choice('', 'A person who asks you to keep secrets'),
        Choice('', 'A parent, guardian, teacher, or other responsible adult approved by your caregiver', correct: true),
        Choice('', 'Someone who offers you money'),
      ],
      explain: 'A trusted adult is someone responsible for helping protect and support the child.',
    ),
    QuizQuestion(
      prompt: 'A person online asks a child to send a private photograph and says: “Don\'t tell your parents.” What should the child do?',
      choices: [
        Choice('', 'Send the photograph'),
        Choice('', 'Keep the secret'),
        Choice('', 'Stop communicating and tell a trusted adult', correct: true),
        Choice('', 'Meet the person'),
      ],
      explain: 'Requests for private images combined with secrecy are important warning signs.',
    ),
    QuizQuestion(
      prompt: 'Which information should children generally keep private online?',
      choices: [
        Choice('', 'Favorite color'),
        Choice('', 'Favorite school subject'),
        Choice('', 'Home address and passwords', correct: true),
        Choice('', 'Favorite animal'),
      ],
      explain: 'Personal information such as addresses and passwords should be protected.',
    ),
    QuizQuestion(
      prompt: 'True or false: Children should prioritize being polite even when someone makes them feel unsafe.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Personal safety is more important than being polite to someone who is making you feel unsafe.',
    ),
    QuizQuestion(
      prompt: 'A child becomes separated from their family in a shopping mall. What is the safest general response?',
      choices: [
        Choice('', 'Leave the mall with the first person who offers help'),
        Choice('', 'Go outside and search alone'),
        Choice('', 'Seek help from appropriate responsible personnel or another safe location', correct: true),
        Choice('', 'Hide somewhere'),
      ],
      explain: 'The child should seek assistance from appropriate responsible adults or personnel in a safe public setting.',
    ),
  ],
  'cyber-safety': [
    QuizQuestion(
      prompt: 'Which best describes cyberbullying?',
      choices: [
        Choice('', 'Any disagreement between two people online'),
        Choice('', 'Harmful behavior directed toward another person through digital technology', correct: true),
        Choice('', 'Playing an online game for several hours'),
        Choice('', 'Posting a different opinion from your friends'),
      ],
      explain: 'Cyberbullying involves harmful behavior through digital technologies. Not every disagreement or different opinion is cyberbullying.',
    ),
    QuizQuestion(
      prompt: 'Someone repeatedly sends threatening messages to a learner. What should the learner do?',
      choices: [
        Choice('', 'Threaten the person back'),
        Choice('', 'Post the person\'s private information'),
        Choice('', 'Save appropriate evidence, block/report as appropriate, and tell a trusted adult', correct: true),
        Choice('', 'Invite more people into the argument'),
      ],
      explain: 'Retaliation can make the situation worse. Appropriate evidence, reporting, blocking, and seeking help are safer responses.',
    ),
    QuizQuestion(
      prompt: 'Which information should generally be kept private?',
      choices: [
        Choice('', 'Favorite school subject'),
        Choice('', 'Favorite sport'),
        Choice('', 'Password', correct: true),
        Choice('', 'Favorite color'),
      ],
      explain: 'Passwords should be kept private and protected.',
    ),
    QuizQuestion(
      prompt: 'True or false: You should forward an embarrassing photograph of a classmate if your friends ask you to.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Do not participate in spreading embarrassing or private content.',
    ),
    QuizQuestion(
      prompt: 'What should you do when an unknown person online asks for your home address?',
      choices: [
        Choice('', 'Give it if they seem friendly'),
        Choice('', 'Ask for their address first'),
        Choice('', 'Do not share it and tell a trusted adult if necessary', correct: true),
        Choice('', 'Post it publicly'),
      ],
      explain: 'Personal location information should be protected.',
    ),
    QuizQuestion(
      prompt: 'Which is the safest response to a suspicious prize message?',
      choices: [
        Choice('', 'Send your password'),
        Choice('', 'Click immediately'),
        Choice('', 'Share the message with everyone'),
        Choice('', 'Do not provide personal information and seek help if needed', correct: true),
      ],
      explain: 'Unexpected prizes combined with requests for sensitive information are warning signs.',
    ),
    QuizQuestion(
      prompt: 'True or false: Everything someone posts online is automatically true.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Online information should be evaluated carefully.',
    ),
    QuizQuestion(
      prompt: 'Which is an example of responsible bystander behavior?',
      choices: [
        Choice('', 'Sharing the bullying post'),
        Choice('', 'Reacting with laughing emojis'),
        Choice('', 'Supporting the targeted person and reporting harmful content', correct: true),
        Choice('', 'Joining the argument'),
      ],
      explain: 'Responsible bystanders do not contribute to the harm and can help connect the targeted person with support.',
    ),
    QuizQuestion(
      prompt: 'A person creates a fake account using another student\'s name and photograph. What online safety concern is involved?',
      choices: [
        Choice('', 'Impersonation', correct: true),
        Choice('', 'Password strength'),
        Choice('', 'Screen time'),
        Choice('', 'Online shopping'),
      ],
      explain: 'Creating an account to pretend to be another person is impersonation.',
    ),
    QuizQuestion(
      prompt: 'What does the first “S” in STOP–SAVE–BLOCK/REPORT–TELL remind learners to do?',
      choices: [
        Choice('', 'Share immediately'),
        Choice('', 'Stop and avoid reacting impulsively', correct: true),
        Choice('', 'Search for the person'),
        Choice('', 'Send a threatening response'),
      ],
      explain: 'Pause before responding.',
    ),
  ],
  'road-safety': [
    QuizQuestion(
      prompt: 'What should you do before crossing a road?',
      choices: [
        Choice('', 'Run quickly'),
        Choice('', 'Look at your phone'),
        Choice('', 'Stop, look, listen, and make sure it is safe', correct: true),
        Choice('', 'Follow the person in front of you without checking'),
      ],
      explain: 'Stopping and checking the road helps you identify approaching vehicles and other hazards.',
    ),
    QuizQuestion(
      prompt: 'True or false: A pedestrian crossing means you no longer need to watch for vehicles.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Pedestrian crossings help designate where people can cross, but pedestrians should remain alert and watch for traffic.',
    ),
    QuizQuestion(
      prompt: 'What should you do when the pedestrian signal tells you to wait?',
      choices: [
        Choice('', 'Cross quickly'),
        Choice('', 'Wait', correct: true),
        Choice('', 'Run across the road'),
        Choice('', 'Follow another person'),
      ],
      explain: 'Follow the pedestrian signal and wait until crossing is permitted and safe.',
    ),
    QuizQuestion(
      prompt: 'Which behavior is safest for a passenger in a car?',
      choices: [
        Choice('', 'Standing on the seat'),
        Choice('', 'Distracting the driver'),
        Choice('', 'Wearing a seat belt', correct: true),
        Choice('', 'Opening the door while moving'),
      ],
      explain: 'Proper seat-belt use is an important passenger safety behavior.',
    ),
    QuizQuestion(
      prompt: 'A learner is texting while crossing a street. What is the main problem?',
      choices: [
        Choice('', 'The phone may be expensive'),
        Choice('', 'The learner is distracted', correct: true),
        Choice('', 'The learner is walking slowly'),
        Choice('', 'The learner is using technology'),
      ],
      explain: 'Looking at a phone can reduce awareness of vehicles and other hazards.',
    ),
    QuizQuestion(
      prompt: 'True or false: You should assume that every driver can see you when you are crossing the road.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Never assume that a driver has seen you. Make sure the crossing is safe.',
    ),
    QuizQuestion(
      prompt: 'Which is an appropriate safety practice when riding a bicycle?',
      choices: [
        Choice('', 'Wearing a properly fitted helmet', correct: true),
        Choice('', 'Using a phone while riding'),
        Choice('', 'Riding recklessly'),
        Choice('', 'Ignoring traffic signs'),
      ],
      explain: 'A properly fitted helmet is an important protective measure for cyclists.',
    ),
    QuizQuestion(
      prompt: 'Why can crossing between parked vehicles be dangerous?',
      choices: [
        Choice('', 'It takes longer'),
        Choice('', 'Parked vehicles can block visibility', correct: true),
        Choice('', 'The road becomes wider'),
        Choice('', 'It is always crowded'),
      ],
      explain: 'Parked vehicles can prevent pedestrians from seeing approaching vehicles and can prevent drivers from seeing pedestrians.',
    ),
    QuizQuestion(
      prompt: 'What should you do when approaching a large vehicle\'s blind spot?',
      choices: [
        Choice('', 'Stay there'),
        Choice('', 'Move closer'),
        Choice('', 'Avoid the blind spot and remain where the driver can see you', correct: true),
        Choice('', 'Walk directly behind the vehicle'),
      ],
      explain: 'Large vehicles have areas that drivers may not be able to see clearly.',
    ),
    QuizQuestion(
      prompt: 'True or false: Vehicles can always stop immediately when a pedestrian steps into the road.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Vehicles require time and distance to stop, and stopping ability depends on several factors.',
    ),
  ],
  'first-aid': [
    QuizQuestion(
      prompt: 'What should you do before helping an injured person?',
      choices: [
        Choice('', 'Immediately move the person'),
        Choice('', 'Check whether the scene is safe', correct: true),
        Choice('', 'Give the person water'),
        Choice('', 'Ask the person to stand'),
      ],
      explain: 'Scene safety should be checked before approaching the injured person. Your safety is an important part of first aid.',
    ),
    QuizQuestion(
      prompt: 'What are the three basic emergency actions discussed in this module?',
      choices: [
        Choice('', 'Run, Hide, Wait'),
        Choice('', 'Stop, Sit, Sleep'),
        Choice('', 'Check, Call, Care', correct: true),
        Choice('', 'Look, Walk, Leave'),
      ],
      explain: 'Check the scene and person, call for appropriate assistance, and provide appropriate care.',
    ),
    QuizQuestion(
      prompt: 'A person has severe bleeding from a wound. What is an important immediate first-aid action?',
      choices: [
        Choice('', 'Ignore the bleeding'),
        Choice('', 'Apply appropriate direct pressure', correct: true),
        Choice('', 'Give the person food'),
        Choice('', 'Ask the person to exercise'),
      ],
      explain: 'Direct pressure is an important measure for controlling external bleeding while appropriate emergency assistance is obtained.',
    ),
    QuizQuestion(
      prompt: 'What should be used to cool a thermal burn?',
      choices: [
        Choice('', 'Toothpaste'),
        Choice('', 'Butter'),
        Choice('', 'Clean, cool running water', correct: true),
        Choice('', 'Cooking oil'),
      ],
      explain: 'Clean, cool running water is recommended for cooling burns. Household substances such as butter or toothpaste should not be used.',
    ),
    QuizQuestion(
      prompt: 'A person is unresponsive and not breathing normally. What should happen?',
      choices: [
        Choice('', 'Leave the person alone'),
        Choice('', 'Give them food'),
        Choice('', 'Activate emergency assistance and provide CPR/AED care if trained and appropriate', correct: true),
        Choice('', 'Ask them to walk around'),
      ],
      explain: 'An unresponsive person who is not breathing normally or is only gasping requires immediate emergency action.',
    ),
    QuizQuestion(
      prompt: 'True or false: A learner should enter a dangerous area to rescue an injured person immediately.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Do not place yourself in danger. Check the scene first and obtain appropriate assistance.',
    ),
    QuizQuestion(
      prompt: 'True or false: First aid replaces professional medical treatment.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'First aid provides immediate assistance while professional medical care is being obtained or while waiting for emergency responders.',
    ),
    QuizQuestion(
      prompt: 'Which situation may require immediate emergency assistance?',
      choices: [
        Choice('', 'Minor paper cut'),
        Choice('', 'Life-threatening bleeding', correct: true),
        Choice('', 'Mild temporary discomfort'),
        Choice('', 'Small superficial scrape'),
      ],
      explain: 'Life-threatening bleeding requires immediate emergency assistance and appropriate first aid.',
    ),
    QuizQuestion(
      prompt: 'A person may have a serious neck or spinal injury after an accident. What should you generally avoid?',
      choices: [
        Choice('', 'Calling for help'),
        Choice('', 'Monitoring the person'),
        Choice('', 'Unnecessary movement', correct: true),
        Choice('', 'Keeping the area safe'),
      ],
      explain: 'Unnecessary movement can potentially worsen an injury.',
    ),
    QuizQuestion(
      prompt: 'What is the most important overall principle when providing first aid?',
      choices: [
        Choice('', 'Do everything possible, even without training'),
        Choice('', 'Help safely and within your level of training', correct: true),
        Choice('', 'Always move the injured person'),
        Choice('', 'Wait until someone else notices the emergency'),
      ],
      explain: 'Good first aid means responding safely, obtaining appropriate help, and providing care appropriate to the condition and your training.',
    ),
  ],
  'bullying': [
    QuizQuestion(
      prompt: 'Which statement best describes bullying?',
      choices: [
        Choice('', 'Every disagreement between two learners'),
        Choice('', 'Harmful behavior that may involve repetition, a power imbalance, or difficulty defending oneself', correct: true),
        Choice('', 'Any joke between friends'),
        Choice('', 'Any situation in which someone feels disappointed'),
      ],
      explain: 'Bullying commonly involves harmful behavior that is repeated or forms a pattern and may involve an imbalance of power. However, serious one-time incidents should also be reported when they involve threats, violence, or significant harm.',
    ),
    QuizQuestion(
      prompt: 'Which is an example of cyberbullying?',
      choices: [
        Choice('', 'Forgetting to bring a notebook'),
        Choice('', 'Disagreeing with a friend'),
        Choice('', 'Repeatedly posting humiliating comments about a classmate online', correct: true),
        Choice('', 'Asking a teacher a question'),
      ],
      explain: 'Cyberbullying involves harmful behaviour carried out through digital technology or online platforms.',
    ),
    QuizQuestion(
      prompt: 'True or false: A learner should physically fight back when being bullied.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Physical retaliation can increase danger. Learners should prioritize safety and seek help from trusted adults.',
    ),
    QuizQuestion(
      prompt: 'You witness a classmate being repeatedly excluded by a group. What is an appropriate response?',
      choices: [
        Choice('', 'Join the group so you will not be excluded.'),
        Choice('', 'Spread the story to other classmates.'),
        Choice('', 'Encourage the behavior.'),
        Choice('', 'Avoid participating and seek help from a trusted adult.', correct: true),
      ],
      explain: 'A safe bystander response is to avoid encouraging the behavior and seek appropriate assistance.',
    ),
    QuizQuestion(
      prompt: 'Which is an appropriate action when experiencing cyberbullying?',
      choices: [
        Choice('', 'Threaten the sender'),
        Choice('', 'Post the sender\'s private information'),
        Choice('', 'Save relevant evidence and seek help', correct: true),
        Choice('', 'Send the message to everyone'),
      ],
      explain: 'Keeping relevant evidence and seeking help can assist adults in addressing the situation without escalating the conflict.',
    ),
    QuizQuestion(
      prompt: 'True or false: A person who is bullied is responsible for causing the bullying.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Responsibility for harmful behavior belongs to the person who chooses to engage in it.',
    ),
    QuizQuestion(
      prompt: 'What is an upstander?',
      choices: [
        Choice('', 'Someone who encourages bullying'),
        Choice('', 'Someone who safely takes constructive action when witnessing harmful behavior', correct: true),
        Choice('', 'Someone who spreads rumors'),
        Choice('', 'Someone who ignores every problem'),
      ],
      explain: 'An upstander takes a safe and constructive action, such as supporting someone or seeking adult help.',
    ),
    QuizQuestion(
      prompt: 'Which situation requires immediate adult attention?',
      choices: [
        Choice('', 'Two friends disagree about which game to play'),
        Choice('', 'A learner forgets homework'),
        Choice('', 'A learner receives a serious threat of violence', correct: true),
        Choice('', 'Two classmates have different opinions'),
      ],
      explain: 'Serious threats of violence should be reported immediately to a trusted adult and handled according to appropriate safety procedures.',
    ),
    QuizQuestion(
      prompt: 'True or false: If you are unsure whether something is bullying, you should never tell an adult.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'If you are concerned about someone\'s safety or well-being, it is appropriate to tell a trusted adult even if you are unsure how the situation should be classified.',
    ),
    QuizQuestion(
      prompt: 'Which is the safest general approach to bullying?',
      choices: [
        Choice('', 'Retaliate'),
        Choice('', 'Ignore every situation'),
        Choice('', 'Prioritize safety, seek help, and avoid encouraging harmful behavior', correct: true),
        Choice('', 'Publicly embarrass the person responsible'),
      ],
      explain: 'Safety, appropriate reporting, support, and responsible action are central to bullying prevention and response.',
    ),
  ],
  'water-safety': [
    QuizQuestion(
      prompt: 'Which is the safest general rule for children around water?',
      choices: [
        Choice('', 'Swim alone if you are a strong swimmer.'),
        Choice('', 'Swim only when appropriate supervision is available.', correct: true),
        Choice('', 'Enter the water whenever it looks calm.'),
        Choice('', 'Follow friends even when they break safety rules.'),
      ],
      explain: 'Appropriate supervision is an important part of preventing water-related emergencies.',
    ),
    QuizQuestion(
      prompt: 'True or false: A person should dive into water even when the depth is unknown.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Diving into unknown or shallow water can cause serious injuries.',
    ),
    QuizQuestion(
      prompt: 'Which is a possible hazard in open water?',
      choices: [
        Choice('', 'Strong currents'),
        Choice('', 'Sudden changes in depth'),
        Choice('', 'Hidden underwater objects'),
        Choice('', 'All of the above', correct: true),
      ],
      explain: 'Open water can contain many hazards that may not be visible from the surface.',
    ),
    QuizQuestion(
      prompt: 'A learner sees someone struggling in deep water. What should the learner generally do?',
      choices: [
        Choice('', 'Jump in immediately.'),
        Choice('', 'Ask another child to jump in.'),
        Choice('', 'Alert a lifeguard or responsible adult and use a reach-or-throw approach when appropriate.', correct: true),
        Choice('', 'Ignore the situation.'),
      ],
      explain: 'An untrained rescuer can become a victim. Getting trained help and using a reach-or-throw approach when safe is generally safer.',
    ),
    QuizQuestion(
      prompt: 'Which item is specifically designed to provide flotation assistance during appropriate water activities?',
      choices: [
        Choice('', 'Plastic toy'),
        Choice('', 'Inflatable ball'),
        Choice('', 'Properly fitted life jacket', correct: true),
        Choice('', 'Beach towel'),
      ],
      explain: 'A properly fitted life jacket is designed as safety equipment for appropriate water activities.',
    ),
    QuizQuestion(
      prompt: 'True or false: Swimming ability should determine the type of water activity a learner participates in.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Learners should recognize their abilities and avoid entering water that exceeds their skill level.',
    ),
    QuizQuestion(
      prompt: 'You are swimming at a beach when the lifeguard tells everyone to leave the water. What should you do?',
      choices: [
        Choice('', 'Stay because you are not scared.'),
        Choice('', 'Continue swimming with your friends.'),
        Choice('', 'Leave the water and follow the lifeguard\'s instructions.', correct: true),
        Choice('', 'Ignore the warning.'),
      ],
      explain: 'Lifeguards monitor conditions and provide safety instructions. Their directions should be followed promptly.',
    ),
    QuizQuestion(
      prompt: 'Which behavior is unsafe around a swimming pool?',
      choices: [
        Choice('', 'Walking'),
        Choice('', 'Following pool rules'),
        Choice('', 'Running', correct: true),
        Choice('', 'Listening to the lifeguard'),
      ],
      explain: 'Running around a pool increases the risk of slipping, falling, and injury.',
    ),
    QuizQuestion(
      prompt: 'True or false: Floodwater can contain hidden hazards and should not automatically be treated as safe water for recreation.',
      choices: [
        Choice('', 'True', correct: true),
        Choice('', 'False'),
      ],
      explain: 'Floodwater can contain currents, debris, contamination, unstable surfaces, and other hazards.',
    ),
    QuizQuestion(
      prompt: 'A learner is tired while swimming and begins having difficulty staying afloat. What is the safest action?',
      choices: [
        Choice('', 'Continue swimming to prove they are strong.'),
        Choice('', 'Move farther from shore.'),
        Choice('', 'Signal for help and follow the available safety or rescue instructions.', correct: true),
        Choice('', 'Hold their breath and dive underwater.'),
      ],
      explain: 'Recognizing difficulty early and seeking help can prevent a situation from becoming more serious.',
    ),
  ],
  'household-electricity': [
    QuizQuestion(
      prompt: 'You find a bottle containing a liquid that you do not recognize. What should you do?',
      choices: [
        Choice('', 'Smell it to find out what it is'),
        Choice('', 'Taste a small amount'),
        Choice('', 'Move away and tell a trusted adult', correct: true),
        Choice('', 'Pour it into another container'),
      ],
      explain: 'Unknown substances should never be tasted, smelled closely, or handled unnecessarily. Move away and tell a trusted adult.',
    ),
    QuizQuestion(
      prompt: 'Which statement about medicine is safest?',
      choices: [
        Choice('', 'Medicine is safe because it is sold in a bottle.'),
        Choice('', 'Medicine can be taken whenever someone feels sick.'),
        Choice('', 'Medicine should be used only as directed by an appropriate adult or healthcare professional.', correct: true),
        Choice('', 'Children can share medicine with friends.'),
      ],
      explain: 'Medicine must be used appropriately and should not be shared or taken without proper direction.',
    ),
    QuizQuestion(
      prompt: 'Why should cleaning products not be mixed?',
      choices: [
        Choice('', 'They may change color.'),
        Choice('', 'They may produce dangerous reactions or substances.', correct: true),
        Choice('', 'They may become expensive.'),
        Choice('', 'They may smell better.'),
      ],
      explain: 'Some chemical combinations can create dangerous reactions or harmful gases.',
    ),
    QuizQuestion(
      prompt: 'You notice that an electrical cord has exposed wires. What should you do?',
      choices: [
        Choice('', 'Touch the wires carefully.'),
        Choice('', 'Cover them yourself with tape.'),
        Choice('', 'Continue using the appliance.'),
        Choice('', 'Stay away and tell an adult.', correct: true),
      ],
      explain: 'Damaged electrical equipment can cause shock or fire. Do not attempt to repair it yourself.',
    ),
    QuizQuestion(
      prompt: 'True or false: It is safe to use an electrical appliance with wet hands if you are careful.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Wet hands can increase the risk of electric shock.',
    ),
    QuizQuestion(
      prompt: 'Which of the following is an electrical hazard?',
      choices: [
        Choice('', 'A properly stored book'),
        Choice('', 'A damaged electrical cord', correct: true),
        Choice('', 'A clean table'),
        Choice('', 'A closed cupboard'),
      ],
      explain: 'Damaged electrical cords can create shock and fire hazards.',
    ),
    QuizQuestion(
      prompt: 'You see a young child holding a button battery. What should you do?',
      choices: [
        Choice('', 'Let the child play with it'),
        Choice('', 'Put it in your mouth to demonstrate that it is not food'),
        Choice('', 'Tell a trusted adult immediately and keep the battery away from the child', correct: true),
        Choice('', 'Hide the battery somewhere'),
      ],
      explain: 'Button or coin batteries can be extremely dangerous if swallowed.',
    ),
    QuizQuestion(
      prompt: 'Someone may have swallowed a household chemical. What should happen first?',
      choices: [
        Choice('', 'The child should be made to vomit immediately.'),
        Choice('', 'A trusted adult should be informed immediately and appropriate professional help should be contacted.', correct: true),
        Choice('', 'The child should drink another chemical to neutralize it.'),
        Choice('', 'The child should be left alone.'),
      ],
      explain: 'Suspected poisoning requires prompt adult assistance and professional guidance. Do not induce vomiting unless specifically instructed by a qualified professional.',
    ),
    QuizQuestion(
      prompt: 'True or false: It is safe to insert a metal object into an electrical outlet if the outlet appears empty.',
      choices: [
        Choice('', 'True'),
        Choice('', 'False', correct: true),
      ],
      explain: 'Electrical outlets should never be treated as toys or investigated with objects.',
    ),
    QuizQuestion(
      prompt: 'A friend is receiving an electric shock. What should you NOT do?',
      choices: [
        Choice('', 'Alert an adult'),
        Choice('', 'Move away from the electrical danger'),
        Choice('', 'Grab the person immediately with your bare hands', correct: true),
        Choice('', 'Seek emergency assistance when appropriate'),
      ],
      explain: 'Touching someone who is still connected to an electrical source can put you in danger as well.',
    ),
  ],
};
