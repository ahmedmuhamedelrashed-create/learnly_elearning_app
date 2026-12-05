import '../../../core/l10n/localized_text.dart';
import '../domain/course.dart';

LocalizedText _t(String en, String ar) => LocalizedText(en: en, ar: ar);

Question _q(
  String id,
  LocalizedText prompt,
  List<LocalizedText> options,
  int correct,
  LocalizedText why,
) => Question(
  id: id,
  prompt: prompt,
  options: options,
  correctIndex: correct,
  explanation: why,
);

/// Bundled catalog. Ids are stable strings because they are persisted inside
/// enrolments: renaming one orphans the user's progress.
final List<Course> courseFixtures = [
  Course(
    id: 'dart-essentials',
    title: _t('Dart Essentials', 'أساسيات لغة دارت'),
    description: _t(
      'The language features you use every day in Flutter: types, null safety, collections and async code.',
      'ميزات اللغة التي تستخدمها يوميًا في فلاتر: الأنواع، الأمان من القيم الفارغة، المجموعات، والبرمجة غير المتزامنة.',
    ),
    category: _t('Programming', 'البرمجة'),
    level: CourseLevel.beginner,
    instructor: 'Lina Haddad',
    seedRatingAverage: 4.6,
    seedRatingCount: 128,
    lessons: [
      Lesson(
        id: 'types-and-vars',
        minutes: 8,
        title: _t('Types and variables', 'الأنواع والمتغيرات'),
        body: _t(
          'Dart is statically typed but infers types with var. Use final for values assigned once and const for compile-time constants. Prefer final by default; it makes data flow easier to read.',
          'دارت لغة ذات أنواع ثابتة لكنها تستنتج النوع عند استخدام var. استخدم final للقيم التي تُسند مرة واحدة و const للثوابت وقت الترجمة. فضّل final افتراضيًا لأنه يجعل تدفق البيانات أوضح.',
        ),
      ),
      Lesson(
        id: 'null-safety',
        minutes: 10,
        title: _t('Null safety', 'الأمان من القيم الفارغة'),
        body: _t(
          'A type is non-nullable unless it ends with ?. Use ?. and ?? to handle null inline, and promote a nullable local variable with a null check instead of using the ! operator.',
          'النوع لا يقبل القيمة الفارغة ما لم ينتهِ بـ ?. استخدم ?. و ?? للتعامل مع null، وحوّل المتغير المحلي القابل لـ null بفحص صريح بدل استخدام العامل !.',
        ),
      ),
      Lesson(
        id: 'collections',
        minutes: 12,
        title: _t('Collections', 'المجموعات'),
        body: _t(
          'List, Set and Map have literal syntax, plus collection if, collection for and spread. Prefer immutable copies like [...old, item] when the list is part of state.',
          'للقوائم والمجموعات والخرائط صيغة حرفية، إضافة إلى if و for داخل المجموعة وعامل النشر. فضّل النسخ غير القابلة للتعديل مثل [...old, item] عندما تكون القائمة جزءًا من الحالة.',
        ),
      ),
      Lesson(
        id: 'async',
        minutes: 14,
        title: _t('Futures and async/await', 'العقود والبرمجة غير المتزامنة'),
        body: _t(
          'A Future represents a value that arrives later. async functions return a Future, and await pauses only that function. Wrap awaits in try/catch where failure is expected, such as I/O.',
          'يمثل Future قيمة تصل لاحقًا. الدوال async تعيد Future، وawait يوقف الدالة الحالية فقط. ضع await داخل try/catch حيث يُتوقع الفشل مثل عمليات الإدخال والإخراج.',
        ),
      ),
    ],
    quiz: Quiz(
      questions: [
        _q(
          'dart-q1',
          _t(
            'Which keyword declares a compile-time constant?',
            'أي كلمة تعلن ثابتًا وقت الترجمة؟',
          ),
          [_t('final', 'final'), _t('const', 'const'), _t('var', 'var')],
          1,
          _t(
            'const values are fixed at compile time; final is fixed at first assignment.',
            'قيم const تُحدد وقت الترجمة، أما final فتُحدد عند أول إسناد.',
          ),
        ),
        _q(
          'dart-q2',
          _t(
            'What does `name ?? "guest"` return when name is null?',
            'ماذا يعيد `name ?? "guest"` عندما يكون name فارغًا؟',
          ),
          [
            _t('null', 'null'),
            _t('"guest"', '"guest"'),
            _t('A compile error', 'خطأ ترجمة'),
          ],
          1,
          _t(
            '?? returns the right side when the left side is null.',
            'العامل ?? يعيد الطرف الأيمن عندما يكون الأيسر null.',
          ),
        ),
        _q(
          'dart-q3',
          _t(
            'Which expression builds a new list with an extra item?',
            'أي تعبير ينشئ قائمة جديدة بعنصر إضافي؟',
          ),
          [
            _t('list.add(x)', 'list.add(x)'),
            _t('[...list, x]', '[...list, x]'),
            _t('list.length = 1', 'list.length = 1'),
          ],
          1,
          _t(
            'The spread creates a copy; add mutates the original.',
            'النشر ينشئ نسخة، بينما add يعدّل الأصل.',
          ),
        ),
        _q(
          'dart-q4',
          _t(
            'What does await do inside an async function?',
            'ماذا يفعل await داخل دالة async؟',
          ),
          [
            _t('Blocks the whole app', 'يوقف التطبيق كله'),
            _t(
              'Pauses only that function until the Future completes',
              'يوقف تلك الدالة فقط حتى يكتمل Future',
            ),
            _t('Runs the code on another thread', 'يشغّل الكود على مسار آخر'),
          ],
          1,
          _t(
            'The event loop keeps running; only the awaiting function is suspended.',
            'حلقة الأحداث تستمر، والدالة المنتظِرة فقط هي المعلّقة.',
          ),
        ),
      ],
    ),
  ),
  Course(
    id: 'bloc-state',
    title: _t('State Management with Bloc', 'إدارة الحالة باستخدام Bloc'),
    description: _t(
      'Model screen state explicitly with Cubits, keep widgets dumb, and test state transitions without a UI.',
      'نمذجة حالة الشاشة بوضوح باستخدام Cubit، وإبقاء الواجهات بسيطة، واختبار انتقالات الحالة دون واجهة.',
    ),
    category: _t('Flutter', 'فلاتر'),
    level: CourseLevel.intermediate,
    instructor: 'Omar Farouk',
    seedRatingAverage: 4.8,
    seedRatingCount: 96,
    lessons: [
      Lesson(
        id: 'why-bloc',
        minutes: 9,
        title: _t('Why a state container', 'لماذا نحتاج حاوية للحالة'),
        body: _t(
          'setState works for state owned by one widget. Once two screens need the same data, lift it into an object that outlives the widgets and let them subscribe.',
          'يصلح setState للحالة التي يملكها ودجت واحد. وعندما تحتاج شاشتان إلى البيانات نفسها، انقلها إلى كائن يعيش أطول من الودجات ودعها تشترك فيه.',
        ),
      ),
      Lesson(
        id: 'cubit-basics',
        minutes: 12,
        title: _t(
          'Cubits and immutable states',
          'الـ Cubit والحالات غير القابلة للتغيير',
        ),
        body: _t(
          'A Cubit exposes methods and emits new state objects. States are immutable and compare by value, so BlocBuilder rebuilds only when something actually changed.',
          'يعرض Cubit دوال ويُصدر كائنات حالة جديدة. الحالات غير قابلة للتغيير وتقارَن بالقيمة، لذا يعيد BlocBuilder البناء فقط عند تغير فعلي.',
        ),
      ),
      Lesson(
        id: 'sealed-states',
        minutes: 11,
        title: _t('Sealed states for screens', 'الحالات المختومة للشاشات'),
        body: _t(
          'Model loading, ready and failure as a sealed class hierarchy. The compiler then forces every switch in the UI to handle every case, so impossible combinations cannot be represented.',
          'نمذج التحميل والجاهزية والفشل كتسلسل فئات مختومة. يجبر المترجم كل switch في الواجهة على معالجة كل حالة، فلا يمكن تمثيل تركيبات مستحيلة.',
        ),
      ),
      Lesson(
        id: 'testing-cubits',
        minutes: 10,
        title: _t('Testing Cubits', 'اختبار الـ Cubit'),
        body: _t(
          'Inject repositories through the constructor and replace them with fakes. With bloc_test you assert the exact sequence of emitted states after an action.',
          'مرّر المستودعات عبر المُنشئ واستبدلها ببدائل وهمية. باستخدام bloc_test تتحقق من تسلسل الحالات الصادرة بعد كل إجراء.',
        ),
      ),
    ],
    quiz: Quiz(
      questions: [
        _q(
          'bloc-q1',
          _t(
            'When is a Cubit better than setState?',
            'متى يكون Cubit أفضل من setState؟',
          ),
          [
            _t(
              'When several screens share the same data',
              'عندما تشترك عدة شاشات في البيانات نفسها',
            ),
            _t('Never', 'أبدًا'),
            _t('Only for animations', 'للحركات فقط'),
          ],
          0,
          _t(
            'Shared state needs an owner that outlives any single widget.',
            'الحالة المشتركة تحتاج مالكًا يعيش أطول من أي ودجت.',
          ),
        ),
        _q(
          'bloc-q2',
          _t(
            'Why must states be immutable?',
            'لماذا يجب أن تكون الحالات غير قابلة للتغيير؟',
          ),
          [
            _t('It saves memory', 'لتوفير الذاكرة'),
            _t(
              'Emitting the same mutated object looks like no change',
              'إصدار الكائن نفسه بعد تعديله يبدو كأنه بلا تغيير',
            ),
            _t('Dart requires it', 'دارت تتطلب ذلك'),
          ],
          1,
          _t(
            'Bloc skips emissions equal to the current state.',
            'يتجاهل Bloc الإصدارات المساوية للحالة الحالية.',
          ),
        ),
        _q(
          'bloc-q3',
          _t(
            'What does a sealed state class give you?',
            'ماذا تمنحك فئة الحالة المختومة؟',
          ),
          [
            _t('Faster builds', 'بناءً أسرع'),
            _t(
              'Exhaustive switches checked by the compiler',
              'switch شاملة يفحصها المترجم',
            ),
            _t('Automatic persistence', 'حفظًا تلقائيًا'),
          ],
          1,
          _t(
            'Adding a new state makes every unhandled switch a compile error.',
            'إضافة حالة جديدة تجعل أي switch غير معالج خطأ ترجمة.',
          ),
        ),
        _q(
          'bloc-q4',
          _t(
            'How do you isolate a Cubit in a unit test?',
            'كيف تعزل Cubit في اختبار وحدة؟',
          ),
          [
            _t('Run the whole app', 'بتشغيل التطبيق كاملًا'),
            _t(
              'Inject fake repositories through the constructor',
              'بحقن مستودعات وهمية عبر المُنشئ',
            ),
            _t('Use global variables', 'باستخدام متغيرات عامة'),
          ],
          1,
          _t(
            'Constructor injection makes dependencies replaceable.',
            'الحقن عبر المُنشئ يجعل الاعتماديات قابلة للاستبدال.',
          ),
        ),
      ],
    ),
  ),
  Course(
    id: 'git-teamwork',
    title: _t('Git for Teams', 'جيت للعمل الجماعي'),
    description: _t(
      'Branching, clean commits and pull requests: the workflow you need to ship with other developers.',
      'التفريع والالتزامات النظيفة وطلبات الدمج: سير العمل الذي تحتاجه للإنجاز مع مطورين آخرين.',
    ),
    category: _t('Tools', 'الأدوات'),
    level: CourseLevel.beginner,
    instructor: 'Sara Mansour',
    seedRatingAverage: 4.3,
    seedRatingCount: 54,
    lessons: [
      Lesson(
        id: 'commits',
        minutes: 7,
        title: _t('Small, focused commits', 'التزامات صغيرة ومركّزة'),
        body: _t(
          'A commit should do one thing and say why in its message. Small commits are easy to review, revert and bisect.',
          'يجب أن يؤدي الالتزام مهمة واحدة وأن تشرح رسالته السبب. الالتزامات الصغيرة سهلة المراجعة والتراجع والتتبع.',
        ),
      ),
      Lesson(
        id: 'branches',
        minutes: 9,
        title: _t('Branching', 'التفريع'),
        body: _t(
          'Create a branch per change, keep it short-lived and update it from main often. Long-lived branches turn merges into conflicts.',
          'أنشئ فرعًا لكل تغيير، وأبقِه قصير العمر، وحدّثه من main باستمرار. الفروع الطويلة تحول الدمج إلى تعارضات.',
        ),
      ),
      Lesson(
        id: 'merge-rebase',
        minutes: 11,
        title: _t('Merge vs rebase', 'الدمج مقابل إعادة الأساس'),
        body: _t(
          'Merge keeps history as it happened; rebase replays your commits on a new base for a linear history. Never rebase commits others already pulled.',
          'الدمج يحفظ التاريخ كما حدث، وإعادة الأساس تعيد تشغيل التزاماتك على أساس جديد لتاريخ خطي. لا تعد أساس التزامات سحبها الآخرون.',
        ),
      ),
      Lesson(
        id: 'pull-requests',
        minutes: 8,
        title: _t('Pull requests', 'طلبات الدمج'),
        body: _t(
          'Describe what changed and how you tested it. Keep the diff small, respond to review comments with commits, and merge only when checks pass.',
          'صف ما تغير وكيف اختبرته. أبقِ الفروقات صغيرة، وأجب عن التعليقات بالتزامات، ولا تدمج إلا بعد نجاح الفحوصات.',
        ),
      ),
    ],
    quiz: Quiz(
      questions: [
        _q(
          'git-q1',
          _t('What makes a good commit?', 'ما الذي يجعل الالتزام جيدًا؟'),
          [
            _t('Many unrelated changes', 'تغييرات كثيرة غير مترابطة'),
            _t(
              'One focused change with a clear message',
              'تغيير واحد مركّز برسالة واضحة',
            ),
            _t('An empty message', 'رسالة فارغة'),
          ],
          1,
          _t(
            'Focused commits are easy to review and revert.',
            'الالتزامات المركّزة سهلة المراجعة والتراجع.',
          ),
        ),
        _q(
          'git-q2',
          _t(
            'Why keep branches short-lived?',
            'لماذا نُبقي الفروع قصيرة العمر؟',
          ),
          [
            _t('Fewer merge conflicts', 'لتقليل تعارضات الدمج'),
            _t('Git deletes old branches', 'جيت يحذف الفروع القديمة'),
            _t('It is faster to type', 'لأن كتابتها أسرع'),
          ],
          0,
          _t(
            'The longer a branch lives, the further it drifts from main.',
            'كلما طال عمر الفرع ابتعد عن main.',
          ),
        ),
        _q(
          'git-q3',
          _t('When should you NOT rebase?', 'متى يجب ألا تعيد الأساس؟'),
          [
            _t(
              'On your local unpublished commits',
              'على التزاماتك المحلية غير المنشورة',
            ),
            _t(
              'On commits others already pulled',
              'على التزامات سحبها الآخرون',
            ),
            _t('Before opening a pull request', 'قبل فتح طلب الدمج'),
          ],
          1,
          _t(
            'Rebase rewrites history, which breaks other people\'s copies.',
            'إعادة الأساس تعيد كتابة التاريخ فتكسر نسخ الآخرين.',
          ),
        ),
        _q(
          'git-q4',
          _t(
            'What belongs in a pull request description?',
            'ما الذي يجب أن يتضمنه وصف طلب الدمج؟',
          ),
          [
            _t('Only the branch name', 'اسم الفرع فقط'),
            _t('What changed and how it was tested', 'ما تغيّر وكيف اختُبر'),
            _t('Nothing', 'لا شيء'),
          ],
          1,
          _t(
            'Reviewers need context and evidence.',
            'يحتاج المراجعون إلى السياق والدليل.',
          ),
        ),
      ],
    ),
  ),
];
