/// English and Turkish interface texts.
String languageCode = 'en';

const _texts = <String, List<String>>{
  'nav_today': ['Today', 'Bugün'],
  'nav_cup': ['Cup', 'Fincan'],
  'nav_moon': ['Moon', 'Ay'],
  'nav_journal': ['Journal', 'Defter'],
  'today_title': ['Your daily ritual', 'Günlük ritüelin'],
  'today_subtitle': ['A card in the morning, a look back in the evening.', 'Sabah bir kart, akşam kısa bir bakış.'],
  'draw': ['Draw today\'s card', 'Bugünün kartını çek'],
  'intention': ['Today\'s intention', 'Bugünün niyeti'],
  'mood': ['How do you feel?', 'Nasıl hissediyorsun?'],
  'checkin': ['Did you follow your intention?', 'Niyetine uyabildin mi?'],
  'check_yes': ['Yes', 'Evet'],
  'check_partly': ['Partly', 'Kısmen'],
  'check_no': ['Not today', 'Bugün olmadı'],
  'note': ['A line about today', 'Bugün için bir satır'],
  'save': ['Save', 'Kaydet'],
  'saved': ['Saved', 'Kaydedildi'],
  'cup_title': ['Coffee cup guide', 'Fincan rehberi'],
  'cup_subtitle': ['Look at your cup, mark the shapes you see and read what they can stand for. Nothing reads the photo: you do.', 'Fincanına bak, gördüğün şekilleri işaretle, neyi simgeleyebileceklerini oku. Fotoğrafı okuyan bir şey yok: sensin.'],
  'camera': ['Take a photo', 'Fotoğraf çek'],
  'gallery': ['Choose a photo', 'Fotoğraf seç'],
  'photo_failed': ['The photo could not be added.', 'Fotoğraf eklenemedi.'],
  'mark': ['Which shapes do you see? (up to 5)', 'Hangi şekilleri görüyorsun? (en fazla 5)'],
  'reading': ['Your reading', 'Yorumun'],
  'keep': ['Keep in journal', 'Deftere ekle'],
  'moon_title': ['Moon calendar', 'Ay takvimi'],
  'moon_subtitle': ['Calculated on your phone.', 'Telefonunda hesaplanır.'],
  'illumination': ['{0}% lit', '%{0} aydınlık'],
  'next_new': ['Next new moon', 'Sıradaki yeni ay'],
  'next_full': ['Next full moon', 'Sıradaki dolunay'],
  'phase_0': ['New moon', 'Yeni ay'],
  'phase_1': ['Waxing crescent', 'Büyüyen hilal'],
  'phase_2': ['First quarter', 'İlk dördün'],
  'phase_3': ['Waxing gibbous', 'Büyüyen şişkin ay'],
  'phase_4': ['Full moon', 'Dolunay'],
  'phase_5': ['Waning gibbous', 'Küçülen şişkin ay'],
  'phase_6': ['Last quarter', 'Son dördün'],
  'phase_7': ['Waning crescent', 'Küçülen hilal'],
  'journal_title': ['Journal', 'Defter'],
  'journal_empty': ['Nothing yet. Draw today\'s card to begin.', 'Henüz bir şey yok. Başlamak için bugünün kartını çek.'],
  'month': ['This month', 'Bu ay'],
  'days': ['Days', 'Gün'],
  'kept': ['Intentions kept', 'Tutulan niyet'],
  'avg_mood': ['Usual mood', 'Sık ruh hali'],
  'top_symbols': ['Symbols that returned', 'Tekrar eden semboller'],
  'history': ['Past days', 'Geçmiş günler'],
  'cups': ['Your cups', 'Fincanların'],
  'settings': ['Settings', 'Ayarlar'],
  'language': ['Language', 'Dil'],
  'reminder': ['Daily reminder (19:00)', 'Günlük hatırlatma (19:00)'],
  'reminder_title': ['Your ritual is waiting', 'Ritüelin seni bekliyor'],
  'reminder_body': ['Take a quiet minute for today.', 'Bugün için sakin bir dakika ayır.'],
  'privacy': ['Privacy policy', 'Gizlilik politikası'],
  'contact': ['Contact support', 'Destek ile iletişim'],
  'ad_privacy': ['Ad privacy choices', 'Reklam gizlilik tercihleri'],
  'delete_all': ['Delete all my data', 'Tüm verilerimi sil'],
  'delete_body': ['Journal, notes and cup photos on this phone are removed for good.', 'Bu telefondaki defter, notlar ve fincan fotoğrafları kalıcı olarak silinir.'],
  'delete': ['Delete', 'Sil'],
  'cancel': ['Cancel', 'Vazgeç'],
  'disclaimer': ['For reflection and entertainment. It predicts nothing and is not advice.', 'Düşünmek ve eğlenmek içindir. Gelecekten haber vermez, tavsiye değildir.'],
};

String t(String key, [List<Object> args = const []]) {
  var text = _texts[key]?[languageCode == 'tr' ? 1 : 0] ?? key;
  for (var i = 0; i < args.length; i++) {
    text = text.replaceAll('{$i}', '${args[i]}');
  }
  return text;
}

/// Picks the text of the current language.
String pick(String en, String tr) => languageCode == 'tr' ? tr : en;
