# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class DbInitInfo : DbConnectionInfo {
    [object] $commonStrings = $null
    [object] $directory = $null
    [object] $httpData = $null
    [object] $GET_URL = $null
    [object] $PACKAGE = $null
    [object] $initFileName = $null
    [object] $hasRead = $false

    [void] initFields_DbInitInfo() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.directory = [Directory]::getInstance_0()
        $this.httpData = [HttpData]::getInstance_0()
        $this.GET_URL = 'getUrl'
        $this.PACKAGE = [FREEBLISKET_PATH_GLOBALS]::getInstance_0().DBINITPATH
        $this.hasRead = $false
    }
    [object] jinit_DbInitInfo_2($initFileName_l, $read) {
        $this.jinit_DbConnectionInfo_0()
        $this.initFields_DbInitInfo()
        $this.initFileName = $initFileName_l
        if ($read) {
            $this.updateIfNeeded_0()
        } else {
            $this.setHasRead_1($true)
        }
        return $this
    }
    [object] getUrl_0() {
        $url_l = ([DbConnectionInfo]$this).getUrl_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
            [PreLogUtil]::put_3(($this.httpData.URL_LABEL + $url_l), $this, $this.GET_URL)
        }
        return $url_l
        return $null
    }
    [void] write_0() {
        $PATH = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getWebappPath_0() + $this.PACKAGE), [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.directory.create_1($PATH)
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getWebappPath_0() + $this.PACKAGE), $this.initFileName)
        try {
            $newFile = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
            $newFile.createNewFile_0()
            $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($newFile)
            try {
                $cryptedJdbcDriver = [WeakCrypt]::new().jinit_WeakCrypt_1(1).encrypt_1($this.getJdbcDriver_0()).getBytes_0()
                $cryptedName = [WeakCrypt]::new().jinit_WeakCrypt_1(2).encrypt_1($this.getName_0()).getBytes_0()
                $cryptedUserName = [WeakCrypt]::new().jinit_WeakCrypt_1(3).encrypt_1($this.getUserName_0()).getBytes_0()
                $cryptedPassword = [WeakCrypt]::new().jinit_WeakCrypt_1(4).encrypt_1($this.getPassword_0()).getBytes_0()
                $cryptedSchema = [WeakCrypt]::new().jinit_WeakCrypt_1(5).encrypt_1($this.getSchema_0()).getBytes_0()
                $cryptedServer = [WeakCrypt]::new().jinit_WeakCrypt_1(6).encrypt_1($this.getServer_0()).getBytes_0()
                $cryptedPort = [WeakCrypt]::new().jinit_WeakCrypt_1(7).encrypt_1($this.getPort_0()).getBytes_0()
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedJdbcDriver))
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedName))
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedUserName))
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedPassword))
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedSchema))
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedServer))
                $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedPort))
                $this.hasRead = $false
            } finally {
                [StreamUtil]::getInstance_0().close_1($dataOutputStream)
            }
        } catch {
            $jcaughtN73539 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73539, [Exception])) {
                $e = $jcaughtN73539
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4(('Failed Write: ' + $FILEABPATH.toString_0()), $this, 'write', $e)
            }
            } else {
                throw $jcaughtN73539
            }
        }
    }
    [void] load_0() {
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getWebappPath_0() + $this.PACKAGE), $this.initFileName)
        try {
            $file = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
            if ($file.isFile_0()) {
                $iFile = [AbFileInputStream]::createFromAbFile_1($file)
                $iData = [AbDataInputStream]::new().jinit_AbDataInputStream_1($iFile)
                try {
                    $decryptedJdbcDriver = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                    $decryptedName = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                    $decryptedUserName = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                    $decryptedPassword = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                    $decryptedSchema = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                    $decryptedServer = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                    $decryptedPort = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                    $this.setJdbcDriver_1([WeakCrypt]::new().jinit_WeakCrypt_1(1).decrypt_1($decryptedJdbcDriver))
                    $this.setName_1([WeakCrypt]::new().jinit_WeakCrypt_1(2).decrypt_1($decryptedName))
                    $this.setUserName_1([WeakCrypt]::new().jinit_WeakCrypt_1(3).decrypt_1($decryptedUserName))
                    $this.setPassword_1([WeakCrypt]::new().jinit_WeakCrypt_1(4).decrypt_1($decryptedPassword))
                    $this.setSchema_1([WeakCrypt]::new().jinit_WeakCrypt_1(5).decrypt_1($decryptedSchema))
                    $this.setServer_1([WeakCrypt]::new().jinit_WeakCrypt_1(6).decrypt_1($decryptedServer))
                    $this.setPort_1([WeakCrypt]::new().jinit_WeakCrypt_1(7).decrypt_1($decryptedPort))
                    $stringUtil = [StringUtil]::getInstance_0()
                } finally {
                    [StreamUtil]::getInstance_0().close_1($iData)
                }
            } else {
                $this.hasRead = $false
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                    [PreLogUtil]::put_3(('Not a File - Failed Loading: ' + $FILEABPATH.toString_0()), $this, $this.commonStrings.LOAD)
                }
            }
        } catch {
            $jcaughtN75007 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75007, [Exception])) {
                $e = $jcaughtN75007
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4(('Failed Loading: ' + $FILEABPATH.toString_0()), $this, $this.commonStrings.LOAD, $e)
            }
            } else {
                throw $jcaughtN75007
            }
        }
    }
    [void] setHasRead_1($value) {
        $this.hasRead = $value
    }
    [void] updateIfNeeded_0() {
        try {
            if ((-not $this.hasRead)) {
                $this.hasRead = $true
                $this.load_0()
            }
        } catch {
            $jcaughtN76750 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76750, [Exception])) {
                $e = $jcaughtN76750
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, 'updateIfNeeded', $e)
            }
            } else {
                throw $jcaughtN76750
            }
        }
    }
    [object] getName_0() {
        $this.updateIfNeeded_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
            [PreLogUtil]::put_3(('Name: ' + ([DbConnectionInfo]$this).getName_0()), $this, 'getName')
        }
        return ([DbConnectionInfo]$this).getName_0()
        return $null
    }
    [object] getUserName_0() {
        $this.updateIfNeeded_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
            [PreLogUtil]::put_3(('Name: ' + [JR]::str(([DbConnectionInfo]$this).getUserName_0())), $this, 'getUserName')
        }
        return ([DbConnectionInfo]$this).getUserName_0()
        return $null
    }
    [object] getPassword_0() {
        $this.updateIfNeeded_0()
        return ([DbConnectionInfo]$this).getPassword_0()
        return $null
    }
    [object] getSchema_0() {
        $this.updateIfNeeded_0()
        return ([DbConnectionInfo]$this).getSchema_0()
        return $null
    }
    [object] getServer_0() {
        $this.updateIfNeeded_0()
        return ([DbConnectionInfo]$this).getServer_0()
        return $null
    }
    [object] getPort_0() {
        $this.updateIfNeeded_0()
        return ([DbConnectionInfo]$this).getPort_0()
        return $null
    }
}


