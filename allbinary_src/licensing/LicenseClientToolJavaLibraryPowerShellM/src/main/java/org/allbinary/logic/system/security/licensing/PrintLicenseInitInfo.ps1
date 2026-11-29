# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class PrintLicenseInitInfo : JObject {
    static [object] $PATH = "G:\mnt\bc\mydev\work\allbinary_src\licensing\data\"

    [void] initFields_PrintLicenseInitInfo() {
    }
    [object] jinit_PrintLicenseInitInfo_1($options) {
        $this.jinit_JObject_0()
        $this.initFields_PrintLicenseInitInfo()
        [LicenseInitInfoUtil]::getInstance_0().setFilePath_1(([PrintLicenseInitInfo]::PATH + [PATH_GLOBALS]::getInstance_0().INIT_PATH))
        return $this
    }
    [object] getLicenseInitInfo_0() {
        $licenseInitInfoUtil = [LicenseInitInfoUtil]::getInstance_0()
        if ([FileFactory]::getInstance_0().isFile_1($licenseInitInfoUtil.getFilePath_0())) {
            return $licenseInitInfoUtil.read_0()
        } else {
            [JSystem]::out.println_1(('No Licence File at: ' + $licenseInitInfoUtil.getFilePath_0()))
            return [LicenseInitInfo]::new().jinit_LicenseInitInfo_0()
        }
        return $null
    }
    [void] printInitInfo_0() {
        try {
            $licenseInitInfo = $this.getLicenseInitInfo_0()
            [JSystem]::out.println_1(('License ID: ' + $licenseInitInfo.getLicenseId_0()))
            $list = $licenseInitInfo.getServerList_0()
            $size = $list.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                [JSystem]::out.println_1(('Lic Serv: ' + [JR]::str($list.get_1($index))))
            }
        } catch {
            $jcaughtN68292 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68292, [Exception])) {
                $e = $jcaughtN68292
            [JSystem]::out.print_1(('Error: ' + [JR]::str($e)))
            $e.printStackTrace_0()
            } else {
                throw $jcaughtN68292
            }
        }
    }
    static [void] main_1($args_) {
        $initInfo = [PrintLicenseInitInfo]::new().jinit_PrintLicenseInitInfo_1($args_)
        $initInfo.printInitInfo_0()
    }
}


