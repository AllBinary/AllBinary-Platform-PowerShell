# Generated Code Do Not Modify
# package org.allbinary.business.init

class InitInfo : JObject {
    [object] $TESTING_7 = $null
    [object] $MAINPATH_8 = $null
    [object] $TESTHTMLPATH_12 = $null
    [object] $testing_0 = $null
    [object] $mainPath_1 = $null
    [object] $testHtmlPath_2 = $null
    [object] $hasRead = $false
    static [object] $instance = $null

    static InitInfo() {
        [InitInfo]::instance = [InitInfo]::new().jinit_InitInfo_0()
    }

    [void] initFields_InitInfo() {
        $this.TESTING_7 = 'TESTING'
        $this.MAINPATH_8 = 'MAINPATH'
        $this.TESTHTMLPATH_12 = 'TESTHTMLPATH'
        $this.testing_0 = $null
        $this.mainPath_1 = $null
        $this.testHtmlPath_2 = $null
        $this.hasRead = $false
    }
    static [object] getInstance_0() {
        return [InitInfo]::instance
        return $null
    }
    [object] jinit_InitInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitInfo()
        return $this
    }
    [void] set_0() {
        try {
            $initInfoEntity = [InitInfoEntity]::new().jinit_InitInfoEntity_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                [PreLogUtil]::put_3('created entity', 'InitInfo', 'set()')
            }
            if ((-not $initInfoEntity.is_0())) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                    [PreLogUtil]::put_3('adding', 'InitInfo', 'set()')
                }
                $initInfoEntity.add_0()
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                    [PreLogUtil]::put_3('update', 'InitInfo', 'set()')
                }
                $initInfoEntity.update_0()
            }
            $this.hasRead = $false
        } catch {
            $jcaughtN71840 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71840, [Exception])) {
                $e = $jcaughtN71840
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4('error', 'InitInfo', 'set()', $e)
            }
            } else {
                throw $jcaughtN71840
            }
        }
    }
    [void] set_1($hashMap) {
        try {
            $this.testing_0 = $hashMap.get_1($this.TESTING_7)
            $this.mainPath_1 = [AbPath]::new().jinit_AbPath_2($hashMap.get_1($this.MAINPATH_8), [StringUtil]::getInstance_0().EMPTY_STRING)
            $this.testHtmlPath_2 = [AbPath]::new().jinit_AbPath_2($hashMap.get_1($this.TESTHTMLPATH_12), [StringUtil]::getInstance_0().EMPTY_STRING)
        } catch {
            $jcaughtN72464 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72464, [Exception])) {
                $e = $jcaughtN72464
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4('error', 'InitInfo', 'set()', $e)
            }
            } else {
                throw $jcaughtN72464
            }
        }
    }
    [void] get_0() {
        try {
            $this.testing_0 = $null
            $this.mainPath_1 = $null
            $this.testHtmlPath_2 = $null
            $initInfoEntity = [InitInfoEntity]::new().jinit_InitInfoEntity_0()
            $initInfoEntity.get_0()
        } catch {
            $jcaughtN72924 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72924, [Exception])) {
                $e = $jcaughtN72924
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4('error', 'InitInfo', 'set()', $e)
            }
            return
            } else {
                throw $jcaughtN72924
            }
        }
    }
    [void] setHasRead_1($value) {
        $this.hasRead = $value
    }
    [void] updateIfNeeded_0() {
        try {
            if ((-not $this.hasRead)) {
                $this.hasRead = $true
                $this.get_0()
            }
        } catch {
            $jcaughtN73304 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73304, [Exception])) {
                $e = $jcaughtN73304
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4('error', 'InitInfo', 'updateIfNeeded()', $e)
            }
            return
            } else {
                throw $jcaughtN73304
            }
        }
    }
    [object] isTesting_0() {
        try {
            $this.updateIfNeeded_0()
            return [BooleanUtil]::getInstance_0().getFromString_1($this.testing_0)
        } catch {
            $jcaughtN73549 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73549, [Exception])) {
                $e = $jcaughtN73549
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4('error', 'InitInfo', 'updateIfNeeded()', $e)
            }
            return $false
            } else {
                throw $jcaughtN73549
            }
        }
        return $null
    }
    [object] getTesting_0() {
        $this.updateIfNeeded_0()
        return $this.testing_0
        return $null
    }
    [object] getTestHtmlPath_0() {
        $this.updateIfNeeded_0()
        if ((-not [JR]::isNull($this.testHtmlPath_2))) {
            return $this.testHtmlPath_2.toString_0()
        } else {
            return $null
        }
        return $null
    }
    [object] getMainPath_0() {
        $this.updateIfNeeded_0()
        if ((-not [JR]::isNull($this.mainPath_1))) {
            return $this.mainPath_1.toString_0()
        } else {
            return $null
        }
        return $null
    }
    [void] setTesting_1($value) {
        $this.testing_0 = $value
    }
    [void] setTestHtmlPath_1($value) {
        $this.testHtmlPath_2 = $value
    }
    [void] setMainPath_1($value) {
        $this.mainPath_1 = $value
    }
    [object] isMainPathValid_1($abPath) {
        return $true
        return $null
    }
    [object] isTestHtmlPathValid_1($abPath) {
        return $true
        return $null
    }
    [object] isTestingValid_1($testing_l) {
        return [BooleanUtil]::getInstance_0().isStringBoolean_1($testing_l)
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2($this.TESTING_7, $this.getTesting_0())
        $hashMap.put_2($this.MAINPATH_8, $this.getMainPath_0())
        $hashMap.put_2($this.TESTHTMLPATH_12, $this.getTestHtmlPath_0())
        return $hashMap
        return $null
    }
}


