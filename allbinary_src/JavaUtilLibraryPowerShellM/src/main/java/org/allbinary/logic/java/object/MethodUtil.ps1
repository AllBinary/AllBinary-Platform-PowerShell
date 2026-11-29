# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType

class MethodUtil : JObject {

    [void] initFields_MethodUtil() {
    }
    [object] jinit_MethodUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MethodUtil()
        return $this
    }
    static [object] viewAll_2($myClass, $lineBreak) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $method = $myClass.getMethods_0()
        $stringBuffer.append_1('Methods: ')
        $stringBuffer.append_1($lineBreak)
        $index = 0
        for (; ($index -lt $method.Length); $index++) {
            $stringBuffer.append_1($method[$index].getReturnType_0().getName_0())
            $stringBuffer.append_1(' ')
            $stringBuffer.append_1($method[$index].getName_0())
            $stringBuffer.append_1('(')
            [ParamsUtil]::viewParams_1($method[$index].getParameterTypes_0())
            $stringBuffer.append_1(')')
            $stringBuffer.append_1($lineBreak)
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


