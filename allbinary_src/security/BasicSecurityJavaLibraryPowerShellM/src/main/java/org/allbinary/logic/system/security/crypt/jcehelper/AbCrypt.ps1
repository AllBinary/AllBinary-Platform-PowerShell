# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper

class AbCrypt : JObject {
    static [string] $jinterfaces = ' CryptInterface '
    [object] $tsUtil = $null
    [object] $secretComposite = $null
    [object] $algorithm = $null

    [void] initFields_AbCrypt() {
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.secretComposite = [BaseSecretComposite]::NULL_SECRET_COMPOSITE
    }
    [object] jinit_AbCrypt_1($algorithm_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbCrypt()
        $this.algorithm = $algorithm_l
        return $this
    }
    [void] init_1($keyAsString) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            try {
                [Security]::addProvider_1([BouncyCastleProvider]::new().jinit_BouncyCastleProvider_0())
            } catch {
                $jcaughtN66927 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN66927, [Exception])) {
                    $e = $jcaughtN66927
                [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, $commonStrings.INIT, $e)
                } else {
                    throw $jcaughtN66927
                }
            }
            $key = $this.tsUtil.getByteArray_1($keyAsString)
            $keySpec = [KeySpecFactory]::getInstance_0().getInstance_2($this.algorithm, $key)
            $keyFactory = [SecretKeyFactory]::getInstance_1($this.algorithm)
            $secretKey = $keyFactory.generateSecret_1($keySpec)
            $cipher = [Cipher]::getInstance_1($this.algorithm)
            $this.secretComposite = [SecretComposite]::new().jinit_SecretComposite_3($secretKey, $cipher, $key)
        } catch {
            $jcaughtN66919 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66919, [Exception])) {
                $e = $jcaughtN66919
            [PreLogUtil]::putOE_4('init Failed', $this, $commonStrings.INIT, $e)
            } else {
                throw $jcaughtN66919
            }
        }
    }
    [object] encrypt_1($array) {
        try {
            return $this.secretComposite.encrypt_1($array)
        } catch {
            $jcaughtN67611 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67611, [Exception])) {
                $e = $jcaughtN67611
            [PreLogUtil]::putOE_4('Encrypt Failed', $this, 'encrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN67611
            }
        }
        return $null
    }
    [object] decrypt_1($array) {
        try {
            return $this.secretComposite.decrypt_1($array)
        } catch {
            $jcaughtN67835 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67835, [Exception])) {
                $e = $jcaughtN67835
            [PreLogUtil]::putOE_4('decrypt Failed', $this, 'decrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN67835
            }
        }
        return $null
    }
}


