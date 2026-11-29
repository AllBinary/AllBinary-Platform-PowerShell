# Generated Code Do Not Modify
# package org.allbinary.device

class NullGL10 : JObject {
    static [string] $jinterfaces = ' GL10 '
    static [object] $NULL_GL10 = $null

    static NullGL10() {
        [NullGL10]::NULL_GL10 = [NullGL10]::new().jinit_NullGL10_0()
    }

    [void] initFields_NullGL10() {
    }

    [object] jinit_NullGL10_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullGL10()
        return $this
    }
    [void] glActiveTexture_1($texture) {
        return
    }
    [void] glAlphaFunc_2($func, $ref) {
        return
    }
    [void] glBindTexture_2($target, $texture) {
        return
    }
    [void] glBlendFunc_2($sfactor, $dfactor) {
        return
    }
    [void] glClear_1($mask) {
        return
    }
    [void] glClearColor_4($red, $green, $blue, $alpha) {
        return
    }
    [void] glClearDepthf_1($depth) {
        return
    }
    [void] glClearStencil_1($s) {
        return
    }
    [void] glClientActiveTexture_1($texture) {
        return
    }
    [void] glColor4f_4($red, $green, $blue, $alpha) {
        return
    }
    [void] glColorMask_4($red, $green, $blue, $alpha) {
        return
    }
    [void] glColorPointer_4($size, $type, $stride, $pointer) {
        return
    }
    [void] glCompressedTexImage2D_8($target, $level, $internalformat, $width, $height, $border, $imageSize, $data) {
        return
    }
    [void] glCompressedTexSubImage2D_9($target, $level, $xoffset, $yoffset, $width, $height, $format, $imageSize, $data) {
        return
    }
    [void] glCopyTexImage2D_8($target, $level, $internalformat, $x, $y, $width, $height, $border) {
        return
    }
    [void] glCopyTexSubImage2D_8($target, $level, $xoffset, $yoffset, $x, $y, $width, $height) {
        return
    }
    [void] glCullFace_1($mode) {
        return
    }
    [void] glDeleteTextures_3($n, $textures, $offset) {
        return
    }
    [void] glDeleteTextures_2($n, $textures) {
        return
    }
    [void] glDepthFunc_1($func) {
        return
    }
    [void] glDepthMask_1($flag) {
        return
    }
    [void] glDepthRangef_2($zNear, $zFar) {
        return
    }
    [void] glDisable_1($cap) {
        return
    }
    [void] glDisableClientState_1($array) {
        return
    }
    [void] glDrawArrays_3($mode, $first, $count) {
        return
    }
    [void] glDrawElements_4($mode, $count, $type, $indices) {
        return
    }
    [void] glEnable_1($cap) {
        return
    }
    [void] glEnableClientState_1($array) {
        return
    }
    [void] glFinish_0() {
        return
    }
    [void] glFlush_0() {
        return
    }
    [void] glFogf_2($pname, $param) {
        return
    }
    [void] glFogfv_3($pname, $params, $offset) {
        return
    }
    [void] glFogfv_2($pname, $params) {
        return
    }
    [void] glFrontFace_1($mode) {
        return
    }
    [void] glFrustumf_6($left, $right, $bottom, $top, $zNear, $zFar) {
        return
    }
    [void] glGenTextures_3($n, $textures, $offset) {
        return
    }
    [void] glGenTextures_2($n, $textures) {
        return
    }
    [object] glGetError_0() {
        return 0
        return $null
    }
    [void] glGetIntegerv_3($pname, $params, $offset) {
        return
    }
    [void] glGetIntegerv_2($pname, $params) {
        return
    }
    [object] glGetString_1($name) {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [void] glHint_2($target, $mode) {
        return
    }
    [void] glLightModelf_2($pname, $param) {
        return
    }
    [void] glLightModelfv_3($pname, $params, $offset) {
        return
    }
    [void] glLightModelfv_2($pname, $params) {
        return
    }
    [void] glLightf_3($light, $pname, $param) {
        return
    }
    [void] glLightfv_4($light, $pname, $params, $offset) {
        return
    }
    [void] glLightfv_3($light, $pname, $params) {
        return
    }
    [void] glLineWidth_1($width) {
        return
    }
    [void] glLoadIdentity_0() {
        return
    }
    [void] glLoadMatrixf_2($m, $offset) {
        return
    }
    [void] glLoadMatrixf_1($m) {
        return
    }
    [void] glLogicOp_1($opcode) {
        return
    }
    [void] glMaterialf_3($face, $pname, $param) {
        return
    }
    [void] glMaterialfv_4($face, $pname, $params, $offset) {
        return
    }
    [void] glMaterialfv_3($face, $pname, $params) {
        return
    }
    [void] glMatrixMode_1($mode) {
        return
    }
    [void] glMultMatrixf_2($m, $offset) {
        return
    }
    [void] glMultMatrixf_1($m) {
        return
    }
    [void] glMultiTexCoord4f_5($target, $s, $t, $r, $q) {
        return
    }
    [void] glNormal3f_3($nx, $ny, $nz) {
        return
    }
    [void] glNormalPointer_3($type, $stride, $pointer) {
        return
    }
    [void] glOrthof_6($left, $right, $bottom, $top, $zNear, $zFar) {
        return
    }
    [void] glPixelStorei_2($pname, $param) {
        return
    }
    [void] glPointSize_1($size) {
        return
    }
    [void] glPolygonOffset_2($factor, $units) {
        return
    }
    [void] glPopMatrix_0() {
        return
    }
    [void] glPushMatrix_0() {
        return
    }
    [void] glReadPixels_7($x, $y, $width, $height, $format, $type, $pixels) {
        return
    }
    [void] glRotatef_4($angle, $x, $y, $z) {
        return
    }
    [void] glRotatex_4($angle, $x, $y, $z) {
        return
    }
    [void] glSampleCoverage_2($value, $invert) {
        return
    }
    [void] glScalef_3($x, $y, $z) {
        return
    }
    [void] glScalex_3($x, $y, $z) {
        return
    }
    [void] glScissor_4($x, $y, $width, $height) {
        return
    }
    [void] glShadeModel_1($mode) {
        return
    }
    [void] glStencilFunc_3($func, $ref, $mask) {
        return
    }
    [void] glStencilMask_1($mask) {
        return
    }
    [void] glStencilOp_3($fail, $zfail, $zpass) {
        return
    }
    [void] glTexCoordPointer_4($size, $type, $stride, $pointer) {
        return
    }
    [void] glTexEnvf_3($target, $pname, $param) {
        return
    }
    [void] glTexEnvfv_4($target, $pname, $params, $offset) {
        return
    }
    [void] glTexEnvfv_3($target, $pname, $params) {
        return
    }
    [void] glTexImage2D_9($target, $level, $internalformat, $width, $height, $border, $format, $type, $pixels) {
        return
    }
    [void] glTexParameterf_3($target, $pname, $param) {
        return
    }
    [void] glTexParameteri_3($target, $pname, $param) {
        return
    }
    [void] glTexSubImage2D_9($target, $level, $xoffset, $yoffset, $width, $height, $format, $type, $pixels) {
        return
    }
    [void] glTranslatef_3($x, $y, $z) {
        return
    }
    [void] glVertexPointer_4($size, $type, $stride, $pointer) {
        return
    }
    [void] glViewport_4($x, $y, $width, $height) {
        return
    }
    [void] glBegin_1($i) {
        return
    }
    [void] glEnd_0() {
        return
    }
    [void] glVertex3f_3($f, $f2, $f3) {
        return
    }
    [void] glPolygonMode_2($i, $i1) {
        return
    }
}


