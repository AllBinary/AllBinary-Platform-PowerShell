# Generated Code Do Not Modify
# package org.allbinary.business.installer

class InitializeCloud : JObject {
    [object] $logUtil = $null
    static [object] $CLOUD = 'cloud/'
    static [object] $CLOUD_UPDATE = 'cloudupdate/'

    [void] initFields_InitializeCloud() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InitializeCloud_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitializeCloud()
        return $this
    }
    [object] initialize_5($cloud_l, $overwriteNewer, $overwriteAll, $current, $total) {
        try {
            if ([AbIOSystem]::getInstance_0().isType_1('com.vobject.appengine.java.io')) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
                $stringBuffer.append_1($cloud_l)
                $stringBuffer.append_1([PATH_GLOBALS]::getInstance_0().DATA_PATH)
                $path = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
                $realPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
                $file = [AbFile]::createAbFileFromAbPath_1($path)
                $fileBasicArrayList = [Directory]::getInstance_0().search_2($file, $true)
                $size = $fileBasicArrayList.size_0()
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1('Searched: ')
                $stringBuffer.append_1($path.toFileSystemString_0())
                $stringBuffer.append_1(' BasicArrayList: ')
                $stringBuffer.appendint_1($size)
                $portion = [JR]::i32([JR]::idiv($size, $total) + 1)
                $start = [JR]::imul($portion, $current)
                $end = [JR]::i32($start + $portion)
                if (($end -gt $size)) {
                    $end = $size
                }
                $stringBuffer.append_1(' Section: ')
                $stringBuffer.appendint_1($start)
                $stringBuffer.append_1(' - ')
                $stringBuffer.appendint_1($end)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'initialize()')
                $nextFile = $null
                $index = $start
                for (; ($index -lt $end); $index++) {
                    $nextFile = $fileBasicArrayList.get_1($index)
                    if ($nextFile.isDirectory_0()) {
                    } else {
                        [FileUtil]::getInstance_0().copyToCloud_6($nextFile, $path, $realPath, $cloud_l, $overwriteNewer, $overwriteAll)
                    }
                }
                $this.logUtil.putF_3('Copied Files To Cloud', $this, 'initialize()')
            }
            return $true
        } catch {
            $jcaughtN70313 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70313, [Exception])) {
                $e = $jcaughtN70313
            $this.logUtil.put_4('Unable to copy installer files into cloud', $this, 'initialize()', $e)
            return $false
            } else {
                throw $jcaughtN70313
            }
        }
        return $null
    }
}


