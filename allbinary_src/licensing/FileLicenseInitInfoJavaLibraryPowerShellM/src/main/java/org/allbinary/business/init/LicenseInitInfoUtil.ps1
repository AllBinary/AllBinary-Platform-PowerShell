# Generated Code Do Not Modify
# package org.allbinary.business.init

class LicenseInitInfoUtil : JObject {
    [object] $logUtil = $null
    [object] $stringUtil = $null
    [object] $INITFILENAME = $null
    [object] $ABOUT = $null
    [object] $PRIVACY_POLICY = $null
    [object] $filePath = $null
    static [object] $instance = $null

    static LicenseInitInfoUtil() {
        [LicenseInitInfoUtil]::instance = [LicenseInitInfoUtil]::new().jinit_LicenseInitInfoUtil_0()
    }

    [void] initFields_LicenseInitInfoUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.INITFILENAME = 'licenseinitdata.dat'
        $this.ABOUT = 'about'
        $this.PRIVACY_POLICY = 'privacy_policy'
        $this.filePath = $this.stringUtil.EMPTY_STRING
    }

    [object] jinit_LicenseInitInfoUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseInitInfoUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [LicenseInitInfoUtil]::instance
        return $null
    }
    [void] setFilePath_1($filePath_l) {
        $this.filePath = $filePath_l
    }
    [void] write_1($initData) {
        if (([JR]::eq($this.filePath, $this.stringUtil.EMPTY_STRING))) {
            $this.filePath = ([URLGLOBALS]::getMainPath_0() + [PATH_GLOBALS]::getInstance_0().INIT_PATH)
        }
        try {
            $tsUtil = [TsUtil]::getInstance_0()
            $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstance_2($this.filePath, $this.INITFILENAME)
            $licenseIdCrypted = $tsUtil.getByteArray_1([WeakCrypt]::new().jinit_WeakCrypt_1(1).encrypt_1($initData.getLicenseId_0()))
            $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($licenseIdCrypted))
            $numberOfLicenseServers = $initData.getNumberOfServers_0()
            $dataOutputStream.writeInt_1($numberOfLicenseServers)
            $licenseServerCrypted = $null
            $index = 0
            for (; ($index -lt $numberOfLicenseServers); $index++) {
                $licenseServerCrypted = $tsUtil.getByteArray_1([WeakCrypt]::new().jinit_WeakCrypt_1(3).encrypt_1($initData.getServer_1($index)))
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($licenseServerCrypted))
            }
        } catch {
            $jcaughtN71132 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71132, [Exception])) {
                $e = $jcaughtN71132
            $this.logUtil.put_4(('Command Failed: ' + $this.INITFILENAME), $this, 'write', $e)
            [FileStreamFactory]::getInstance_0().delete_2($this.filePath, $this.INITFILENAME)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71132
            }
        }
    }
    [object] read_0() {
        return $this.readAgain_1(0)
        return $null
    }
    [object] readAgain_1($initializeCounter) {
        $METHOD_NAME = 'readAgain'
        if (([JR]::eq($this.filePath, $this.stringUtil.EMPTY_STRING))) {
            $this.filePath = ([URLGLOBALS]::getMainPath_0() + [PATH_GLOBALS]::getInstance_0().INIT_PATH)
        }
        try {
            $this.logUtil.putF_3(('LicenseInitInfo File: ' + $this.INITFILENAME), $this, $METHOD_NAME)
            $fileStreamFactory = [FileStreamFactory]::getInstance_0()
            $iFile = $fileStreamFactory.getFileInputStreamInstance_2($this.filePath, $this.INITFILENAME)
            if ((-not [JR]::isNull($iFile))) {
                $iData = [AbDataInputStream]::new().jinit_AbDataInputStream_1($iFile)
                $initInfo = [LicenseInitInfo]::new().jinit_LicenseInitInfo_0()
                $decodedByteArray = [DatabaseEncoder]::decode_1($iData.readUTF_0())
                $licenseIdDecoded = [JString]::newString_1($decodedByteArray)
                $initInfo.setLicenseId_1([WeakCrypt]::new().jinit_WeakCrypt_1(1).decrypt_1($licenseIdDecoded))
                $numberOfLicenseServers = $iData.readInt_0()
                $NEXT_FILE = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().NEXT).append_1(' License Server From File: ').toString_0()
                $licenseServerDecoded = $null
                $index = 0
                for (; ($index -lt $numberOfLicenseServers); $index++) {
                    $decodedByteArray = [DatabaseEncoder]::decode_1($iData.readUTF_0())
                    $licenseServerDecoded = [JString]::newString_1($decodedByteArray)
                    $initInfo.setServer_2([WeakCrypt]::new().jinit_WeakCrypt_1(3).decrypt_1($licenseServerDecoded), $index)
                    $this.logUtil.putF_3(($NEXT_FILE + $initInfo.getServer_1($index)), $this, $METHOD_NAME)
                }
                return $initInfo
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Could Not Load License InitInfo: ' + $this.INITFILENAME)))
            }
        } catch {
            $jcaughtN72189 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72189, [Exception])) {
                $e = $jcaughtN72189
            try {
                $this.logUtil.put_4(('Command Failed: ' + $this.INITFILENAME), $this, $METHOD_NAME, $e)
            } catch {
                $jcaughtN73254 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN73254, [Exception])) {
                    $e2 = $jcaughtN73254
                $this.logUtil.put_4(('LicenseInitInfo Read Retry: ' + $this.INITFILENAME), $this, 'readAgain()', $e2)
                } else {
                    throw $jcaughtN73254
                }
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('LicenseInitInfo Read Error: ' + $this.INITFILENAME)))
            } else {
                throw $jcaughtN72189
            }
        }
        return $null
    }
    [object] getFilePath_0() {
        return $this.filePath
        return $null
    }
}


