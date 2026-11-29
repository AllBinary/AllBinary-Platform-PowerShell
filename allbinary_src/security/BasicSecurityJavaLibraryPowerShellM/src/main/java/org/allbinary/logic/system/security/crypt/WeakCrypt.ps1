# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt

class WeakCrypt : JObject {
    [object] $tsUtil = $null
    [object] $abCrypt = $null
    static [object] $keys = $null
    static [object] $KEYMAX = 0

    static WeakCrypt() {
        [WeakCrypt]::keys = [object[]]@('qwres6qewrupoi1132790jfahleavi89398', '143uk32lngf8675gt1tv9214uvt924ut9u9', '12kvjlvlkv11445v12951v512v9m51295v1', 'gampipoiupg4g43y5u238tu2485u20u0932', 'a93u5uu02s2d2g3259u4395u409u093u9vu', 'nlkxzj90je3mln9l8l89qjf0j3v50j23r9j', '2lk5fn5j23nr8f0233vq35n23jn58vhy843', '9q24334m598t092tkn2iv0982456n425j9g', '5m9uvmt9436243m5v34g09d43i52ki35g99', 'n123lr1iubiu2br32lv32rbu23b32ub2rlb', 'va0u0iovji2ojpvj2oij22poiu4ov2uv28v', 'bkk80gn2v9uc902340ut209pcup0u09utc9', 'mn32m32neee23c42fn32nf3mf2n3fn2m3fm', 'zcxpozo3423voizupovsijevnv3n33o33n3', 'v0345324thv93h03893893vh893v8h3vhzz', 'v8na898v8wyef9ty39yv98yaw39yeeyf8ye', '45zd36d34jg09434hfshp8uj9sy8s7cyr78', 'b098yy0908vdvh983b2lb327980a76s5e5e', 'v90y9v9p8y3r98pagsdgsagyr6y3985yhfh', 'vblkzhhzp8yvzi8u4t9856456zy3rv8a388', 'da7696023rgf28dssfa98asd879hg32hewe', 'afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf', '4gijvqo8vq984hv984hj5j3511h832hf833')
        [WeakCrypt]::KEYMAX = [WeakCrypt]::keys.Length
    }

    [void] initFields_WeakCrypt() {
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.abCrypt = [AbCrypt]::new().jinit_AbCrypt_1([KeySpecFactory]::getInstance_0().DES)
    }
    [object] jinit_WeakCrypt_1($key) {
        $this.jinit_JObject_0()
        $this.initFields_WeakCrypt()
        try {
            $this.abCrypt.init_1([WeakCrypt]::keys[$key])
        } catch {
            $jcaughtN67343 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67343, [Exception])) {
                $e = $jcaughtN67343
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, 'SuperCrypt(key)', $e)
            } else {
                throw $jcaughtN67343
            }
        }
        return $this
    }
    [object] encrypt_1($value) {
        try {
            $crypted = $this.abCrypt.encrypt_1($this.tsUtil.getByteArray_1($value))
            return [DatabaseEncoder]::encode_1($crypted)
        } catch {
            $jcaughtN67589 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67589, [Exception])) {
                $e = $jcaughtN67589
            [PreLogUtil]::putOE_4('Encrypt Failed', $this, 'encrypt', $e)
            return [StringUtil]::getInstance_0().EMPTY_STRING
            } else {
                throw $jcaughtN67589
            }
        }
        return $null
    }
    [object] decrypt_1($value) {
        try {
            $decrypted = $this.abCrypt.decrypt_1([DatabaseEncoder]::decode_1($value))
            return [JString]::newString_1($decrypted)
        } catch {
            $jcaughtN67881 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67881, [Exception])) {
                $e = $jcaughtN67881
            [PreLogUtil]::putOE_4('decrypt Failed', $this, 'decrypt', $e)
            return [StringUtil]::getInstance_0().EMPTY_STRING
            } else {
                throw $jcaughtN67881
            }
        }
        return $null
    }
}


