// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a th locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'th';

  static String m0(count) => "สถิติ ${count}";

  static String m1(count) => "เช็คอิน ${count} วัน";

  static String m2(unlocked, total) => "ปลดล็อกแล้ว ${unlocked}/${total}";

  static String m3(minutes) => "${minutes} นาที";

  static String m4(month, year) => "เดือน ${month}, ${year}";

  static String m5(error) => "ซื้อไม่สำเร็จ: ${error}";

  static String m6(time) => "เตือนเวลา ${time} ทุกวัน";

  static String m7(error) => "กู้คืนล้มเหลว: ${error}";

  static String m8(count) => "ต่อเนื่อง ${count} วัน";

  static String m9(count) => "รวม ${count}";

  static String m10(version) => "เวอร์ชัน ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "aboutAiNote": MessageLookupByLibrary.simpleMessage(
            "คำทักทาย AI เป็นตัวเลือกเสริม เมื่อมีการกำหนดค่าและเปิดใช้ AI แอปจะส่งเฉพาะพรอมต์ที่จำกัดเพื่อสร้างคำทักทาย โดยไม่รวมบันทึกการเช็กอินหรือสถานะอารมณ์ หาก AI ยังไม่ได้กำหนดค่าหรือไม่พร้อมใช้งาน แอปจะใช้คำทักทายแบบคงที่ที่จัดเก็บไว้ในเครื่อง"),
        "aboutTitle":
            MessageLookupByLibrary.simpleMessage("เกี่ยวกับ & ความเป็นส่วนตัว"),
        "achievementFirstCheckinDesc":
            MessageLookupByLibrary.simpleMessage("ทำเช็คอินครั้งแรกให้สำเร็จ"),
        "achievementFirstCheckinTitle":
            MessageLookupByLibrary.simpleMessage("เริ่มต้นการเดินทาง"),
        "achievementGuidedRegularDesc": MessageLookupByLibrary.simpleMessage(
            "ทำเซสชันแบบมีคำแนะนำ 5 ครั้ง"),
        "achievementGuidedRegularTitle":
            MessageLookupByLibrary.simpleMessage("ฝึกสม่ำเสมอ"),
        "achievementGuidedStarterDesc": MessageLookupByLibrary.simpleMessage(
            "ทำเซสชันดูแลตัวเองแบบมีคำแนะนำ 1 ครั้ง"),
        "achievementGuidedStarterTitle":
            MessageLookupByLibrary.simpleMessage("เซสชันแรก"),
        "achievementNoteWriterDesc":
            MessageLookupByLibrary.simpleMessage("เขียนโน้ตในเช็คอิน 5 ครั้ง"),
        "achievementNoteWriterTitle":
            MessageLookupByLibrary.simpleMessage("นักเขียน"),
        "achievementPromptUserDesc":
            MessageLookupByLibrary.simpleMessage("ใช้คำถามบันทึก 3 ครั้ง"),
        "achievementPromptUserTitle":
            MessageLookupByLibrary.simpleMessage("นักสะท้อน"),
        "achievementSelfCareFriendDesc": MessageLookupByLibrary.simpleMessage(
            "เลือก “ต้องการดูแลตัวเอง” 3 ครั้ง"),
        "achievementSelfCareFriendTitle":
            MessageLookupByLibrary.simpleMessage("เพื่อนของตัวเอง"),
        "achievementStreak14Desc":
            MessageLookupByLibrary.simpleMessage("เช็คอินต่อเนื่อง 14 วัน"),
        "achievementStreak14Title":
            MessageLookupByLibrary.simpleMessage("สองสัปดาห์ที่อยู่ตรงนี้"),
        "achievementStreak30Desc":
            MessageLookupByLibrary.simpleMessage("เช็คอินต่อเนื่อง 30 วัน"),
        "achievementStreak30Title":
            MessageLookupByLibrary.simpleMessage("หนึ่งเดือนที่นี่"),
        "achievementStreak3Desc":
            MessageLookupByLibrary.simpleMessage("เช็คอินต่อเนื่อง 3 วัน"),
        "achievementStreak3Title":
            MessageLookupByLibrary.simpleMessage("ต่อเนื่อง 3 วัน"),
        "achievementStreak7Desc":
            MessageLookupByLibrary.simpleMessage("เช็คอินต่อเนื่อง 7 วัน"),
        "achievementStreak7Title":
            MessageLookupByLibrary.simpleMessage("หนึ่งสัปดาห์ที่อ่อนโยน"),
        "achievementTotal100Desc":
            MessageLookupByLibrary.simpleMessage("เช็คอินรวม 100 วัน"),
        "achievementTotal100Title":
            MessageLookupByLibrary.simpleMessage("100 วันยังอยู่ที่นี่"),
        "achievementTotal10Desc":
            MessageLookupByLibrary.simpleMessage("เช็คอินรวม 10 วัน"),
        "achievementTotal10Title":
            MessageLookupByLibrary.simpleMessage("10 ช่วงเวลาแห่งการรับฟัง"),
        "achievementTotal30Desc":
            MessageLookupByLibrary.simpleMessage("เช็คอินรวม 30 วัน"),
        "achievementTotal30Title":
            MessageLookupByLibrary.simpleMessage("30 วันแห่งการดูแล"),
        "achievementVarietyDesc": MessageLookupByLibrary.simpleMessage(
            "เช็คอินครบทั้งสามประเภทอารมณ์"),
        "achievementVarietyTitle":
            MessageLookupByLibrary.simpleMessage("หลายอารมณ์"),
        "achievementsSection": MessageLookupByLibrary.simpleMessage("หลักไมล์"),
        "activityTagsPrompt": MessageLookupByLibrary.simpleMessage(
            "วันนี้เกี่ยวกับ… (ไม่บังคับ)"),
        "adFreeExperience":
            MessageLookupByLibrary.simpleMessage("ประสบการณ์ไม่มีโฆษณา"),
        "afternoon": MessageLookupByLibrary.simpleMessage("ช่วงบ่าย"),
        "allowAiGreeting":
            MessageLookupByLibrary.simpleMessage("อนุญาตคำทักทาย AI"),
        "appTagline":
            MessageLookupByLibrary.simpleMessage("พื้นที่เล็กๆ สำหรับคุณ"),
        "backHome": MessageLookupByLibrary.simpleMessage("กลับหน้าหลัก"),
        "benefitAiPriority":
            MessageLookupByLibrary.simpleMessage("คำทักทาย AI ลำดับแรก"),
        "benefitExportJournal": MessageLookupByLibrary.simpleMessage(
            "ส่งออกไดอารี่ส่วนตัวได้ทุกเมื่อ"),
        "benefitFullInsights": MessageLookupByLibrary.simpleMessage(
            "อินไซต์เต็มรูปแบบและประวัติยาวขึ้น"),
        "benefitNoAds":
            MessageLookupByLibrary.simpleMessage("ไม่มีแบนเนอร์และโฆษณาคั่น"),
        "benefitSupportDev":
            MessageLookupByLibrary.simpleMessage("สนับสนุนทีมพัฒนา"),
        "bestStreak": m0,
        "breathingGroundingSubtitle":
            MessageLookupByLibrary.simpleMessage("ทำเมื่อต้องการสงบลง"),
        "breathingGroundingTitle":
            MessageLookupByLibrary.simpleMessage("หายใจและ grounding"),
        "cancel": MessageLookupByLibrary.simpleMessage("ยกเลิก"),
        "careLibrarySubtitle": MessageLookupByLibrary.simpleMessage(
            "แบบฝึกจับเวลา — หายใจ ตั้งสติ และการดูแลอ่อนโยน"),
        "careLibraryTitle":
            MessageLookupByLibrary.simpleMessage("คลังดูแลตัวเอง"),
        "careSubtitle": MessageLookupByLibrary.simpleMessage(
            "แบบฝึกหัด ความคิดอ่อนโยน และหลักไมล์ของคุณ"),
        "careTitle": MessageLookupByLibrary.simpleMessage("ดูแลตัวเอง"),
        "careTodaysNote": MessageLookupByLibrary.simpleMessage("ข้อความวันนี้"),
        "checkInCta": MessageLookupByLibrary.simpleMessage("เช็คอินวันนี้"),
        "checkInDeleted": MessageLookupByLibrary.simpleMessage("ลบเช็คอินแล้ว"),
        "checkInTitle": MessageLookupByLibrary.simpleMessage("เช็คอิน"),
        "checkInToday": MessageLookupByLibrary.simpleMessage("เช็คอินวันนี้"),
        "chooseClosest": MessageLookupByLibrary.simpleMessage(
            "เลือกสิ่งที่ใกล้เคียงกับคุณที่สุด"),
        "continueAction": MessageLookupByLibrary.simpleMessage("ต่อไป"),
        "dailyReminder":
            MessageLookupByLibrary.simpleMessage("การแจ้งเตือนรายวัน"),
        "dataDeleted":
            MessageLookupByLibrary.simpleMessage("ลบข้อมูลทั้งหมดแล้ว"),
        "dataStaysOnDevice": MessageLookupByLibrary.simpleMessage(
            "Still Here • จัดเก็บข้อมูลไว้ในแอป"),
        "daysCheckedInPeriod":
            MessageLookupByLibrary.simpleMessage("วันที่มีเช็คอิน\nในช่วงนี้"),
        "daysPresent": m1,
        "delete": MessageLookupByLibrary.simpleMessage("ลบ"),
        "deleteAllData":
            MessageLookupByLibrary.simpleMessage("ลบข้อมูลทั้งหมด"),
        "deleteAllDataConfirm": MessageLookupByLibrary.simpleMessage(
            "ลบข้อมูลทั้งหมดบนอุปกรณ์นี้? ไม่สามารถย้อนกลับได้"),
        "deleteCheckIn": MessageLookupByLibrary.simpleMessage("ลบเช็คอิน"),
        "deleteCheckInConfirm": MessageLookupByLibrary.simpleMessage(
            "ลบเช็คอินของวันนี้? ไม่สามารถย้อนกลับได้"),
        "doingGreat": MessageLookupByLibrary.simpleMessage("คุณทำได้ดีมาก 💚"),
        "downloadNow": MessageLookupByLibrary.simpleMessage("ดาวน์โหลดเลย"),
        "edit": MessageLookupByLibrary.simpleMessage("แก้ไข"),
        "enableCheckInReminder":
            MessageLookupByLibrary.simpleMessage("เปิดการเตือนเช็คอิน"),
        "enoughQuote":
            MessageLookupByLibrary.simpleMessage("\"แค่นี้ก็เพียงพอแล้ว\""),
        "evening": MessageLookupByLibrary.simpleMessage("ช่วงเย็น"),
        "exportData": MessageLookupByLibrary.simpleMessage("ส่งออกข้อมูล"),
        "exportDataSubtitle": MessageLookupByLibrary.simpleMessage(
            "แชร์ไฟล์ JSON ของเช็คอินในเครื่อง"),
        "exportFailed":
            MessageLookupByLibrary.simpleMessage("ส่งออกข้อมูลไม่สำเร็จ"),
        "failedToOpenBrowserPleaseTryAgain":
            MessageLookupByLibrary.simpleMessage(
                "เปิดเบราว์เซอร์ไม่สำเร็จ กรุณาลองอีกครั้ง"),
        "getStarted": MessageLookupByLibrary.simpleMessage("เริ่มต้น"),
        "goBack": MessageLookupByLibrary.simpleMessage("กลับ"),
        "greetingFallback": MessageLookupByLibrary.simpleMessage(
            "สวัสดี ขอให้ทุกอย่างราบรื่นนะ"),
        "headlineAfternoon":
            MessageLookupByLibrary.simpleMessage("ช่วงบ่าย\nค่อยๆ ผ่านไป ✨"),
        "headlineEvening":
            MessageLookupByLibrary.simpleMessage("เย็นแล้ว\nคุณก็พอเพียง ✨"),
        "headlineMorning": MessageLookupByLibrary.simpleMessage(
            "เช้าวันใหม่\nกำลังเริ่มต้น ✨"),
        "headlineNoon": MessageLookupByLibrary.simpleMessage("กลางวัน\nเบาๆ ✨"),
        "helloAfternoon":
            MessageLookupByLibrary.simpleMessage("สวัสดีตอนบ่าย,"),
        "helloEvening": MessageLookupByLibrary.simpleMessage("สวัสดีตอนเย็น,"),
        "helloMorning": MessageLookupByLibrary.simpleMessage("สวัสดีตอนเช้า,"),
        "historyEmpty": MessageLookupByLibrary.simpleMessage(
            "ยังไม่มีบันทึกในเดือนนี้\nเริ่มเมื่อไหร่ก็ได้"),
        "historyTitle": MessageLookupByLibrary.simpleMessage("บันทึก"),
        "howAreYouFeeling":
            MessageLookupByLibrary.simpleMessage("วันนี้คุณรู้สึกอย่างไร?"),
        "howAreYouFeelingTitle":
            MessageLookupByLibrary.simpleMessage("วันนี้\nคุณรู้สึกอย่างไร?"),
        "howAreYouFeelingToday":
            MessageLookupByLibrary.simpleMessage("วันนี้คุณรู้สึกอย่างไร?"),
        "iapUnavailable": MessageLookupByLibrary.simpleMessage(
            "การซื้อในแอปยังไม่พร้อมใช้งานชั่วคราว"),
        "inspirationSection":
            MessageLookupByLibrary.simpleMessage("หนึ่งบรรทัดสำหรับวันนี้"),
        "journalSubtitle": MessageLookupByLibrary.simpleMessage(
            "วันของคุณ ความรู้สึกจริงๆ ของคุณ"),
        "labelDays": MessageLookupByLibrary.simpleMessage("วัน"),
        "labelOk": MessageLookupByLibrary.simpleMessage("โอเค"),
        "labelSelfCare": MessageLookupByLibrary.simpleMessage("ดูแลตัวเอง"),
        "labelShare": MessageLookupByLibrary.simpleMessage("แบ่งปัน"),
        "language": MessageLookupByLibrary.simpleMessage("ภาษา"),
        "later": MessageLookupByLibrary.simpleMessage("ไว้ทีหลัง"),
        "legalLinks": MessageLookupByLibrary.simpleMessage("กฎหมาย"),
        "loadingPlans":
            MessageLookupByLibrary.simpleMessage("กำลังโหลดแพ็กเกจ…"),
        "lookBackJourney":
            MessageLookupByLibrary.simpleMessage("ย้อนดูเส้นทาง"),
        "looksLikeYourComnnectionIsInterruptedCheckNetworkConnectionAnd":
            MessageLookupByLibrary.simpleMessage(
                "ดูเหมือนการเชื่อมต่อถูกขัดจังหวะ ตรวจสอบเครือข่ายแล้วลองอีกครั้ง"),
        "milestonesTitle": MessageLookupByLibrary.simpleMessage("หลักไมล์"),
        "milestonesUnlocked": m2,
        "minutesLabel": m3,
        "monthLabel": m4,
        "moodDistribution":
            MessageLookupByLibrary.simpleMessage("การกระจายอารมณ์"),
        "morning": MessageLookupByLibrary.simpleMessage("ช่วงเช้า"),
        "navCare": MessageLookupByLibrary.simpleMessage("ดูแลตัวเอง"),
        "navHistory": MessageLookupByLibrary.simpleMessage("บันทึก"),
        "navHome": MessageLookupByLibrary.simpleMessage("หน้าหลัก"),
        "navJournal": MessageLookupByLibrary.simpleMessage("บันทึก"),
        "navSettings": MessageLookupByLibrary.simpleMessage("ตั้งค่า"),
        "navStats": MessageLookupByLibrary.simpleMessage("สถิติ"),
        "needNotificationPermission": MessageLookupByLibrary.simpleMessage(
            "ต้องอนุญาตการแจ้งเตือน คุณเปิดได้ในการตั้งค่าระบบ"),
        "noRightOrWrong": MessageLookupByLibrary.simpleMessage(
            "ไม่มีคำตอบถูกหรือผิด\nเลือกสิ่งที่ใกล้เคียงกับคุณที่สุด"),
        "noteHint":
            MessageLookupByLibrary.simpleMessage("อยากจดอะไรไว้วันนี้ไหม?"),
        "noteHintPersonal":
            MessageLookupByLibrary.simpleMessage("เขียนสองสามบรรทัดให้ตัวเอง…"),
        "noteOptional":
            MessageLookupByLibrary.simpleMessage("บันทึก (ไม่บังคับ)"),
        "noteTooLong": MessageLookupByLibrary.simpleMessage(
            "บันทึกยาวเกินไป (สูงสุด 500 ตัวอักษร)"),
        "onThisDay": MessageLookupByLibrary.simpleMessage("วันนี้ในปีก่อน"),
        "onboard1Body": MessageLookupByLibrary.simpleMessage(
            "ไม่จำเป็นต้องโอเคเสมอ คุณแชร์ได้ในแบบของคุณ"),
        "onboard1Title":
            MessageLookupByLibrary.simpleMessage("หยุดพักเล็ก ๆ ในทุกวัน"),
        "onboard2Body": MessageLookupByLibrary.simpleMessage(
            "คำทักทายอ่อนโยนและที่จดความรู้สึก เฉพาะคุณ"),
        "onboard2Title":
            MessageLookupByLibrary.simpleMessage("คำทักทายและเช็คอินส่วนตัว"),
        "onboard3Body": MessageLookupByLibrary.simpleMessage(
            "ไม่มีบัญชี ไม่บังคับคลาวด์ คุณควบคุมทั้งหมด"),
        "onboard3Title":
            MessageLookupByLibrary.simpleMessage("ข้อมูลอยู่บนอุปกรณ์ของคุณ"),
        "openBrowser":
            MessageLookupByLibrary.simpleMessage("เปิดในเบราว์เซอร์"),
        "openSettings": MessageLookupByLibrary.simpleMessage("เปิดการตั้งค่า"),
        "premium": MessageLookupByLibrary.simpleMessage("พรีเมียม"),
        "premiumActive": MessageLookupByLibrary.simpleMessage("ใช้งานอยู่"),
        "premiumActiveOnDevice": MessageLookupByLibrary.simpleMessage(
            "พรีเมียมเปิดใช้งานบนอุปกรณ์นี้"),
        "premiumSupportDesc": MessageLookupByLibrary.simpleMessage(
            "ลบโฆษณาทั้งหมดและสนับสนุนการพัฒนา StillHere"),
        "premiumThanks": MessageLookupByLibrary.simpleMessage(
            "ขอบคุณที่สนับสนุน StillHere โฆษณาถูกลบแล้ว"),
        "presenceRate":
            MessageLookupByLibrary.simpleMessage("อัตราการปรากฏตัว"),
        "privacy": MessageLookupByLibrary.simpleMessage("ความเป็นส่วนตัว"),
        "privacyBody": MessageLookupByLibrary.simpleMessage(
            "การเช็กอินและบันทึกจะถูกจัดเก็บไว้ภายในแอป Still Here ไม่จำเป็นต้องมีบัญชี เราจะไม่ส่งบันทึกหรือสถานะอารมณ์ของคุณไปยังระบบวิเคราะห์ ทั้งนี้ข้อมูลแอปอาจถูกรวมไว้ในการสำรองข้อมูลของอุปกรณ์ ขึ้นอยู่กับการตั้งค่าการสำรองข้อมูลของระบบปฏิบัติการ คุณสามารถส่งออกหรือลบข้อมูลได้ในการตั้งค่า"),
        "promptGeneral1": MessageLookupByLibrary.simpleMessage(
            "วันนี้มีอะไรที่นุ่มนวลขึ้นเล็กน้อยไหม?"),
        "promptGeneral2": MessageLookupByLibrary.simpleMessage(
            "มีอะไรที่คุณทำกับตัวเองอย่างอ่อนโยนบ้างไหม?"),
        "promptGeneral3": MessageLookupByLibrary.simpleMessage(
            "คุณอยากทิ้งอะไรไว้สำหรับคืนนี้?"),
        "promptGeneral4": MessageLookupByLibrary.simpleMessage(
            "ใครหรืออะไรทำให้คุณรู้สึกไม่โดดเดี่ยว?"),
        "promptGeneral5": MessageLookupByLibrary.simpleMessage(
            "“พอแล้ว” ในตอนนี้หน้าตาเป็นอย่างไร?"),
        "promptGeneral6": MessageLookupByLibrary.simpleMessage(
            "วันนี้คุณอยากขอบคุณตัวเองเรื่องอะไร?"),
        "promptGeneral7": MessageLookupByLibrary.simpleMessage(
            "คุณโผล่เพื่อตัวเองตรงไหน แม้เล็กน้อย?"),
        "promptGeneral8":
            MessageLookupByLibrary.simpleMessage("อะไรที่รอถึงพรุ่งนี้ได้?"),
        "promptOk1":
            MessageLookupByLibrary.simpleMessage("อะไรกำลังประคองความสงบนี้?"),
        "promptOk2": MessageLookupByLibrary.simpleMessage(
            "บอกชัยชนะเล็กๆ ที่คุณเกือบมองข้าม"),
        "promptOk3": MessageLookupByLibrary.simpleMessage(
            "จะรักษาพลังนี้ไว้สำหรับพรุ่งนี้ได้อย่างไร?"),
        "promptOk4": MessageLookupByLibrary.simpleMessage(
            "อะไรช่วยให้ความรู้สึกโอเคนี้มา?"),
        "promptOk5": MessageLookupByLibrary.simpleMessage(
            "จะชวนความสงบนี้กลับมาอีกได้อย่างไร?"),
        "promptSelfCare1": MessageLookupByLibrary.simpleMessage(
            "ในชั่วโมงหน้า อะไรจะรู้สึกเหมือนดูแลตัวเอง?"),
        "promptSelfCare2": MessageLookupByLibrary.simpleMessage(
            "ตรงไหนที่คุณขอจากตัวเองให้น้อยลงได้วันนี้?"),
        "promptSelfCare3": MessageLookupByLibrary.simpleMessage(
            "ขอบเขตแบบไหนจะช่วยให้คุณได้พัก?"),
        "promptSelfCare4":
            MessageLookupByLibrary.simpleMessage("ร่างกายขอสิ่งใจดีอะไรอยู่?"),
        "promptSelfCare5": MessageLookupByLibrary.simpleMessage(
            "แบบฝึกมีคำแนะนำไหนอาจช่วยในห้านาที?"),
        "promptShare1": MessageLookupByLibrary.simpleMessage(
            "ถ้าเพื่อนรู้สึกแบบนี้ คุณจะพูดอะไร?"),
        "promptShare2": MessageLookupByLibrary.simpleMessage(
            "ส่วนไหนของวันนี้ต้องการพื้นที่อีกนิด?"),
        "promptShare3":
            MessageLookupByLibrary.simpleMessage("อารมณ์ไหนอยากถูกเอ่ยชื่อ?"),
        "promptShare4": MessageLookupByLibrary.simpleMessage(
            "ถ้าอารมณ์นี้เป็นสีหรืออากาศ มันคืออะไร?"),
        "promptShare5": MessageLookupByLibrary.simpleMessage(
            "ส่วนนี้ในตัวคุณต้องการอะไรมากที่สุดตอนนี้?"),
        "purchaseFailed": m5,
        "purchaseIncomplete": MessageLookupByLibrary.simpleMessage(
            "การซื้อยังไม่เสร็จ ลองใหม่หรือกู้คืนการซื้อ"),
        "purchaseSuccess":
            MessageLookupByLibrary.simpleMessage("อัปเกรดพรีเมียมแล้ว ขอบคุณ!"),
        "recentEntries": MessageLookupByLibrary.simpleMessage("รายการล่าสุด"),
        "reminderAt": m6,
        "reminderNotificationBody":
            MessageLookupByLibrary.simpleMessage("ทักทายเล็กๆ กำลังรอคุณอยู่"),
        "reminderNotificationTitle":
            MessageLookupByLibrary.simpleMessage("Still Here"),
        "reminderOff": MessageLookupByLibrary.simpleMessage("ปิด"),
        "reminderTime": MessageLookupByLibrary.simpleMessage("เวลาเตือน"),
        "removeAdsPremium":
            MessageLookupByLibrary.simpleMessage("ปิดโฆษณา / พรีเมียม"),
        "restoreEmpty":
            MessageLookupByLibrary.simpleMessage("ไม่พบการซื้อก่อนหน้า"),
        "restoreFailed": m7,
        "restorePurchases":
            MessageLookupByLibrary.simpleMessage("กู้คืนการซื้อ"),
        "restoreSuccess":
            MessageLookupByLibrary.simpleMessage("กู้คืนพรีเมียมสำเร็จ"),
        "retry": MessageLookupByLibrary.simpleMessage("ลองอีกครั้ง"),
        "save": MessageLookupByLibrary.simpleMessage("บันทึก"),
        "saveFailed":
            MessageLookupByLibrary.simpleMessage("บันทึกไม่ได้ ลองอีกครั้งนะ"),
        "saveForMyself":
            MessageLookupByLibrary.simpleMessage("บันทึกไว้ให้ตัวเอง"),
        "sectionAbout": MessageLookupByLibrary.simpleMessage("เกี่ยวกับ"),
        "sectionData": MessageLookupByLibrary.simpleMessage("ข้อมูล"),
        "sectionGreeting": MessageLookupByLibrary.simpleMessage("คำทักทาย"),
        "sectionPremium": MessageLookupByLibrary.simpleMessage("พรีเมียม"),
        "sectionReminder": MessageLookupByLibrary.simpleMessage("การแจ้งเตือน"),
        "segmentMonth": MessageLookupByLibrary.simpleMessage("เดือน"),
        "segmentWeek": MessageLookupByLibrary.simpleMessage("สัปดาห์"),
        "segmentYear": MessageLookupByLibrary.simpleMessage("ปี"),
        "selfCareMessage":
            MessageLookupByLibrary.simpleMessage("คุณกำลังดูแลตัวเองได้ดีมาก"),
        "settingsSubtitle":
            MessageLookupByLibrary.simpleMessage("มุมเล็กๆ ของคุณเอง"),
        "settingsTitle": MessageLookupByLibrary.simpleMessage("ตั้งค่า"),
        "skip": MessageLookupByLibrary.simpleMessage("ข้าม"),
        "splashTagline":
            MessageLookupByLibrary.simpleMessage("พื้นที่เล็กๆ สำหรับคุณ"),
        "startGuidedSession":
            MessageLookupByLibrary.simpleMessage("เริ่มแบบมีคำแนะนำ"),
        "statusOk": MessageLookupByLibrary.simpleMessage("โอเค"),
        "statusOkSubtitle":
            MessageLookupByLibrary.simpleMessage("และแค่นั้นก็พอ"),
        "statusOkTitle": MessageLookupByLibrary.simpleMessage("ฉันโอเค"),
        "statusSelfCare":
            MessageLookupByLibrary.simpleMessage("ต้องการดูแลตัวเอง"),
        "statusSelfCareSubtitle":
            MessageLookupByLibrary.simpleMessage("พื้นที่อ่อนโยนสำหรับตัวเอง"),
        "statusSelfCareTitle": MessageLookupByLibrary.simpleMessage(
            "วันนี้ต้องการดูแลตัวเองมากขึ้น"),
        "statusShare": MessageLookupByLibrary.simpleMessage("อยากแบ่งปัน"),
        "statusShareSubtitle":
            MessageLookupByLibrary.simpleMessage("มีอะไรอยากบอกกับตัวเอง"),
        "statusShareTitle":
            MessageLookupByLibrary.simpleMessage("อยากแบ่งปันนิดหน่อย"),
        "streakDays": m8,
        "suggestionsForTodaySubtitle": MessageLookupByLibrary.simpleMessage(
            "อิงจากความรู้สึกของคุณเมื่อเร็ว ๆ นี้"),
        "suggestionsForTodayTitle":
            MessageLookupByLibrary.simpleMessage("คำแนะนำสำหรับวันนี้"),
        "suggestionsMatchedToday": MessageLookupByLibrary.simpleMessage(
            "คำแนะนำตามอารมณ์ที่คุณบันทึกวันนี้"),
        "tagFamily": MessageLookupByLibrary.simpleMessage("ครอบครัว"),
        "tagFood": MessageLookupByLibrary.simpleMessage("อาหาร"),
        "tagFriends": MessageLookupByLibrary.simpleMessage("เพื่อน"),
        "tagHealth": MessageLookupByLibrary.simpleMessage("สุขภาพ"),
        "tagHobby": MessageLookupByLibrary.simpleMessage("งานอดิเรก"),
        "tagOther": MessageLookupByLibrary.simpleMessage("อื่นๆ"),
        "tagOutdoor": MessageLookupByLibrary.simpleMessage("กลางแจ้ง"),
        "tagRest": MessageLookupByLibrary.simpleMessage("พักผ่อน"),
        "tagStudy": MessageLookupByLibrary.simpleMessage("การเรียน"),
        "tagWork": MessageLookupByLibrary.simpleMessage("งาน"),
        "tapToAddToNote":
            MessageLookupByLibrary.simpleMessage("แตะเพื่อใส่ในบันทึก"),
        "thankYouCheckIn": MessageLookupByLibrary.simpleMessage(
            "ขอบคุณที่ให้เวลา\nกับตัวเองสักนิด"),
        "thankYouForBeingHere":
            MessageLookupByLibrary.simpleMessage("ขอบคุณที่\nอยู่ตรงนี้"),
        "thankYouMoment": MessageLookupByLibrary.simpleMessage(
            "ขอบคุณที่สละเวลา\nให้ตัวเองสักนิด"),
        "theme": MessageLookupByLibrary.simpleMessage("ธีม"),
        "themeDark": MessageLookupByLibrary.simpleMessage("มืด"),
        "themeLight": MessageLookupByLibrary.simpleMessage("สว่าง"),
        "themeSystem": MessageLookupByLibrary.simpleMessage("ระบบ"),
        "thisWeekAtAGlance":
            MessageLookupByLibrary.simpleMessage("มุมมองสัปดาห์นี้"),
        "tipAfterOk": MessageLookupByLibrary.simpleMessage(
            "สังเกตสิ่งหนึ่งที่พอดีดีในตอนนี้ และยอมรับว่าแค่นี้ก็พอสำหรับช่วงเวลานี้"),
        "tipAfterSelfCare": MessageLookupByLibrary.simpleMessage(
            "ลองวางมือบนอกแล้วหายใจช้าๆ สามครั้ง วันนี้คุณไม่ต้องแก้ทุกอย่าง"),
        "tipAfterShare": MessageLookupByLibrary.simpleMessage(
            "สิ่งที่คุณแบกอยู่ได้รับอนุญาตที่นี่ คุณมาแล้ว — นั่นก็พอแล้ว"),
        "today": MessageLookupByLibrary.simpleMessage("วันนี้"),
        "todaysNote": MessageLookupByLibrary.simpleMessage("ข้อความวันนี้"),
        "totalDaysShort": m9,
        "update": MessageLookupByLibrary.simpleMessage("อัปเดต"),
        "upgradePremium":
            MessageLookupByLibrary.simpleMessage("อัปเกรดพรีเมียม"),
        "upgradeToRemoveAds":
            MessageLookupByLibrary.simpleMessage("อัปเกรดเพื่อปิดโฆษณา"),
        "useAiGreeting": MessageLookupByLibrary.simpleMessage("ใช้คำทักทาย AI"),
        "useAiGreetingSubtitle": MessageLookupByLibrary.simpleMessage(
            "ปิดเพื่อใช้คำทักทายในเครื่องเสมอ"),
        "versionLabel": m10,
        "viewHistory": MessageLookupByLibrary.simpleMessage("ดูเส้นทางของคุณ"),
        "viewJourney": MessageLookupByLibrary.simpleMessage("ดูเส้นทางของคุณ"),
        "writeMorePrompt":
            MessageLookupByLibrary.simpleMessage("อยากเขียนเพิ่มอีกหน่อยไหม?"),
        "youAreCurrentlyOffline":
            MessageLookupByLibrary.simpleMessage("คุณออฟไลน์อยู่"),
        "youArePremium":
            MessageLookupByLibrary.simpleMessage("คุณใช้พรีเมียมอยู่"),
        "yourAppIsOutdated": MessageLookupByLibrary.simpleMessage(
            "แอปเวอร์ชันเก่า กรุณาอัปเดตเพื่อใช้งานต่อ"),
        "yourAppVersionIsNoLongerSupportedYoureMissingOut":
            MessageLookupByLibrary.simpleMessage(
                "เวอร์ชันแอปไม่รองรับอีกต่อไป คุณกำลังพลาดฟีเจอร์และการปรับปรุงใหม่ ๆ"),
        "yourJournal": MessageLookupByLibrary.simpleMessage("บันทึกของคุณ"),
        "youreEnough": MessageLookupByLibrary.simpleMessage("You\'re enough ♡")
      };
}
