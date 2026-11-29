# Generated Code Do Not Modify
# package org.allbinary.business.init

class InitInfo2 : JObject {
    [object] $directory = $null
    static [object] $instance = $null

    static InitInfo2() {
        [InitInfo2]::instance = [InitInfo2]::new().jinit_InitInfo2_0()
    }

    [void] initFields_InitInfo2() {
        $this.directory = [Directory]::getInstance_0()
    }

    [object] jinit_InitInfo2_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitInfo2()
        return $this
    }
    static [object] getInstance_0() {
        return [InitInfo2]::instance
        return $null
    }
    [object] isTestHtmlPathValid_1($value) {
        return $this.directory.create_1($value)
        return $null
    }
    [object] isMainPathValid_1($value) {
        return $this.directory.create_1($value)
        return $null
    }
}


