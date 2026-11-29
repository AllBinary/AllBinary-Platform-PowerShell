# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileUnamedUtil : JObject {
    [object] $commonSeps = $null
    static [object] $instance = $null

    static FileUnamedUtil() {
        [FileUnamedUtil]::instance = [FileUnamedUtil]::new().jinit_FileUnamedUtil_0()
    }

    [void] initFields_FileUnamedUtil() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
    }

    [object] jinit_FileUnamedUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileUnamedUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [FileUnamedUtil]::instance
        return $null
    }
    [object] process_1($string) {
        $simplifiedString = $string.toLowerCase_0()
        $simplifiedString = $simplifiedString.replace_2($this.commonSeps.SPACE, $this.commonSeps.UNDERSCORE)
        $simplifiedString = $simplifiedString.replace_2($this.commonSeps.DASH, $this.commonSeps.UNDERSCORE)
        return $simplifiedString
        return $null
    }
}


