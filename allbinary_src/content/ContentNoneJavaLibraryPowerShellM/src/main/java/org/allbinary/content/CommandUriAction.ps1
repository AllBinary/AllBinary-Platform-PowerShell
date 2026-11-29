# Generated Code Do Not Modify
# package org.allbinary.content

class CommandUriAction : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static CommandUriAction() {
        [CommandUriAction]::instance = [CommandUriAction]::new().jinit_CommandUriAction_0()
    }

    [void] initFields_CommandUriAction() {
        $this.logUtil = [LogUtil]::getInstance_0()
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
    }
    [void] process_1($command) {
    }
}


