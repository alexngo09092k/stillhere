import 'package:still_here/features/checkin/data/checkin_service.dart';
import 'package:still_here/shared/models/check_in.dart';

/// Local-only weekly summary + reflection for Home (personalized, no network).
class WeeklyInsight {
  final int daysCheckedIn;
  final int daysInWindow;
  final CheckInStatus? dominantStatus;
  final int streak;

  const WeeklyInsight({
    required this.daysCheckedIn,
    required this.daysInWindow,
    required this.dominantStatus,
    required this.streak,
  });

  static Future<WeeklyInsight> compute({int windowDays = 7}) async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: windowDays - 1));
    final all = await CheckInService.instance.getAll();
    final inWindow = all.where((c) {
      final d = DateTime.tryParse(c.localDate);
      if (d == null) return false;
      final day = DateTime(d.year, d.month, d.day);
      return !day.isBefore(start) && !day.isAfter(now);
    }).toList();

    final counts = <CheckInStatus, int>{};
    for (final c in inWindow) {
      counts[c.status] = (counts[c.status] ?? 0) + 1;
    }
    CheckInStatus? dominant;
    var best = 0;
    counts.forEach((k, v) {
      if (v > best) {
        best = v;
        dominant = k;
      }
    });

    final streak = await CheckInService.instance.getCurrentStreak();
    return WeeklyInsight(
      daysCheckedIn: inWindow.length,
      daysInWindow: windowDays,
      dominantStatus: dominant,
      streak: streak,
    );
  }

  /// Human message in the user's language — original copy, not third-party.
  String message(String lang) {
    if (daysCheckedIn == 0) {
      return _t(
        lang,
        en: 'This week is still open. One small check-in is enough to begin.',
        vi: 'Tuần này vẫn còn trống. Một lần check-in nhỏ là đủ để bắt đầu.',
        th: 'สัปดาห์นี้ยังว่าง เช็คอินเล็ก ๆ ครั้งเดียวก็พอเริ่ม',
        zh: '这周还可以开始。一次小小的打卡就够了。',
      );
    }

    final moodBit = switch (dominantStatus) {
      CheckInStatus.ok => _t(
          lang,
          en: 'Okay moments showed up most often.',
          vi: 'Những ngày “ổn” xuất hiện nhiều nhất.',
          th: 'ช่วง “โอเค” โผล่มากที่สุด',
          zh: '“还好”的日子出现得最多。',
        ),
      CheckInStatus.share => _t(
          lang,
          en: 'You often marked days that needed space to share.',
          vi: 'Bạn thường ghi những ngày cần được chia sẻ.',
          th: 'หลายวันที่อยากแบ่งปานถูกบันทึกไว้',
          zh: '你常记录需要被倾听的日子。',
        ),
      CheckInStatus.selfCare => _t(
          lang,
          en: 'Self-care days stood out this week.',
          vi: 'Những ngày cần tự chăm sóc nổi bật tuần này.',
          th: 'วันที่ต้องการดูแลตัวเองเด่นขึ้นสัปดาห์นี้',
          zh: '需要自我照顾的日子在这周很显眼。',
        ),
      null => '',
    };

    final head = _t(
      lang,
      en: 'You checked in $daysCheckedIn of $daysInWindow days.',
      vi: 'Bạn đã check-in $daysCheckedIn/$daysInWindow ngày.',
      th: 'เช็คอินแล้ว $daysCheckedIn จาก $daysInWindow วัน',
      zh: '本周已打卡 $daysCheckedIn/$daysInWindow 天。',
    );

    if (streak >= 2) {
      final streakBit = _t(
        lang,
        en: 'Streak: $streak days.',
        vi: 'Chuỗi hiện tại: $streak ngày.',
        th: 'ต่อเนื่อง $streak วัน',
        zh: '连续 $streak 天。',
      );
      return [head, moodBit, streakBit].where((e) => e.isNotEmpty).join(' ');
    }
    return [head, moodBit].where((e) => e.isNotEmpty).join(' ');
  }

  /// Weekly reflection question — rotates by week number for variety.
  String reflectionPrompt(String lang) {
    final week = DateTime.now().difference(DateTime(DateTime.now().year)).inDays ~/ 7;
    final prompts = <List<String>>[
      [
        'What did you make space for this week?',
        'Tuần này bạn đã dành khoảng trống cho điều gì?',
        'สัปดาห์นี้คุณเว้นที่ว่างให้สิ่งใด?',
        '这周你为自己留出了什么空间？',
      ],
      [
        'Which small moment is worth carrying into next week?',
        'Khoảnh khắc nhỏ nào đáng mang sang tuần sau?',
        'ช่วงเล็ก ๆ ไหนที่อยากพาไปสัปดาห์หน้า?',
        '哪个小瞬间值得带进下一周？',
      ],
      [
        'How did you care for yourself when things felt heavy?',
        'Bạn đã chăm sóc bản thân thế nào khi mọi thứ nặng nề?',
        'เมื่อรู้สึกหนัก คุณดูแลตัวเองอย่างไร?',
        '当事情沉重时，你如何照顾自己？',
      ],
      [
        'What are you gently proud of from these days?',
        'Bạn nhẹ nhàng tự hào về điều gì trong những ngày vừa rồi?',
        'ช่วงที่ผ่านมา อะไรที่คุณภูมิใจเบา ๆ?',
        '这些天里，有什么让你温柔地感到骄傲？',
      ],
      [
        'What would “enough” look like next week?',
        '“Đủ rồi” ở tuần tới sẽ trông như thế nào với bạn?',
        '“พอแล้ว” ในสัปดาห์หน้าจะหน้าตาเป็นอย่างไร?',
        '下周怎样才算“够了”？',
      ],
    ];
    final p = prompts[week.abs() % prompts.length];
    switch (lang) {
      case 'vi':
        return p[1];
      case 'th':
        return p[2];
      case 'zh':
        return p[3];
      default:
        return p[0];
    }
  }

  static String _t(
    String lang, {
    required String en,
    required String vi,
    required String th,
    required String zh,
  }) {
    switch (lang) {
      case 'vi':
        return vi;
      case 'th':
        return th;
      case 'zh':
        return zh;
      default:
        return en;
    }
  }
}
