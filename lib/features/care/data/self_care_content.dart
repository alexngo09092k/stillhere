import 'package:still_here/shared/models/check_in.dart';

/// One timed step inside a guided session.
class CareStep {
  final Map<String, String> text;
  final int seconds;

  const CareStep({required this.text, required this.seconds});

  String label(String lang) => text[lang] ?? text['en'] ?? text.values.first;
}

/// A self-care idea that can be opened as a guided timed session.
class SelfCareIdea {
  final Map<String, String> titles;
  final Map<String, String> bodies;
  final String emoji;
  final int minutes;
  final List<CareStep> steps;

  const SelfCareIdea({
    required this.titles,
    required this.bodies,
    required this.emoji,
    this.minutes = 5,
    this.steps = const [],
  });

  /// Backward-compatible constructors used by existing content.
  factory SelfCareIdea.legacy({
    required String titleVi,
    required String titleEn,
    required String bodyVi,
    required String bodyEn,
    required String emoji,
    int minutes = 5,
    List<CareStep> steps = const [],
  }) {
    return SelfCareIdea(
      titles: {'vi': titleVi, 'en': titleEn},
      bodies: {'vi': bodyVi, 'en': bodyEn},
      emoji: emoji,
      minutes: minutes,
      steps: steps,
    );
  }

  String title(String lang) =>
      titles[lang] ?? titles['en'] ?? titles.values.first;
  String body(String lang) =>
      bodies[lang] ?? bodies['en'] ?? bodies.values.first;

  bool get isGuided => steps.isNotEmpty;
  int get totalSeconds =>
      steps.isEmpty ? minutes * 60 : steps.fold(0, (a, s) => a + s.seconds);
}

/// Self-care toolkit — exercises with optional guided steps (AppGallery 4.1 depth).
class SelfCareContent {
  SelfCareContent._();

  static CareStep step(
    int sec,
    String en,
    String vi, [
    String? th,
    String? zh,
  ]) {
    return CareStep(
      seconds: sec,
      text: {
        'en': en,
        'vi': vi,
        if (th != null) 'th': th,
        if (zh != null) 'zh': zh,
      },
    );
  }

  static SelfCareIdea idea({
    required String emoji,
    required int minutes,
    required String enTitle,
    required String viTitle,
    String? thTitle,
    String? zhTitle,
    required String enBody,
    required String viBody,
    String? thBody,
    String? zhBody,
    required List<CareStep> steps,
  }) {
    return SelfCareIdea(
      emoji: emoji,
      minutes: minutes,
      titles: {
        'en': enTitle,
        'vi': viTitle,
        if (thTitle != null) 'th': thTitle,
        if (zhTitle != null) 'zh': zhTitle,
      },
      bodies: {
        'en': enBody,
        'vi': viBody,
        if (thBody != null) 'th': thBody,
        if (zhBody != null) 'zh': zhBody,
      },
      steps: steps,
    );
  }

  // ---- Guided breathing ----
  static final List<SelfCareIdea> breathing = [
    idea(
      emoji: '🌬️',
      minutes: 3,
      enTitle: '4-7-8 Breathing',
      viTitle: 'Thở 4-7-8',
      thTitle: 'หายใจ 4-7-8',
      zhTitle: '4-7-8 呼吸',
      enBody:
          'Inhale 4 · hold 7 · exhale 8. Four gentle rounds to settle the nervous system.',
      viBody: 'Hít 4 · giữ 7 · thở ra 8. Bốn vòng nhẹ để hệ thần kinh dịu lại.',
      thBody: 'หายใจเข้า 4 · กลั้น 7 · หายใจออก 8 ทำ 4 รอบอย่างนุ่มนวล',
      zhBody: '吸气4 · 屏息7 · 呼气8。四轮轻柔练习，帮助放松。',
      steps: [
        step(
          8,
          'Sit comfortably. Soften your shoulders.',
          'Ngồi thoải mái. Thả lỏng vai.',
          'นั่งสบาย ๆ ผ่อนไหล่',
          '舒适坐好，放松双肩。',
        ),
        step(
          4,
          'Inhale quietly through the nose for 4…',
          'Hít nhẹ qua mũi đếm 4…',
          'หายใจเข้าทางจมูก นับ 4…',
          '用鼻子轻轻吸气，数到4…',
        ),
        step(
          7,
          'Hold the breath gently for 7…',
          'Giữ hơi nhẹ nhàng đếm 7…',
          'กลั้นหายใจเบา ๆ นับ 7…',
          '轻轻屏住呼吸，数到7…',
        ),
        step(
          8,
          'Exhale slowly through the mouth for 8…',
          'Thở ra chậm qua miệng đếm 8…',
          'ค่อย ๆ หายใจออกทางปาก นับ 8…',
          '用嘴缓缓呼气，数到8…',
        ),
        step(
          4,
          'Inhale again for 4…',
          'Hít vào lần nữa đếm 4…',
          'หายใจเข้าอีกครั้ง นับ 4…',
          '再次吸气，数到4…',
        ),
        step(7, 'Hold for 7…', 'Giữ 7…', 'กลั้น 7…', '屏息7…'),
        step(8, 'Exhale for 8…', 'Thở ra 8…', 'หายใจออก 8…', '呼气8…'),
        step(
          10,
          'Notice how your body feels. No need to change anything.',
          'Cảm nhận cơ thể. Không cần thay đổi gì.',
          'สังเกตร่างกาย ไม่ต้องเปลี่ยนอะไร',
          '感受身体，无需改变什么。',
        ),
      ],
    ),
    idea(
      emoji: '📦',
      minutes: 4,
      enTitle: 'Box Breathing',
      viTitle: 'Thở hộp (Box breathing)',
      thTitle: 'หายใจแบบกล่อง',
      zhTitle: '方盒呼吸',
      enBody:
          'Inhale 4 · hold 4 · exhale 4 · hold 4. Steady rhythm when you feel tense.',
      viBody: 'Hít 4 · giữ 4 · thở ra 4 · giữ 4. Nhịp đều khi đang căng.',
      thBody: 'เข้า 4 · กลั้น 4 · ออก 4 · กลั้น 4 เหมาะตอนตึงเครียด',
      zhBody: '吸4 · 屏4 · 呼4 · 屏4。紧张时很有效。',
      steps: [
        step(
          5,
          'Breathe out fully once to reset.',
          'Thở hết một hơi để reset.',
          'หายใจออกให้สุดหนึ่งครั้ง',
          '先完全呼气一次。',
        ),
        step(4, 'Inhale for 4…', 'Hít vào 4…', 'หายใจเข้า 4…', '吸气4…'),
        step(4, 'Hold for 4…', 'Giữ 4…', 'กลั้น 4…', '屏息4…'),
        step(4, 'Exhale for 4…', 'Thở ra 4…', 'หายใจออก 4…', '呼气4…'),
        step(
          4,
          'Hold empty for 4…',
          'Giữ phổi trống 4…',
          'กลั้นว่าง 4…',
          '空肺屏息4…',
        ),
        step(4, 'Inhale 4…', 'Hít 4…', 'เข้า 4…', '吸4…'),
        step(4, 'Hold 4…', 'Giữ 4…', 'กลั้น 4…', '屏4…'),
        step(4, 'Exhale 4…', 'Thở ra 4…', 'ออก 4…', '呼4…'),
        step(4, 'Hold 4…', 'Giữ 4…', 'กลั้น 4…', '屏4…'),
        step(
          8,
          'Return to a natural breath. You did enough.',
          'Trở lại nhịp thở tự nhiên. Bạn đã đủ rồi.',
          'กลับไปหายใจตามธรรมชาติ พอแล้ว',
          '恢复自然呼吸。已经足够了。',
        ),
      ],
    ),
    idea(
      emoji: '🌊',
      minutes: 4,
      enTitle: 'Physiological sigh',
      viTitle: 'Thở thở đôi (Physiological sigh)',
      thTitle: 'หายใจถอนใจเชิงสรีร',
      zhTitle: '生理性叹息呼吸',
      enBody:
          'Two short inhales through the nose, one long exhale. Fast calm for the nervous system.',
      viBody:
          'Hai nhịp hít ngắn qua mũi, một nhịp thở dài. Giúp dịu hệ thần kinh nhanh.',
      thBody: 'หายใจเข้าสั้นสองครั้งทางจมูก แล้วหายใจออกยาว ช่วยสงบเร็ว',
      zhBody: '鼻吸两次短吸，再长呼一次。快速安抚神经系统。',
      steps: [
        step(
          6,
          'Sit or stand. Soften the jaw.',
          'Ngồi hoặc đứng. Thả lỏng hàm.',
          'นั่งหรือยืน ผ่อนกราม',
          '坐下或站立，放松下颌。',
        ),
        step(
          3,
          'Inhale through the nose…',
          'Hít qua mũi…',
          'หายใจเข้าทางจมูก…',
          '用鼻子吸气…',
        ),
        step(
          2,
          '…then a second short top-up inhale.',
          '…rồi hít thêm một nhịp ngắn nữa.',
          '…แล้วดูดสั้นอีกนิด',
          '…再补吸一小口。',
        ),
        step(
          8,
          'Long slow exhale through the mouth.',
          'Thở ra dài và chậm qua miệng.',
          'หายใจออกยาวช้าทางปาก',
          '用嘴缓慢长呼。',
        ),
        step(3, 'Inhale…', 'Hít…', 'เข้า…', '吸…'),
        step(2, 'Top-up inhale…', 'Hít thêm…', 'ดูดอีกนิด…', '再补吸…'),
        step(8, 'Long exhale…', 'Thở dài…', 'ออกยาว…', '长呼…'),
        step(
          10,
          'Notice any shift. Two rounds is already useful.',
          'Cảm nhận thay đổi. Hai vòng cũng đã hữu ích.',
          'สังเกตการเปลี่ยนแปลง สองรอบก็พอมีผล',
          '感受变化。两轮已经有用。',
        ),
      ],
    ),
  ];

  // ---- Guided grounding ----
  static final List<SelfCareIdea> grounding = [
    idea(
      emoji: '🌍',
      minutes: 3,
      enTitle: '5-4-3-2-1 Grounding',
      viTitle: '5-4-3-2-1 Grounding',
      thTitle: '5-4-3-2-1 ตั้งสติ',
      zhTitle: '5-4-3-2-1 落地练习',
      enBody:
          'Five senses back to the present: see, touch, hear, smell, taste.',
      viBody: 'Năm giác quan về hiện tại: nhìn, chạm, nghe, ngửi, nếm.',
      thBody: 'ใช้ห้าประสาทกลับสู่ปัจจุบัน: เห็น สัมผัส ฟัง กลิ่น รส',
      zhBody: '用五感回到当下：看、触、听、闻、尝。',
      steps: [
        step(
          12,
          'Name 5 things you can see right now.',
          'Kể 5 thứ bạn đang nhìn thấy.',
          'บอก 5 สิ่งที่เห็นตอนนี้',
          '说出此刻能看到的5样东西。',
        ),
        step(
          12,
          'Notice 4 things you can touch.',
          'Cảm nhận 4 thứ bạn có thể chạm.',
          'สัมผัส 4 สิ่งที่จับได้',
          '感受能触摸到的4样东西。',
        ),
        step(
          12,
          'Listen for 3 sounds around you.',
          'Lắng nghe 3 âm thanh quanh bạn.',
          'ฟัง 3 เสียงรอบตัว',
          '聆听周围的3种声音。',
        ),
        step(
          10,
          'Find 2 scents — even subtle ones.',
          'Tìm 2 mùi — dù rất nhẹ.',
          'หา 2 กลิ่น แม้จาง ๆ',
          '找2种气味，哪怕很淡。',
        ),
        step(
          10,
          'Notice 1 taste, or take a slow sip of water.',
          'Nhận 1 vị, hoặc uống một ngụm nước chậm.',
          'รับรู้ 1 รส หรือจิบน้ำช้า ๆ',
          '感受1种味道，或慢慢喝一口水。',
        ),
        step(
          8,
          'You are here, in this moment.',
          'Bạn đang ở đây, trong khoảnh khắc này.',
          'คุณอยู่ที่นี่ ในขณะนี้',
          '你就在这里，在这一刻。',
        ),
      ],
    ),
    idea(
      emoji: '🦶',
      minutes: 2,
      enTitle: 'Feel your feet',
      viTitle: 'Cảm nhận bàn chân',
      thTitle: 'รู้สึกที่ฝ่าเท้า',
      zhTitle: '感受双脚',
      enBody:
          'Notice where your feet meet the ground. One quiet minute of contact.',
      viBody: 'Cảm nhận điểm tiếp xúc bàn chân với mặt đất. Một phút yên lặng.',
      thBody: 'สัมผัสจุดที่ฝ่าเท้าแตะพื้น หนึ่งนาทีเงียบ ๆ',
      zhBody: '感受脚掌与地面的接触。安静一分钟。',
      steps: [
        step(
          8,
          'Stand or sit with both feet on the floor.',
          'Đứng hoặc ngồi, hai bàn chân chạm sàn.',
          'ยืนหรือนั่ง เท้าทั้งสองแตะพื้น',
          '站或坐，双脚着地。',
        ),
        step(
          15,
          'Press gently into the heels, then the toes.',
          'Nhấn nhẹ gót, rồi mũi chân.',
          'กดส้นเบา ๆ แล้วกดปลายเท้า',
          '轻轻压脚跟，再压脚尖。',
        ),
        step(
          20,
          'Breathe slowly. Stay with the contact points.',
          'Thở chậm. Ở lại với điểm tiếp xúc.',
          'หายใจช้า ๆ อยู่กับจุดสัมผัส',
          '慢慢呼吸，停留在接触点上。',
        ),
        step(
          10,
          'Thank your body for holding you today.',
          'Cảm ơn cơ thể đã nâng đỡ bạn hôm nay.',
          'ขอบคุณร่างกายที่พยุงคุณวันนี้',
          '感谢身体今天支撑着你。',
        ),
      ],
    ),
    idea(
      emoji: '🧠',
      minutes: 5,
      enTitle: 'Name the feeling',
      viTitle: 'Đặt tên cảm xúc',
      thTitle: 'ตั้งชื่อความรู้สึก',
      zhTitle: '给情绪命名',
      enBody:
          'Slowly label what is present. Naming reduces intensity without forcing change.',
      viBody:
          'Từ từ gọi tên điều đang có. Đặt tên giúp giảm cường độ mà không ép phải thay đổi.',
      thBody: 'ค่อย ๆ ตั้งชื่อสิ่งที่มี การตั้งชื่อช่วยลดความเข้มโดยไม่บังคับให้เปลี่ยน',
      zhBody: '慢慢为当下情绪命名。命名能降低强度，而不强求改变。',
      steps: [
        step(
          8,
          'Pause. Soften the face and shoulders.',
          'Dừng lại. Thả lỏng mặt và vai.',
          'หยุด ผ่อนใบหน้าและไหล่',
          '停一下，放松面部和肩膀。',
        ),
        step(
          15,
          'Ask: What am I feeling right now? One word is enough.',
          'Hỏi: Mình đang cảm thấy gì? Một từ là đủ.',
          'ถาม: ตอนนี้ฉันรู้สึกอะไร? คำเดียวก็พอ',
          '问自己：我现在感觉到什么？一个词就够。',
        ),
        step(
          12,
          'Where do you feel it in the body? Chest, belly, throat…',
          'Cảm thấy ở đâu trên cơ thể? Ngực, bụng, họng…',
          'รู้สึกที่ไหนในร่างกาย? อก ท้อง คอ…',
          '身体哪里有感觉？胸口、腹部、喉咙…',
        ),
        step(
          12,
          'Say silently: “This is [feeling], and I can stay with it.”',
          'Thầm nói: “Đây là [cảm xúc], và mình có thể ở cùng nó.”',
          'พูดในใจ: “นี่คือ [ความรู้สึก] และฉันอยู่กับมันได้”',
          '在心里说：“这是[情绪]，我可以待在它旁边。”',
        ),
        step(
          10,
          'No need to fix it. Noticing is already care.',
          'Không cần sửa. Chỉ cần nhận ra cũng đã là chăm sóc.',
          'ไม่ต้องแก้ การสังเกตก็คือการดูแลแล้ว',
          '不必立刻修好。觉察本身就是照顾。',
        ),
      ],
    ),
    idea(
      emoji: '🧘',
      minutes: 6,
      enTitle: 'Mini body scan',
      viTitle: 'Quét cơ thể ngắn',
      thTitle: 'สแกนร่างกายสั้น',
      zhTitle: '迷你身体扫描',
      enBody:
          'Travel attention from head to feet. Soft awareness, no fixing.',
      viBody:
          'Đưa sự chú ý từ đầu xuống chân. Chỉ nhận biết nhẹ, không sửa.',
      thBody: 'พาความสนใจจากหัวถึงเท้า รับรู้อย่างอ่อนโยน ไม่ต้องแก้',
      zhBody: '将注意力从头到脚扫过。柔软觉察，不必修正。',
      steps: [
        step(
          8,
          'Sit or lie down. Close eyes if comfortable.',
          'Ngồi hoặc nằm. Nhắm mắt nếu thấy dễ chịu.',
          'นั่งหรือนอน หลับตาถ้านุ่มนวล',
          '坐或躺下。如果舒服可以闭眼。',
        ),
        step(
          12,
          'Notice the forehead, eyes, jaw. Let them soften.',
          'Chú ý trán, mắt, hàm. Để chúng mềm lại.',
          'สังเกตหน้าผาก ตา กราม ให้ผ่อน',
          '感受前额、眼睛、下颌，让它们放松。',
        ),
        step(
          12,
          'Shoulders, arms, hands. Heavy and warm is fine.',
          'Vai, tay, bàn tay. Nặng và ấm cũng được.',
          'ไหล่ แขน มือ หนักและอุ่นก็ได้',
          '肩膀、手臂、双手。沉重温暖都可以。',
        ),
        step(
          12,
          'Chest and belly. Feel the breath move.',
          'Ngực và bụng. Cảm nhận hơi thở di chuyển.',
          'อกและท้อง รู้สึกลมหายใจเคลื่อน',
          '胸口与腹部，感受呼吸的移动。',
        ),
        step(
          12,
          'Hips, legs, feet. Thank the ground under you.',
          'Hông, chân, bàn chân. Cảm ơn mặt đất dưới bạn.',
          'สะโพก ขา เท้า ขอบคุณพื้นใต้คุณ',
          '髋、腿、脚。感谢身下的地面。',
        ),
        step(
          10,
          'Whole body at once. You are here.',
          'Toàn bộ cơ thể cùng lúc. Bạn đang ở đây.',
          'ทั้งร่างพร้อมกัน คุณอยู่ที่นี่',
          '同时感受整个身体。你在这里。',
        ),
      ],
    ),
  ];

  // ---- Gentle micro-practices ----
  static final List<SelfCareIdea> gentle = [
    idea(
      emoji: '💧',
      minutes: 2,
      enTitle: 'Drink water slowly',
      viTitle: 'Uống nước chậm',
      thTitle: 'ดื่มน้ำช้า ๆ',
      zhTitle: '慢慢喝水',
      enBody: 'One glass, no rush. A small act of care that is still real.',
      viBody: 'Một cốc, không vội. Hành động nhỏ nhưng thật.',
      thBody: 'หนึ่งแก้ว ไม่รีบ การดูแลเล็ก ๆ ที่จริงใจ',
      zhBody: '一杯水，不着急。小小的、真实的照顾。',
      steps: [
        step(
          5,
          'Hold a glass of water if you can.',
          'Cầm một cốc nước nếu được.',
          'ถือแก้วน้ำถ้าได้',
          '如果可以，拿起一杯水。',
        ),
        step(
          20,
          'Take three slow sips. Feel the temperature.',
          'Uống ba ngụm chậm. Cảm nhận nhiệt độ.',
          'จิบช้าสามครั้ง รู้สึกอุณหภูมิ',
          '慢慢喝三口，感受温度。',
        ),
        step(
          10,
          'Pause. That was enough.',
          'Dừng lại. Thế là đủ.',
          'หยุด พอแล้ว',
          '停一下。已经够了。',
        ),
      ],
    ),
    idea(
      emoji: '👀',
      minutes: 2,
      enTitle: 'Soft gaze rest',
      viTitle: 'Nghỉ mắt dịu',
      thTitle: 'พักสายตานุ่มนวล',
      zhTitle: '柔和护眼',
      enBody: 'Look far away for 20 seconds. Let eye muscles unclench.',
      viBody: 'Nhìn xa 20 giây. Để cơ mắt được nghỉ.',
      thBody: 'มองไกล 20 วินาที ให้กล้ามเนื้อตาผ่อน',
      zhBody: '远眺20秒，让眼部肌肉放松。',
      steps: [
        step(
          5,
          'Unfocus from the screen.',
          'Rời mắt khỏi màn hình.',
          'ละสายตาจากหน้าจอ',
          '把视线从屏幕移开。',
        ),
        step(
          20,
          'Look at something distant. Soft eyes.',
          'Nhìn một vật ở xa. Mắt dịu.',
          'มองของที่ไกล ๆ ตานุ่ม',
          '看向远处，眼神放软。',
        ),
        step(
          10,
          'Blink slowly a few times. Return when ready.',
          'Chớp mắt chậm vài lần. Quay lại khi sẵn sàng.',
          'กระพริบช้า ๆ กลับเมื่อพร้อม',
          '慢慢眨眼几次，准备好再回来。',
        ),
      ],
    ),
    idea(
      emoji: '🤲',
      minutes: 3,
      enTitle: 'Hand on heart',
      viTitle: 'Tay trên tim',
      thTitle: 'มือบนหัวใจ',
      zhTitle: '手贴胸口',
      enBody:
          'Place a hand on your chest. Feel the rise and fall of the breath.',
      viBody: 'Đặt tay lên ngực. Cảm nhận nhịp thở lên xuống.',
      thBody: 'วางมือบนอก รู้สึกการหายใจขึ้นลง',
      zhBody: '将手贴在胸口，感受呼吸起伏。',
      steps: [
        step(
          8,
          'Place one hand gently on your chest.',
          'Đặt một tay nhẹ lên ngực.',
          'วางมือหนึ่งเบา ๆ บนอก',
          '将一只手轻轻放在胸口。',
        ),
        step(
          25,
          'Feel the breath under your palm. No need to deepen it.',
          'Cảm nhận hơi thở dưới lòng bàn tay. Không cần thở sâu hơn.',
          'รู้สึกลมหายใจใต้ฝ่ามือ ไม่ต้องหายใจลึกขึ้น',
          '感受掌下的呼吸，不必刻意加深。',
        ),
        step(
          12,
          'Silently say: “I am allowed to pause.”',
          'Thầm nói: “Mình được phép dừng lại.”',
          'พูดในใจ: “ฉันมีสิทธิ์หยุดพัก”',
          '在心里说：“我可以停一下。”',
        ),
      ],
    ),
    idea(
      emoji: '🌿',
      minutes: 4,
      enTitle: 'Three good things',
      viTitle: 'Ba điều tốt',
      thTitle: 'สามสิ่งดี',
      zhTitle: '三件好事',
      enBody:
          'Name three small things that went okay. Gratitude without pressure.',
      viBody:
          'Kể ba điều nhỏ đã ổn. Lòng biết ơn không áp lực.',
      thBody: 'บอกสามสิ่งเล็ก ๆ ที่โอเค ความกตัญญูแบบไม่กดดัน',
      zhBody: '说出三件还不错的小事。不带压力的感恩。',
      steps: [
        step(
          6,
          'Take one easy breath.',
          'Thở một hơi nhẹ.',
          'หายใจเบาหนึ่งครั้ง',
          '轻松吸一口气。',
        ),
        step(
          15,
          'First thing: something tiny that helped today.',
          'Điều thứ nhất: điều nhỏ đã giúp hôm nay.',
          'ข้อแรก: สิ่งเล็ก ๆ ที่ช่วยวันนี้',
          '第一件：今天帮到你的一件小事。',
        ),
        step(
          15,
          'Second: a person, place, or moment.',
          'Điều thứ hai: một người, nơi chốn, hoặc khoảnh khắc.',
          'ข้อสอง: คน สถานที่ หรือช่วงเวลา',
          '第二件：一个人、地方或瞬间。',
        ),
        step(
          15,
          'Third: something about yourself you can appreciate.',
          'Điều thứ ba: điều về bản thân bạn có thể trân trọng.',
          'ข้อสาม: เรื่องเกี่ยวกับตัวเองที่ชื่นชมได้',
          '第三件：关于自己、值得欣赏的一点。',
        ),
        step(
          10,
          'Hold them lightly. You do not need more.',
          'Giữ nhẹ những điều đó. Không cần thêm.',
          'ถือเบา ๆ ไม่ต้องมีมากกว่านี้',
          '轻轻握着它们。不必再多。',
        ),
      ],
    ),
    idea(
      emoji: '✍️',
      minutes: 3,
      enTitle: 'One-line release',
      viTitle: 'Viết một dòng để buông',
      thTitle: 'เขียนหนึ่งบรรทัดเพื่อปล่อย',
      zhTitle: '一行字放下',
      enBody:
          'Write or think one honest line, then set it down. No editing.',
      viBody:
          'Viết hoặc nghĩ một câu thật, rồi đặt xuống. Không sửa.',
      thBody: 'เขียนหรือคิดหนึ่งประโยคจริง แล้ววางลง ไม่แก้',
      zhBody: '写或想一句真实的话，然后放下。不必修改。',
      steps: [
        step(
          5,
          'Open a note or just use your mind.',
          'Mở ghi chú hoặc chỉ dùng trong đầu.',
          'เปิดโน้ตหรือใช้ในใจก็ได้',
          '打开笔记，或只用脑子想。',
        ),
        step(
          20,
          'One line: what needs to be said, even imperfectly.',
          'Một dòng: điều cần được nói, dù chưa hoàn hảo.',
          'หนึ่งบรรทัด: สิ่งที่ต้องพูด แม้ไม่สมบูรณ์',
          '一行：需要说出的话，即使不完美。',
        ),
        step(
          12,
          'Read it once. Then close the note. That is enough.',
          'Đọc một lần. Rồi đóng lại. Thế là đủ.',
          'อ่านครั้งเดียว แล้วปิด พอแล้ว',
          '读一遍，然后合上。已经够了。',
        ),
      ],
    ),
    idea(
      emoji: '🚶',
      minutes: 5,
      enTitle: 'Mindful steps',
      viTitle: 'Bước chân có ý thức',
      thTitle: 'ก้าวอย่างมีสติ',
      zhTitle: '正念步伐',
      enBody:
          'A short walk or pacing with attention on the feet. Move without rushing.',
      viBody:
          'Đi bộ ngắn hoặc bước tại chỗ, chú ý vào bàn chân. Không vội.',
      thBody: 'เดินสั้นหรือเดินอยู่กับที่ สังเกตเท้า ไม่รีบ',
      zhBody: '短途行走或原地踱步，把注意放在脚上。不赶。',
      steps: [
        step(
          6,
          'Stand. Feel both feet on the ground.',
          'Đứng. Cảm nhận hai bàn chân trên đất.',
          'ยืน รู้สึกเท้าทั้งสองบนพื้น',
          '站好，感受双脚踩在地上。',
        ),
        step(
          20,
          'Take slow steps. Notice heel, then sole, then toe.',
          'Bước chậm. Chú ý gót, rồi lòng bàn chân, rồi mũi.',
          'ก้าวช้า ๆ สังเกตส้น ฝ่าเท้า ปลายเท้า',
          '慢步走。注意脚跟、脚掌、脚尖。',
        ),
        step(
          20,
          'If the mind wanders, return to the next step.',
          'Nếu tâm trí lang thang, quay lại bước tiếp theo.',
          'ถ้าใจลอย กลับมาก้าวถัดไป',
          '如果思绪飘走，回到下一步。',
        ),
        step(
          10,
          'Stop. One breath. You moved with care.',
          'Dừng. Một hơi thở. Bạn đã bước một cách tử tế.',
          'หยุด หายใจหนึ่งครั้ง คุณก้าวอย่างใส่ใจ',
          '停下。呼吸一次。你带着照顾在移动。',
        ),
      ],
    ),
  ];

  static List<SelfCareIdea> get allGuided => [
        ...breathing,
        ...grounding,
        ...gentle,
      ];

  /// Suggestions tuned to today's mood (if any).
  static List<SelfCareIdea> forStatus(CheckInStatus? status) {
    switch (status) {
      case CheckInStatus.ok:
        return [
          gentle.firstWhere((e) => e.emoji == '🌿', orElse: () => gentle.first),
          gentle.firstWhere((e) => e.emoji == '💧', orElse: () => gentle[1]),
          breathing.first,
        ];
      case CheckInStatus.share:
        return [
          grounding.firstWhere((e) => e.emoji == '🧠', orElse: () => grounding.first),
          grounding.first,
          gentle.firstWhere((e) => e.emoji == '🤲', orElse: () => gentle.last),
        ];
      case CheckInStatus.selfCare:
        return [
          breathing.first,
          grounding.firstWhere((e) => e.emoji == '🧘', orElse: () => grounding.last),
          gentle.firstWhere((e) => e.emoji == '🚶', orElse: () => gentle.first),
        ];
      case null:
        return [breathing.first, grounding.first, gentle.first];
    }
  }
}
