# Generated Code Do Not Modify
# package org.allbinary.servlet

class BlisketServletUtil : JObject {
    static [object] $instance = $null

    static BlisketServletUtil() {
        [BlisketServletUtil]::instance = [BlisketServletUtil]::new().jinit_BlisketServletUtil_0()
    }

    [void] initFields_BlisketServletUtil() {
    }

    [object] jinit_BlisketServletUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BlisketServletUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [BlisketServletUtil]::instance
        return $null
    }
    [void] init_1($request) {
        $urlGlobals = [AppUrlGlobals]::new().jinit_AppUrlGlobals_0()
        $urlGlobals.setWebappPath_1($request.getServletContext_0().getRealPath_1([AbPathData]::getInstance_0().SEPARATOR))
        [URLGLOBALS]::init_1($urlGlobals)
        [WebappClassLoaderInfo]::setLoader_1([JR]::getClass($this).getClassLoader_0())
    }
}


