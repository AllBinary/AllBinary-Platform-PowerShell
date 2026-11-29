# Generated Code Do Not Modify
# package org.allbinary.business.installer

class DeleteCloud : JObject {
    [object] $logUtil = $null

    [void] initFields_DeleteCloud() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DeleteCloud_0() {
        $this.jinit_JObject_0()
        $this.initFields_DeleteCloud()
        return $this
    }
    [object] delete_3($prePath, $current, $total) {
        try {
            if ([AbIOSystem]::getInstance_0().isType_1('com.vobject.appengine.java.io')) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
                $stringBuffer.append_1($prePath)
                $path = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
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
                    try {
                        if (($nextFile.getPath_0().indexOf_1([FileUploadData]::getInstance_0().FILE) -lt 0)) {
                            $nextFile.delete_0()
                        }
                    } catch {
                        $jcaughtN70349 = [JR]::caught($_)
                        if ([JR]::instanceOf($jcaughtN70349, [Exception])) {
                            $e = $jcaughtN70349
                        } else {
                            throw $jcaughtN70349
                        }
                    }
                }
                $this.logUtil.putF_3('Deleted Files From Cloud', $this, 'initialize()')
            }
            return $true
        } catch {
            $jcaughtN69299 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69299, [Exception])) {
                $e = $jcaughtN69299
            $this.logUtil.put_4('Unable to copy installer files into cloud', $this, 'initialize()', $e)
            return $false
            } else {
                throw $jcaughtN69299
            }
        }
        return $null
    }
}


