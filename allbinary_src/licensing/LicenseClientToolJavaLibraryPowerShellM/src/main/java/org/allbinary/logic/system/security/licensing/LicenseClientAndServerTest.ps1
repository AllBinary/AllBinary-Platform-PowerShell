# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LicenseClientAndServerTest : JObject {
    [object] $logUtil = $null
    [object] $vector = $null

    [void] initFields_LicenseClientAndServerTest() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_LicenseClientAndServerTest_1($options) {
        $this.jinit_JObject_0()
        $this.initFields_LicenseClientAndServerTest()
        [LicenseInitInfoUtil]::getInstance_0().setFilePath_1(([PrintLicenseInitInfo]::PATH + [PATH_GLOBALS]::getInstance_0().INIT_PATH))
        $index = 1
        for (; ($index -lt $options.Length); $index++) {
            $this.vector.add_1($options[$index])
        }
        if (($options.Length -lt 2)) {
            $file = [File]::new().jinit_File_1(([PrintLicenseInitInfo]::PATH + 'testlicenseservers.txt'))
            $reader = [FileReader]::new().jinit_FileReader_1($file)
            $lineNumberReader = [LineNumberReader]::new().jinit_LineNumberReader_1($reader)
            while ($lineNumberReader.ready_0()) {
                $this.vector.add_1($lineNumberReader.readLine_0())
            }
        }
        return $this
    }
    [void] test_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        try {
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $TESTING = 'Testing with new licence:<br/>'
            $PROCESSING = 'Processing: <br/>'
            $END = '<br/>End<br/>'
            $RESULT = 'Test Result: '
            $size = $this.vector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $stringBuffer.append_1($TESTING)
                $serverName = $this.vector.get_1($index)
                try {
                    $licenseInitInfo = [LicenseInitInfo]::new().jinit_LicenseInitInfo_0()
                    $licenseInitInfo.addServer_1($serverName)
                    [LicenseInitInfoUtil]::getInstance_0().write_1($licenseInitInfo)
                    $abeClientInformation = [AbeClientInformationInterfaceFactory]::getInstance_0()
                    $xmlRpcAbeLicenseClient = [XmlRpcAbeLicenseRetrievalClient]::new().jinit_XmlRpcAbeLicenseRetrievalClient_1($abeClientInformation)
                    $abeLicenseInterface = $xmlRpcAbeLicenseClient.get_1($null)
                    if ((-not [JR]::isNull($abeLicenseInterface))) {
                        $stringBuffer.append_1($PROCESSING)
                        $stringBuffer.append_1($abeLicenseInterface.toString_0())
                    }
                    $stringBuffer.append_1($END)
                    $this.logUtil.putF_3(($RESULT + $stringBuffer.toString_0()), $this, 'test')
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                } catch {
                    $jcaughtN70425 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN70425, [Exception])) {
                        $e = $jcaughtN70425
                    $list.add_1($serverName)
                    $this.logUtil.put_4(('Test Error: ' + $stringBuffer.toString_0()), $this, 'test', $e)
                    } else {
                        throw $jcaughtN70425
                    }
                }
            }
            $this.logUtil.putF_3(((('Total Servers Failed: ' + [JR]::str($list.size_0())) + ' Failed Servers: ') + $list.toString_0()), $this, 'test')
        } catch {
            $jcaughtN70069 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70069, [Exception])) {
                $e = $jcaughtN70069
            $this.logUtil.put_4(('Test Error: ' + $stringBuffer.toString_0()), $this, 'test', $e)
            } else {
                throw $jcaughtN70069
            }
        }
    }
    static [void] main_1($args_) {
        try {
            $licensingTest = [LicenseClientAndServerTest]::new().jinit_LicenseClientAndServerTest_1($args_)
            $licensingTest.test_0()
        } catch {
            $jcaughtN71347 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71347, [Exception])) {
                $e = $jcaughtN71347
            $logUtil_l = [LogUtil]::getInstance_0()
            $logUtil_l.put_4([CommonStrings]::getInstance_0().EXCEPTION, 'main()', 'main()', $e)
            } else {
                throw $jcaughtN71347
            }
        }
    }
}


