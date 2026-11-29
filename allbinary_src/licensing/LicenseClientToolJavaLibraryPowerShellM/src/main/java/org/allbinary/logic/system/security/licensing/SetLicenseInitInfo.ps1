# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class SetLicenseInitInfo : JObject {
    [object] $vector = $null
    static [object] $stdinput = $null

    static SetLicenseInitInfo() {
        [SetLicenseInitInfo]::stdinput = [BufferedReader]::new().jinit_BufferedReader_1([InputStreamReader]::new().jinit_InputStreamReader_1([JSystem]::in))
    }

    [void] initFields_SetLicenseInitInfo() {
        $this.vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_SetLicenseInitInfo_1($options) {
        $this.jinit_JObject_0()
        $this.initFields_SetLicenseInitInfo()
        [LicenseInitInfoUtil]::getInstance_0().setFilePath_1(([PrintLicenseInitInfo]::PATH + [PATH_GLOBALS]::getInstance_0().INIT_PATH))
        $index = 1
        for (; ($index -lt $options.Length); $index++) {
            $this.vector.add_1($options[$index])
        }
        return $this
    }
    [object] getLicenseInitInfo_0() {
        $licenseInitInfoUtil = [LicenseInitInfoUtil]::getInstance_0()
        if ([FileFactory]::getInstance_0().isFile_1($licenseInitInfoUtil.INITFILENAME)) {
            return $licenseInitInfoUtil.read_0()
        } else {
            return [LicenseInitInfo]::new().jinit_LicenseInitInfo_0()
        }
        return $null
    }
    [void] createNewLicenseInitInfo_1($licenceServerVector) {
        try {
            if (([JR]::isNull($licenceServerVector))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('null BasicArrayList Passed - Just Make Empty if you want'))
            }
            $licenseInitInfo = $this.getLicenseInitInfo_0()
            [JSystem]::out.println_1('License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php')
            $licenseInitInfo.clearServers_0()
            $file = [File]::new().jinit_File_1(([PrintLicenseInitInfo]::PATH + 'licenseservers.txt'))
            $reader = [FileReader]::new().jinit_FileReader_1($file)
            $lineNumberReader = [LineNumberReader]::new().jinit_LineNumberReader_1($reader)
            while ($lineNumberReader.ready_0()) {
                $licenseInitInfo.addServer_1($lineNumberReader.readLine_0())
            }
            [LicenseInitInfoUtil]::getInstance_0().write_1($licenseInitInfo)
            [LicenseInitInfoUtil]::getInstance_0().read_0()
        } catch {
            $jcaughtN69157 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69157, [Exception])) {
                $e = $jcaughtN69157
            [JSystem]::out.print_1(('Error: ' + [JR]::str($e)))
            $e.printStackTrace_0()
            } else {
                throw $jcaughtN69157
            }
        }
    }
    static [void] main_1($args_) {
        $initInfo = [SetLicenseInitInfo]::new().jinit_SetLicenseInitInfo_1($args_)
        $initInfo.createNewLicenseInitInfo_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
    }
}


