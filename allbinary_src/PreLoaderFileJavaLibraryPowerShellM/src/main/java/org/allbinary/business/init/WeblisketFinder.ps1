# Generated Code Do Not Modify
# package org.allbinary.business.init

class WeblisketFinder : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $subDirectory = $null
    static [object] $instance = $null
    static [object] $KEY = 'installerdata.dat'

    static WeblisketFinder() {
        [WeblisketFinder]::instance = [WeblisketFinder]::new().jinit_WeblisketFinder_0()
    }

    [void] initFields_WeblisketFinder() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.subDirectory = [SubDirectory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [WeblisketFinder]::instance
        return $null
    }
    [object] jinit_WeblisketFinder_0() {
        $this.jinit_JObject_0()
        $this.initFields_WeblisketFinder()
        return $this
    }
    [object] findAll_1($path) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'findAll')
            return $this.subDirectory.search_2([WeblisketFinder]::KEY, [AbFile]::createAbFile_1($path))
        } catch {
            $jcaughtN70405 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70405, [Exception])) {
                $e = $jcaughtN70405
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'findAll', $e)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'findAll', $e)
            }
            return $null
            } else {
                throw $jcaughtN70405
            }
        }
        return $null
    }
    [object] getInstallationPath_1($file) {
        try {
            $filePath = $file.getPath_0()
            $end = $filePath.indexOf_1([WeblisketFinder]::KEY)
            if (($end -lt 0)) {
                return $null
            }
            return $filePath.substring_2(0, $end)
        } catch {
            $jcaughtN70815 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70815, [Exception])) {
                $e = $jcaughtN70815
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstallationPath', $e)
            }
            return $null
            } else {
                throw $jcaughtN70815
            }
        }
        return $null
    }
    static [void] main_1($args_) {
        $stringUtil = [StringUtil]::getInstance_0()
        $vector = [WeblisketFinder]::getInstance_0().findAll_1($stringUtil.EMPTY_STRING)
        [JSystem]::out.println_1($vector.size_0())
    }
}


