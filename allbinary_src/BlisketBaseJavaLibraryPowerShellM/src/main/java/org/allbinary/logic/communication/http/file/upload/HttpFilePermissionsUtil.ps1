# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload

class HttpFilePermissionsUtil : JObject {
    static [object] $instance = $null

    static HttpFilePermissionsUtil() {
        [HttpFilePermissionsUtil]::instance = [HttpFilePermissionsUtil]::new().jinit_HttpFilePermissionsUtil_0()
    }

    [void] initFields_HttpFilePermissionsUtil() {
    }

    [object] jinit_HttpFilePermissionsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_HttpFilePermissionsUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [HttpFilePermissionsUtil]::instance
        return $null
    }
    [void] create_1($path) {
        $file = [AbFile]::createAbFileFromAbPath_1($path)
        if ((-not $file.isFile_0())) {
            $file.createNewFile_0()
        }
    }
}


