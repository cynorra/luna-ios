// Original texts written for this app. They invite reflection and predict nothing.

class ReflectionCard {
  const ReflectionCard(this.emoji, this.titleEn, this.titleTr, this.textEn, this.textTr, this.intentionEn, this.intentionTr);
  final String emoji, titleEn, titleTr, textEn, textTr, intentionEn, intentionTr;
}

class CupSymbol {
  const CupSymbol(this.emoji, this.nameEn, this.nameTr, this.meaningEn, this.meaningTr);
  final String emoji, nameEn, nameTr, meaningEn, meaningTr;
}

const cards = <ReflectionCard>[
  ReflectionCard('🌱', 'Seed', 'Tohum', 'Something small you started may be growing where you cannot see it yet.', 'Başlattığın küçük bir şey henüz göremediğin yerde büyüyor olabilir.', 'I give one new thing a little care today.', 'Bugün yeni bir şeye biraz emek veriyorum.'),
  ReflectionCard('🌊', 'Tide', 'Gelgit', 'Energy comes and goes. A quiet hour is not a lost hour.', 'Enerji gelir ve gider. Sakin geçen bir saat boşa geçmiş değildir.', 'I work with my rhythm, not against it.', 'Ritmime karşı değil, onunla çalışıyorum.'),
  ReflectionCard('🔑', 'Key', 'Anahtar', 'An answer may be closer than the problem makes it look.', 'Cevap, sorunun gösterdiğinden daha yakın olabilir.', 'I ask the simplest question first.', 'Önce en basit soruyu soruyorum.'),
  ReflectionCard('🌉', 'Bridge', 'Köprü', 'A conversation you postponed could join two sides again.', 'Ertelediğin bir konuşma iki tarafı yeniden birleştirebilir.', 'I take the first step toward one person.', 'Birine doğru ilk adımı ben atıyorum.'),
  ReflectionCard('🕯️', 'Candle', 'Mum', 'A little light is enough for the next step.', 'Sıradaki adım için küçük bir ışık yeter.', 'I focus on the next step only.', 'Yalnızca bir sonraki adıma odaklanıyorum.'),
  ReflectionCard('🧭', 'Compass', 'Pusula', 'Check whether today\'s hurry points where you want to go.', 'Bugünkü acelenin gitmek istediğin yeri gösterip göstermediğine bak.', 'I choose direction over speed.', 'Hız yerine yönü seçiyorum.'),
  ReflectionCard('🪞', 'Mirror', 'Ayna', 'What bothers you in others may be asking for attention in you.', 'Başkasında seni rahatsız eden şey, sende ilgi bekliyor olabilir.', 'I look at myself with kindness.', 'Kendime şefkatle bakıyorum.'),
  ReflectionCard('🍃', 'Leaf', 'Yaprak', 'Letting one thing drop can make room for another.', 'Bir şeyi bırakmak başka bir şeye yer açabilir.', 'I let one small burden go.', 'Küçük bir yükü bırakıyorum.'),
  ReflectionCard('⛰️', 'Mountain', 'Dağ', 'What looks huge is climbed in short stretches.', 'Kocaman görünen şey kısa etaplarla tırmanılır.', 'I finish one piece of the big task.', 'Büyük işin bir parçasını bitiriyorum.'),
  ReflectionCard('🌙', 'Crescent', 'Hilal', 'Not everything needs to be complete to be beautiful.', 'Güzel olması için her şeyin tamamlanması gerekmez.', 'I allow myself to be unfinished.', 'Kendime yarım kalma izni veriyorum.'),
  ReflectionCard('🐚', 'Shell', 'Deniz Kabuğu', 'Listen before you reply; there is more in the story.', 'Cevaplamadan önce dinle; hikâyede daha fazlası var.', 'I listen all the way to the end.', 'Sonuna kadar dinliyorum.'),
  ReflectionCard('🔔', 'Bell', 'Çan', 'A reminder is knocking. You probably know which one.', 'Bir hatırlatma kapını çalıyor. Hangisi olduğunu muhtemelen biliyorsun.', 'I handle the thing I keep remembering.', 'Aklıma takılıp duran işi hallediyorum.'),
  ReflectionCard('🌻', 'Sunflower', 'Ayçiçeği', 'Turn toward what gives you warmth.', 'Sana sıcaklık veren şeye dön.', 'I spend time with what lifts me.', 'Beni iyi hissettiren şeye zaman ayırıyorum.'),
  ReflectionCard('🧵', 'Thread', 'İplik', 'Small daily stitches hold big things together.', 'Büyük şeyleri küçük günlük ilmekler bir arada tutar.', 'I keep one small promise.', 'Küçük bir sözümü tutuyorum.'),
  ReflectionCard('🚪', 'Door', 'Kapı', 'A closed door may only need to be tried again.', 'Kapalı kapı belki yalnızca yeniden denenmeyi bekliyor.', 'I try once more, differently.', 'Bir kez daha, farklı bir yolla deniyorum.'),
  ReflectionCard('🌧️', 'Rain', 'Yağmur', 'Heavy feelings water something too.', 'Ağır duygular da bir şeyleri sular.', 'I let a feeling be there without fighting it.', 'Bir duygunun savaşmadan orada durmasına izin veriyorum.'),
  ReflectionCard('🪨', 'Stone', 'Taş', 'Steadiness is a gift you can offer today.', 'Bugün sunabileceğin bir armağan da sağlamlık.', 'I stay calm where I would usually react.', 'Normalde parlayacağım yerde sakin kalıyorum.'),
  ReflectionCard('🕊️', 'Dove', 'Güvercin', 'Peace may start with one sentence left unsaid.', 'Huzur, söylenmeden bırakılan tek bir cümleyle başlayabilir.', 'I choose peace in one small argument.', 'Küçük bir tartışmada huzuru seçiyorum.'),
  ReflectionCard('🎈', 'Balloon', 'Balon', 'Lightness is not the opposite of seriousness.', 'Hafiflik ciddiyetin zıddı değildir.', 'I make room for something playful.', 'Eğlenceli bir şeye yer açıyorum.'),
  ReflectionCard('📮', 'Letter', 'Mektup', 'Someone may be glad to hear from you.', 'Biri senden haber almaya sevinebilir.', 'I send one warm message.', 'Sıcak bir mesaj gönderiyorum.'),
  ReflectionCard('🌳', 'Tree', 'Ağaç', 'Roots matter more than the weather of one day.', 'Kökler bir günün havasından daha önemlidir.', 'I do something that roots me.', 'Beni köklendiren bir şey yapıyorum.'),
  ReflectionCard('🔥', 'Spark', 'Kıvılcım', 'An idea wants five minutes before you dismiss it.', 'Bir fikir, vazgeçmeden önce beş dakikanı istiyor.', 'I write one idea down.', 'Bir fikrimi not ediyorum.'),
  ReflectionCard('🧺', 'Basket', 'Sepet', 'Count what you already gathered before chasing more.', 'Daha fazlasının peşine düşmeden elindekileri say.', 'I notice three things I have.', 'Sahip olduğum üç şeyi fark ediyorum.'),
  ReflectionCard('🛶', 'Boat', 'Kayık', 'You do not have to row against every current.', 'Her akıntıya karşı kürek çekmek zorunda değilsin.', 'I let one thing take its time.', 'Bir şeyin kendi zamanında olmasına izin veriyorum.'),
  ReflectionCard('🪶', 'Feather', 'Tüy', 'A gentle word can carry further than a loud one.', 'Yumuşak bir söz yüksek sesli olandan uzağa gidebilir.', 'I speak softly today.', 'Bugün yumuşak konuşuyorum.'),
  ReflectionCard('⏳', 'Hourglass', 'Kum Saati', 'Time you protect is time you get back.', 'Koruduğun zaman sana geri döner.', 'I keep half an hour just for me.', 'Yarım saati yalnızca kendime ayırıyorum.'),
  ReflectionCard('🌈', 'Rainbow', 'Gökkuşağı', 'Look for what improved while you were busy worrying.', 'Sen endişelenirken neyin düzeldiğine bak.', 'I name one thing that got better.', 'İyiye giden bir şeyi adlandırıyorum.'),
  ReflectionCard('🗝️', 'Old Key', 'Eski Anahtar', 'A skill you forgot about may be useful again.', 'Unuttuğun bir becerin yeniden işe yarayabilir.', 'I use something I already know how to do.', 'Zaten bildiğim bir şeyi kullanıyorum.'),
  ReflectionCard('🌾', 'Harvest', 'Hasat', 'Effort deserves to be noticed, also by you.', 'Emek fark edilmeyi hak eder, senin tarafından da.', 'I give myself credit for one thing.', 'Bir şey için kendimi takdir ediyorum.'),
  ReflectionCard('⭐', 'North Star', 'Kutup Yıldızı', 'Remember why you began.', 'Neden başladığını hatırla.', 'I do one thing for my long wish.', 'Uzun zamanlı dileğim için bir şey yapıyorum.'),
];

const cupSymbols = <CupSymbol>[
  CupSymbol('🐦', 'Bird', 'Kuş', 'News or a message on your mind; who are you waiting to hear from?', 'Aklındaki bir haber ya da mesaj; kimden ses bekliyorsun?'),
  CupSymbol('🐟', 'Fish', 'Balık', 'Plenty and patience; what is slowly paying off?', 'Bolluk ve sabır; ne yavaş yavaş karşılığını veriyor?'),
  CupSymbol('🌳', 'Tree', 'Ağaç', 'Family, roots and growth.', 'Aile, kökler ve büyüme.'),
  CupSymbol('❤️', 'Heart', 'Kalp', 'A bond that asks for attention.', 'İlgi isteyen bir bağ.'),
  CupSymbol('🛣️', 'Road', 'Yol', 'A change of direction you are weighing.', 'Tarttığın bir yön değişikliği.'),
  CupSymbol('🔑', 'Key', 'Anahtar', 'A solution or a new access.', 'Bir çözüm ya da yeni bir imkân.'),
  CupSymbol('💍', 'Ring', 'Yüzük', 'A promise, yours or someone else\'s.', 'Senin ya da başkasının bir sözü.'),
  CupSymbol('🏠', 'House', 'Ev', 'Home, safety and belonging.', 'Yuva, güven ve ait olma.'),
  CupSymbol('⛰️', 'Mountain', 'Dağ', 'An effort that needs steady steps.', 'Sabit adım isteyen bir emek.'),
  CupSymbol('🌙', 'Moon', 'Ay', 'Feelings that change; be patient with them.', 'Değişen duygular; onlara sabır göster.'),
  CupSymbol('☀️', 'Sun', 'Güneş', 'Warmth and clarity.', 'Sıcaklık ve açıklık.'),
  CupSymbol('⭐', 'Star', 'Yıldız', 'A wish worth keeping in view.', 'Gözden kaçırmaman gereken bir dilek.'),
  CupSymbol('🐍', 'Snake', 'Yılan', 'Something to be careful and honest about.', 'Dikkatli ve dürüst olman gereken bir konu.'),
  CupSymbol('🐈', 'Cat', 'Kedi', 'Trust your own pace and instincts.', 'Kendi hızına ve sezgine güven.'),
  CupSymbol('🐕', 'Dog', 'Köpek', 'A loyal friend.', 'Sadık bir dost.'),
  CupSymbol('🐎', 'Horse', 'At', 'Energy and the wish to move.', 'Enerji ve harekete geçme isteği.'),
  CupSymbol('🦋', 'Butterfly', 'Kelebek', 'A light change in progress.', 'Sürmekte olan hafif bir değişim.'),
  CupSymbol('🌸', 'Flower', 'Çiçek', 'Something pleasant to share.', 'Paylaşılacak hoş bir şey.'),
  CupSymbol('🍎', 'Apple', 'Elma', 'A reward for care already given.', 'Verilen emeğin karşılığı.'),
  CupSymbol('🗝️', 'Lock', 'Kilit', 'A matter not ready to open yet.', 'Henüz açılmaya hazır olmayan bir konu.'),
  CupSymbol('✉️', 'Letter', 'Mektup', 'Words that want to be written or read.', 'Yazılmak ya da okunmak isteyen sözler.'),
  CupSymbol('🚪', 'Door', 'Kapı', 'An opportunity to step through or leave closed.', 'Girip girmeyeceğine karar vereceğin bir fırsat.'),
  CupSymbol('🪜', 'Ladder', 'Merdiven', 'Progress one rung at a time.', 'Basamak basamak ilerleme.'),
  CupSymbol('⚓', 'Anchor', 'Çapa', 'What keeps you steady.', 'Seni sabit tutan şey.'),
  CupSymbol('🚢', 'Ship', 'Gemi', 'A journey or a distant subject.', 'Bir yolculuk ya da uzak bir konu.'),
  CupSymbol('✈️', 'Airplane', 'Uçak', 'Wanting distance or a wider view.', 'Uzaklaşma ya da geniş açıdan bakma isteği.'),
  CupSymbol('☂️', 'Umbrella', 'Şemsiye', 'Protect your time and energy.', 'Zamanını ve enerjini koru.'),
  CupSymbol('⚖️', 'Scales', 'Terazi', 'A decision that needs balance.', 'Denge isteyen bir karar.'),
  CupSymbol('👁️', 'Eye', 'Göz', 'Notice what you have been skipping.', 'Atlayıp geçtiğin şeyi fark et.'),
  CupSymbol('👶', 'Child', 'Çocuk', 'Curiosity and a fresh start.', 'Merak ve taze bir başlangıç.'),
  CupSymbol('👑', 'Crown', 'Taç', 'Pride in something you earned.', 'Kazandığın bir şeyle gurur.'),
  CupSymbol('🕯️', 'Candle', 'Mum', 'Hope kept alive quietly.', 'Sessizce canlı tutulan umut.'),
  CupSymbol('🌊', 'Wave', 'Dalga', 'Strong feelings passing through.', 'Gelip geçen güçlü duygular.'),
  CupSymbol('🌉', 'Bridge', 'Köprü', 'Making up or joining two parts of life.', 'Barışma ya da hayatın iki yanını birleştirme.'),
  CupSymbol('🔔', 'Bell', 'Çan', 'Pay attention to a reminder.', 'Bir hatırlatmaya kulak ver.'),
  CupSymbol('🧶', 'Knot', 'Düğüm', 'A tangle that opens with patience.', 'Sabırla çözülecek bir karışıklık.'),
];
