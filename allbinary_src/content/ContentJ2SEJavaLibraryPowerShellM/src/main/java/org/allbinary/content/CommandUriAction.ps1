# Generated Code Do Not Modify
# package org.allbinary.content

class CommandUriAction : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $hashtable = $null
    static [object] $instance = $null

    static CommandUriAction() {
        [CommandUriAction]::instance = [CommandUriAction]::new().jinit_CommandUriAction_0()
    }

    [void] initFields_CommandUriAction() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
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
        } catch {
            $jcaughtN71002 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71002, [Exception])) {
                $e = $jcaughtN71002
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN71002
            }
        }
    }
    [object] getIntent_1($command) {
        $url = $this.hashtable.get_1($command)
        return $this.intent
        return $null
    }
}


