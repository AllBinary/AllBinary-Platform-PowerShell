# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class SystemProperties : JObject {
    [object] $OS_NAME = $null
    [object] $OS_ARCH = $null
    [object] $OS_VERSION = $null
    [object] $USER_HOME = $null
    static [object] $instance = $null

    static SystemProperties() {
        [SystemProperties]::instance = [SystemProperties]::new().jinit_SystemProperties_0()
    }

    [void] initFields_SystemProperties() {
        $this.OS_NAME = 'os.name'
        $this.OS_ARCH = 'os.arch'
        $this.OS_VERSION = 'os.version'
        $this.USER_HOME = 'user.home'
    }
    static [object] getInstance_0() {
        return [SystemProperties]::instance
        return $null
    }
    [object] jinit_SystemProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_SystemProperties()
        return $this
    }
    [object] getName_0() {
        return [JSystem]::getProperty_1($this.OS_NAME)
        return $null
    }
    [object] getArch_0() {
        return [JSystem]::getProperty_1($this.OS_ARCH)
        return $null
    }
    [object] getVersion_0() {
        return [JSystem]::getProperty_1($this.OS_VERSION)
        return $null
    }
    [object] getUserHomePath_0() {
        return [JSystem]::getProperty_1($this.USER_HOME)
        return $null
    }
}


