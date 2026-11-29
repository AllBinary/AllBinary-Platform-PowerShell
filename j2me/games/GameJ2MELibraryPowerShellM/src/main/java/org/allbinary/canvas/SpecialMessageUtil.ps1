# Generated Code Do Not Modify
# package org.allbinary.canvas

class SpecialMessageUtil : JObject {
    static [object] $SINGLETON = $null

    static SpecialMessageUtil() {
        [SpecialMessageUtil]::SINGLETON = [SpecialMessageUtil]::new().jinit_SpecialMessageUtil_0()
    }

    [void] initFields_SpecialMessageUtil() {
    }

    [object] jinit_SpecialMessageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_SpecialMessageUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [SpecialMessageUtil]::SINGLETON
        return $null
    }
    [object] get_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([Memory]::getInfo_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([GameStatisticsFactory]::getInstance_0().toString_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1(' Option: ')
        if ([Features]::getInstance_0().isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL_AUTO_SELECT)) {
            $stringBuffer.append_1([OpenGLFeatureFactory]::getInstance_0().OPENGL_AUTO_SELECT.getName_0())
        } else {
            $stringBuffer.append_1([OpenGLFeatureFactory]::getInstance_0().OPENGL_MINIMUM.getName_0())
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


