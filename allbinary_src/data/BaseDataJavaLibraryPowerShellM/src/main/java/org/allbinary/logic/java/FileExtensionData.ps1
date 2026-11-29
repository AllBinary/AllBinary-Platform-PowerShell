# Generated Code Do Not Modify
# package org.allbinary.logic.java

class FileExtensionData : JObject {
    [object] $DOT_JAVA_SOURCE = $null
    [object] $JAVA_SOURCE = $null
    static [object] $instance = $null

    static FileExtensionData() {
        [FileExtensionData]::instance = [FileExtensionData]::new().jinit_FileExtensionData_0()
    }

    [void] initFields_FileExtensionData() {
        $this.DOT_JAVA_SOURCE = '.java'
        $this.JAVA_SOURCE = 'java'
    }
    static [object] getInstance_0() {
        return [FileExtensionData]::instance
        return $null
    }
    [object] jinit_FileExtensionData_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileExtensionData()
        return $this
    }
}


