# Generated Code Do Not Modify
# package tags

class CustomTagSupport : TagSupport {
    [object] $commonStrings = $null
    [object] $tagStrings = $null

    [void] initFields_CustomTagSupport() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.tagStrings = [TagStrings]::getInstance_0()
    }

    [object] jinit_CustomTagSupport_0() {
        $this.jinit_TagSupport_0()
        $this.initFields_CustomTagSupport()
        return $this
    }
}


