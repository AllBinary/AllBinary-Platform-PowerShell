# Generated Code Do Not Modify
# package org.allbinary.opengles

class JOGL10 : JObject {
    static [string] $jinterfaces = ' GL10 '
    [object] $RED = $null
    [object] $GREEN = $null
    [object] $BLUE = $null
    [object] $ALPHA = $null
    [object] $PNAME = $null
    [object] $_PNAME = $null
    [object] $PARAM = $null
    [object] $PARAMS = $null
    [object] $LIGHT = $null
    [object] $FACE = $null
    [object] $TARGET = $null
    [object] $gl10 = $null
    [object] $glu = $null
    [object] $GL_LINE = 0
    [object] $GL_QUAD_STRIP = 0

    [void] initFields_JOGL10() {
        $this.RED = 'red: '
        $this.GREEN = ' green: '
        $this.BLUE = ' blue: '
        $this.ALPHA = ' alpha: '
        $this.PNAME = 'pname: '
        $this._PNAME = ' pname: '
        $this.PARAM = ' param: '
        $this.PARAMS = ' params: '
        $this.LIGHT = 'light: '
        $this.FACE = 'face: '
        $this.TARGET = 'target: '
    }
    [object] jinit_JOGL10_2($gl, $gl2) {
        $this.jinit_JObject_0()
        $this.initFields_JOGL10()
        $this.gl10 = $gl2
        $this.glu = [GLU]::createGLU_1($this.gl10)
        $this.GL_LINE = [GL2]::GL_LINE
        $this.GL_QUAD_STRIP = [GL2]::GL_QUAD_STRIP
        return $this
    }
    [object] getJOGLGL_0() {
        return $this.gl10
        return $null
    }
    [void] glActiveTexture_1($texture) {
        $this.gl10.glActiveTexture_1($texture)
    }
    [void] glAlphaFunc_2($func, $ref) {
        $this.gl10.glAlphaFunc_2($func, $ref)
    }
    [void] glBindTexture_2($target_l, $texture) {
        $this.gl10.glBindTexture_2($target_l, $texture)
    }
    [void] glBlendFunc_2($sfactor, $dfactor) {
        $this.gl10.glBlendFunc_2($sfactor, $dfactor)
    }
    [void] glClear_1($mask) {
        $this.gl10.glClear_1($mask)
    }
    [void] glClearColor_4($red_l, $green_l, $blue_l, $alpha_l) {
        $this.gl10.glClearColor_4($red_l, $green_l, $blue_l, $alpha_l)
    }
    [void] glClearDepthf_1($depth) {
        $this.gl10.glClearDepthf_1($depth)
    }
    [void] glClearStencil_1($s) {
        $this.gl10.glClearStencil_1($s)
    }
    [void] glClientActiveTexture_1($texture) {
        $this.gl10.glClientActiveTexture_1($texture)
    }
    [void] glColor4f_4($red_l, $green_l, $blue_l, $alpha_l) {
        $this.gl10.glColor4f_4($red_l, $green_l, $blue_l, $alpha_l)
    }
    [void] glColorMask_4($red_l, $green_l, $blue_l, $alpha_l) {
        $this.gl10.glColorMask_4($red_l, $green_l, $blue_l, $alpha_l)
    }
    [void] glColorPointer_4($size, $type, $stride, $pointer) {
        $this.gl10.glColorPointer_4($size, $type, $stride, $pointer)
    }
    [void] glCompressedTexImage2D_8($target_l, $level, $internalformat, $width, $height, $border, $imageSize, $data) {
        $this.gl10.glCompressedTexImage2D_8($target_l, $level, $internalformat, $width, $height, $border, $imageSize, $data)
    }
    [void] glCompressedTexSubImage2D_9($target_l, $level, $xoffset, $yoffset, $width, $height, $format, $imageSize, $data) {
        $this.gl10.glCompressedTexSubImage2D_9($target_l, $level, $xoffset, $yoffset, $width, $height, $format, $imageSize, $data)
    }
    [void] glCopyTexImage2D_8($target_l, $level, $internalformat, $x, $y, $width, $height, $border) {
        $this.gl10.glCopyTexImage2D_8($target_l, $level, $internalformat, $x, $y, $width, $height, $border)
    }
    [void] glCopyTexSubImage2D_8($target_l, $level, $xoffset, $yoffset, $x, $y, $width, $height) {
        $this.gl10.glCopyTexSubImage2D_8($target_l, $level, $xoffset, $yoffset, $x, $y, $width, $height)
    }
    [void] glCullFace_1($mode) {
        $this.gl10.glCullFace_1($mode)
    }
    [void] glDeleteTextures_3($n, $textures, $offset) {
        $this.gl10.glDeleteTextures_3($n, $textures, $offset)
    }
    [void] glDeleteTextures_2($n, $textures) {
        $this.gl10.glDeleteTextures_2($n, $textures)
    }
    [void] glDepthFunc_1($func) {
        $this.gl10.glDepthFunc_1($func)
    }
    [void] glDepthMask_1($flag) {
        $this.gl10.glDepthMask_1($flag)
    }
    [void] glDepthRangef_2($zNear, $zFar) {
        $this.gl10.glDepthRangef_2($zNear, $zFar)
    }
    [void] glDisable_1($cap) {
        $this.gl10.glDisable_1($cap)
    }
    [void] glDisableClientState_1($array) {
        $this.gl10.glDisableClientState_1($array)
    }
    [void] glDrawArrays_3($mode, $first, $count) {
        $this.gl10.glDrawArrays_3($mode, $first, $count)
    }
    [void] glDrawElements_4($mode, $count, $type, $indices) {
        $this.gl10.glDrawElements_4($mode, $count, $type, $indices)
    }
    [void] glEnable_1($cap) {
        $this.gl10.glEnable_1($cap)
    }
    [void] glEnableClientState_1($array) {
        $this.gl10.glEnableClientState_1($array)
    }
    [void] glFinish_0() {
        $this.gl10.glFinish_0()
    }
    [void] glFlush_0() {
        $this.gl10.glFlush_0()
    }
    [void] glFogf_2($pname_l, $param_l) {
        $this.gl10.glFogf_2($pname_l, $param_l)
    }
    [void] glFogfv_3($pname_l, $params_l, $offset) {
        $this.gl10.glFogfv_3($pname_l, $params_l, $offset)
    }
    [void] glFogfv_2($pname_l, $params_l) {
        $this.gl10.glFogfv_2($pname_l, $params_l)
    }
    [void] glFrontFace_1($mode) {
        $this.gl10.glFrontFace_1($mode)
    }
    [void] glFrustumf_6($left, $right, $bottom, $top, $zNear, $zFar) {
        $this.gl10.glFrustumf_6($left, $right, $bottom, $top, $zNear, $zFar)
    }
    [void] glGenTextures_3($n, $textures, $offset) {
        $this.gl10.glGenTextures_3($n, $textures, $offset)
    }
    [void] glGenTextures_2($n, $textures) {
        $this.gl10.glGenTextures_2($n, $textures)
    }
    [object] glGetError_0() {
        return $this.gl10.glGetError_0()
        return $null
    }
    [void] glGetIntegerv_3($pname_l, $params_l, $offset) {
        $this.gl10.glGetIntegerv_3($pname_l, $params_l, $offset)
    }
    [void] glGetIntegerv_2($pname_l, $params_l) {
        $this.gl10.glGetIntegerv_2($pname_l, $params_l)
    }
    [object] glGetString_1($name) {
        return $this.gl10.glGetString_1($name)
        return $null
    }
    [void] glHint_2($target_l, $mode) {
        $this.gl10.glHint_2($target_l, $mode)
    }
    [void] glLightModelf_2($pname_l, $param_l) {
        $this.gl10.glLightModelf_2($pname_l, $param_l)
    }
    [void] glLightModelfv_3($pname_l, $params_l, $offset) {
        $this.gl10.glLightModelfv_3($pname_l, $params_l, $offset)
    }
    [void] glLightModelfv_2($pname_l, $params_l) {
        $this.gl10.glLightModelfv_2($pname_l, $params_l)
    }
    [void] glLightf_3($light_l, $pname_l, $param_l) {
        $this.gl10.glLightf_3($light_l, $pname_l, $param_l)
    }
    [void] glLightfv_4($light_l, $pname_l, $params_l, $offset) {
        $this.gl10.glLightfv_4($light_l, $pname_l, $params_l, $offset)
    }
    [void] glLightfv_3($light_l, $pname_l, $params_l) {
        $this.gl10.glLightfv_3($light_l, $pname_l, $params_l)
    }
    [void] glLineWidth_1($width) {
        $this.gl10.glLineWidth_1($width)
    }
    [void] glLoadIdentity_0() {
        $this.gl10.glLoadIdentity_0()
    }
    [void] glLoadMatrixf_2($m, $offset) {
        $this.gl10.glLoadMatrixf_2($m, $offset)
    }
    [void] glLoadMatrixf_1($m) {
        $this.gl10.glLoadMatrixf_1($m)
    }
    [void] glLogicOp_1($opcode) {
        $this.gl10.glLogicOp_1($opcode)
    }
    [void] glMaterialf_3($face_l, $pname_l, $param_l) {
        $this.gl10.glMaterialf_3($face_l, $pname_l, $param_l)
    }
    [void] glMaterialfv_4($face_l, $pname_l, $params_l, $offset) {
        $this.gl10.glMaterialfv_4($face_l, $pname_l, $params_l, $offset)
    }
    [void] glMaterialfv_3($face_l, $pname_l, $params_l) {
        $this.gl10.glMaterialfv_3($face_l, $pname_l, $params_l)
    }
    [void] glMatrixMode_1($mode) {
        $this.gl10.glMatrixMode_1($mode)
    }
    [void] glMultMatrixf_2($m, $offset) {
        $this.gl10.glMultMatrixf_2($m, $offset)
    }
    [void] glMultMatrixf_1($m) {
        $this.gl10.glMultMatrixf_1($m)
    }
    [void] glMultiTexCoord4f_5($target_l, $s, $t, $r, $q) {
        $this.gl10.glMultiTexCoord4f_5($target_l, $s, $t, $r, $q)
    }
    [void] glNormal3f_3($nx, $ny, $nz) {
        $this.gl10.glNormal3f_3($nx, $ny, $nz)
    }
    [void] glNormalPointer_3($type, $stride, $pointer) {
        $this.gl10.glNormalPointer_3($type, $stride, $pointer)
    }
    [void] glOrthof_6($left, $right, $bottom, $top, $zNear, $zFar) {
        $this.gl10.glOrthof_6($left, $right, $bottom, $top, $zNear, $zFar)
    }
    [void] glPixelStorei_2($pname_l, $param_l) {
        $this.gl10.glPixelStorei_2($pname_l, $param_l)
    }
    [void] glPointSize_1($size) {
        $this.gl10.glPointSize_1($size)
    }
    [void] glPolygonOffset_2($factor, $units) {
        $this.gl10.glPolygonOffset_2($factor, $units)
    }
    [void] glPopMatrix_0() {
        $this.gl10.glPopMatrix_0()
    }
    [void] glPushMatrix_0() {
        $this.gl10.glPushMatrix_0()
    }
    [void] glReadPixels_7($x, $y, $width, $height, $format, $type, $pixels) {
        $this.gl10.glReadPixels_7($x, $y, $width, $height, $format, $type, $pixels)
    }
    [void] glRotatef_4($angle, $x, $y, $z) {
        $this.gl10.glRotatef_4($angle, $x, $y, $z)
    }
    [void] glRotatex_4($angle, $x, $y, $z) {
        $this.gl10.glRotatef_4($angle, $x, $y, $z)
    }
    [void] glSampleCoverage_2($value, $invert) {
        $this.gl10.glSampleCoverage_2($value, $invert)
    }
    [void] glScalef_3($x, $y, $z) {
        $this.gl10.glScalef_3($x, $y, $z)
    }
    [void] glScalex_3($x, $y, $z) {
        $this.gl10.glScalef_3($x, $y, $z)
    }
    [void] glScissor_4($x, $y, $width, $height) {
        $this.gl10.glScissor_4($x, $y, $width, $height)
    }
    [void] glShadeModel_1($mode) {
        $this.gl10.glShadeModel_1($mode)
    }
    [void] glStencilFunc_3($func, $ref, $mask) {
        $this.gl10.glStencilFunc_3($func, $ref, $mask)
    }
    [void] glStencilMask_1($mask) {
        $this.gl10.glStencilMask_1($mask)
    }
    [void] glStencilOp_3($fail, $zfail, $zpass) {
        $this.gl10.glStencilOp_3($fail, $zfail, $zpass)
    }
    [void] glTexCoordPointer_4($size, $type, $stride, $pointer) {
        $this.gl10.glTexCoordPointer_4($size, $type, $stride, $pointer)
    }
    [void] glTexEnvf_3($target_l, $pname_l, $param_l) {
        $this.gl10.glTexEnvf_3($target_l, $pname_l, $param_l)
    }
    [void] glTexEnvfv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl10.glTexEnvfv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glTexEnvfv_3($target_l, $pname_l, $params_l) {
        $this.gl10.glTexEnvfv_3($target_l, $pname_l, $params_l)
    }
    [void] glTexImage2D_9($target_l, $level, $internalformat, $width, $height, $border, $format, $type, $pixels) {
        $this.gl10.glTexImage2D_9($target_l, $level, $internalformat, $width, $height, $border, $format, $type, $pixels)
    }
    [void] glTexParameterf_3($target_l, $pname_l, $param_l) {
        $this.gl10.glTexParameterf_3($target_l, $pname_l, $param_l)
    }
    [void] glTexParameteri_3($target_l, $pname_l, $param_l) {
        $this.gl10.glTexParameteri_3($target_l, $pname_l, $param_l)
    }
    [void] glTexSubImage2D_9($target_l, $level, $xoffset, $yoffset, $width, $height, $format, $type, $pixels) {
        $this.gl10.glTexSubImage2D_9($target_l, $level, $xoffset, $yoffset, $width, $height, $format, $type, $pixels)
    }
    [void] glTranslatef_3($x, $y, $z) {
        $this.gl10.glTranslatef_3($x, $y, $z)
    }
    [void] glVertexPointer_4($size, $type, $stride, $pointer) {
        $this.gl10.glVertexPointer_4($size, $type, $stride, $pointer)
    }
    [void] glViewport_4($x, $y, $width, $height) {
        $this.gl10.glViewport_4($x, $y, $width, $height)
    }
    [void] glBegin_1($i) {
        $this.gl10.glBegin_1($i)
    }
    [void] glEnd_0() {
        $this.gl10.glEnd_0()
    }
    [void] glVertex3f_3($f, $f2, $f3) {
        $this.gl10.glVertex3f_3($f, $f2, $f3)
    }
    [void] glPolygonMode_2($i, $i1) {
        $this.gl10.glPolygonMode_2($i, $i1)
    }
}


