# Generated Code Do Not Modify
# package org.allbinary.logic.java.proxy

class InterfaceCastProxy : JObject {
    static [string] $jinterfaces = ' InvocationHandler '
    [object] $anyType = $null

    [void] initFields_InterfaceCastProxy() {
    }
    [object] jinit_InterfaceCastProxy_1($anyType_l) {
        $this.jinit_JObject_0()
        $this.initFields_InterfaceCastProxy()
        $this.anyType = $anyType_l
        return $this
    }
    static [object] newInstance_1($anyType_l) {
        return [Proxy]::newProxyInstance_3([JR]::getClass($anyType_l).getClassLoader_0(), [JR]::getClass($anyType_l).getInterfaces_0(), [InterfaceCastProxy]::new().jinit_InterfaceCastProxy_1($anyType_l))
        return $null
    }
    [object] invoke_3($proxyObject, $proxyMethod, $proxyArgs) {
        $methodName = $proxyMethod.getName_0()
        $realMethod = [JR]::getClass($this.anyType).getMethod_2($methodName, $proxyMethod.getParameterTypes_0())
        if ((-not $realMethod.isAccessible_0())) {
            $realMethod.setAccessible_1($true)
        }
        return $proxyMethod.invoke_2($this.anyType, $proxyArgs)
        return $null
    }
}


