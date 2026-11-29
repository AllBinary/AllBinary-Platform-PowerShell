# Generated Code Do Not Modify
# package org.allbinary.logic.io

class CloudStreamUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static CloudStreamUtil() {
        [CloudStreamUtil]::instance = [CloudStreamUtil]::new().jinit_CloudStreamUtil_0()
    }

    [void] initFields_CloudStreamUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_CloudStreamUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CloudStreamUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [CloudStreamUtil]::instance
        return $null
    }
    [object] getFile_1($file) {
        $inputStream = [AbFileInputStream]::createFromAbFile_1($file)
        $available = $inputStream.available_0()
        if (($available -gt 0)) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Cloud File Bytes: ' + [JR]::str($available)), $this, 'processRequest()')
            }
        }
        return $inputStream
        return $null
    }
    [object] getFileAnyWhere_1($file) {
        $inputStream = [AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1($file)
        $available = $inputStream.available_0()
        if (($available -gt 0)) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Local File Bytes: ' + [JR]::str($available)), $this, 'processRequest()')
            }
        } else {
            $inputStream = [AbFileInputStream]::createFromAbFile_1($file)
            $available = $inputStream.available_0()
            if (($available -gt 0)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                    $this.logUtil.putF_3(('Cloud File Bytes: ' + [JR]::str($available)), $this, 'processRequest()')
                }
            }
        }
        return $inputStream
        return $null
    }
    [object] getFileLocal_1($file) {
        $inputStream = [AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1($file)
        $available = $inputStream.available_0()
        if (($available -gt 0)) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Local File Bytes: ' + [JR]::str($available)), $this, 'processRequest()')
            }
        }
        return $inputStream
        return $null
    }
}


