# Generated Code Do Not Modify
# package org.allbinary.content

class CommandUriAction : JObject {
    [object] $logUtil = $null
    [object] $hashtable = $null
    static [object] $instance = $null

    static CommandUriAction() {
        [CommandUriAction]::instance = [CommandUriAction]::new().jinit_CommandUriAction_0()
    }

    [void] initFields_CommandUriAction() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [object] jinit_CommandUriAction_0() {
        $this.jinit_JObject_0()
        $this.initFields_CommandUriAction()
        return $this
    }
    static [object] getInstance_0() {
        return [CommandUriAction]::instance
        return $null
    }
    [void] add_2($command, $url) {
        $this.hashtable.put_2($command, $url)
    }
    [void] process_1($command) {
        try {
            $intent = $this.getIntent_1($command)
            [ResourceUtil]::getInstance_0().getContext_0().startActivity_1($intent)
        } catch {
            $jcaughtN71572 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71572, [Exception])) {
                $e = $jcaughtN71572
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN71572
            }
        }
    }
    [object] getIntent_1($command) {
        $url = $this.hashtable.get_1($command)
        $uri = [JUri]::parse_1($url)
        $intent = [Intent]::new().jinit_Intent_2([Intent]::ACTION_VIEW, $uri)
        return $intent
        return $null
    }
}


