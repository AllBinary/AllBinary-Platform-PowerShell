# Generated Code Do Not Modify
# package org.allbinary.logic.string.regex.replace

class Replace : JObject {
    [object] $logUtil = $null
    [object] $j2seUtil = $null
    [object] $REPLACERS_ = $null
    [object] $ALL = $null
    [object] $FOUND_KEY = $null
    [object] $hashMap = $null

    [void] initFields_Replace() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.j2seUtil = [J2SEUtil]::getInstance_0()
        $this.REPLACERS_ = 'Replacers: '
        $this.ALL = 'all'
        $this.FOUND_KEY = 'found key total: '
    }
    [object] jinit_Replace_2([string]$key, [string]$value) {
        $this.jinit_JObject_0()
        $this.initFields_Replace()
        $this.hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $this.hashMap.put_2([object[]]@(,($key)), [object[]]@(,($value)))
        return $this
    }
    [object] jinit_Replace_2([array]$keys, [array]$values) {
        $this.jinit_JObject_0()
        $this.initFields_Replace()
        $this.hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $this.hashMap.put_2($keys, $values)
        return $this
    }
    [object] jinit_Replace_1($hashMap_l) {
        $this.jinit_JObject_0()
        $this.initFields_Replace()
        $this.hashMap = $hashMap_l
        return $this
    }
    [object] all_1($replace) {
        return $this.upTo_2($replace, [JInteger]::MIN_VALUE)
        return $null
    }
    [object] upTo_2($replace, $total) {
        $newStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $totalNumberOfReplaces = 0
        $keys = $null
        $values = $null
        $keyArray = $this.j2seUtil.getHashMapAsArray_1($this.hashMap)
        $size = $keyArray.Length
        $index2 = 0
        for (; ($index2 -lt $size); $index2++) {
            $keys = $keyArray[$index2]
            $values = $this.hashMap.get_1($keys)
            $foundTotal = 0L
            $index = 0
            $nextKey = $null
            $end = 0
            $nextSecondKey = $null
            $begin2 = 0
            while (($index -lt $replace.length_0())) {
                $begin = $replace.indexOf_2($keys[0], $index)
                if (($begin -ne [JR]::i32(-1))) {
                    $foundTotal++
                    if ((($foundTotal % 100L) -eq 0L)) {
                        [JSystem]::out.println_1(($this.FOUND_KEY + [JR]::str($foundTotal)))
                    }
                    $nextKey = $keys[0]
                    $end = [JR]::i32($begin + $nextKey.length_0())
                    $newStringBuffer.delete_2(0, $newStringBuffer.length_0())
                    $newStringBuffer.append_1($replace.substring_2(0, $begin))
                    $newStringBuffer.append_1($values[0])
                    $index = $newStringBuffer.length_0()
                    $newStringBuffer.append_1($replace.substring_2($end, $replace.length_0()))
                    $replace = $newStringBuffer.toString_0()
                    if (($keys.Length -gt 1)) {
                        $nextSecondKey = $keys[1]
                        $begin2 = $replace.indexOf_2($nextSecondKey, $index)
                        if (($begin2 -ne [JR]::i32(-1))) {
                            $end2 = [JR]::i32($begin2 + $nextSecondKey.length_0())
                            $newStringBuffer.delete_2(0, $newStringBuffer.length_0())
                            $newStringBuffer.append_1($replace.substring_2(0, $begin2))
                            $newStringBuffer.append_1($values[1])
                            $index = $newStringBuffer.length_0()
                            $newStringBuffer.append_1($replace.substring_2($end2, $replace.length_0()))
                            $replace = $newStringBuffer.toString_0()
                        }
                    }
                    $totalNumberOfReplaces++
                    if ((($total -ne [JInteger]::MIN_VALUE) -and ($totalNumberOfReplaces -ge $total))) {
                        break
                    }
                } else {
                    break
                }
            }
        }
        if (($totalNumberOfReplaces -gt 0)) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().REPLACE)) {
                $this.logUtil.putF_3(('Total Number Of Replaces: ' + [JR]::str($totalNumberOfReplaces)), $this, $this.ALL)
            }
        }
        return $replace
        return $null
    }
    [object] line_1($replace) {
        $newStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $totalNumberOfReplaces = 0
        $key = $null
        $value = $null
        $keyArray = $this.j2seUtil.getHashMapAsArray_1($this.hashMap)
        $size = $keyArray.Length
        $index2 = 0
        for (; ($index2 -lt $size); $index2++) {
            $key = $keyArray[$index2]
            $value = $this.hashMap.get_1($key)
            $index = 0
            while (($index -lt $replace.length_0())) {
                $newStringBuffer.delete_2(0, $newStringBuffer.length_0())
                $begin = $replace.indexOf_2($key, $index)
                if (($begin -ne [JR]::i32(-1))) {
                    [JSystem]::out.println_1($this.FOUND_KEY)
                    $end = [JR]::i32($replace.indexOf_2(10, [JR]::i32($begin + $key.length_0())) + 1)
                    if (($end -ge 0)) {
                        $newStringBuffer.append_1($replace.substring_2(0, $begin))
                        $index = $newStringBuffer.length_0()
                        $newStringBuffer.append_1($replace.substring_2($end, $replace.length_0()))
                        $replace = $newStringBuffer.toString_0()
                        $totalNumberOfReplaces++
                    }
                } else {
                    break
                }
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().REPLACE)) {
            $this.logUtil.putF_3(('Total Number Of Replaces: ' + [JR]::str($totalNumberOfReplaces)), $this, $this.ALL)
        }
        return $replace
        return $null
    }
    static [void] main_1($args_) {
        try {
            $stringUtil = [StringUtil]::getInstance_0()
            $appUrlGlobals = [AppUrlGlobals]::new().jinit_AppUrlGlobals_0()
            $appUrlGlobals.setWebappPath_1('G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools')
            [URLGLOBALS]::init_1($appUrlGlobals)
            $testString = "`"super gun`" big tank `"goodgunriflegun"
            $replace = [Replace]::new().jinit_Replace_2('gun', 'abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz')
            [JSystem]::out.println_1(('Old String: ' + $testString))
            $testString = $replace.all_1($testString)
            [JSystem]::out.println_1(('New String: ' + $testString))
            $replaceCat = [Replace]::new().jinit_Replace_2('abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz', $stringUtil.EMPTY_STRING)
            $testString = $replaceCat.all_1($testString)
            [JSystem]::out.println_1(('New String: ' + $testString))
        } catch {
            $jcaughtN73787 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73787, [Exception])) {
                $e = $jcaughtN73787
            } else {
                throw $jcaughtN73787
            }
        }
    }
}


