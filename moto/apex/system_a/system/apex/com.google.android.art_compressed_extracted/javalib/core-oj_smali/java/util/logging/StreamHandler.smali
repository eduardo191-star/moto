.class public Ljava/util/logging/StreamHandler;
.super Ljava/util/logging/Handler;
.source "StreamHandler.java"


# instance fields
.field private greylist-max-o doneHeader:Z

.field private greylist-max-o output:Ljava/io/OutputStream;

.field private volatile greylist-max-o writer:Ljava/io/Writer;


# direct methods
.method public constructor whitelist test-api <init>()V
    .registers 2

    .line 105
    invoke-direct {p0}, Ljava/util/logging/Handler;-><init>()V

    .line 106
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/util/logging/Handler;->sealed:Z

    .line 107
    invoke-direct {p0}, Ljava/util/logging/StreamHandler;->configure()V

    .line 108
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/logging/Handler;->sealed:Z

    .line 109
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/io/OutputStream;Ljava/util/logging/Formatter;)V
    .registers 4
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "formatter"    # Ljava/util/logging/Formatter;

    .line 118
    invoke-direct {p0}, Ljava/util/logging/Handler;-><init>()V

    .line 119
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/util/logging/Handler;->sealed:Z

    .line 120
    invoke-direct {p0}, Ljava/util/logging/StreamHandler;->configure()V

    .line 121
    invoke-virtual {p0, p2}, Ljava/util/logging/Handler;->setFormatter(Ljava/util/logging/Formatter;)V

    .line 122
    invoke-virtual {p0, p1}, Ljava/util/logging/StreamHandler;->setOutputStream(Ljava/io/OutputStream;)V

    .line 123
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/logging/Handler;->sealed:Z

    .line 124
    return-void
.end method

.method private greylist-max-o configure()V
    .registers 6

    .line 84
    invoke-static {}, Ljava/util/logging/LogManager;->getLogManager()Ljava/util/logging/LogManager;

    move-result-object v0

    .line 85
    .local v0, "manager":Ljava/util/logging/LogManager;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 87
    .local v1, "cname":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".level"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    invoke-virtual {v0, v2, v3}, Ljava/util/logging/LogManager;->getLevelProperty(Ljava/lang/String;Ljava/util/logging/Level;)Ljava/util/logging/Level;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/logging/Handler;->setLevel(Ljava/util/logging/Level;)V

    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".filter"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/util/logging/LogManager;->getFilterProperty(Ljava/lang/String;Ljava/util/logging/Filter;)Ljava/util/logging/Filter;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/logging/Handler;->setFilter(Ljava/util/logging/Filter;)V

    .line 89
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".formatter"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/util/logging/SimpleFormatter;

    invoke-direct {v4}, Ljava/util/logging/SimpleFormatter;-><init>()V

    invoke-virtual {v0, v2, v4}, Ljava/util/logging/LogManager;->getFormatterProperty(Ljava/lang/String;Ljava/util/logging/Formatter;)Ljava/util/logging/Formatter;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/logging/Handler;->setFormatter(Ljava/util/logging/Formatter;)V

    .line 91
    :try_start_5c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".encoding"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v3}, Ljava/util/logging/LogManager;->getStringProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/logging/StreamHandler;->setEncoding(Ljava/lang/String;)V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_74} :catch_75

    .line 99
    goto :goto_7b

    .line 92
    :catch_75
    move-exception v2

    .line 94
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_76
    invoke-virtual {p0, v3}, Ljava/util/logging/StreamHandler;->setEncoding(Ljava/lang/String;)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_79} :catch_7a

    .line 98
    goto :goto_7b

    .line 95
    :catch_7a
    move-exception v3

    .line 100
    .end local v2    # "ex":Ljava/lang/Exception;
    :goto_7b
    return-void
.end method

.method private declared-synchronized greylist-max-o flushAndClose()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    monitor-enter p0

    .line 269
    :try_start_1
    invoke-virtual {p0}, Ljava/util/logging/Handler;->checkPermission()V

    .line 270
    iget-object v0, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1e

    if-eqz v0, :cond_43

    .line 272
    const/4 v0, 0x0

    :try_start_9
    iget-boolean v1, p0, Ljava/util/logging/StreamHandler;->doneHeader:Z

    if-nez v1, :cond_22

    .line 273
    iget-object v1, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/util/logging/Handler;->getFormatter()Ljava/util/logging/Formatter;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/util/logging/Formatter;->getHead(Ljava/util/logging/Handler;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 274
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljava/util/logging/StreamHandler;->doneHeader:Z

    goto :goto_22

    .line 268
    .end local p0    # "this":Ljava/util/logging/StreamHandler;
    :catchall_1e
    move-exception v0

    goto :goto_45

    .line 279
    :catch_20
    move-exception v1

    goto :goto_3a

    .line 276
    :cond_22
    :goto_22
    iget-object v1, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/util/logging/Handler;->getFormatter()Ljava/util/logging/Formatter;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/util/logging/Formatter;->getTail(Ljava/util/logging/Handler;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 277
    iget-object v1, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    .line 278
    iget-object v1, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_39} :catch_20
    .catchall {:try_start_9 .. :try_end_39} :catchall_1e

    .line 283
    goto :goto_3f

    .line 279
    :goto_3a
    nop

    .line 282
    .local v1, "ex":Ljava/lang/Exception;
    const/4 v2, 0x3

    :try_start_3c
    invoke-virtual {p0, v0, v1, v2}, Ljava/util/logging/Handler;->reportError(Ljava/lang/String;Ljava/lang/Exception;I)V

    .line 284
    .end local v1    # "ex":Ljava/lang/Exception;
    :goto_3f
    iput-object v0, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    .line 285
    iput-object v0, p0, Ljava/util/logging/StreamHandler;->output:Ljava/io/OutputStream;
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_1e

    .line 287
    :cond_43
    monitor-exit p0

    return-void

    .line 268
    :goto_45
    :try_start_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_1e

    throw v0
.end method


# virtual methods
.method public declared-synchronized whitelist test-api close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    monitor-enter p0

    .line 302
    :try_start_1
    invoke-direct {p0}, Ljava/util/logging/StreamHandler;->flushAndClose()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 303
    monitor-exit p0

    return-void

    .line 301
    .end local p0    # "this":Ljava/util/logging/StreamHandler;
    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public declared-synchronized whitelist test-api flush()V
    .registers 4

    monitor-enter p0

    .line 257
    :try_start_1
    iget-object v0, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_b

    if-eqz v0, :cond_14

    .line 259
    :try_start_5
    iget-object v0, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_d
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    .line 264
    goto :goto_14

    .line 256
    .end local p0    # "this":Ljava/util/logging/StreamHandler;
    :catchall_b
    move-exception v0

    goto :goto_16

    .line 260
    :catch_d
    move-exception v0

    nop

    .line 263
    .local v0, "ex":Ljava/lang/Exception;
    const/4 v1, 0x0

    const/4 v2, 0x2

    :try_start_11
    invoke-virtual {p0, v1, v0, v2}, Ljava/util/logging/Handler;->reportError(Ljava/lang/String;Ljava/lang/Exception;I)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_b

    .line 266
    .end local v0    # "ex":Ljava/lang/Exception;
    :cond_14
    :goto_14
    monitor-exit p0

    return-void

    .line 256
    :goto_16
    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_b

    throw v0
.end method

.method public whitelist test-api isLoggable(Ljava/util/logging/LogRecord;)Z
    .registers 3
    .param p1, "record"    # Ljava/util/logging/LogRecord;

    .line 246
    iget-object v0, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    if-eqz v0, :cond_6

    if-nez p1, :cond_7

    :cond_6
    goto :goto_c

    .line 249
    :cond_7
    invoke-super {p0, p1}, Ljava/util/logging/Handler;->isLoggable(Ljava/util/logging/LogRecord;)Z

    move-result v0

    return v0

    .line 247
    :goto_c
    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized whitelist test-api publish(Ljava/util/logging/LogRecord;)V
    .registers 7
    .param p1, "record"    # Ljava/util/logging/LogRecord;

    monitor-enter p0

    .line 206
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/util/logging/StreamHandler;->isLoggable(Ljava/util/logging/LogRecord;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_28

    if-nez v0, :cond_9

    .line 207
    monitor-exit p0

    return-void

    .line 211
    :cond_9
    const/4 v0, 0x0

    :try_start_a
    invoke-virtual {p0}, Ljava/util/logging/Handler;->getFormatter()Ljava/util/logging/Formatter;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/logging/Formatter;->format(Ljava/util/logging/LogRecord;)Ljava/lang/String;

    move-result-object v1
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_38
    .catchall {:try_start_a .. :try_end_12} :catchall_28

    .line 217
    .local v1, "msg":Ljava/lang/String;
    nop

    .line 220
    const/4 v2, 0x1

    :try_start_14
    iget-boolean v3, p0, Ljava/util/logging/StreamHandler;->doneHeader:Z

    if-nez v3, :cond_2c

    .line 221
    iget-object v3, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/util/logging/Handler;->getFormatter()Ljava/util/logging/Formatter;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/util/logging/Formatter;->getHead(Ljava/util/logging/Handler;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 222
    iput-boolean v2, p0, Ljava/util/logging/StreamHandler;->doneHeader:Z

    goto :goto_2c

    .line 205
    .end local v1    # "msg":Ljava/lang/String;
    .end local p0    # "this":Ljava/util/logging/StreamHandler;
    .end local p1    # "record":Ljava/util/logging/LogRecord;
    :catchall_28
    move-exception p1

    goto :goto_40

    .line 225
    .restart local v1    # "msg":Ljava/lang/String;
    .restart local p1    # "record":Ljava/util/logging/LogRecord;
    :catch_2a
    move-exception v3

    goto :goto_32

    .line 224
    :cond_2c
    :goto_2c
    iget-object v3, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_31} :catch_2a
    .catchall {:try_start_14 .. :try_end_31} :catchall_28

    .line 229
    goto :goto_36

    .line 225
    :goto_32
    nop

    .line 228
    .local v3, "ex":Ljava/lang/Exception;
    :try_start_33
    invoke-virtual {p0, v0, v3, v2}, Ljava/util/logging/Handler;->reportError(Ljava/lang/String;Ljava/lang/Exception;I)V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_28

    .line 230
    .end local v3    # "ex":Ljava/lang/Exception;
    :goto_36
    monitor-exit p0

    return-void

    .line 212
    .end local v1    # "msg":Ljava/lang/String;
    :catch_38
    move-exception v1

    nop

    .line 215
    .local v1, "ex":Ljava/lang/Exception;
    const/4 v2, 0x5

    :try_start_3b
    invoke-virtual {p0, v0, v1, v2}, Ljava/util/logging/Handler;->reportError(Ljava/lang/String;Ljava/lang/Exception;I)V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_28

    .line 216
    monitor-exit p0

    return-void

    .line 205
    .end local v1    # "ex":Ljava/lang/Exception;
    .end local p1    # "record":Ljava/util/logging/LogRecord;
    :goto_40
    :try_start_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_28

    throw p1
.end method

.method public declared-synchronized whitelist test-api setEncoding(Ljava/lang/String;)V
    .registers 4
    .param p1, "encoding"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;,
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    monitor-enter p0

    .line 174
    :try_start_1
    invoke-super {p0, p1}, Ljava/util/logging/Handler;->setEncoding(Ljava/lang/String;)V

    .line 175
    iget-object v0, p0, Ljava/util/logging/StreamHandler;->output:Ljava/io/OutputStream;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_19

    if-nez v0, :cond_a

    .line 176
    monitor-exit p0

    return-void

    .line 179
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Ljava/util/logging/StreamHandler;->flush()V

    .line 180
    if-nez p1, :cond_1b

    .line 181
    new-instance v0, Ljava/io/OutputStreamWriter;

    iget-object v1, p0, Ljava/util/logging/StreamHandler;->output:Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;

    goto :goto_24

    .line 173
    .end local p0    # "this":Ljava/util/logging/StreamHandler;
    .end local p1    # "encoding":Ljava/lang/String;
    :catchall_19
    move-exception p1

    goto :goto_26

    .line 183
    .restart local p1    # "encoding":Ljava/lang/String;
    :cond_1b
    new-instance v0, Ljava/io/OutputStreamWriter;

    iget-object v1, p0, Ljava/util/logging/StreamHandler;->output:Ljava/io/OutputStream;

    invoke-direct {v0, v1, p1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    iput-object v0, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_19

    .line 185
    :goto_24
    monitor-exit p0

    return-void

    .line 173
    .end local p1    # "encoding":Ljava/lang/String;
    :goto_26
    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_19

    throw p1
.end method

.method protected declared-synchronized whitelist test-api setOutputStream(Ljava/io/OutputStream;)V
    .registers 7
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    monitor-enter p0

    .line 138
    if-eqz p1, :cond_42

    .line 141
    :try_start_3
    invoke-direct {p0}, Ljava/util/logging/StreamHandler;->flushAndClose()V

    .line 142
    iput-object p1, p0, Ljava/util/logging/StreamHandler;->output:Ljava/io/OutputStream;

    .line 143
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/util/logging/StreamHandler;->doneHeader:Z

    .line 144
    invoke-virtual {p0}, Ljava/util/logging/Handler;->getEncoding()Ljava/lang/String;

    move-result-object v0

    .line 145
    .local v0, "encoding":Ljava/lang/String;
    if-nez v0, :cond_1d

    .line 146
    new-instance v1, Ljava/io/OutputStreamWriter;

    iget-object v2, p0, Ljava/util/logging/StreamHandler;->output:Ljava/io/OutputStream;

    invoke-direct {v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1b

    goto :goto_27

    .line 137
    .end local v0    # "encoding":Ljava/lang/String;
    .end local p0    # "this":Ljava/util/logging/StreamHandler;
    .end local p1    # "out":Ljava/io/OutputStream;
    :catchall_1b
    move-exception p1

    goto :goto_48

    .line 149
    .restart local v0    # "encoding":Ljava/lang/String;
    .restart local p1    # "out":Ljava/io/OutputStream;
    :cond_1d
    :try_start_1d
    new-instance v1, Ljava/io/OutputStreamWriter;

    iget-object v2, p0, Ljava/util/logging/StreamHandler;->output:Ljava/io/OutputStream;

    invoke-direct {v1, v2, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    iput-object v1, p0, Ljava/util/logging/StreamHandler;->writer:Ljava/io/Writer;
    :try_end_26
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1d .. :try_end_26} :catch_29
    .catchall {:try_start_1d .. :try_end_26} :catchall_1b

    .line 154
    nop

    .line 156
    :goto_27
    monitor-exit p0

    return-void

    .line 150
    :catch_29
    move-exception v1

    nop

    .line 153
    .local v1, "ex":Ljava/io/UnsupportedEncodingException;
    :try_start_2b
    new-instance v2, Ljava/lang/Error;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v2

    .line 139
    .end local v0    # "encoding":Ljava/lang/String;
    .end local v1    # "ex":Ljava/io/UnsupportedEncodingException;
    :cond_42
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 137
    .end local p1    # "out":Ljava/io/OutputStream;
    :goto_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_2b .. :try_end_49} :catchall_1b

    throw p1
.end method
