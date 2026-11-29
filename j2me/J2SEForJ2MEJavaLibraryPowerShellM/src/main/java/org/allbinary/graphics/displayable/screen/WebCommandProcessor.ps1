# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class WebCommandProcessor : JObject {
    [object] $logUtil = $null
    [object] $aboutCommandProcessor = $null
    [object] $list = $null
    static [object] $instance = $null

    static WebCommandProcessor() {
        [WebCommandProcessor]::instance = [WebCommandProcessor]::new().jinit_WebCommandProcessor_0()
    }

    [void] initFields_WebCommandProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.aboutCommandProcessor = [AboutCommandProcessor]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_WebCommandProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_WebCommandProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [WebCommandProcessor]::instance
        return $null
    }
    [void] process_3($midletCommandListener, $command, $canvas) {
        try {
            if (([Desktop]::isDesktopSupported_0() -and [Desktop]::getDesktop_0().isSupported_1([Desktop]::Action.BROWSE))) {
                [Desktop]::getDesktop_0().browse_1([JURI]::new().jinit_JURI_1($this.list.removeAt_1(0)))
            }
        } catch {
            $jcaughtN76365 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76365, [Exception])) {
                $e = $jcaughtN76365
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN76365
            }
        }
    }
}


