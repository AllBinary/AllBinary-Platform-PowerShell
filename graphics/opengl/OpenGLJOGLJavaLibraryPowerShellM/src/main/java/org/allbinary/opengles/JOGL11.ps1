# Generated Code Do Not Modify
# package org.allbinary.opengles

class JOGL11 : JOGL10 {
    static [string] $jinterfaces = ' GL11 '
    [object] $gl11 = $null

    [void] initFields_JOGL11() {
    }
    [object] jinit_JOGL11_1($gl) {
        $this.jinit_JOGL11_2($gl, $gl)
        return $this
    }
    [object] jinit_JOGL11_2($gl, $gl2) {
        $this.jinit_JOGL10_2($gl, $gl2)
        $this.initFields_JOGL11()
        $this.gl11 = $this.getJOGLGL_0()
        return $this
    }
    [void] glBindBuffer_2($target_l, $buffer) {
        $this.gl11.glBindBuffer_2($target_l, $buffer)
    }
    [void] glBufferData_4($target_l, $size, $data, $usage) {
        $this.gl11.glBufferData_4($target_l, $size, $data, $usage)
    }
    [void] glBufferSubData_4($target_l, $offset, $size, $data) {
        $this.gl11.glBufferSubData_4($target_l, $offset, $size, $data)
    }
    [void] glClipPlanef_3($plane, $equation, $offset) {
        $this.gl11.glClipPlanef_3($plane, $equation, $offset)
    }
    [void] glClipPlanef_2($plane, $equation) {
        $this.gl11.glClipPlanef_2($plane, $equation)
    }
    [void] glColor4ub_4($red_l, $green_l, $blue_l, $alpha_l) {
        $this.gl11.glColor4ub_4($red_l, $green_l, $blue_l, $alpha_l)
    }
    [void] glColorPointer_4($size, $type, $stride, $offset) {
        $this.gl11.glColorPointer_4($size, $type, $stride, $offset)
    }
    [void] glDeleteBuffers_3($n, $buffers, $offset) {
        $this.gl11.glDeleteBuffers_3($n, $buffers, $offset)
    }
    [void] glDeleteBuffers_2($n, $buffers) {
        $this.gl11.glDeleteBuffers_2($n, $buffers)
    }
    [void] glDrawElements_4($mode, $count, $type, $offset) {
        $this.gl11.glDrawElements_4($mode, $count, $type, $offset)
    }
    [void] glGenBuffers_3($n, $buffers, $offset) {
        $this.gl11.glGenBuffers_3($n, $buffers, $offset)
    }
    [void] glGenBuffers_2($n, $buffers) {
        $this.gl11.glGenBuffers_2($n, $buffers)
    }
    [void] glGetBufferParameteriv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl11.glGetBufferParameteriv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glGetBufferParameteriv_3($target_l, $pname_l, $params_l) {
        $this.gl11.glGetBufferParameteriv_3($target_l, $pname_l, $params_l)
    }
    [void] glGetClipPlanef_3($pname_l, $eqn, $offset) {
        $this.gl11.glGetClipPlanef_3($pname_l, $eqn, $offset)
    }
    [void] glGetClipPlanef_2($pname_l, $eqn) {
        $this.gl11.glGetClipPlanef_2($pname_l, $eqn)
    }
    [void] glGetFloatv_3($pname_l, $params_l, $offset) {
        $this.gl11.glGetFloatv_3($pname_l, $params_l, $offset)
    }
    [void] glGetFloatv_2($pname_l, $params_l) {
        $this.gl11.glGetFloatv_2($pname_l, $params_l)
    }
    [void] glGetLightfv_4($light_l, $pname_l, $params_l, $offset) {
        $this.gl11.glGetLightfv_4($light_l, $pname_l, $params_l, $offset)
    }
    [void] glGetLightfv_3($light_l, $pname_l, $params_l) {
        $this.gl11.glGetLightfv_3($light_l, $pname_l, $params_l)
    }
    [void] glGetMaterialfv_4($face_l, $pname_l, $params_l, $offset) {
        $this.gl11.glGetMaterialfv_4($face_l, $pname_l, $params_l, $offset)
    }
    [void] glGetMaterialfv_3($face_l, $pname_l, $params_l) {
        $this.gl11.glGetMaterialfv_3($face_l, $pname_l, $params_l)
    }
    [void] glGetTexEnviv_4($env, $pname_l, $params_l, $offset) {
        $this.gl11.glGetTexEnviv_4($env, $pname_l, $params_l, $offset)
    }
    [void] glGetTexEnviv_3($env, $pname_l, $params_l) {
        $this.gl11.glGetTexEnviv_3($env, $pname_l, $params_l)
    }
    [void] glGetTexParameterfv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl11.glGetTexParameterfv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glGetTexParameterfv_3($target_l, $pname_l, $params_l) {
        $this.gl11.glGetTexParameterfv_3($target_l, $pname_l, $params_l)
    }
    [void] glGetTexParameteriv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl11.glGetTexParameteriv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glGetTexParameteriv_3($target_l, $pname_l, $params_l) {
        $this.gl11.glGetTexParameteriv_3($target_l, $pname_l, $params_l)
    }
    [object] glIsBuffer_1($buffer) {
        return $this.gl11.glIsBuffer_1($buffer)
        return $null
    }
    [object] glIsEnabled_1($cap) {
        return $this.gl11.glIsEnabled_1($cap)
        return $null
    }
    [object] glIsTexture_1($texture) {
        return $this.gl11.glIsTexture_1($texture)
        return $null
    }
    [void] glNormalPointer_3($type, $stride, $offset) {
        $this.gl11.glNormalPointer_3($type, $stride, $offset)
    }
    [void] glPointParameterf_2($pname_l, $param_l) {
        $this.gl11.glPointParameterf_2($pname_l, $param_l)
    }
    [void] glPointParameterfv_3($pname_l, $params_l, $offset) {
        $this.gl11.glPointParameterfv_3($pname_l, $params_l, $offset)
    }
    [void] glPointParameterfv_2($pname_l, $params_l) {
        $this.gl11.glPointParameterfv_2($pname_l, $params_l)
    }
    [void] glTexCoordPointer_4($size, $type, $stride, $offset) {
        $this.gl11.glTexCoordPointer_4($size, $type, $stride, $offset)
    }
    [void] glTexEnvi_3($target_l, $pname_l, $param_l) {
        $this.gl11.glTexEnvi_3($target_l, $pname_l, $param_l)
    }
    [void] glTexEnviv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl11.glTexEnviv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glTexEnviv_3($target_l, $pname_l, $params_l) {
        $this.gl11.glTexEnviv_3($target_l, $pname_l, $params_l)
    }
    [void] glTexParameterfv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl11.glTexParameterfv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glTexParameterfv_3($target_l, $pname_l, $params_l) {
        $this.gl11.glTexParameterfv_3($target_l, $pname_l, $params_l)
    }
    [void] glTexParameteri_3($target_l, $pname_l, $param_l) {
        $this.gl11.glTexParameteri_3($target_l, $pname_l, $param_l)
    }
    [void] glTexParameteriv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl11.glTexParameteriv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glTexParameteriv_3($target_l, $pname_l, $params_l) {
        $this.gl11.glTexParameteriv_3($target_l, $pname_l, $params_l)
    }
    [void] glTexParameterxv_4($target_l, $pname_l, $params_l, $offset) {
        $this.gl11.glTexParameteriv_4($target_l, $pname_l, $params_l, $offset)
    }
    [void] glVertexPointer_4($size, $type, $stride, $offset) {
        $this.gl11.glVertexPointer_4($size, $type, $stride, $offset)
    }
}


