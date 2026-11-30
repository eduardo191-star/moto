.class public abstract Ljava/util/logging/Formatter;
.super Ljava/lang/Object;
.source "Formatter.java"


# direct methods
.method protected constructor whitelist test-api <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method


# virtual methods
.method public abstract whitelist test-api format(Ljava/util/logging/LogRecord;)Ljava/lang/String;
.end method

.method public declared-synchronized whitelist test-api formatMessage(Ljava/util/logging/LogRecord;)Ljava/lang/String;
    .registers 6
    .param p1, "record"    # Ljava/util/logging/LogRecord;

    monitor-enter p0

    .line 114
    :try_start_1
    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 115
    .local v0, "format":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getResourceBundle()Ljava/util/ResourceBundle;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_15

    .line 116
    .local v1, "catalog":Ljava/util/ResourceBundle;
    if-eqz v1, :cond_1e

    .line 118
    :try_start_b
    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_13
    .catch Ljava/util/MissingResourceException; {:try_start_b .. :try_end_13} :catch_17
    .catchall {:try_start_b .. :try_end_13} :catchall_15

    move-object v0, v2

    .line 122
    goto :goto_1e

    .line 113
    .end local v0    # "format":Ljava/lang/String;
    .end local v1    # "catalog":Ljava/util/ResourceBundle;
    .end local p0    # "this":Ljava/util/logging/Formatter;
    .end local p1    # "record":Ljava/util/logging/LogRecord;
    :catchall_15
    move-exception p1

    goto :goto_58

    .line 119
    .restart local v0    # "format":Ljava/lang/String;
    .restart local v1    # "catalog":Ljava/util/ResourceBundle;
    .restart local p1    # "record":Ljava/util/logging/LogRecord;
    :catch_17
    move-exception v2

    nop

    .line 121
    .local v2, "ex":Ljava/util/MissingResourceException;
    :try_start_19
    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getMessage()Ljava/lang/String;

    move-result-object v3
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_15

    move-object v0, v3

    .line 126
    .end local v2    # "ex":Ljava/util/MissingResourceException;
    :cond_1e
    :goto_1e
    :try_start_1e
    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getParameters()[Ljava/lang/Object;

    move-result-object v2

    .line 127
    .local v2, "parameters":[Ljava/lang/Object;
    if-eqz v2, :cond_27

    array-length v3, v2

    if-nez v3, :cond_28

    :cond_27
    goto :goto_53

    .line 136
    :cond_28
    const-string v3, "{0"

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_4d

    const-string v3, "{1"

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_4d

    const-string v3, "{2"

    .line 137
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_48

    const-string v3, "{3"

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_46} :catch_4b
    .catchall {:try_start_1e .. :try_end_46} :catchall_15

    if-ltz v3, :cond_49

    :cond_48
    goto :goto_4d

    .line 140
    :cond_49
    monitor-exit p0

    return-object v0

    .line 142
    .end local v2    # "parameters":[Ljava/lang/Object;
    :catch_4b
    move-exception v2

    goto :goto_55

    .line 138
    .restart local v2    # "parameters":[Ljava/lang/Object;
    :cond_4d
    :goto_4d
    :try_start_4d
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_51} :catch_4b
    .catchall {:try_start_4d .. :try_end_51} :catchall_15

    monitor-exit p0

    return-object v3

    .line 129
    :goto_53
    monitor-exit p0

    return-object v0

    .line 142
    .end local v2    # "parameters":[Ljava/lang/Object;
    :goto_55
    nop

    .line 144
    .local v2, "ex":Ljava/lang/Exception;
    monitor-exit p0

    return-object v0

    .line 113
    .end local v0    # "format":Ljava/lang/String;
    .end local v1    # "catalog":Ljava/util/ResourceBundle;
    .end local v2    # "ex":Ljava/lang/Exception;
    .end local p1    # "record":Ljava/util/logging/LogRecord;
    :goto_58
    :try_start_58
    monitor-exit p0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_15

    throw p1
.end method

.method public whitelist test-api getHead(Ljava/util/logging/Handler;)Ljava/lang/String;
    .registers 3
    .param p1, "h"    # Ljava/util/logging/Handler;

    .line 75
    const-string v0, ""

    return-object v0
.end method

.method public whitelist test-api getTail(Ljava/util/logging/Handler;)Ljava/lang/String;
    .registers 3
    .param p1, "h"    # Ljava/util/logging/Handler;

    .line 88
    const-string v0, ""

    return-object v0
.end method
