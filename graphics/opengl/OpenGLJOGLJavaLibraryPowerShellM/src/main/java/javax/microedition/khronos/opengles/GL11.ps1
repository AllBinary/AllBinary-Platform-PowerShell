# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles

class GL11 : JObject {
    static [string] $jinterfaces = ' GL10 '
    static [object] $GL_ACTIVE_TEXTURE = 34016
    static [object] $GL_ADD_SIGNED = 34164
    static [object] $GL_ALPHA_SCALE = 3356
    static [object] $GL_ALPHA_TEST_FUNC = 3009
    static [object] $GL_ALPHA_TEST_REF = 3010
    static [object] $GL_ARRAY_BUFFER = 34962
    static [object] $GL_ARRAY_BUFFER_BINDING = 34964
    static [object] $GL_BLEND_DST = 3040
    static [object] $GL_BLEND_SRC = 3041
    static [object] $GL_BUFFER_ACCESS = 35003
    static [object] $GL_BUFFER_SIZE = 34660
    static [object] $GL_BUFFER_USAGE = 34661
    static [object] $GL_CLIENT_ACTIVE_TEXTURE = 34017
    static [object] $GL_CLIP_PLANE0 = 12288
    static [object] $GL_CLIP_PLANE1 = 12289
    static [object] $GL_CLIP_PLANE2 = 12290
    static [object] $GL_CLIP_PLANE3 = 12291
    static [object] $GL_CLIP_PLANE4 = 12292
    static [object] $GL_CLIP_PLANE5 = 12293
    static [object] $GL_COLOR_ARRAY_BUFFER_BINDING = 34968
    static [object] $GL_COLOR_ARRAY_POINTER = 32912
    static [object] $GL_COLOR_ARRAY_SIZE = 32897
    static [object] $GL_COLOR_ARRAY_STRIDE = 32899
    static [object] $GL_COLOR_ARRAY_TYPE = 32898
    static [object] $GL_COLOR_CLEAR_VALUE = 3106
    static [object] $GL_COLOR_WRITEMASK = 3107
    static [object] $GL_COMBINE = 34160
    static [object] $GL_COMBINE_ALPHA = 34162
    static [object] $GL_COMBINE_RGB = 34161
    static [object] $GL_CONSTANT = 34166
    static [object] $GL_COORD_REPLACE_OES = 34914
    static [object] $GL_CULL_FACE_MODE = 2885
    static [object] $GL_CURRENT_COLOR = 2816
    static [object] $GL_CURRENT_NORMAL = 2818
    static [object] $GL_CURRENT_TEXTURE_COORDS = 2819
    static [object] $GL_DEPTH_CLEAR_VALUE = 2931
    static [object] $GL_DEPTH_FUNC = 2932
    static [object] $GL_DEPTH_RANGE = 2928
    static [object] $GL_DEPTH_WRITEMASK = 2930
    static [object] $GL_DOT3_RGB = 34478
    static [object] $GL_DOT3_RGBA = 34479
    static [object] $GL_DYNAMIC_DRAW = 35048
    static [object] $GL_ELEMENT_ARRAY_BUFFER = 34963
    static [object] $GL_ELEMENT_ARRAY_BUFFER_BINDING = 34965
    static [object] $GL_FRONT_FACE = 2886
    static [object] $GL_GENERATE_MIPMAP = 33169
    static [object] $GL_GENERATE_MIPMAP_HINT = 33170
    static [object] $GL_INTERPOLATE = 34165
    static [object] $GL_LINE_WIDTH = 2849
    static [object] $GL_LOGIC_OP_MODE = 3056
    static [object] $GL_MATRIX_MODE = 2976
    static [object] $GL_MAX_CLIP_PLANES = 3378
    static [object] $GL_MODELVIEW_MATRIX = 2982
    static [object] $GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES = 35213
    static [object] $GL_MODELVIEW_STACK_DEPTH = 2979
    static [object] $GL_NORMAL_ARRAY_BUFFER_BINDING = 34967
    static [object] $GL_NORMAL_ARRAY_POINTER = 32911
    static [object] $GL_NORMAL_ARRAY_STRIDE = 32895
    static [object] $GL_NORMAL_ARRAY_TYPE = 32894
    static [object] $GL_OPERAND0_ALPHA = 34200
    static [object] $GL_OPERAND0_RGB = 34192
    static [object] $GL_OPERAND1_ALPHA = 34201
    static [object] $GL_OPERAND1_RGB = 34193
    static [object] $GL_OPERAND2_ALPHA = 34202
    static [object] $GL_OPERAND2_RGB = 34194
    static [object] $GL_POINT_DISTANCE_ATTENUATION = 33065
    static [object] $GL_POINT_FADE_THRESHOLD_SIZE = 33064
    static [object] $GL_POINT_SIZE = 2833
    static [object] $GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES = 35743
    static [object] $GL_POINT_SIZE_ARRAY_OES = 35740
    static [object] $GL_POINT_SIZE_ARRAY_POINTER_OES = 35212
    static [object] $GL_POINT_SIZE_ARRAY_STRIDE_OES = 35211
    static [object] $GL_POINT_SIZE_ARRAY_TYPE_OES = 35210
    static [object] $GL_POINT_SIZE_MAX = 33063
    static [object] $GL_POINT_SIZE_MIN = 33062
    static [object] $GL_POINT_SPRITE_OES = 34913
    static [object] $GL_POLYGON_OFFSET_FACTOR = 32824
    static [object] $GL_POLYGON_OFFSET_UNITS = 10752
    static [object] $GL_PREVIOUS = 34168
    static [object] $GL_PRIMARY_COLOR = 34167
    static [object] $GL_PROJECTION_MATRIX = 2983
    static [object] $GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES = 35214
    static [object] $GL_PROJECTION_STACK_DEPTH = 2980
    static [object] $GL_RGB_SCALE = 34163
    static [object] $GL_SAMPLE_BUFFERS = 32936
    static [object] $GL_SAMPLE_COVERAGE_INVERT = 32939
    static [object] $GL_SAMPLE_COVERAGE_VALUE = 32938
    static [object] $GL_SAMPLES = 32937
    static [object] $GL_SCISSOR_BOX = 3088
    static [object] $GL_SHADE_MODEL = 2900
    static [object] $GL_SRC0_ALPHA = 34184
    static [object] $GL_SRC0_RGB = 34176
    static [object] $GL_SRC1_ALPHA = 34185
    static [object] $GL_SRC1_RGB = 34177
    static [object] $GL_SRC2_ALPHA = 34186
    static [object] $GL_SRC2_RGB = 34178
    static [object] $GL_STATIC_DRAW = 35044
    static [object] $GL_STENCIL_CLEAR_VALUE = 2961
    static [object] $GL_STENCIL_FAIL = 2964
    static [object] $GL_STENCIL_FUNC = 2962
    static [object] $GL_STENCIL_PASS_DEPTH_FAIL = 2965
    static [object] $GL_STENCIL_PASS_DEPTH_PASS = 2966
    static [object] $GL_STENCIL_REF = 2967
    static [object] $GL_STENCIL_VALUE_MASK = 2963
    static [object] $GL_STENCIL_WRITEMASK = 2968
    static [object] $GL_SUBTRACT = 34023
    static [object] $GL_TEXTURE_BINDING_2D = 32873
    static [object] $GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING = 34970
    static [object] $GL_TEXTURE_COORD_ARRAY_POINTER = 32914
    static [object] $GL_TEXTURE_COORD_ARRAY_SIZE = 32904
    static [object] $GL_TEXTURE_COORD_ARRAY_STRIDE = 32906
    static [object] $GL_TEXTURE_COORD_ARRAY_TYPE = 32905
    static [object] $GL_TEXTURE_MATRIX = 2984
    static [object] $GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES = 35215
    static [object] $GL_TEXTURE_STACK_DEPTH = 2981
    static [object] $GL_VERTEX_ARRAY_BUFFER_BINDING = 34966
    static [object] $GL_VERTEX_ARRAY_POINTER = 32910
    static [object] $GL_VERTEX_ARRAY_SIZE = 32890
    static [object] $GL_VERTEX_ARRAY_STRIDE = 32892
    static [object] $GL_VERTEX_ARRAY_TYPE = 32891
    static [object] $GL_VIEWPORT = 2978
    static [object] $GL_WRITE_ONLY = 35001

    [object] jinit_GL11_0() {
        return $this
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


