<h1 align="center">GJ Materia</h1>

<p align="center"><a href="README.md">English</a> · ภาษาไทย</p>

FINAL FANTASY VII (เวอร์ชัน Steam หรือ GOG) เป็นแอป Mac แบบ native พร้อมตัวจัดการม็อดแบบ 7th Heaven

> **repo นี้ไม่มีโค้ดหรือไฟล์ของเกม** ต้องมี FINAL FANTASY VII จาก Steam หรือ GOG ของตัวเอง สคริปต์จะแปลง
> `ff7_en.exe` **ของคุณ** และ compile บน Mac **ของคุณ** เท่านั้น **ห้ามแชร์แอปที่ build แล้ว** เพราะมีโค้ดที่แปลงมาจากเกม
> ไม่เกี่ยวข้องกับ Square Enix

<p align="center">
  <img src="docs/images/mac/launcher-mod-options.jpg" width="80%" alt="ตั้งค่าม็อด: ภาพทุกตัวเลือกเรียงกัน">
  <br><b>ใหม่ใน 1.3:</b> เห็นภาพทุกตัวเลือกของม็อดก่อนเลือก ชี้เมาส์เพื่อดูภาพใหญ่ คลิกเพื่อเลือก
</p>

### ได้อะไร
- เกมรันแบบ native ไม่ใช้ Wine/CrossOver (โค้ดเกมถูกแปลงเป็น C ภาพผ่าน FFNx บน Metal บน Apple silicon เป็นแอป arm64 แท้ ไม่ใช้ Rosetta บน Mac Intel เป็นแอป Intel)
- Launcher ภาษาอังกฤษหรือไทย (เปลี่ยนได้ในหน้าตั้งค่า): ตั้งค่า (4:3, 16:9, 16:10, **21:9**, ความละเอียด, 30/60/120 FPS, ฟิลเตอร์ CRT, สี NTSC-J, การสั่นของจอย, ตัวช่วยเล่น), ค้นหาและดาวน์โหลดม็อดจาก catalog ของ 7th Heaven, จัดการม็อดพร้อมภาพตัวอย่างตัวเลือก, นำเข้า/ส่งออกเซฟ (PC, memory card ของ DuckStation/RetroArch/ePSXe), save state, achievement (ออฟไลน์ และ Steam ผ่าน QR), เลือกจอที่เล่น (รวม AirPlay แบบจอแยก)
- คีย์บอร์ดและจอย Xbox / PlayStation / MFi กดปุ่มจอยใน launcher จะเข้าโหมดทีวี (ใช้จอยล้วน) กด Select+Start ค้าง 2 วินาที (หรือ Cmd+L) ในเกมเพื่อกลับ launcher กด F1 (หรือ Select+△) ดู achievement ทับบนเกม หรือ Cmd+Shift+A เปิดเป็นหน้าต่างแยก
- เซฟ iCloud: เก็บเซฟและ save state ใน iCloud Drive/FF7Recomp ทุก Mac ที่ใช้ Apple ID เดียวกันเล่นต่อกันได้ (สำรองเซฟทุกครั้งที่กดเล่น และเตือนเมื่อมีอีกเครื่องเปิดเกมอยู่)
- ปุ่มรายงานปัญหา: รวม log ตั้งค่า และรายการม็อดเป็นไฟล์ .zip เดียว (ไม่มีไฟล์เกมและข้อมูลบัญชี Steam)

### ทำไมถึงเป็น native และช่วยลดปัญหาอะไรจากการใช้ Wine / CrossOver
Wine, CrossOver, Whisky และชุดที่สร้างบนพวกนี้ รันเกม Windows ตามเดิม ทุกคำสั่งของ Windows ต้องผ่านตัวจำลอง Windows, Direct3D ถูกแปลงเป็น Metal ระหว่างเล่น (หลายครั้งแปลงสองชั้น Direct3D → Vulkan → Metal) และเกม 32 บิตต้องผ่านสะพาน 32-on-64 ของ Wine จึงเกิดอาการกระตุก ค้าง จอดำ ภาพยนตร์ในเกมไม่เล่น และพังได้ทุกครั้งที่อัปเดต macOS หรือ Wine

GJ Materia แปลงครั้งเดียวล่วงหน้าบน Mac ของคุณ:
1. **โค้ดเกมกลายเป็นภาษา C** ตัว static recompiler อ่าน `ff7_en.exe` ของคุณแล้วเขียนทุกฟังก์ชันออกมาเป็นซอร์ส C แล้ว compile เข้าแอป ระหว่างเล่นไม่มีการจำลองหรือแปลโค้ด
2. **ไม่มี Windows อยู่ข้างใต้** คำสั่ง Windows ไม่กี่อย่างที่เกมใช้ (ไฟล์ เวลา เสียง จอย หน้าต่าง) ตอบด้วยโค้ดที่เขียนสำหรับ Mac โดยตรง: เสียงไป Core Audio, จอยผ่าน Game Controller ของ Apple, หน้าต่างเป็นหน้าต่าง Mac ปกติ
3. **ภาพส่งตรงไป Metal** ผ่าน FFNx (ตัว render ที่ชุมชนม็อด PC ใช้) บน bgfx Metal ไม่มี Direct3D ไม่มี Vulkan ไม่มีชั้นแปลง
4. **ม็อดไม่ต้องพึ่ง Windows** launcher จัดการ catalog ตัวเลือก และ code patch (hext) ของ 7th Heaven เอง ม็อดที่แก้โค้ดเกมก็ lift เข้าแอปให้รันแบบ native ได้ ("ทำให้ม็อดเร็วขึ้น")

ผลที่ได้: 60 FPS นิ่ง จังหวะเฟรมสม่ำเสมอ ไม่กระตุกจากการแปลง shader เปิดเร็ว เต็มจอแบบ Mac ความละเอียด Retina จอยสั่นได้ AirPlay ขึ้นทีวี เซฟ iCloud และไม่ต้องตั้งค่า bottle, prefix หรือ DLL ใดๆ

บน Apple silicon แอปเป็น arm64 แท้: โค้ดที่แปลงมาต้องใช้หน่วยความจำแบบ 32 บิตของเกม ซึ่ง macOS ไม่ให้แอป arm64 ใช้ช่วง 4 GB ล่างสุด GJ Materia จึงจองพื้นที่ 4 GB ให้เกมไว้ที่อื่นแล้วให้โค้ดเข้าถึงแบบเลื่อนตำแหน่ง เทียบกับเวอร์ชัน Intel ที่รันผ่าน Rosetta 2 เดิม: 60 FPS นิ่งเท่าเดิม แต่ใช้ CPU น้อยลงราวหนึ่งในห้า (30% เทียบ 38% ตอนเดินบน world map) ถ้าต้องการแอป Intel ใช้ `FF7_ARCH=x86_64 bash tools/build_mac.sh`

### เปรียบเทียบสัดส่วนจอและตำแหน่ง HUD
ภาพในหน้าภาษาอังกฤษ ([Screen shapes](README.md#screen-shapes)): world map จุดเดียวกันที่ 4:3, 16:9 และ 21:9 (จอกว้างเห็นโลกมากขึ้น ไม่ได้ยืดภาพ) และฉากต่อสู้ที่ 21:9 กับตำแหน่งแถบ HP/MP สามแบบที่เลือกได้ในหน้าตั้งค่า

### ม็อดเทียบกัน และจอยสั่น
ภาพเทียบในหน้าภาษาอังกฤษ ([Mods, side by side](README.md#mods-side-by-side)): เซฟเดียวกันแบบไม่มีม็อด, ม็อดชุดที่ 1 และชุดที่ 2 ทุกม็อดโหลดจาก catalog ของ 7th Heaven ผ่าน launcher

**จอยสั่น (จุดเด่น):** FF7 เวอร์ชัน PC ไม่เคยมีจอยสั่น และ FFNx ทำไว้ให้เฉพาะ FF8 GJ Materia เพิ่มให้ตามสิ่งที่เกิดบนจอ ใช้ได้กับจอยที่สั่นบน Mac (DualSense, DualShock 4, Xbox): ตีโดนหรือโดนตีสั่นทุกครั้ง เวทแรง/อัญเชิญ/Limit Break สั่นหนักกว่า สมาชิกล้มสั่นยาว ฉากสั่น (ระเบิด แผ่นดินไหว) สั่นตามความแรง และมินิเกม (ใหม่ ยังปรับจูนอยู่: G-Bike แข่งช็อกโกโบ สโนว์บอร์ด Fort Condor เรือดำน้ำ Speed Square) สั่นตามเสียงชนและกระแทก ปรับ ปิด/เบา/แรง ได้

### แผนงานต่อไป (Roadmap)
- **จอยสั่นเพิ่ม**: หัวใจเต้นตอน HP ต่ำ, สั่นตอน Limit พร้อม, รูปแบบตามธาตุ (ไฟ สายฟ้า แผ่นดินไหว), อัญเชิญสั่นตามจังหวะแอนิเมชัน, เสียงเครื่องยนต์เรือเหาะ/รถบั๊กกี้ และไฟ DualSense ตาม HP / Limit กับ adaptive trigger
- **เปลี่ยนฉากลื่นขึ้น**: โหลดไฟล์ฉากถัดไปล่วงหน้า
- **โค้ดม็อดรัน native ทั้งหมด**
- **UI ฉากต่อสู้ 21:9 สำหรับ UI เดิมของเกม** (ไม่มีม็อด)
- **อัปเดตจากในแอป**: แจ้งเมื่อมีเวอร์ชันใหม่และ build ใหม่ผ่าน installer
- **installer ที่ลงชื่อกับ Apple** (ไม่ต้องคลิกขวา → Open ครั้งแรก)
- **iPad และ iPhone**: แอปสำหรับ sideload (AltStore, SideStore, LiveContainer) ต่อยอดจากเวอร์ชัน Apple silicon แบบ native (ทำเสร็จแล้ว)
- **RetroAchievements ออนไลน์** เมื่อ RetroAchievements อนุมัติ

### ขอบคุณและเครดิต
**จาก Good JOE:** ผมเคยหมดหวังกับการเล่น FINAL FANTASY VII แบบลงม็อดบน Mac ไปแล้ว เพราะ Wine และ CrossOver ทั้งกระตุก ทั้งค้าง และพังทุกครั้งที่อัปเดต จนได้เจอ [**FF7Recomp** ของ bhuiyah](https://github.com/bhuiyah/ff7-recomp-android) ที่แปลงเกมเวอร์ชัน PC ให้รันบน Android ได้โดยตรง มันทำให้ผมเห็นว่าเกมนี้รันแบบ native ได้โดยไม่ต้องจำลอง Windows และเป็นแรงบันดาลใจที่ทำให้ผมมองเห็นโอกาสที่จะทำให้เล่นบน Mac ได้ GJ Materia สร้างต่อจากงานนั้น ขอบคุณ bhuiyah มากครับ

และขอบคุณทุกคนที่ทำให้ FF7 บน PC ยังมีชีวิตมาจนทุกวันนี้:
- **FF7Recomp** (bhuiyah): เกมที่แปลงโค้ดแล้ว ตัว runtime และเวอร์ชัน Android ที่เป็นต้นทางของเวอร์ชัน Mac
- **FFNx** (Julian Xhokaxhiu และทีม): ตัว render และหัวใจของ FF7 บน PC ยุคใหม่ (จอกว้าง 60 FPS texture ม็อด เพลง achievement)
- **7th Heaven** (ทีม Tsunamods): ตัวจัดการม็อดที่ launcher ของเราใช้ catalog รูปแบบม็อด ตัวเลือก และ code patch ตามแบบ
- **pcrecomp** (sp00nznet): ตัวแปลงโค้ดเกม (static recompiler)
- **ชุมชน Qhimm, Tsunamods และผู้สร้างม็อดทุกคน** เช่น Bonez (Finishing Touch), Chrysalis (Enhanced Stock UI), Ninostyle, Satsuki Yatoshi (SYW), KWRRK (IFRIT), ทีม Cosmos และทุกคนใน catalog ฝากสนับสนุนพวกเขาด้วย
- **ไลบรารี**: bgfx, FFmpeg, SDL, rcheevos, capstone และอื่นๆ
- **ผู้เล่นทุกคนที่ช่วยทดสอบและรายงานปัญหา** และ **u/Chewing_Character** ที่ส่งเกมเวอร์ชัน GOG มาให้ทดสอบจนรองรับ GOG ได้ **@passerin** ที่เสนอไอเดียภาพพรีวิวตัวเลือกม็อดเรียงกัน และ **@Retroniks** ที่แก้จน build บน Mac รุ่น Intel เครื่องจริงได้
- **Square Enix** ผู้สร้าง FINAL FANTASY VII ซื้อเกมบน Steam หรือ GOG เพื่อสนับสนุน

### ขั้นแรก: ไฟล์เกมของคุณ (ต้องทำก่อน)
ต้องซื้อ FINAL FANTASY VII **บน Steam หรือ GOG** (เวอร์ชันที่ขายปัจจุบัน เวอร์ชัน GOG เป็นเกมเดียวกันทุกไบต์) ไฟล์เกมเป็นเวอร์ชัน Windows เอามาไว้ใน Mac ได้ 4 วิธี:
- **มีคอม Windows:** ใน Steam คลิกขวาที่เกม → Manage → Browse local files → ก๊อปโฟลเดอร์ `FINAL FANTASY VII Steam Edition` ทั้งโฟลเดอร์ (~3.5 GB) มาไว้ใน Mac
- **CrossOver หรือ Whisky บน Mac:** ติดตั้ง Steam เวอร์ชัน Windows ใน bottle แล้วติดตั้ง FF7
- **steamcmd บน Mac:** ใช้คำสั่งในหน้า[ภาษาอังกฤษ](README.md#first-your-game-files) (Terminal จะถามรหัสผ่านและรหัส Steam Guard)
- **GOG บน Mac:** ในคลังเกม GOG บนเว็บ เลือก FINAL FANTASY VII → Windows → โหลด “Offline backup game installers” ทั้งสองไฟล์ (`.exe` และ `.bin`) ไว้ใน Downloads แล้วแตกไฟล์ด้วย innoextract (หรือรันตัวติดตั้งใน CrossOver / Whisky):
  ```bash
  brew install innoextract
  innoextract -I ff7 -d ~/FF7 ~/Downloads/setup_final_fantasy_vii_*.exe
  ```

สคริปต์ build และ launcher จะค้นหาโฟลเดอร์เกมเองทุกที่ข้างบน รวมถึงไดรฟ์ภายนอก

### ติดตั้งแบบง่าย
1. เตรียมไฟล์เกม (ขั้นแรกด้านบน)
2. โหลด **GJ-Materia-Installer.zip** จากหน้า [Releases](https://github.com/goodjoeth/gj-materia/releases) แตกไฟล์แล้วเปิด **GJ Materia Installer** (ครั้งแรก macOS อาจเตือนว่าไม่รู้จักผู้พัฒนา ให้คลิกขวาที่ตัวติดตั้ง → Open → Open)
3. กด **ติดตั้ง** ตัวติดตั้งจะลง Command Line Tools ให้ถ้ายังไม่มี (macOS จะถามยืนยัน) โหลดเครื่องมือ build มาเก็บเอง (ไม่ต้องใช้ Homebrew) หาเกมให้ โหลดซอร์ส แล้ว build GJ Materia บน Mac ของคุณ (ครั้งแรก 20–40 นาที) แล้ววางไว้ใน Applications

ตัวติดตั้งไม่มีโค้ดเกมและไม่ได้โหลดโค้ดเกมมา โค้ดเกมถูกแปลงจากเกมของคุณเองบนเครื่องคุณ ใช้ไดรฟ์ในเครื่อง หรือไดรฟ์ที่ฟอร์แมตเป็น APFS / Mac OS Extended (ไดรฟ์ exFAT ใช้ build ไม่ได้) พื้นที่ว่างประมาณ 15 GB

### วิธี build (ทำเอง)
ต้องใช้ macOS 13 ขึ้นไป พื้นที่ว่าง ~15 GB ครั้งแรกใช้เวลา 20–30 นาที

1. เตรียมไฟล์เกม (ขั้นแรกด้านบน)
2. ติดตั้งเครื่องมือ (คำสั่งในส่วนภาษาอังกฤษด้านบน)
3. โหลดซอร์สแล้วรัน `bash tools/build_mac.sh` (ค้นหาเกมเอง หรือใส่ path ของโฟลเดอร์เกมต่อท้าย)
4. เปิด `build/macos/GJ Materia.app` → หน้าเล่น → **ค้นหา FF7 ในเครื่อง** → **นำเข้า** (ครั้งเดียว) → **เล่น**

เก็บโฟลเดอร์ซอร์สไว้ด้วย: ปุ่ม **ม็อดของฉัน → ทำให้ม็อดเร็วขึ้น** จะใช้มัน lift โค้ดของม็อดให้รันแบบ native
