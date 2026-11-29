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
                $jcaughtN67520 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67520, [Exception])) {
                    $e = $jcaughtN67520
                [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, $commonStrings.INIT, $e)
                } else {
                    throw $jcaughtN67520
                }
            }
            $key = $this.tsUtil.getByteArray_1($keyAsString)
            $keySpec = [KeySpecFactory]::getInstance_0().getInstance_2($this.algorithm, $key)
            $keyFactory = [SecretKeyFactory]::getInstance_1($this.algorithm)
            $secretKey = $keyFactory.generateSecret_1($keySpec)
            $cipher = [Cipher]::getInstance_1($this.algorithm)
            $this.secretComposite = [SecretComposite]::new().jinit_SecretComposite_3($secretKey, $cipher, $key)
        } catch {
            $jcaughtN67512 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67512, [Exception])) {
                $e = $jcaughtN67512
            [PreLogUtil]::putOE_4('init Failed', $this, $commonStrings.INIT, $e)
            } else {
                throw $jcaughtN67512
            }
        }
    }
    [object] encrypt_1($array) {
        try {
            return $this.secretComposite.encrypt_1($array)
        } catch {
            $jcaughtN68204 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68204, [Exception])) {
                $e = $jcaughtN68204
            [PreLogUtil]::putOE_4('Encrypt Failed', $this, 'encrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN68204
            }
        }
        return $null
    }
    [object] decrypt_1($array) {
        try {
            return $this.secretComposite.decrypt_1($array)
        } catch {
            $jcaughtN68428 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68428, [Exception])) {
                $e = $jcaughtN68428
            [PreLogUtil]::putOE_4('decrypt Failed', $this, 'decrypt', $e)
            return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
            } else {
                throw $jcaughtN68428
            }
        }
        return $null
    }
}


