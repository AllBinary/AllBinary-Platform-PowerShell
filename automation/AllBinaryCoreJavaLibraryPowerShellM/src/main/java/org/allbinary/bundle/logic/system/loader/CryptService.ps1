# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.system.loader

class CryptService : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $abCryptUtil = $null

    [void] initFields_CryptService() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.abCryptUtil = [AbCryptUtil]::getInstance_0()
    }
    [object] jinit_CryptService_0() {
        $this.jinit_JObject_0()
        $this.initFields_CryptService()
        [Globals]::getInstance_0().init_2([JR]::getClass($this).getClassLoader_0(), './')
        $this.logUtil.putF_3(('Set Globals: ' + [URLGLOBALS]::getWebappPath_0()), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] getDecryptedInputStream_3($abeClientInformation, $name, $inputStream) {
        try {
            $key = [AbKeys]::getInstance_0().getKey_2($abeClientInformation, $name)
            $decrypted = $this.abCryptUtil.decrypt_2($inputStream, $key)
            return [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($decrypted)
        } catch {
            $jcaughtN70495 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70495, [LicensingException])) {
                $e = $jcaughtN70495
            $this.showLicenseDialog_2($abeClientInformation, $e)
            } elseif ([JR]::instanceOf($jcaughtN70495, [Exception])) {
                $e = $jcaughtN70495
            $this.showLicenseDialog_2($abeClientInformation, $e)
            } else {
                throw $jcaughtN70495
            }
        }
        return $null
        return $null
    }
    [void] showLicenseDialog_2($abeClientInformation, $e) {
        try {
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            $basicTextJDialog = [BasicTextJDialog]::new().jinit_BasicTextJDialog_1($e.getMessage_0())
            try {
                $abeLicenseInterface = [AbeLicenseInterfaceFactory]::getInstance_0().getLicenseInstance_1($abeClientInformation)
                if ((-not [JR]::eq($abeLicenseInterface, [AbeNoLicense]::getInstance_0()))) {
                    if ($abeLicenseInterface.isValid_0()) {
                        $basicTextJDialog.setText_1('Subscription Invalid')
                    }
                }
            } catch {
                $jcaughtN71074 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN71074, [LicensingException])) {
                    $e2 = $jcaughtN71074
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e2)
                } else {
                    throw $jcaughtN71074
                }
            }
            $basicTextJDialog.addCloseListener_1([ExitCloseListener]::new().jinit_ExitCloseListener_0())
            $basicTextJDialog.setVisible_1($true)
        } catch {
            $jcaughtN70926 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70926, [Exception])) {
                $e3 = $jcaughtN70926
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e3)
            } else {
                throw $jcaughtN70926
            }
        }
    }
}


