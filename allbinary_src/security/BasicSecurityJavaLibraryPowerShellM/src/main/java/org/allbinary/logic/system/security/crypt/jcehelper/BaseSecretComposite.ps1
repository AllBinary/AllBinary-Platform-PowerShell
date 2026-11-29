# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper

class BaseSecretComposite : JObject {
    static [object] $NULL_SECRET_COMPOSITE = $null

    static BaseSecretComposite() {
        [BaseSecretComposite]::NULL_SECRET_COMPOSITE = [BaseSecretComposite]::new().jinit_BaseSecretComposite_0()
    }

    [void] initFields_BaseSecretComposite() {
    }

    [object] jinit_BaseSecretComposite_0() {
        $this.jinit_JObject_0()
        $this.initFields_BaseSecretComposite()
        return $this
    }
    [object] encrypt_1($array) {
        return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
        return $null
    }
    [object] decrypt_1($array) {
        return [NullUtil]::getInstance_0().NULL_BYTE_ARRAY
        return $null
    }
}


