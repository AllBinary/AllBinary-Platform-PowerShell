# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me

class GraphicsException : Exception {
    [object] $logUtil = $null
    [object] $guiLog = $null

    [void] initFields_GraphicsException() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.guiLog = [GuiLog]::getInstance_0()
    }
    [object] jinit_GraphicsException_3([string]$msg, [object]$obj, [string]$method) {
        $this.jinit_Exception_1($msg)
        $this.initFields_GraphicsException()
        try {
            $this.guiLog.showDialog_1($msg)
            $this.logUtil.put_4($msg, $obj, $method, $this)
        } catch {
            $jcaughtN67549 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67549, [Exception])) {
                $e = $jcaughtN67549
            } else {
                throw $jcaughtN67549
            }
        }
        return $this
    }
    [object] jinit_GraphicsException_3([string]$msg, [string]$className, [string]$method) {
        $this.jinit_Exception_1($msg)
        $this.initFields_GraphicsException()
        try {
            $this.guiLog.showDialog_1($msg)
            $this.logUtil.put_4($msg, $className, $method, $this)
        } catch {
            $jcaughtN67766 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67766, [Exception])) {
                $e = $jcaughtN67766
            } else {
                throw $jcaughtN67766
            }
        }
        return $this
    }
}


