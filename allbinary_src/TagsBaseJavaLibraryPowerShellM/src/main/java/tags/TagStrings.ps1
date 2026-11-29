# Generated Code Do Not Modify
# package tags

class TagStrings : JObject {
    [object] $DO_START_TAG = $null
    static [object] $instance = $null

    static TagStrings() {
        [TagStrings]::instance = [TagStrings]::new().jinit_TagStrings_0()
    }

    [void] initFields_TagStrings() {
        $this.DO_START_TAG = 'doStartTag'
    }

    [object] jinit_TagStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_TagStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [TagStrings]::instance
        return $null
    }
}


