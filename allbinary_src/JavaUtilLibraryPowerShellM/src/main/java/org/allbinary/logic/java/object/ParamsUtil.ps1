# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType

class ParamsUtil : JObject {

    [void] initFields_ParamsUtil() {
    }
    [object] jinit_ParamsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ParamsUtil()
        return $this
    }
    static [object] viewParams_1($params) {
        if ((-not [JR]::isNull($params))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $index = 0
            for (; ($index -lt $params.Length); $index++) {
                $stringBuffer.append_1(' ')
                $stringBuffer.append_1($params[$index].getName_0())
            }
            return $stringBuffer.toString_0()
        } else {
            return 'Params Null'
        }
        return $null
    }
}


