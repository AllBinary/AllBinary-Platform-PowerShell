# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class SqlTypeStrings : JObject {
    [object] $CHAR_COLUMN = $null
    [object] $INT_COLUMN = $null
    [object] $MAX_SIZE = $null
    [object] $SIXTY_SIZE = $null
    [object] $NOT_NULL = $null
    [object] $ONE_SIZE = $null
    [object] $TWO_SIZE = $null
    [object] $THREE_SIZE = $null
    [object] $SIX_SIZE = $null
    [object] $ELEVEN_SIZE = $null
    [object] $TWELVE_SIZE = $null
    [object] $ONE_KB_CHAR_COLUMN = $null
    [object] $MAX_CHAR_COLUMN = $null
    [object] $MAX_CHAR_COLUMN_NOT_NULL = $null
    [object] $SIXTY_CHAR_COLUMN_NOT_NULL = $null
    [object] $ONE_CHAR_COLUMN_NOT_NULL = $null
    [object] $SIX_CHAR_COLUMN_NOT_NULL = $null
    [object] $TWELVE_CHAR_COLUMN_NOT_NULL = $null
    [object] $TWO_INT_NOT_NULL = $null
    [object] $THREE_INT_NOT_NULL = $null
    [object] $FOUR_INT_NOT_NULL = $null
    [object] $MAX_INT_NOT_NULL = $null
    [object] $MAX_INT_UNSIGNED = $null
    [object] $MAX_INT_UNSIGNED_NOT_NULL = $null
    [object] $MAX_BIG_INT_NOT_NULL = $null
    [object] $MAX_BIG_INT_UNSIGNED = $null
    [object] $MAX_BIG_INT_UNSIGNED_NOT_NULL = $null
    [object] $MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = $null
    [object] $LONG_BLOB = $null
    [object] $BLOB = $null
    [object] $BLOB_NOT_NULL = $null
    static [object] $instance = $null

    static SqlTypeStrings() {
        [SqlTypeStrings]::instance = [SqlTypeStrings]::new().jinit_SqlTypeStrings_0()
    }

    [void] initFields_SqlTypeStrings() {
        $this.CHAR_COLUMN = 'VARCHAR'
        $this.INT_COLUMN = 'VARCHAR'
        $this.MAX_SIZE = '(255)'
        $this.SIXTY_SIZE = '(60)'
        $this.NOT_NULL = 'NOT NULL'
        $this.ONE_SIZE = '(1)'
        $this.TWO_SIZE = '(2)'
        $this.THREE_SIZE = '(3)'
        $this.SIX_SIZE = '(6)'
        $this.ELEVEN_SIZE = '(11)'
        $this.TWELVE_SIZE = '(12)'
        $this.ONE_KB_CHAR_COLUMN = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.CHAR_COLUMN).append_1('(1024)').append_1([CommonSeps]::getInstance_0().COMMA_SEP).toString_0()
        $this.MAX_CHAR_COLUMN = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.CHAR_COLUMN).append_1($this.MAX_SIZE).append_1([CommonSeps]::getInstance_0().COMMA_SEP).toString_0()
        $this.MAX_CHAR_COLUMN_NOT_NULL = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.CHAR_COLUMN).append_1($this.MAX_SIZE).append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.NOT_NULL).append_1([CommonSeps]::getInstance_0().COMMA_SEP).toString_0()
        $this.SIXTY_CHAR_COLUMN_NOT_NULL = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.CHAR_COLUMN).append_1($this.SIXTY_SIZE).append_1($this.NOT_NULL).append_1([CommonSeps]::getInstance_0().COMMA_SEP).toString_0()
        $this.ONE_CHAR_COLUMN_NOT_NULL = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.CHAR_COLUMN).append_1($this.ONE_SIZE).append_1($this.NOT_NULL).append_1([CommonSeps]::getInstance_0().COMMA_SEP).toString_0()
        $this.SIX_CHAR_COLUMN_NOT_NULL = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.CHAR_COLUMN).append_1($this.SIX_SIZE).append_1($this.NOT_NULL).append_1([CommonSeps]::getInstance_0().COMMA_SEP).toString_0()
        $this.TWELVE_CHAR_COLUMN_NOT_NULL = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.CHAR_COLUMN).append_1($this.TWELVE_SIZE).append_1($this.NOT_NULL).append_1([CommonSeps]::getInstance_0().COMMA_SEP).toString_0()
        $this.TWO_INT_NOT_NULL = ' INT(2) NOT NULL, '
        $this.THREE_INT_NOT_NULL = ' INT(3) NOT NULL, '
        $this.FOUR_INT_NOT_NULL = ' INT(4) NOT NULL, '
        $this.MAX_INT_NOT_NULL = ' INT(11) NOT NULL, '
        $this.MAX_INT_UNSIGNED = ' INT(11) UNSIGNED, '
        $this.MAX_INT_UNSIGNED_NOT_NULL = ' INT(11) UNSIGNED NOT NULL, '
        $this.MAX_BIG_INT_NOT_NULL = ' BIGINT(19) NOT NULL, '
        $this.MAX_BIG_INT_UNSIGNED = ' BIGINT(19) UNSIGNED, '
        $this.MAX_BIG_INT_UNSIGNED_NOT_NULL = ' BIGINT(19) UNSIGNED NOT NULL, '
        $this.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = ' BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,'
        $this.LONG_BLOB = ' LONGBLOB, '
        $this.BLOB = ' BLOB, '
        $this.BLOB_NOT_NULL = ' BLOB NOT NULL, '
    }

    [object] jinit_SqlTypeStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_SqlTypeStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [SqlTypeStrings]::instance
        return $null
    }
}


