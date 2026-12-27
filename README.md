<div dir="rtl">

<img src="docs/cover.jpg" width="210" align="left" alt="غلاف كتاب دبلوم الاختراق الأخلاقي">

# دبلوم الاختراق الأخلاقي: سكربتات التطبيق العملي

**إعداد: أ. دينا أبو ليلى** | Author: **Dena Abu Laila**

50 سكربتًا قصيرًا لأدوات Kali Linux ترافق كتاب «دبلوم الاختراق الأخلاقي: من الاستطلاع إلى اكتشاف الثغرات واستغلالها». كل سكربت يعرض الأمر قبل تنفيذه، ومعظمها يجهّز هدف التدريب على جهازك.

### [افتح دليل اختيار السكربتات](https://denaabulaila.github.io/ethical-hacking-diploma/)

ابحث أو اختر الموضوع والمستوى، ثم انسخ الأمر الجاهز.

<br clear="both">

## أول مرة؟ ابدأ بهذه الخمسة

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`12-whatweb`](scripts/12-whatweb.sh) | WhatWeb | تقنيات الموقع من ترويساته ووسومه | مبتدئ |
| [`13-nmap`](scripts/13-nmap.sh) | Nmap | المنافذ والخدمات: فحص سريع أو كامل أو UDP | مبتدئ |
| [`15-wireshark`](scripts/15-wireshark.sh) | Wireshark | افتح ملف التقاط جاهزًا وحلّله | مبتدئ |
| [`22-john`](scripts/22-john.sh) | John the Ripper | كسر بصمتي MD5 للتدريب | مبتدئ |
| [`30-suricata`](scripts/30-suricata.sh) | Suricata | تنبيه ينطلق عند فحص المنافذ | متوسط |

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

إن كانت شبكة مختبرك مختلفة، فاكتب نطاقها قبل الأمر، ويجب أن تكون شبكة خاصة معزولة:

</div>

```bash
LAB_NET=10.0.5.0/24 bash scripts/13-nmap.sh 10.0.5.20
```

<div dir="rtl">

## السكربتات حسب الموضوع

الرقم في أول اسم السكربت هو رقم الفصل في الكتاب. اضغط الموضوع لعرض سكربتاته.

<details>
<summary><b>الاستطلاع</b> (5): ماذا يُعرف عن الهدف قبل لمسه؟</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`12-whois-dig`](scripts/12-whois-dig.sh) | whois + dig | مالك النطاق وسجلات DNS | مبتدئ |
| [`12-whatweb`](scripts/12-whatweb.sh) | WhatWeb | تقنيات الموقع من ترويساته ووسومه | مبتدئ |
| [`12-theharvester`](scripts/12-theharvester.sh) | theHarvester | أسماء ونطاقات فرعية من مصادر عامة | مبتدئ |
| [`12-exiftool`](scripts/12-exiftool.sh) | ExifTool | البيانات الخفية في الصور، وكيف تزيلها | مبتدئ |
| [`12-shodan`](scripts/12-shodan.sh) | Shodan | ما هو معروف عن عنوان عام | متوسط |

تثبيت أدوات القسم: `bash install.sh recon`

</details>

<details>
<summary><b>الفحص والتعداد</b> (5): أي أجهزة تعمل، وأي خدمات مفتوحة؟</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`13-fping`](scripts/13-fping.sh) | fping | الأجهزة الحية في شبكة المختبر | مبتدئ |
| [`13-nmap`](scripts/13-nmap.sh) | Nmap | المنافذ والخدمات: فحص سريع أو كامل أو UDP | مبتدئ |
| [`14-nse`](scripts/14-nse.sh) | Nmap NSE | سكربتات تقرأ عنوان الصفحة وترويساتها | متوسط |
| [`14-smbclient`](scripts/14-smbclient.sh) | smbclient | المجلدات المشتركة على جهاز المختبر | متوسط |
| [`13-searchsploit`](scripts/13-searchsploit.sh) | SearchSploit | البحث عن ثغرات إصدار معين دون اتصال | متوسط |

تثبيت أدوات القسم: `bash install.sh scan`

</details>

<details>
<summary><b>الشبكات وWi-Fi</b> (8): اقرأ الحزم وافهم ما يمر في الشبكة.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`15-wireshark`](scripts/15-wireshark.sh) | Wireshark | افتح ملف التقاط جاهزًا وحلّله | مبتدئ |
| [`15-tshark`](scripts/15-tshark.sh) | TShark | التحليل نفسه من الطرفية | متوسط |
| [`15-tcpdump`](scripts/15-tcpdump.sh) | tcpdump | قراءة ملف، أو التقاط حركة جهازك المحلية | متوسط |
| [`16-ettercap`](scripts/16-ettercap.sh) | Ettercap | استخراج بيانات من ملف التقاط دون لمس الشبكة | متوسط |
| [`16-bettercap`](scripts/16-bettercap.sh) | Bettercap | اكتشاف أجهزة شبكة المختبر المعزولة | متقدم |
| [`16-websploit`](scripts/16-websploit.sh) | WebSploit | وحدات الشبكة خطوة بخطوة | متقدم |
| [`17-aircrack`](scripts/17-aircrack.sh) | Aircrack-ng | اختبار كلمة مرور Wi-Fi من ملف تدريب | متوسط |
| [`17-monitor-mode`](scripts/17-monitor-mode.sh) | airmon-ng | وضع المراقبة لبطاقتك، والعودة منه | متقدم |

تثبيت أدوات القسم: `bash install.sh network wifi`

</details>

<details>
<summary><b>تطبيقات الويب</b> (8): اختبر موقعًا ضعيفًا عمدًا يعمل على جهازك.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`18-gobuster`](scripts/18-gobuster.sh) | Gobuster | المسارات المخفية في موقع التدريب | مبتدئ |
| [`18-ffuf`](scripts/18-ffuf.sh) | ffuf | البحث نفسه بأداة أسرع | متوسط |
| [`18-nikto`](scripts/18-nikto.sh) | Nikto | فحص إعدادات خادم الويب | مبتدئ |
| [`18-burp`](scripts/18-burp.sh) | Burp Suite | اعترض طلبًا وعدّله على التطبيق الضعيف | متوسط |
| [`19-caido`](scripts/19-caido.sh) | Caido | وسيط حديث لاعتراض الطلبات | متوسط |
| [`18-zap`](scripts/18-zap.sh) | OWASP ZAP | فحص آلي ينتهي بتقرير HTML | متوسط |
| [`20-sqlmap`](scripts/20-sqlmap.sh) | sqlmap | حقن SQL على صفحة ضعيفة، ثم على المصححة | متوسط |
| [`19-juice-shop`](scripts/19-juice-shop.sh) | Juice Shop | متجر ضعيف عمدًا تتدرب عليه | متوسط |

تثبيت أدوات القسم: `bash install.sh web`

</details>

<details>
<summary><b>كلمات المرور</b> (6): لماذا تسقط الكلمة الضعيفة بسرعة؟</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`22-crunch`](scripts/22-crunch.sh) | Crunch | قائمة كلمات بنمط تحدده | مبتدئ |
| [`22-cupp`](scripts/22-cupp.sh) | CUPP | كيف تُخمَّن كلمة مرور من بيانات شخصية | مبتدئ |
| [`22-cewl`](scripts/22-cewl.sh) | CeWL | كلمات من نص الموقع نفسه | مبتدئ |
| [`22-john`](scripts/22-john.sh) | John the Ripper | كسر بصمتي MD5 للتدريب | مبتدئ |
| [`22-hashcat`](scripts/22-hashcat.sh) | Hashcat | القاموس ثم القناع على البصمات نفسها | متوسط |
| [`22-hydra`](scripts/22-hydra.sh) | Hydra | التخمين على صفحة دخول محلية | متوسط |

تثبيت أدوات القسم: `bash install.sh passwords`

</details>

<details>
<summary><b>الاستغلال والهندسة الاجتماعية</b> (3): من الثغرة إلى الأثر، ومن الرسالة إلى الخداع.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`24-metasploit`](scripts/24-metasploit.sh) | Metasploit | وحدة فحص تقرأ إصدار الخادم دون استغلال | متوسط |
| [`21-beef`](scripts/21-beef.sh) | BeEF | أثر XSS على متصفحك أنت | متقدم |
| [`21-set`](scripts/21-set.sh) | SET | كيف تُنظَّم محاكاة التصيد | متقدم |

تثبيت أدوات القسم: `bash install.sh exploit social`

</details>

<details>
<summary><b>تحليل البرمجيات</b> (4): افتح ملفًا مشبوهًا وافهمه دون تشغيله.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`27-strings`](scripts/27-strings.sh) | strings | أول نظرة على عينة غير ضارة | مبتدئ |
| [`27-yara`](scripts/27-yara.sh) | YARA | قاعدة تكشف العينة، واختبار الإنذار الكاذب | متوسط |
| [`27-radare2`](scripts/27-radare2.sh) | radare2 | تفكيك برنامج صغير من الطرفية | متقدم |
| [`27-ghidra`](scripts/27-ghidra.sh) | Ghidra | استخرج الرمز السري من البرنامج | متقدم |

تثبيت أدوات القسم: `bash install.sh reverse`

</details>

<details>
<summary><b>التشفير والخصوصية</b> (4): شفّر ووقّع، وافهم ما يخفيه Tor وما لا يخفيه.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`23-openssl`](scripts/23-openssl.sh) | OpenSSL | بصمة وتشفير وتوقيع في تجربة واحدة | مبتدئ |
| [`23-gpg`](scripts/23-gpg.sh) | GPG | تشفير ملف وتوقيعه بمفاتيح مؤقتة | متوسط |
| [`28-tor`](scripts/28-tor.sh) | Tor | شغّل الخدمة وقارن العنوان الظاهر | متوسط |
| [`28-proxychains`](scripts/28-proxychains.sh) | ProxyChains | مرّر برنامجًا واحدًا عبر السلسلة | متوسط |

تثبيت أدوات القسم: `bash install.sh crypto privacy`

</details>

<details>
<summary><b>الدفاع والكشف</b> (7): اجلس في مقعد المدافع واكتشف الهجوم.</summary>

| السكربت | الأداة | ماذا تتعلم | المستوى |
|---|---|---|---|
| [`16-arp-watch`](scripts/16-arp-watch.sh) | كشف خداع ARP | عنوان واحد بعنواني MAC: اكتشفه | مبتدئ |
| [`17-wifi-detect`](scripts/17-wifi-detect.sh) | كشف هجمات Wi-Fi | توأم شرير وإغراق في ملف تدريب | متوسط |
| [`30-suricata`](scripts/30-suricata.sh) | Suricata | تنبيه ينطلق عند فحص المنافذ | متوسط |
| [`04-ufw`](scripts/04-ufw.sh) | UFW | جدار ناري بقواعد أساسية آمنة | متوسط |
| [`22-fail2ban`](scripts/22-fail2ban.sh) | fail2ban | حظر من يكرر المحاولات الفاشلة | متوسط |
| [`25-lynis`](scripts/25-lynis.sh) | Lynis | تدقيق أمني لجهازك دون تغييره | مبتدئ |
| [`26-persistence-check`](scripts/26-persistence-check.sh) | فحص الثبات | مهام مجدولة وخدمات ومفاتيح قد يتركها مهاجم | متوسط |

تثبيت أدوات القسم: `bash install.sh defence passwords network`

</details>

## محتويات المستودع

| المجلد أو الملف | المحتوى |
|---|---|
| `docs/` | صفحة دليل اختيار السكربتات |
| `lab.sh` | قائمة التشغيل |
| `install.sh` | تثبيت الأدوات |
| `scripts/` | سكربت لكل أداة |
| `labs/` | مواقع التدريب المحلية وملفات PCAP والعينات غير الضارة |
| `lib/` | دوال مشتركة، منها التحقق من الهدف |
| `results/` | نتائجك، ويُنشأ عند التشغيل ولا يُرفع إلى GitHub |

## ملاحظات

- الرسائل داخل السكربتات بالإنجليزية لأن طرفية Kali لا تعرض العربية عرضًا سليمًا دائمًا.
- تطبيقا التدريب `lab_site.py` و`vuln_app.py` ضعيفان عمدًا، ويعملان على `127.0.0.1` فقط. لا تنشرهما على خادم.
- قد يعرض برنامج الحماية في Windows تنبيهًا على ملفات `labs/` لأن العينات تشبه المشبوهة. استخدم المستودع داخل Kali.

</div>
