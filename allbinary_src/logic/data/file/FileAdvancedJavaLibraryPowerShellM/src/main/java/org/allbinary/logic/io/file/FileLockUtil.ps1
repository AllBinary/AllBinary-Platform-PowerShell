# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileLockUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static FileLockUtil() {
        [FileLockUtil]::instance = [FileLockUtil]::new().jinit_FileLockUtil_0()
    }

    [void] initFields_FileLockUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [FileLockUtil]::instance
        return $null
    }
    [object] jinit_FileLockUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileLockUtil()
        return $this
    }
    [object] getAll_2($vector, $isReturnOnFailure) {
        $fileLockVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $file = $vector.get_1($index)
            $fileLock = $this.getLock_1($file)
            if ((-not [JR]::isNull($fileLock))) {
                $this.logUtil.putF_3(('File Lock Obtained: ' + $file.getAbsolutePath_0()), $this, 'getAll')
                $fileLockVector.add_1($fileLock)
            } elseif ($isReturnOnFailure) {
                $this.logUtil.putF_3(('Total Locks Obtained: ' + [JR]::str($fileLockVector.size_0())), $this, 'getAll')
                return $fileLockVector
            }
        }
        $this.logUtil.putF_3(('Total Locks Obtained: ' + [JR]::str($fileLockVector.size_0())), $this, 'getAll')
        return $fileLockVector
        return $null
    }
    [object] getAllPossible_1($vector) {
        return $this.getAll_2($vector, $false)
        return $null
    }
    [object] getAllOrNone_1($vector) {
        $fileLockVector = $this.getAll_2($vector, $true)
        if (($vector.size_0() -ne $fileLockVector.size_0())) {
            return [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        } else {
            return $fileLockVector
        }
        return $null
    }
    [object] getLock_1([object]$file) {
        try {
            return $this.getLock_1([AbFileOutputStream]::createFromAbFileAppend_2($file, $true))
        } catch {
            $jcaughtN70358 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70358, [Exception])) {
                $e = $jcaughtN70358
            $this.logUtil.put_4('Exception returns null', $this, 'getLock', $e)
            return $null
            } else {
                throw $jcaughtN70358
            }
        } finally {
        }
        return $null
    }
    [object] getLock_1([object]$fileOutputStream) {
        try {
            $fileLock = $this.getLock_1($fileOutputStream.getChannel_0())
            return $fileLock
        } catch {
            $jcaughtN70565 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70565, [Exception])) {
                $e = $jcaughtN70565
            $this.logUtil.put_4('Exception returns null', $this, 'getLock', $e)
            return $null
            } else {
                throw $jcaughtN70565
            }
        } finally {
            $this.logUtil.putF_3('Finally - Closing FileOutputStream', $this, 'getLock')
            [StreamUtil]::getInstance_0().close_1($fileOutputStream)
        }
        return $null
    }
    [object] getLock_1([object]$fileChannel) {
        try {
            $fileLock = $fileChannel.tryLock_0()
            return $fileLock
        } catch {
            $jcaughtN70872 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70872, [Exception])) {
                $e = $jcaughtN70872
            $this.logUtil.put_4('Exception returns null', $this, 'getLock', $e)
            return $null
            } else {
                throw $jcaughtN70872
            }
        } finally {
            $this.logUtil.putF_3('Finally - Closing FileChannel', $this, 'getLock')
            $fileChannel.close_0()
        }
        return $null
    }
}


