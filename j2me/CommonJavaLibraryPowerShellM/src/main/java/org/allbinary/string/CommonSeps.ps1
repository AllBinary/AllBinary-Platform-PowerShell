# Generated Code Do Not Modify
# package org.allbinary.string

class CommonSeps : JObject {
    [object] $NEW_LINE = $null
    [object] $SEMICOLON = $null
    [object] $EQUALS = $null
    [object] $SPACE = $null
    [object] $COMMA = $null
    [object] $COLON = $null
    [object] $PERIOD = $null
    [object] $UNDERSCORE = $null
    [object] $COLON_SEP = $null
    [object] $COMMA_SEP = $null
    [object] $PARENTHESIS_OPEN = $null
    [object] $PARENTHESIS_CLOSE = $null
    [object] $BRACE_OPEN = $null
    [object] $BRACE_CLOSE = $null
    [object] $BRACKET_OPEN = $null
    [object] $BRACKET_CLOSE = $null
    [object] $DASH = $null
    [object] $PERCENT = $null
    [object] $AMPERSAND = $null
    [object] $FORWARD_SLASH = $null
    [object] $BACK_SLASH = $null
    [object] $QUESTION = $null
    [object] $QUOTE = $null
    [object] $QUOTE_END = $null
    [object] $COMMENT = $null
    [object] $INDENT = $null
    static [object] $instance = $null

    static CommonSeps() {
        [CommonSeps]::instance = [CommonSeps]::new().jinit_CommonSeps_0()
    }

    [void] initFields_CommonSeps() {
        $this.NEW_LINE = "`n"
        $this.SEMICOLON = ';'
        $this.EQUALS = '='
        $this.SPACE = ' '
        $this.COMMA = ','
        $this.COLON = ':'
        $this.PERIOD = '.'
        $this.UNDERSCORE = '_'
        $this.COLON_SEP = [StringMaker]::new().jinit_StringMaker_0().append_1($this.COLON).append_1($this.SPACE).toString_0()
        $this.COMMA_SEP = [StringMaker]::new().jinit_StringMaker_0().append_1($this.COMMA).append_1($this.SPACE).toString_0()
        $this.PARENTHESIS_OPEN = '('
        $this.PARENTHESIS_CLOSE = ')'
        $this.BRACE_OPEN = '{'
        $this.BRACE_CLOSE = '}'
        $this.BRACKET_OPEN = '['
        $this.BRACKET_CLOSE = ']'
        $this.DASH = '-'
        $this.PERCENT = '%'
        $this.AMPERSAND = '&'
        $this.FORWARD_SLASH = '/'
        $this.BACK_SLASH = "\"
        $this.QUESTION = '?'
        $this.QUOTE = "`""
        $this.QUOTE_END = "`","
        $this.COMMENT = '//'
        $this.INDENT = '    '
    }

    [object] jinit_CommonSeps_0() {
        $this.jinit_JObject_0()
        $this.initFields_CommonSeps()
        return $this
    }
    static [object] getInstance_0() {
        return [CommonSeps]::instance
        return $null
    }
}


