import Foundation
import UIKit
import Darwin

/// طبقة الحماية: بنفحص البيئة اللي التطبيق شغال فيها قبل ما نصدّق أي حاجة.
enum Security {

    /// 1) هل الجهاز jailbroken؟ بنبص على آثار معروفة بيسيبها الـ jailbreak.
    static func isJailbroken() -> Bool {
        #if targetEnvironment(simulator)
        return false
        #else
        let suspiciousPaths = [
            "/Applications/Cydia.app",
            "/Applications/Sileo.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/bin/bash",
            "/usr/sbin/sshd",
            "/etc/apt",
            "/private/var/lib/apt",
            "/usr/bin/ssh"
        ]
        for path in suspiciousPaths where FileManager.default.fileExists(atPath: path) {
            return true
        }

        // لو التطبيق قدر يكتب بره الـ sandbox بتاعه، يبقى فيه حاجة غلط.
        let probe = "/private/hardening_probe_\(UUID().uuidString)"
        do {
            try "x".write(toFile: probe, atomically: true, encoding: .utf8)
            try? FileManager.default.removeItem(atPath: probe)
            return true
        } catch {
            return false
        }
        #endif
    }

    /// 2) هل فيه debugger متوصل؟ الـ debugger بيسمح بتغيير الكود وقت التشغيل.
    static func isDebuggerAttached() -> Bool {
        var info = kinfo_proc()
        var size = MemoryLayout<kinfo_proc>.stride
        var mib: [Int32] = [CTL_KERN, KERN_PROC, KERN_PROC_PID, getpid()]
        guard sysctl(&mib, UInt32(mib.count), &info, &size, nil, 0) == 0 else { return false }
        return (info.kp_proc.p_flag & P_TRACED) != 0
    }

    /// 3) هل حد غيّر هوية التطبيق؟ لو الـ bundle id اتغير، التطبيق مش بتاعنا.
    static func bundleIsIntact() -> Bool {
        Bundle.main.bundleIdentifier == "com.karim.myapp"
    }

    /// 4) هل التطبيق متثبّت من مكان غير معتاد؟ (نسخة معدّلة غالباً بتيجي من مسار غريب)
    static func installLooksClean() -> Bool {
        guard let path = Bundle.main.bundlePath as NSString? else { return false }
        let suspicious = ["/var/jb", "/private/var/mobile/Containers/Shared"]
        return !suspicious.contains { path.contains($0) }
    }

    struct Report {
        let jailbroken: Bool
        let debugger: Bool
        let intact: Bool
        let cleanInstall: Bool

        var allClear: Bool { !jailbroken && !debugger && intact && cleanInstall }
    }

    static func inspect() -> Report {
        Report(
            jailbroken: isJailbroken(),
            debugger: isDebuggerAttached(),
            intact: bundleIsIntact(),
            cleanInstall: installLooksClean()
        )
    }
}
