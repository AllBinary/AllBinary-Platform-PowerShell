# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper

class AbBasicCrypt : JObject {
    static [string] $jinterfaces = ' CryptInterface '
    [object] $cipher = $null
    [object] $secretKey = $null
    [object] $algorithm = $null
    [object] $key = $null

    [void] initFields_AbBasicCrypt() {
    }
    [object] jinit_AbBasicCrypt_2($algorithm_l, $key_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbBasicCrypt()
        try {
            $this.algorithm = $algorithm_l
            $this.key = $key_l.getBytes_0()
            $this.init_0()
        } catch {
            $jcaughtN66768 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66768, [Exception])) {
                $e = $jcaughtN66768
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, 'AbCrypt(alg,key)', $e)
            } else {
                throw $jcaughtN66768
            }
        }
        return $this
    }
    [void] init_0() {
        try {
            $sunJce = [SunJCE]::new().jinit_SunJCE_0()
            [Security]::addProvider_1($sunJce)
            $keySpec = [KeySpecFactory]::getInstance_0().getInstance_2($this.algorithm, $this.key)
            $keyFactory = [SecretKeyFactory]::getInstance_1($this.algorithm)
            $this.secretKey = $keyFactory.generateSecret_1($keySpec)
            $this.cipher = [Cipher]::getInstance_1($this.algorithm)
        } catch {
            $jcaughtN67056 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67056, [Exception])) {
                $e = $jcaughtN67056
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4('init Failed', $this, $commonStrings.INIT, $e)
            } else {
                throw $jcaughtN67056
            }
        }
    }
    [object] encrypt_1($array) {
        try {
            $this.cipher.init_2([Cipher]::ENCRYPT_MODE, $this.secretKey)
            $ivArray = $this.secretKey.getEncoded_0()
            $encrypted = $this.cipher.doFinal_1($array)
            $result = [sbyte[]]::new([JR]::i32($ivArray.Length + $encrypted.Length))
            [PreLogUtil]::put_3(('ivArray Length: ' + [JR]::str($ivArray.Length)), $this, 'encrypt')
            $index = 0
            for (; ($index -lt $ivArray.Length); $index++) {
                $result[$index] = $ivArray[$index]
            }
            $index = 0
            for (; ($index -lt $encrypted.Length); $index++) {
                $result[[JR]::i32($index + $ivArray.Length)] = $encrypted[$index]
            }
            return $result
        } catch {
            $jcaughtN67531 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67531, [Exception])) {
                $e = $jcaughtN67531
            [PreLogUtil]::putOE_4('Encrypt Failed', $this, 'encrypt', $e)
            return $null
            } else {
                throw $jcaughtN67531
            }
        }
        return $null
    }
    [object] decrypt_1($array) {
        try {
            $this.cipher.init_2([Cipher]::DECRYPT_MODE, $this.secretKey)
            $ivArray = [sbyte[]]::new(8)
            $index = 0
            for (; ($index -lt 8); $index++) {
                $ivArray[$index] = $array[$index]
            }
            [PreLogUtil]::put_3(('ivArray Length: ' + [JR]::str($ivArray.Length)), $this, 'encrypt')
            $result = [sbyte[]]::new([JR]::i32($array.Length - $ivArray.Length))
            $index = $ivArray.Length
            for (; ($index -lt $array.Length); $index++) {
                $result[[JR]::i32($index - $ivArray.Length)] = $array[$index]
            }
            $decrypted = $this.cipher.doFinal_1($result)
            return $result
        } catch {
            $jcaughtN68275 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68275, [Exception])) {
                $e = $jcaughtN68275
            [PreLogUtil]::putOE_4('decrypt Failed', $this, 'decrypt', $e)
            return $null
            } else {
                throw $jcaughtN68275
            }
        }
        return $null
    }
}


