// The information notice (aydınlatma metni, KVKK Article 10), see
// docs/kvkk-review.md. Have a lawyer check it before real learners use the app.

/// Who is responsible for the data.
const kDataController = 'Yusuf Taha Öncü';
const kDataControllerAddress = 'İstanbul/Türkiye';
const kDataControllerEmail = 'yusufoncu.dev@gmail.com';

/// When this text last changed.
const kPrivacyNoticeDate = '2026-11-28';

class NoticeSection {
  final String title;

  /// Paragraphs and "- " bullets, like lesson text.
  final String body;
  const NoticeSection(this.title, this.body);
}

const Map<String, List<NoticeSection>> kPrivacyNotice = {
  'tr': [
    NoticeSection('Veri sorumlusu',
        'KodLearn\'de kişisel verilerin sorumlusu **$kDataController**\'dır ($kDataControllerAddress). Sorularını $kDataControllerEmail adresine yazabilirsin.'),
    NoticeSection('Hangi verileri işliyoruz?',
        '- **Hesap:** adın, soyadın ve e-posta adresin.\n- **İlerleme:** puanın, çözdüğün problemler, bitirdiğin dersler, günlük serin ve hangi günler çalıştığın.\n- **Ayarların:** erişilebilirlik ve dil tercihlerin.\n- **Kodun:** editörde yazdığın kod, taslakların ve çalıştırma geçmişin.\n- **Koda\'ya sorduğun sorular** ve Koda\'nın cevapları.\n- **Tekrar kartların** ve, açıksa, **hata defterin**: yanlış ilk cevapların ve kodundaki derleyici hataları.\n- **Teknik bilgiler:** bir istek sırasında IP adresin. Saklanmaz.\n- **İsimsiz kart sayıları**, yalnızca izin verirsen: ders kartlarında ne olduğunun haftalık toplamları. Kim olduğun, günün, dilin, cevapların ya da kodun bunlara eklenmez.'),
    NoticeSection('Neden işliyoruz?',
        '- Hesabını açmak ve seni tanımak.\n- Dersleri, problemleri, ilerlemeni ve tekrar kartlarını sana sunmak.\n- Kodunu derleyip çalıştırmak ve Koda ile yardım vermek.\n- Hizmeti güvenli tutmak ve kötüye kullanımı sınırlamak.\n- İzin verirsen, hangi ders kartlarının zorladığını bulup dersleri iyileştirmek.'),
    NoticeSection('Hukuki sebepler',
        '- Hesap, ilerleme, kod ve dersler: KodLearn\'ü kullanabilmen için gerekli olması (Kanun md. 5/2-c, sözleşmenin kurulması ve ifası).\n- Güvenlik ve kötüye kullanımın sınırlanması: meşru menfaat (md. 5/2-f).\n- İsimsiz kart sayıları: açık rızan (md. 5/1). İstediğin zaman Ayarlar\'dan geri alabilirsin.'),
    NoticeSection('Veriler kime aktarılır?',
        '- **Google (Firebase):** hesabın ve verilerin Google\'ın Belçika\'daki sunucularında tutulur. Bu, yurt dışına aktarımdır.\n- **Google (Gemini):** Koda\'ya sorduğunda kodun ve sorun Koda\'nın cevabı için Google\'a gönderilir.\n- **Diğer öğrenciler:** liderlik tablosunda adın ve puanın görünür. Ayarlar\'dan kendini gizleyebilirsin.\n\nVerilerin satılmaz ve reklam için kullanılmaz.'),
    NoticeSection('Sınıflar',
        'Bir öğretmenin verdiği kodla bir sınıfa katılırsan:\n- **Öğretmenin görür:** adını ve soyadını, verdiği ödevlerden hangilerini bitirdiğini, derslerde hangi karta kadar geldiğini ve bir problemi açıp üzerinde çalışıp çalışmadığını.\n- **Öğretmenin görmez:** puanını, cevaplarını, kodunu, Koda\'ya sorduklarını ve hata defterini.\n- **Sınıf arkadaşların** adını görmez.\n- Katılman isteğe bağlıdır; bu bilgiler sınıfa katılarak istediğin hizmetin parçası olarak işlenir (Kanun md. 5/2-c).\n- Sınıflar sayfasından istediğin zaman ayrılabilirsin. Ayrıldığında, öğretmen sınıfı sildiğinde ya da hesabını sildiğinde öğretmen bu bilgileri artık göremez.\n- **Öğretmensen:** adın, sınıfına katılan öğrencilere gösterilir.'),
    NoticeSection('Ne kadar saklanır?',
        '- Hesabınla ilgili veriler hesabını silene kadar saklanır.\n- Hata defterin en fazla 250 kayıt tutar; istediğin zaman temizleyebilirsin.\n- İsimsiz kart sayıları 12 ay sonra silinir.'),
    NoticeSection('Hakların (Kanun md. 11)',
        'Verilerinin işlenip işlenmediğini öğrenme, işlenmişse bilgi isteme, amacını ve kimlere aktarıldığını öğrenme, eksik veya yanlışsa düzeltilmesini, silinmesini isteme, bunların aktarılan kişilere bildirilmesini isteme, yalnızca otomatik sistemlerle yapılan bir analizin aleyhine sonucuna itiraz etme ve kanuna aykırı işleme yüzünden zarara uğradıysan zararın giderilmesini isteme hakkın var.\n\nBaşvurmak için $kDataControllerEmail adresine yaz. Hesabını ve verilerini Profil sayfasından kendin de silebilirsin.'),
  ],
  'en': [
    NoticeSection('Data controller',
        'The data controller for KodLearn is **$kDataController** ($kDataControllerAddress). You can send questions to $kDataControllerEmail.'),
    NoticeSection('What data do we process?',
        '- **Account:** your first name, last name and email address.\n- **Progress:** your score, the problems you solved, the lessons you finished, your daily streak and which days you studied.\n- **Your settings:** accessibility and language choices.\n- **Your code:** the code you write in the editor, your drafts and your run history.\n- **Questions you ask Koda** and Koda\'s answers.\n- **Your review cards** and, if it\'s on, **your mistakes notebook**: your wrong first answers and the compiler errors in your code.\n- **Technical data:** your IP address during a request. It isn\'t stored.\n- **Anonymous card counts**, only if you agree: weekly totals of what happens on lesson cards. Who you are, the day, your language, your answers and your code are never added to them.'),
    NoticeSection('Why do we process it?',
        '- To create your account and know who you are.\n- To give you the lessons, problems, your progress and review cards.\n- To compile and run your code and help you with Koda.\n- To keep the service secure and limit misuse.\n- If you agree, to find the lesson cards people find hard and improve the lessons.'),
    NoticeSection('Legal bases',
        '- Account, progress, code and lessons: needed for you to use KodLearn (Law 6698, Art. 5/2-c, making and performing the contract).\n- Security and limiting misuse: legitimate interest (Art. 5/2-f).\n- Anonymous card counts: your explicit consent (Art. 5/1). You can take it back in Settings at any time.'),
    NoticeSection('Who receives the data?',
        '- **Google (Firebase):** your account and data are kept on Google\'s servers in Belgium. This is a transfer abroad.\n- **Google (Gemini):** when you ask Koda, your code and question are sent to Google for Koda\'s answer.\n- **Other learners:** your name and score show on the leaderboard. You can hide yourself in Settings.\n\nYour data isn\'t sold and isn\'t used for advertising.'),
    NoticeSection('Classes',
        'If you join a class with a code from a teacher:\n- **Your teacher sees:** your first and last name, which of their assignments you finished, how far you got in each lesson, and whether you opened and worked on a problem.\n- **Your teacher doesn\'t see:** your score, your answers, your code, what you asked Koda, or your mistakes notebook.\n- **Your classmates** don\'t see your name.\n- Joining is up to you; this is processed as part of the service you ask for by joining (Law 6698, Art. 5/2-c).\n- You can leave at any time on the Classes page. Once you leave, the teacher deletes the class or you delete your account, the teacher can\'t see any of this any more.\n- **If you are a teacher:** your name is shown to the learners who join your class.'),
    NoticeSection('How long is it kept?',
        '- Data about your account is kept until you delete your account.\n- Your mistakes notebook keeps at most 250 entries; you can clear it at any time.\n- Anonymous card counts are deleted after 12 months.'),
    NoticeSection('Your rights (Law 6698, Art. 11)',
        'You have the right to learn whether your data is processed and, if so, to ask for information about it; to learn its purpose and who it is passed to; to ask for it to be corrected if incomplete or wrong, or deleted; to ask that those it was passed to are told; to object to a result against you that comes only from automated analysis; and to ask for compensation if you were harmed by unlawful processing.\n\nTo use these rights, write to $kDataControllerEmail. You can also delete your account and data yourself on the Profile page.'),
  ],
  'de': [
    NoticeSection('Verantwortlicher',
        'Verantwortlich für die Daten in KodLearn ist **$kDataController** ($kDataControllerAddress). Fragen kannst du an $kDataControllerEmail schicken.'),
    NoticeSection('Welche Daten verarbeiten wir?',
        '- **Konto:** dein Vorname, Nachname und deine E-Mail-Adresse.\n- **Fortschritt:** deine Punkte, gelöste Aufgaben, abgeschlossene Lektionen, deine Tagesserie und an welchen Tagen du gelernt hast.\n- **Deine Einstellungen:** Barrierefreiheit und Sprache.\n- **Dein Code:** der Code, den du im Editor schreibst, deine Entwürfe und dein Ausführungsverlauf.\n- **Fragen an Koda** und Kodas Antworten.\n- **Deine Wiederholungskarten** und, wenn es eingeschaltet ist, **dein Fehlerheft**: deine falschen ersten Antworten und die Compilerfehler in deinem Code.\n- **Technische Daten:** deine IP-Adresse während einer Anfrage. Sie wird nicht gespeichert.\n- **Anonyme Zahlen zu Karten**, nur wenn du zustimmst: wöchentliche Summen dessen, was auf Lektionskarten passiert. Wer du bist, der Tag, deine Sprache, deine Antworten und dein Code kommen nie dazu.'),
    NoticeSection('Wozu verarbeiten wir sie?',
        '- Um dein Konto anzulegen und dich zu erkennen.\n- Um dir Lektionen, Aufgaben, deinen Fortschritt und Wiederholungskarten zu zeigen.\n- Um deinen Code zu kompilieren und auszuführen und dir mit Koda zu helfen.\n- Um den Dienst sicher zu halten und Missbrauch zu begrenzen.\n- Wenn du zustimmst, um die schwierigen Lektionskarten zu finden und die Lektionen zu verbessern.'),
    NoticeSection('Rechtsgrundlagen',
        '- Konto, Fortschritt, Code und Lektionen: nötig, damit du KodLearn nutzen kannst (Gesetz 6698, Art. 5/2-c, Abschluss und Erfüllung des Vertrags).\n- Sicherheit und Begrenzung von Missbrauch: berechtigtes Interesse (Art. 5/2-f).\n- Anonyme Zahlen zu Karten: deine ausdrückliche Einwilligung (Art. 5/1). Du kannst sie jederzeit in den Einstellungen zurücknehmen.'),
    NoticeSection('Wer bekommt die Daten?',
        '- **Google (Firebase):** dein Konto und deine Daten liegen auf Googles Servern in Belgien. Das ist eine Übermittlung ins Ausland.\n- **Google (Gemini):** Wenn du Koda fragst, werden dein Code und deine Frage für Kodas Antwort an Google gesendet.\n- **Andere Lernende:** Dein Name und deine Punkte stehen in der Bestenliste. Du kannst dich in den Einstellungen ausblenden.\n\nDeine Daten werden nicht verkauft und nicht für Werbung genutzt.'),
    NoticeSection('Klassen',
        'Wenn du mit einem Code von einer Lehrkraft einer Klasse beitrittst:\n- **Deine Lehrkraft sieht:** deinen Vor- und Nachnamen, welche ihrer Aufgaben du erledigt hast, wie weit du in jeder Lektion gekommen bist und ob du eine Aufgabe geöffnet und daran gearbeitet hast.\n- **Deine Lehrkraft sieht nicht:** deine Punkte, deine Antworten, deinen Code, deine Fragen an Koda oder dein Fehlerheft.\n- **Deine Mitschüler** sehen deinen Namen nicht.\n- Der Beitritt ist freiwillig; diese Daten werden als Teil des Dienstes verarbeitet, den du mit dem Beitritt wünschst (Gesetz 6698, Art. 5/2-c).\n- Du kannst die Klasse jederzeit auf der Seite Klassen verlassen. Wenn du austrittst, die Lehrkraft die Klasse löscht oder du dein Konto löschst, sieht die Lehrkraft nichts mehr davon.\n- **Wenn du Lehrkraft bist:** dein Name wird den Lernenden gezeigt, die deiner Klasse beitreten.'),
    NoticeSection('Wie lange werden sie gespeichert?',
        '- Daten zu deinem Konto werden gespeichert, bis du dein Konto löschst.\n- Dein Fehlerheft hat höchstens 250 Einträge; du kannst es jederzeit leeren.\n- Anonyme Zahlen zu Karten werden nach 12 Monaten gelöscht.'),
    NoticeSection('Deine Rechte (Gesetz 6698, Art. 11)',
        'Du hast das Recht zu erfahren, ob deine Daten verarbeitet werden, und wenn ja, Auskunft darüber zu verlangen; den Zweck zu erfahren und wem sie übermittelt werden; ihre Berichtigung zu verlangen, wenn sie unvollständig oder falsch sind, oder ihre Löschung; zu verlangen, dass die Empfänger davon erfahren; einem Ergebnis zu widersprechen, das sich allein aus einer automatisierten Auswertung gegen dich ergibt; und Schadenersatz zu verlangen, wenn dir durch rechtswidrige Verarbeitung ein Schaden entstanden ist.\n\nUm diese Rechte zu nutzen, schreibe an $kDataControllerEmail. Du kannst dein Konto und deine Daten auch selbst auf der Profilseite löschen.'),
  ],
};
