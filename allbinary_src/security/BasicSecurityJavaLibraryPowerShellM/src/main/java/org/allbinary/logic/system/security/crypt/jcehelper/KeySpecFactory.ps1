# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper

class KeySpecFactory : JObject {
    [object] $DES = $null
    [object] $DESEDE = $null
    [object] $BLOWFISH = $null
    static [object] $instance = $null

    static KeySpecFactory() {
        [KeySpecFactory]::instance = [KeySpecFactory]::new().jinit_KeySpecFactory_0()
    }

    [void] initFields_KeySpecFactory() {
        $this.DES = 'DES'
        $this.DESEDE = 'DESede'
        $this.BLOWFISH = 'Blowfish'
    }
    static [object] getInstance_0() {
        return [KeySpecFactory]::instance
        return $null
    }
    [object] jinit_KeySpecFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_KeySpecFactory()
        return $this
    }
    [object] getInstance_2($algorithm, $keyData) {
        try {
            $tsUtil = [TsUtil]::getInstance_0()
            if (($tsUtil.compareTo_2($algorithm, $this.DES) -eq 0)) {
                return [DESKeySpec]::new().jinit_DESKeySpec_1($keyData)
            } elseif (($tsUtil.compareTo_2($algorithm, $this.DESEDE) -eq 0)) {
                return [DESedeKeySpec]::new().jinit_DESedeKeySpec_1($keyData)
            } else {
                throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            }
        } catch {
            $jcaughtN66861 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66861, [Exception])) {
                $e = $jcaughtN66861
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN66861
            }
        }
        return $null
    }
}


