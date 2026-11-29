# Generated Code Do Not Modify
# package org.allbinary.business.init

class InstallerInfo : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null
    static [object] $INITFILENAME = 'installerdata.dat'
    static [object] $PACKAGE = $null
    static [object] $userName = $null
    static [object] $password = $null
    static [object] $hasRead = $false

    static InstallerInfo() {
        [InstallerInfo]::instance = [InstallerInfo]::new().jinit_InstallerInfo_0()
        [InstallerInfo]::PACKAGE = [PATH_GLOBALS]::getInstance_0().INIT_PATH
        [InstallerInfo]::userName = [StringUtil]::getInstance_0().EMPTY_STRING
        [InstallerInfo]::password = [StringUtil]::getInstance_0().EMPTY_STRING
    }

    [void] initFields_InstallerInfo() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InstallerInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_InstallerInfo()
        return $this
    }
    [void] write_0() {
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + [InstallerInfo]::PACKAGE), [InstallerInfo]::INITFILENAME)
        try {
            $newFile = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
            $newFile.createNewFile_0()
            $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($newFile)
            $cryptedUserName = [WeakCrypt]::new().jinit_WeakCrypt_1(1).encrypt_1($this.getUserName_0()).getBytes_0()
            $cryptedPassword = [WeakCrypt]::new().jinit_WeakCrypt_1(2).encrypt_1($this.getPassword_0()).getBytes_0()
            $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedUserName))
            $dataOutputStream.writeUTF_1([DatabaseEncoder]::encode_1($cryptedPassword))
            [InstallerInfo]::hasRead = $false
        } catch {
            $jcaughtN72779 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72779, [Exception])) {
                $e = $jcaughtN72779
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                $this.logUtil.putF_3('Failed', $this, 'write')
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72779
            }
        }
    }
    [void] read_0() {
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + [InstallerInfo]::PACKAGE), [InstallerInfo]::INITFILENAME)
        try {
            $file = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
            if ($file.isFile_0()) {
                $iFile = [AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1($file)
                $iData = [AbDataInputStream]::new().jinit_AbDataInputStream_1($iFile)
                $decryptedUserName = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                $decryptedPassword = [JString]::newString_1([DatabaseEncoder]::decode_1($iData.readUTF_0()))
                $this.setUserName_1([WeakCrypt]::new().jinit_WeakCrypt_1(1).decrypt_1($decryptedUserName))
                $this.setPassword_1([WeakCrypt]::new().jinit_WeakCrypt_1(2).decrypt_1($decryptedPassword))
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                    $this.logUtil.putF_3(('Not a File - Failed Loading: ' + $FILEABPATH.toString_0()), $this, 'read')
                }
            }
        } catch {
            $jcaughtN73486 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73486, [Exception])) {
                $e = $jcaughtN73486
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                $this.logUtil.putF_3('Failed', $this, 'read')
            }
            } else {
                throw $jcaughtN73486
            }
        }
    }
    static [void] setHasRead_1($value) {
        [InstallerInfo]::hasRead = $value
    }
    [void] setUserName_1($userName_l) {
        [InstallerInfo]::userName = $userName_l
    }
    [void] setPassword_1($password_l) {
        [InstallerInfo]::password = $password_l
    }
    [void] updateIfNeeded_0() {
        if ((-not [InstallerInfo]::hasRead)) {
            [InstallerInfo]::hasRead = $true
            $this.read_0()
            if ((([JR]::isNull([InstallerInfo]::userName)) -or ([JR]::isNull([InstallerInfo]::password)))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                    $this.logUtil.putF_3('Failed', $this, 'updateIfNeeded')
                }
            }
        }
    }
    [object] getUserName_0() {
        $this.updateIfNeeded_0()
        return [InstallerInfo]::userName
        return $null
    }
    [object] getPassword_0() {
        $this.updateIfNeeded_0()
        return [InstallerInfo]::password
        return $null
    }
    [object] isValid_2($userName_l, $password_l) {
        $this.updateIfNeeded_0()
        if (((((-not [JR]::isNull([InstallerInfo]::userName)) -and ([InstallerInfo]::userName.compareTo_1($userName_l) -eq 0)) -and (-not [JR]::isNull([InstallerInfo]::password))) -and ([InstallerInfo]::password.compareTo_1($password_l) -eq 0))) {
            return $true
        }
        return $false
        return $null
    }
}


