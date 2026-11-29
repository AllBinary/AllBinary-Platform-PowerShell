# Generated Code Do Not Modify
# package org.allbinary.graphics.threed

class SWTJOGLProcessor : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $glHolder = $null
    static [object] $instance = $null

    static SWTJOGLProcessor() {
        [SWTJOGLProcessor]::instance = [SWTJOGLProcessor]::new().jinit_SWTJOGLProcessor_0()
    }

    [void] initFields_SWTJOGLProcessor() {
        $this.glHolder = [SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1]::new().jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0()
    }

    [object] jinit_SWTJOGLProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_SWTJOGLProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [SWTJOGLProcessor]::instance
        return $null
    }
    [void] init_2($display, $comp) {
    }
    [object] isHolderCreated_0() {
        return $this.glHolder.isCreated
        return $null
    }
    [void] setRenderer_1($renderer) {
    }
    [object] isJOGL_0() {
        return $false
        return $null
    }
    [void] createSurface_0() {
    }
    [void] onSurfaceCreated_0() {
    }
    [void] onSurfaceChangedForEvent_1($event_) {
    }
    [void] onSurfaceChanged_0() {
    }
    [void] onSurfaceChangedWH_2($width, $height) {
    }
    [void] addListener_0() {
    }
    [void] addListeners_1($midlet) {
    }
    [void] run_0() {
    }
    [void] clear_0() {
    }
    [void] setCustom_3($width, $height, $ratio) {
    }
    [void] setRatioProcessor_1($ratioProcessor) {
    }
    [object] charWidth_2($font, $ch) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] charsWidth_4($font, $ch, $offset, $length) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] stringWidth_2($font, $str) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] substringWidth_4($font, $str, $offset, $len) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}

class SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 : GLHolder {

    [void] initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1() {
    }
        [object] jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0() {
            $this.jinit_GLHolder_0()
            $this.initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1()
            return $this
        }
        [void] run_1($renderer) {
        }
}


