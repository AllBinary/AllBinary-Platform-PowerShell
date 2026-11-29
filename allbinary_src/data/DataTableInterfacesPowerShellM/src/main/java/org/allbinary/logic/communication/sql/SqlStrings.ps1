# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class SqlStrings : JObject {
    [object] $CREATE_DATABASE = $null
    [object] $DROP_TABLE = $null
    [object] $CREATE_TABLE = $null
    [object] $START = $null
    [object] $SELECT = $null
    [object] $FROM = $null
    [object] $SELECT_ALL = $null
    [object] $WHERE = $null
    [object] $AND = $null
    [object] $UPDATE = $null
    [object] $SET = $null
    [object] $SELECT_ALL_FROM = $null
    [object] $DELETE = $null
    [object] $LIKE_QUOTE = $null
    [object] $INSERT_INTO = $null
    [object] $VALUES = $null
    [object] $ORDER_BY = $null
    [object] $COUNT = $null
    [object] $ASC = $null
    [object] $DESC = $null
    [object] $PRIMARY_KEY = $null
    [object] $END = $null
    [object] $EQUAL_QUOTE = $null
    [object] $CLOSE_QUOTE = $null
    [object] $EQUAL_QUOTE_NO_SPACE = $null
    [object] $ESCAPE = $null
    [object] $DOUBLE_ESCAPE = $null
    [object] $MORE_THAN_QUOTE = $null
    [object] $LESS_THAN_QUOTE = $null
    [object] $SINGLE_QUOTE_COMMA_SEP = $null
    [object] $ID = $null
    [object] $SQL_STATEMENT_LABEL = $null
    [object] $COLUMN_VALUE = $null
    [object] $CREATE_RETURN = $null
    [object] $FIELD_VALUE = $null
    static [object] $instance = $null

    static SqlStrings() {
        [SqlStrings]::instance = [SqlStrings]::new().jinit_SqlStrings_0()
    }

    [void] initFields_SqlStrings() {
        $this.CREATE_DATABASE = 'CREATE DATABASE '
        $this.DROP_TABLE = 'DROP TABLE '
        $this.CREATE_TABLE = 'CREATE TABLE '
        $this.START = ' ('
        $this.SELECT = 'SELECT '
        $this.FROM = ' FROM '
        $this.SELECT_ALL = 'SELECT *'
        $this.WHERE = ' WHERE '
        $this.AND = ' AND '
        $this.UPDATE = 'UPDATE '
        $this.SET = ' SET '
        $this.SELECT_ALL_FROM = ($this.SELECT_ALL + $this.FROM)
        $this.DELETE = 'DELETE'
        $this.LIKE_QUOTE = " LIKE `""
        $this.INSERT_INTO = 'INSERT INTO '
        $this.VALUES = ' VALUES ('''
        $this.ORDER_BY = 'ORDER BY'
        $this.COUNT = 'COUNT('
        $this.ASC = 'ASC'
        $this.DESC = 'DESC'
        $this.PRIMARY_KEY = 'PRIMARY KEY('
        $this.END = ') )'
        $this.EQUAL_QUOTE = " = `""
        $this.CLOSE_QUOTE = [CommonSeps]::getInstance_0().QUOTE
        $this.EQUAL_QUOTE_NO_SPACE = "=`""
        $this.ESCAPE = "\"
        $this.DOUBLE_ESCAPE = "\\"
        $this.MORE_THAN_QUOTE = " > `""
        $this.LESS_THAN_QUOTE = " < `""
        $this.SINGLE_QUOTE_COMMA_SEP = ''','''
        $this.ID = 'ID'
        $this.SQL_STATEMENT_LABEL = 'SQL Statement: '
        $this.COLUMN_VALUE = "`nColumn Value: "
        $this.CREATE_RETURN = ' Created Successfully'
        $this.FIELD_VALUE = "`nField Value: "
    }

    [object] jinit_SqlStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_SqlStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [SqlStrings]::instance
        return $null
    }
}


