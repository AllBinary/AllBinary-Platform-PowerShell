# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class WebCommandProcessor : JObject {
    [object] $logUtil = $null
    [object] $aboutCommandProcessor = $null
    [object] $WEB_VIEW_ACTIVITY = $null
    [object] $list = $null
    static [object] $instance = $null

    static WebCommandProcessor() {
        [WebCommandProcessor]::instance = [WebCommandProcessor]::new().jinit_WebCommandProcessor_0()
    }

    [void] initFields_WebCommandProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.aboutCommandProcessor = [AboutCommandProcessor]::getInstance_0()
        $this.WEB_VIEW_ACTIVITY = 'org.allbinary.android.activity.WebViewActivity'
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
            $context = $this.aboutCommandProcessor.getContext_0()
            $intent = [Intent]::new().jinit_Intent_2($context, [TsUtil]::getInstance_0().getClassClassLoader_1($this).loadClass_1($this.WEB_VIEW_ACTIVITY))
            $intent.putExtra_2($this.aboutCommandProcessor.URL, $this.list.removeAt_1(0))
            $intent.setFlags_1([Intent]::FLAG_ACTIVITY_NEW_TASK)
            $context.startActivity_1($intent)
        } catch {
            $jcaughtN76996 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76996, [ClassNotFoundException])) {
                $e = $jcaughtN76996
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'process', $e)
            } else {
                throw $jcaughtN76996
            }
        }
    }
}


