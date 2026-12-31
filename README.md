<div dir="rtl">

<img src="docs/cover.jpg" width="210" align="left" alt="غلاف كتاب دبلوم الاختراق الأخلاقي">

# دبلوم الاختراق الأخلاقي: سكربتات التطبيق العملي

**إعداد: أ. دينا أبو ليلى** | Author: **Dena Abu Laila**

53 سكربتًا قصيرًا لأدوات Kali Linux ترافق كتاب «دبلوم الاختراق الأخلاقي: من الاستطلاع إلى اكتشاف الثغرات واستغلالها». كل سكربت يعرض الأمر قبل تنفيذه، ومعظمها يجهّز هدف التدريب على جهازك. وكل أداة في ملف واحد يعمل وحده.

### [افتح دليل اختيار السكربتات](https://denaabulaila.github.io/ethical-hacking-diploma/)

ابحث أو اختر الموضوع والمستوى، ثم انسخ الأمر الجاهز.

<br clear="both">

## أول مرة؟ ابدأ بهذه الخمسة

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/12-whatweb.sh"><code dir="ltr">12-whatweb</code></a> | WhatWeb | تقنيات الموقع من ترويساته ووسومه | مبتدئ |
| <a href="scripts/13-nmap.sh"><code dir="ltr">13-nmap</code></a> | Nmap | المنافذ والخدمات: فحص سريع أو كامل أو UDP | مبتدئ |
| <a href="scripts/15-wireshark.sh"><code dir="ltr">15-wireshark</code></a> | Wireshark | افتح ملف التقاط جاهزًا وحلّله | مبتدئ |
| <a href="scripts/22-john.sh"><code dir="ltr">22-john</code></a> | John the Ripper | كسر بصمتي MD5 للتدريب | مبتدئ |
| <a href="scripts/30-suricata.sh"><code dir="ltr">30-suricata</code></a> | Suricata | تنبيه ينطلق عند فحص المنافذ | متوسط |

## قبل أن تبدأ

- هذه السكربتات للتعلم على جهازك أو في مختبرك المعزول فقط. فحص أي جهاز أو موقع دون إذن مكتوب مخالف للقانون.
- سكربتات الفحص والهجوم ترفض أي هدف خارج `127.0.0.0/8` وشبكة المختبر `192.168.56.0/24`.
- الأدوات نفسها من تطوير أصحابها، ولكل منها رخصتها. هذا المستودع يحتوي على سكربتات التدريب وملفاته فقط.

## التنزيل والتشغيل

</div>

```bash
git clone https://github.com/denaabulaila/ethical-hacking-diploma.git
cd ethical-hacking-diploma
bash lab.sh
```

<div dir="rtl">

تعرض القائمة تسعة مواضيع وشريطًا لتقدمك. اكتب رقم الموضوع أو كلمة للبحث مثل `wifi`، أو `s` لسكربتات البداية. والعلامة `--` تعني أن الأداة غير مثبتة. للتثبيت من مستودعات Kali الرسمية:

</div>

```bash
bash install.sh              # عرض المجموعات
bash install.sh recon scan   # تثبيت مجموعة أو أكثر
bash install.sh all          # تثبيت الجميع
```

<div dir="rtl">

يعرض `apt` حجم التنزيل ويطلب موافقتك قبل التثبيت. ولتشغيل سكربت واحد مباشرة:

</div>

```bash
bash scripts/13-nmap.sh
bash scripts/13-nmap.sh 192.168.56.102 services
```

<div dir="rtl">

## تريد أداة واحدة فقط؟

كل أداة في ملف واحد مستقل داخل `scripts/`. الملف يحمل معه ملفات تدريبه، ولا يحتاج إلى بقية المستودع. مثال Nmap:

</div>

```bash
curl -fsSLO https://raw.githubusercontent.com/denaabulaila/ethical-hacking-diploma/main/scripts/13-nmap.sh
bash 13-nmap.sh --install    # تثبيت هذه الأداة فقط
bash 13-nmap.sh              # تشغيل التمرين
bash 13-nmap.sh --help       # المساعدة
```

<div dir="rtl">

غيّر `13-nmap` إلى اسم أي سكربت من القائمة، أو انسخ الأمر الجاهز من صفحة الدليل. تُحفظ النتائج في مجلد `results` بجانب الملف.

إن كانت شبكة مختبرك مختلفة، فاكتب نطاقها قبل الأمر، ويجب أن تكون شبكة خاصة معزولة:

</div>

```bash
LAB_NET=10.0.5.0/24 bash scripts/13-nmap.sh 10.0.5.20
```

<div dir="rtl">

## السكربتات حسب الموضوع

الرقم في أول اسم السكربت هو رقم الفصل في الكتاب. اضغط الموضوع لعرض سكربتاته.

<details>
<summary><b>الاستطلاع</b> (6): ماذا يُعرف عن الهدف قبل لمسه؟</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/12-whois.sh"><code dir="ltr">12-whois</code></a> | whois | من سجّل النطاق ومتى ينتهي تسجيله | مبتدئ |
| <a href="scripts/12-dig.sh"><code dir="ltr">12-dig</code></a> | dig | سجلات DNS للنطاق | مبتدئ |
| <a href="scripts/12-whatweb.sh"><code dir="ltr">12-whatweb</code></a> | WhatWeb | تقنيات الموقع من ترويساته ووسومه | مبتدئ |
| <a href="scripts/12-theharvester.sh"><code dir="ltr">12-theharvester</code></a> | theHarvester | أسماء ونطاقات فرعية من مصادر عامة | مبتدئ |
| <a href="scripts/12-exiftool.sh"><code dir="ltr">12-exiftool</code></a> | ExifTool | البيانات الخفية في الصور، وكيف تزيلها | مبتدئ |
| <a href="scripts/12-shodan.sh"><code dir="ltr">12-shodan</code></a> | Shodan | ما هو معروف عن عنوان عام | متوسط |

تثبيت أدوات القسم: `bash install.sh recon`

</details>

<details>
<summary><b>الفحص والتعداد</b> (5): أي أجهزة تعمل، وأي خدمات مفتوحة؟</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/13-fping.sh"><code dir="ltr">13-fping</code></a> | fping | الأجهزة الحية في شبكة المختبر | مبتدئ |
| <a href="scripts/13-nmap.sh"><code dir="ltr">13-nmap</code></a> | Nmap | المنافذ والخدمات: فحص سريع أو كامل أو UDP | مبتدئ |
| <a href="scripts/14-nse.sh"><code dir="ltr">14-nse</code></a> | Nmap NSE | سكربتات تقرأ عنوان الصفحة وترويساتها | متوسط |
| <a href="scripts/14-smbclient.sh"><code dir="ltr">14-smbclient</code></a> | smbclient | المجلدات المشتركة على جهاز المختبر | متوسط |
| <a href="scripts/13-searchsploit.sh"><code dir="ltr">13-searchsploit</code></a> | SearchSploit | البحث عن ثغرات إصدار معين دون اتصال | متوسط |

تثبيت أدوات القسم: `bash install.sh scan`

</details>

<details>
<summary><b>الشبكات وWi-Fi</b> (8): اقرأ الحزم وافهم ما يمر في الشبكة.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/15-wireshark.sh"><code dir="ltr">15-wireshark</code></a> | Wireshark | افتح ملف التقاط جاهزًا وحلّله | مبتدئ |
| <a href="scripts/15-tshark.sh"><code dir="ltr">15-tshark</code></a> | TShark | التحليل نفسه من الطرفية | متوسط |
| <a href="scripts/15-tcpdump.sh"><code dir="ltr">15-tcpdump</code></a> | tcpdump | قراءة ملف، أو التقاط حركة جهازك المحلية | متوسط |
| <a href="scripts/16-ettercap.sh"><code dir="ltr">16-ettercap</code></a> | Ettercap | استخراج بيانات من ملف التقاط دون لمس الشبكة | متوسط |
| <a href="scripts/16-bettercap.sh"><code dir="ltr">16-bettercap</code></a> | Bettercap | اكتشاف أجهزة شبكة المختبر المعزولة | متقدم |
| <a href="scripts/16-websploit.sh"><code dir="ltr">16-websploit</code></a> | WebSploit | وحدات الشبكة خطوة بخطوة | متقدم |
| <a href="scripts/17-aircrack.sh"><code dir="ltr">17-aircrack</code></a> | Aircrack-ng | اختبار كلمة مرور Wi-Fi من ملف تدريب | متوسط |
| <a href="scripts/17-monitor-mode.sh"><code dir="ltr">17-monitor-mode</code></a> | airmon-ng | وضع المراقبة لبطاقتك، والعودة منه | متقدم |

تثبيت أدوات القسم: `bash install.sh network wifi`

</details>

<details>
<summary><b>تطبيقات الويب</b> (8): اختبر موقعًا ضعيفًا عمدًا يعمل على جهازك.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/18-gobuster.sh"><code dir="ltr">18-gobuster</code></a> | Gobuster | المسارات المخفية في موقع التدريب | مبتدئ |
| <a href="scripts/18-ffuf.sh"><code dir="ltr">18-ffuf</code></a> | ffuf | البحث نفسه بأداة أسرع | متوسط |
| <a href="scripts/18-nikto.sh"><code dir="ltr">18-nikto</code></a> | Nikto | فحص إعدادات خادم الويب | مبتدئ |
| <a href="scripts/18-burp.sh"><code dir="ltr">18-burp</code></a> | Burp Suite | اعترض طلبًا وعدّله على التطبيق الضعيف | متوسط |
| <a href="scripts/19-caido.sh"><code dir="ltr">19-caido</code></a> | Caido | وسيط حديث لاعتراض الطلبات | متوسط |
| <a href="scripts/18-zap.sh"><code dir="ltr">18-zap</code></a> | OWASP ZAP | فحص آلي ينتهي بتقرير HTML | متوسط |
| <a href="scripts/20-sqlmap.sh"><code dir="ltr">20-sqlmap</code></a> | sqlmap | حقن SQL على صفحة ضعيفة، ثم على المصححة | متوسط |
| <a href="scripts/19-juice-shop.sh"><code dir="ltr">19-juice-shop</code></a> | Juice Shop | متجر ضعيف عمدًا تتدرب عليه | متوسط |

تثبيت أدوات القسم: `bash install.sh web`

</details>

<details>
<summary><b>كلمات المرور</b> (6): لماذا تسقط الكلمة الضعيفة بسرعة؟</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/22-crunch.sh"><code dir="ltr">22-crunch</code></a> | Crunch | قائمة كلمات بنمط تحدده | مبتدئ |
| <a href="scripts/22-cupp.sh"><code dir="ltr">22-cupp</code></a> | CUPP | كيف تُخمَّن كلمة مرور من بيانات شخصية | مبتدئ |
| <a href="scripts/22-cewl.sh"><code dir="ltr">22-cewl</code></a> | CeWL | كلمات من نص الموقع نفسه | مبتدئ |
| <a href="scripts/22-john.sh"><code dir="ltr">22-john</code></a> | John the Ripper | كسر بصمتي MD5 للتدريب | مبتدئ |
| <a href="scripts/22-hashcat.sh"><code dir="ltr">22-hashcat</code></a> | Hashcat | القاموس ثم القناع على البصمات نفسها | متوسط |
| <a href="scripts/22-hydra.sh"><code dir="ltr">22-hydra</code></a> | Hydra | التخمين على صفحة دخول محلية | متوسط |

تثبيت أدوات القسم: `bash install.sh passwords`

</details>

<details>
<summary><b>الاستغلال والهندسة الاجتماعية</b> (3): من الثغرة إلى الأثر، ومن الرسالة إلى الخداع.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/24-metasploit.sh"><code dir="ltr">24-metasploit</code></a> | Metasploit | وحدة فحص تقرأ إصدار الخادم دون استغلال | متوسط |
| <a href="scripts/21-beef.sh"><code dir="ltr">21-beef</code></a> | BeEF | أثر XSS على متصفحك أنت | متقدم |
| <a href="scripts/21-set.sh"><code dir="ltr">21-set</code></a> | SET | كيف تُنظَّم محاكاة التصيد | متقدم |

تثبيت أدوات القسم: `bash install.sh exploit social`

</details>

<details>
<summary><b>تحليل البرمجيات</b> (4): افتح ملفًا مشبوهًا وافهمه دون تشغيله.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/27-strings.sh"><code dir="ltr">27-strings</code></a> | strings | أول نظرة على عينة غير ضارة | مبتدئ |
| <a href="scripts/27-yara.sh"><code dir="ltr">27-yara</code></a> | YARA | قاعدة تكشف العينة، واختبار الإنذار الكاذب | متوسط |
| <a href="scripts/27-radare2.sh"><code dir="ltr">27-radare2</code></a> | radare2 | تفكيك برنامج صغير من الطرفية | متقدم |
| <a href="scripts/27-ghidra.sh"><code dir="ltr">27-ghidra</code></a> | Ghidra | استخرج الرمز السري من البرنامج | متقدم |

تثبيت أدوات القسم: `bash install.sh reverse`

</details>

<details>
<summary><b>التشفير والخصوصية</b> (4): شفّر ووقّع، وافهم ما يخفيه Tor وما لا يخفيه.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/23-openssl.sh"><code dir="ltr">23-openssl</code></a> | OpenSSL | بصمة وتشفير وتوقيع في تجربة واحدة | مبتدئ |
| <a href="scripts/23-gpg.sh"><code dir="ltr">23-gpg</code></a> | GPG | تشفير ملف وتوقيعه بمفاتيح مؤقتة | متوسط |
| <a href="scripts/28-tor.sh"><code dir="ltr">28-tor</code></a> | Tor | شغّل الخدمة وقارن العنوان الظاهر | متوسط |
| <a href="scripts/28-proxychains.sh"><code dir="ltr">28-proxychains</code></a> | ProxyChains | مرّر برنامجًا واحدًا عبر السلسلة | متوسط |

تثبيت أدوات القسم: `bash install.sh crypto privacy`

</details>

<details>
<summary><b>الدفاع والكشف</b> (9): اجلس في مقعد المدافع واكتشف الهجوم.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| <a href="scripts/16-arp-watch.sh"><code dir="ltr">16-arp-watch</code></a> | كشف خداع ARP | عنوان واحد بعنواني MAC: اكتشفه | مبتدئ |
| <a href="scripts/17-wifi-detect.sh"><code dir="ltr">17-wifi-detect</code></a> | كشف هجمات Wi-Fi | توأم شرير وإغراق في ملف تدريب | متوسط |
| <a href="scripts/30-suricata.sh"><code dir="ltr">30-suricata</code></a> | Suricata | تنبيه ينطلق عند فحص المنافذ | متوسط |
| <a href="scripts/04-ufw.sh"><code dir="ltr">04-ufw</code></a> | UFW | جدار ناري بقواعد أساسية آمنة | متوسط |
| <a href="scripts/22-fail2ban.sh"><code dir="ltr">22-fail2ban</code></a> | fail2ban | حظر من يكرر المحاولات الفاشلة | متوسط |
| <a href="scripts/25-lynis.sh"><code dir="ltr">25-lynis</code></a> | Lynis | تدقيق أمني لجهازك دون تغييره | مبتدئ |
| <a href="scripts/26-persistence-check.sh"><code dir="ltr">26-persistence-check</code></a> | فحص الثبات | مهام مجدولة وخدمات ومفاتيح قد يتركها مهاجم | متوسط |
| <a href="scripts/26-rkhunter.sh"><code dir="ltr">26-rkhunter</code></a> | rkhunter | البحث عن آثار Rootkit معروفة | متوسط |
| <a href="scripts/26-chkrootkit.sh"><code dir="ltr">26-chkrootkit</code></a> | chkrootkit | فحص ثانٍ لآثار Rootkit | متوسط |

تثبيت أدوات القسم: `bash install.sh defence passwords network`

</details>

## محتويات المستودع

| المجلد أو الملف | المحتوى |
|---|---|
| `docs/` | صفحة دليل اختيار السكربتات |
| `lab.sh` | قائمة التشغيل |
| `install.sh` | تثبيت الأدوات |
| `scripts/` | ملف مستقل لكل أداة |
| `labs/` | مواقع التدريب المحلية وملفات PCAP والعينات غير الضارة |
| `lib/` | دوال القائمة والتثبيت |
| `results/` | نتائجك، ويُنشأ عند التشغيل ولا يُرفع إلى GitHub |

## ملاحظات

- الرسائل داخل السكربتات بالإنجليزية لأن طرفية Kali لا تعرض العربية عرضًا سليمًا دائمًا.
- تطبيقا التدريب `lab_site.py` و`vuln_app.py` ضعيفان عمدًا، ويعملان على `127.0.0.1` فقط. لا تنشرهما على خادم.
- قد يعرض برنامج الحماية في Windows تنبيهًا على ملفات `labs/` لأن العينات تشبه المشبوهة. استخدم المستودع داخل Kali.

</div>
