# 🔍 Debug Guide - Update Dialog Not Showing

## الخطوات للتشخيص

### 1️⃣ تحقق من الـ Logs في Console

عند فتح التطبيق ستشوف logs زي كده:

```
🚀 [LoginForm] initState callback started
✅ [LoginForm] allowToUpdate loaded: true
🔄 [LoginForm] Calling getLoginDataInfo()
🔄 [LoginForm] Calling _checkForUpdates()
🔄 [UpdateManager] Starting update check...
📊 [UpdateManager] Current state: UpdateAvailable
   ifGoogleOrIOSRelease: true
   allowToUpdate: true
✅ [UpdateManager] Showing update dialog...
```

---

## 📋 التحقق من الشروط (Conditions)

الـ dialog يظهر فقط اذا **الثلاثة شروط** كانوا `true`:

```dart
if (currentState is UpdateAvailable && 
    Utils.ifGoogleOrIOSRelease && 
    Utils.allowToUpdate) {
  // Show dialog
}
```

### تحقق من القيم:

```
1. ✅ UpdateAvailable؟ → تفحص الـ API response
2. ✅ ifGoogleOrIOSRelease = true؟ → Server قال MustUpdateVersion: true
3. ✅ allowToUpdate = true؟ → User ما عطل الـ checkbox
```

---

## 🔗 الـ API Response المتوقع

الـ API يجب يرد كده:

```json
{
  "Obj": {
    "AppVersion": "1.2.3",
    "MustUpdateVersion": true,
    "ApkUrl": "https://www.mediafire.com/file/o18rczwcbrbrtn5/app-release.apk/file"
  }
}
```

### ❌ مشاكل شائعة في الـ API:

| المشكلة | الحل |
|--------|------|
| `MustUpdateVersion` = false | الـ checkbox ما حيظهر في BaseUrl |
| `AppVersion` ناقص | Dialog ما حيظهر (API error) |
| `ApkUrl` فارغ | يستخدم الـ direct URL |

---

## 🧪 خطوات الاختبار

### Test 1: Full Flow (من البداية)
```
1. فتح التطبيق أول مرة
2. شوف Console logs
3. لو كل الشروط true → Dialog يظهر
4. اضغط "تحديث الآن"
5. APK يفتح
```

### Test 2: مع Checkbox معطل
```
1. في BaseUrl screen → Uncheck "Follow with updates"
2. اضغط Save
3. خروج من التطبيق
4. فتح التطبيق مرة تانية
5. ✅ Dialog ما حيظهر (allowToUpdate = false)
```

### Test 3: مع Server يقول لا
```
1. Server يرد: MustUpdateVersion: false
2. Checkbox يختفي من BaseUrl
3. Dialog ما حيظهر
```

---

## 📊 State Tracking

### في UpdateManager:

```dart
debugPrint('📊 [UpdateManager] Current state: ${currentState.runtimeType}');
debugPrint('   ifGoogleOrIOSRelease: ${Utils.ifGoogleOrIOSRelease}');
debugPrint('   allowToUpdate: ${Utils.allowToUpdate}');
```

### الحالات الممكنة:

| State | معنى |
|-------|------|
| `UpdateInitial` | ما حدش قال شي |
| `UpdateChecking` | بشتغل على الـ API |
| `UpdateAvailable` | في update جديد ✅ |
| `UpdateUpToDate` | كل حاجة حديثة |
| `UpdateError` | في خطأ في الاتصال |

---

## 🎯 Quick Checklist

قبل ما تقول "الـ dialog ما بتشتغل":

- [ ] **Console logs تظهر؟**
  - اذا لا → عندك مشكلة في التطبيق نفسه
  
- [ ] **API Response سليم؟**
  - اذا لا → عدل الـ API endpoint
  
- [ ] **Utils.ifGoogleOrIOSRelease = true؟**
  - اذا لا → Server قال MustUpdateVersion: false
  
- [ ] **Utils.allowToUpdate = true؟**
  - اذا لا → User عطل الـ checkbox
  
- [ ] **Dialog ظهر لكن ما فتح التحديث؟**
  - تفحص الـ APK URL صحيحة

---

## 🚨 أشهر المشاكل والحلول

### المشكلة: Dialog ما تظهر خالص
```
✅ الحل: تفحص الـ logs أول حاجة
- اذا ما في logs → Context problem
- اذا في logs لكن state مش UpdateAvailable → API problem
- اذا state = UpdateAvailable لكن الشروط false → User/Server problem
```

### المشكلة: Dialog تظهر لكن تختفي بسرعة
```
✅ الحل: تفحص اذا في dialog تاني يغطيها
- في main.dart البطل كان موجود (اصلحناه)
- اذا في dialog تاني من مكان تاني → نحتاج نحذفه
```

### المشكلة: APK Link ما بتفتح
```
✅ الحل: تفحص الـ URL
- اذا الـ URL غلط → عدل في UpdateRepository
- اذا الـ URL صح لكن ما بتفتح → Device problem
```

---

## 📱 Test على أجهزة مختلفة

| الجهاز | النتيجة المتوقعة |
|--------|-------------------|
| Android | Dialog + APK Download |
| iOS | Dialog + App Store |
| Windows | Skip (بدون dialog) |
| macOS | Skip (بدون dialog) |

---

## 🔧 آخر حل - Manual Override

اذا بدك تختبر Dialog بدون API:

```dart
// في update_manager.dart
Future<void> checkForUpdates(BuildContext context) async {
  // ...
  
  // Manual test - uncomment to test dialog
  /*
  _showUpdateDialog(
    context,
    version: '1.2.4',
    isMandatory: true,
    apkUrl: Utils.directApkUrl,
  );
  return;
  */
}
```

---

## 📞 للتواصل

اذا الـ logs تشير للمشكلة:
1. صوّر الـ logs
2. بيّن أي شروط كان false
3. تأكد من الـ API response

---

**تاريخ آخر تحديث:** April 9, 2026
**الإصدار:** 1.0 (Updated with new debug logging)

