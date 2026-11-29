# Generated Code Do Not Modify
# package org.allbinary.game.input.form

class NullRTSFormInputFactory : JObject {
    static [object] $SINGLETON = $null

    static NullRTSFormInputFactory() {
        [NullRTSFormInputFactory]::SINGLETON = [RTSFormInput]::new().jinit_RTSFormInput_1([BasicGroupFactory]::getInstance_0().NONE_ARRAY)
    }

    [void] initFields_NullRTSFormInputFactory() {
    }

    [object] jinit_NullRTSFormInputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullRTSFormInputFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [NullRTSFormInputFactory]::SINGLETON
        return $null
    }
}


