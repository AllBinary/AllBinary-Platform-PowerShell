# Generated Code Do Not Modify
# package tags

class CommandTag : CustomTagSupport {
    [object] $tagStrings = $null
    [object] $command = $null

    [void] initFields_CommandTag() {
        $this.tagStrings = [TagStrings]::getInstance_0()
    }
    [object] jinit_CommandTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_CommandTag()
        return $this
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [object] getCommand_0() {
        return $this.command
        return $null
    }
}


