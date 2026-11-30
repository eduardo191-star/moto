.class public Ljdk/internal/vm/ThreadDumper;
.super Ljava/lang/Object;
.source "ThreadDumper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;
    }
.end annotation


# static fields
.field private static final blacklist MAX_BYTE_ARRAY_SIZE:I = 0x3e80


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist allContainers()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljdk/internal/vm/ThreadContainer;",
            ">;"
        }
    .end annotation

    .line 300
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 301
    .local v0, "containers":Ljava/util/List;, "Ljava/util/List<Ljdk/internal/vm/ThreadContainer;>;"
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->root()Ljdk/internal/vm/ThreadContainer;

    move-result-object v1

    invoke-static {v1, v0}, Ljdk/internal/vm/ThreadDumper;->collect(Ljdk/internal/vm/ThreadContainer;Ljava/util/List;)V

    .line 302
    return-object v0
.end method

.method private static blacklist collect(Ljdk/internal/vm/ThreadContainer;Ljava/util/List;)V
    .registers 4
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljdk/internal/vm/ThreadContainer;",
            "Ljava/util/List<",
            "Ljdk/internal/vm/ThreadContainer;",
            ">;)V"
        }
    .end annotation

    .line 306
    .local p1, "containers":Ljava/util/List;, "Ljava/util/List<Ljdk/internal/vm/ThreadContainer;>;"
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->children()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 308
    return-void
.end method

.method private static blacklist dumpThread(Ljava/lang/Thread;Ljava/io/PrintStream;)V
    .registers 8
    .param p0, "thread"    # Ljava/lang/Thread;
    .param p1, "ps"    # Ljava/io/PrintStream;

    .line 166
    invoke-virtual {p0}, Ljava/lang/Thread;->isVirtual()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, " virtual"

    goto :goto_b

    :cond_9
    const-string v0, ""

    .line 167
    .local v0, "suffix":Ljava/lang/String;
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 168
    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_3d
    if-ge v3, v2, :cond_4c

    aget-object v4, v1, v3

    .line 169
    .local v4, "ste":Ljava/lang/StackTraceElement;
    const-string v5, "      "

    invoke-virtual {p1, v5}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 170
    invoke-virtual {p1, v4}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 168
    .end local v4    # "ste":Ljava/lang/StackTraceElement;
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    .line 172
    :cond_4c
    invoke-virtual {p1}, Ljava/io/PrintStream;->println()V

    .line 173
    return-void
.end method

.method private static blacklist dumpThreadToJson(Ljava/lang/Thread;Ljava/io/PrintStream;Z)V
    .registers 6
    .param p0, "thread"    # Ljava/lang/Thread;
    .param p1, "out"    # Ljava/io/PrintStream;
    .param p2, "more"    # Z

    .line 269
    const-string v0, "         {"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "           \"tid\": \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "           \"name\": \""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljdk/internal/vm/ThreadDumper;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 272
    const-string v0, "           \"stack\": ["

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 274
    const/4 v0, 0x0

    .line 275
    .local v0, "i":I
    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    .line 276
    .local v1, "stackTrace":[Ljava/lang/StackTraceElement;
    :goto_4b
    array-length v2, v1

    if-ge v0, v2, :cond_74

    .line 277
    const-string v2, "              \""

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 278
    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljdk/internal/vm/ThreadDumper;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 279
    const-string v2, "\""

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 280
    add-int/lit8 v0, v0, 0x1

    .line 281
    array-length v2, v1

    if-ge v0, v2, :cond_70

    .line 282
    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_4b

    .line 284
    :cond_70
    invoke-virtual {p1}, Ljava/io/PrintStream;->println()V

    goto :goto_4b

    .line 287
    :cond_74
    const-string v2, "           ]"

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 288
    if-eqz p2, :cond_81

    .line 289
    const-string v2, "         },"

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_86

    .line 291
    :cond_81
    const-string v2, "         }"

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 293
    :goto_86
    return-void
.end method

.method public static blacklist dumpThreads(Ljava/io/OutputStream;)V
    .registers 5
    .param p0, "out"    # Ljava/io/OutputStream;

    .line 139
    new-instance v0, Ljava/io/BufferedOutputStream;

    invoke-direct {v0, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 140
    .local v0, "bos":Ljava/io/BufferedOutputStream;
    new-instance v1, Ljava/io/PrintStream;

    const/4 v2, 0x0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2, v3}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/nio/charset/Charset;)V

    .line 142
    .local v1, "ps":Ljava/io/PrintStream;
    :try_start_d
    invoke-static {v1}, Ljdk/internal/vm/ThreadDumper;->dumpThreads(Ljava/io/PrintStream;)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_15

    .line 144
    invoke-virtual {v1}, Ljava/io/PrintStream;->flush()V

    .line 145
    nop

    .line 146
    return-void

    .line 144
    :catchall_15
    move-exception v2

    invoke-virtual {v1}, Ljava/io/PrintStream;->flush()V

    .line 145
    throw v2
.end method

.method private static blacklist dumpThreads(Ljava/io/PrintStream;)V
    .registers 3
    .param p0, "ps"    # Ljava/io/PrintStream;

    .line 152
    invoke-static {}, Ljdk/internal/vm/ThreadDumper;->processId()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/io/PrintStream;->println(J)V

    .line 153
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 156
    invoke-virtual {p0}, Ljava/io/PrintStream;->println()V

    .line 157
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->root()Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    invoke-static {v0, p0}, Ljdk/internal/vm/ThreadDumper;->dumpThreads(Ljdk/internal/vm/ThreadContainer;Ljava/io/PrintStream;)V

    .line 158
    return-void
.end method

.method private static blacklist dumpThreads(Ljdk/internal/vm/ThreadContainer;Ljava/io/PrintStream;)V
    .registers 4
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;
    .param p1, "ps"    # Ljava/io/PrintStream;

    .line 161
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->threads()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda0;-><init>(Ljava/io/PrintStream;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 162
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->children()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Ljdk/internal/vm/ThreadDumper$$ExternalSyntheticLambda1;-><init>(Ljava/io/PrintStream;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 163
    return-void
.end method

.method public static blacklist dumpThreads(Ljava/lang/String;Z)[B
    .registers 4
    .param p0, "file"    # Ljava/lang/String;
    .param p1, "okayToOverwrite"    # Z

    .line 67
    const/4 v0, 0x0

    if-eqz p0, :cond_b

    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    :cond_b
    goto :goto_11

    .line 70
    :cond_c
    invoke-static {p0, p1, v0}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToFile(Ljava/lang/String;ZZ)[B

    move-result-object v0

    return-object v0

    .line 68
    :goto_11
    const/16 v1, 0x3e80

    invoke-static {v0, v1}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToByteArray(ZI)[B

    move-result-object v0

    return-object v0
.end method

.method private static blacklist dumpThreadsToByteArray(ZI)[B
    .registers 6
    .param p0, "json"    # Z
    .param p1, "maxSize"    # I

    .line 95
    new-instance v0, Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;

    invoke-direct {v0, p1}, Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;-><init>(I)V

    .line 96
    .local v0, "out":Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;
    :try_start_5
    new-instance v1, Ljava/io/PrintStream;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v3, 0x1

    invoke-direct {v1, v0, v3, v2}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/nio/charset/Charset;)V
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_23

    .line 97
    .local v1, "ps":Ljava/io/PrintStream;
    if-eqz p0, :cond_15

    .line 98
    :try_start_f
    invoke-static {v1}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToJson(Ljava/io/PrintStream;)V

    goto :goto_18

    .line 95
    :catchall_13
    move-exception v2

    goto :goto_25

    .line 100
    :cond_15
    invoke-static {v1}, Ljdk/internal/vm/ThreadDumper;->dumpThreads(Ljava/io/PrintStream;)V

    .line 102
    :goto_18
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_1c
    .catchall {:try_start_f .. :try_end_1c} :catchall_13

    .line 103
    :try_start_1c
    invoke-virtual {v1}, Ljava/io/PrintStream;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_23

    invoke-virtual {v0}, Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;->close()V

    .line 102
    return-object v2

    .line 95
    .end local v1    # "ps":Ljava/io/PrintStream;
    :catchall_23
    move-exception v1

    goto :goto_2e

    .restart local v1    # "ps":Ljava/io/PrintStream;
    :goto_25
    :try_start_25
    invoke-virtual {v1}, Ljava/io/PrintStream;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception v3

    :try_start_2a
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "out":Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;
    .end local p0    # "json":Z
    .end local p1    # "maxSize":I
    :goto_2d
    throw v2
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_23

    .end local v1    # "ps":Ljava/io/PrintStream;
    .restart local v0    # "out":Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;
    .restart local p0    # "json":Z
    .restart local p1    # "maxSize":I
    :goto_2e
    :try_start_2e
    invoke-virtual {v0}, Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_36
    throw v1
.end method

.method private static blacklist dumpThreadsToFile(Ljava/lang/String;ZZ)[B
    .registers 10
    .param p0, "file"    # Ljava/lang/String;
    .param p1, "okayToOverwrite"    # Z
    .param p2, "json"    # Z

    .line 110
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    invoke-static {p0, v1}, Ljava/nio/file/Path;->of(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->toAbsolutePath()Ljava/nio/file/Path;

    move-result-object v1

    .line 111
    .local v1, "path":Ljava/nio/file/Path;
    if-eqz p1, :cond_10

    .line 112
    new-array v2, v0, [Ljava/nio/file/OpenOption;

    goto :goto_17

    .line 113
    :cond_10
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/nio/file/OpenOption;

    sget-object v3, Ljava/nio/file/StandardOpenOption;->CREATE_NEW:Ljava/nio/file/StandardOpenOption;

    aput-object v3, v2, v0

    :goto_17
    nop

    .line 115
    .local v2, "options":[Ljava/nio/file/OpenOption;
    :try_start_18
    invoke-static {v1, v2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v3
    :try_end_1c
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_18 .. :try_end_1c} :catch_4b
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1c} :catch_49

    .line 116
    .local v3, "out":Ljava/io/OutputStream;
    :try_start_1c
    new-instance v4, Ljava/io/BufferedOutputStream;

    invoke-direct {v4, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_4e

    .line 117
    .local v4, "bos":Ljava/io/BufferedOutputStream;
    :try_start_21
    new-instance v5, Ljava/io/PrintStream;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v4, v0, v6}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/nio/charset/Charset;)V
    :try_end_28
    .catchall {:try_start_21 .. :try_end_28} :catchall_50

    .line 118
    .local v5, "ps":Ljava/io/PrintStream;
    if-eqz p2, :cond_30

    .line 119
    :try_start_2a
    invoke-static {v5}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToJson(Ljava/io/PrintStream;)V

    goto :goto_33

    .line 115
    :catchall_2e
    move-exception v0

    goto :goto_52

    .line 121
    :cond_30
    invoke-static {v5}, Ljdk/internal/vm/ThreadDumper;->dumpThreads(Ljava/io/PrintStream;)V

    .line 123
    :goto_33
    const-string v0, "Created %s%n"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v0, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_3d
    .catchall {:try_start_2a .. :try_end_3d} :catchall_2e

    .line 124
    .local v0, "reply":Ljava/lang/String;
    :try_start_3d
    invoke-virtual {v5}, Ljava/io/PrintStream;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_50

    .end local v5    # "ps":Ljava/io/PrintStream;
    :try_start_40
    invoke-virtual {v4}, Ljava/io/FilterOutputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_4e

    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    if-eqz v3, :cond_4d

    :try_start_45
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_48
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_45 .. :try_end_48} :catch_4b
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_48} :catch_49

    goto :goto_4d

    .line 126
    .end local v0    # "reply":Ljava/lang/String;
    .end local v3    # "out":Ljava/io/OutputStream;
    :catch_49
    move-exception v0

    goto :goto_70

    .line 124
    :catch_4b
    move-exception v0

    goto :goto_7d

    .line 128
    .restart local v0    # "reply":Ljava/lang/String;
    :cond_4d
    :goto_4d
    goto :goto_89

    .line 115
    .end local v0    # "reply":Ljava/lang/String;
    .restart local v3    # "out":Ljava/io/OutputStream;
    :catchall_4e
    move-exception v0

    goto :goto_64

    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    :catchall_50
    move-exception v0

    goto :goto_5b

    .restart local v5    # "ps":Ljava/io/PrintStream;
    :goto_52
    :try_start_52
    invoke-virtual {v5}, Ljava/io/PrintStream;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    goto :goto_5a

    :catchall_56
    move-exception v6

    :try_start_57
    invoke-virtual {v0, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "path":Ljava/nio/file/Path;
    .end local v2    # "options":[Ljava/nio/file/OpenOption;
    .end local v3    # "out":Ljava/io/OutputStream;
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .end local p0    # "file":Ljava/lang/String;
    .end local p1    # "okayToOverwrite":Z
    .end local p2    # "json":Z
    :goto_5a
    throw v0
    :try_end_5b
    .catchall {:try_start_57 .. :try_end_5b} :catchall_50

    .end local v5    # "ps":Ljava/io/PrintStream;
    .restart local v1    # "path":Ljava/nio/file/Path;
    .restart local v2    # "options":[Ljava/nio/file/OpenOption;
    .restart local v3    # "out":Ljava/io/OutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local p0    # "file":Ljava/lang/String;
    .restart local p1    # "okayToOverwrite":Z
    .restart local p2    # "json":Z
    :goto_5b
    :try_start_5b
    invoke-virtual {v4}, Ljava/io/FilterOutputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    goto :goto_63

    :catchall_5f
    move-exception v5

    :try_start_60
    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "path":Ljava/nio/file/Path;
    .end local v2    # "options":[Ljava/nio/file/OpenOption;
    .end local v3    # "out":Ljava/io/OutputStream;
    .end local p0    # "file":Ljava/lang/String;
    .end local p1    # "okayToOverwrite":Z
    .end local p2    # "json":Z
    :goto_63
    throw v0
    :try_end_64
    .catchall {:try_start_60 .. :try_end_64} :catchall_4e

    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v1    # "path":Ljava/nio/file/Path;
    .restart local v2    # "options":[Ljava/nio/file/OpenOption;
    .restart local v3    # "out":Ljava/io/OutputStream;
    .restart local p0    # "file":Ljava/lang/String;
    .restart local p1    # "okayToOverwrite":Z
    .restart local p2    # "json":Z
    :goto_64
    if-eqz v3, :cond_6e

    :try_start_66
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6e

    :catchall_6a
    move-exception v4

    :try_start_6b
    invoke-virtual {v0, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6e
    :goto_6e
    nop

    .end local v1    # "path":Ljava/nio/file/Path;
    .end local v2    # "options":[Ljava/nio/file/OpenOption;
    .end local p0    # "file":Ljava/lang/String;
    .end local p1    # "okayToOverwrite":Z
    .end local p2    # "json":Z
    throw v0
    :try_end_70
    .catch Ljava/nio/file/FileAlreadyExistsException; {:try_start_6b .. :try_end_70} :catch_4b
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_70} :catch_49

    .line 126
    .end local v3    # "out":Ljava/io/OutputStream;
    .restart local v1    # "path":Ljava/nio/file/Path;
    .restart local v2    # "options":[Ljava/nio/file/OpenOption;
    .restart local p0    # "file":Ljava/lang/String;
    .restart local p1    # "okayToOverwrite":Z
    .restart local p2    # "json":Z
    :goto_70
    nop

    .line 127
    .local v0, "ioe":Ljava/io/IOException;
    const-string v3, "Failed: %s%n"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    .local v3, "reply":Ljava/lang/String;
    goto :goto_89

    .line 124
    .end local v0    # "ioe":Ljava/io/IOException;
    .end local v3    # "reply":Ljava/lang/String;
    :goto_7d
    nop

    .line 125
    .local v0, "e":Ljava/nio/file/FileAlreadyExistsException;
    const-string v3, "%s exists, use -overwrite to overwrite%n"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .local v0, "reply":Ljava/lang/String;
    goto :goto_4d

    .line 129
    :goto_89
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    return-object v3
.end method

.method public static blacklist dumpThreadsToJson(Ljava/io/OutputStream;)V
    .registers 5
    .param p0, "out"    # Ljava/io/OutputStream;

    .line 181
    new-instance v0, Ljava/io/BufferedOutputStream;

    invoke-direct {v0, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 182
    .local v0, "bos":Ljava/io/BufferedOutputStream;
    new-instance v1, Ljava/io/PrintStream;

    const/4 v2, 0x0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2, v3}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/nio/charset/Charset;)V

    .line 184
    .local v1, "ps":Ljava/io/PrintStream;
    :try_start_d
    invoke-static {v1}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToJson(Ljava/io/PrintStream;)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_15

    .line 186
    invoke-virtual {v1}, Ljava/io/PrintStream;->flush()V

    .line 187
    nop

    .line 188
    return-void

    .line 186
    :catchall_15
    move-exception v2

    invoke-virtual {v1}, Ljava/io/PrintStream;->flush()V

    .line 187
    throw v2
.end method

.method private static blacklist dumpThreadsToJson(Ljava/io/PrintStream;)V
    .registers 6
    .param p0, "out"    # Ljava/io/PrintStream;

    .line 194
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 195
    const-string v0, "  \"threadDump\": {"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 197
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object v0

    .line 200
    .local v0, "now":Ljava/lang/String;
    invoke-static {}, Ljdk/internal/vm/ThreadDumper;->processId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "    \"processId\": \"%d\",%n"

    invoke-virtual {p0, v2, v1}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 201
    invoke-static {v0}, Ljdk/internal/vm/ThreadDumper;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "    \"time\": \"%s\",%n"

    invoke-virtual {p0, v2, v1}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 205
    const-string v1, "    \"threadContainers\": ["

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 206
    invoke-static {}, Ljdk/internal/vm/ThreadDumper;->allContainers()Ljava/util/List;

    move-result-object v1

    .line 207
    .local v1, "containers":Ljava/util/List;, "Ljava/util/List<Ljdk/internal/vm/ThreadContainer;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 208
    .local v2, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljdk/internal/vm/ThreadContainer;>;"
    :goto_3d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_51

    .line 209
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljdk/internal/vm/ThreadContainer;

    .line 210
    .local v3, "container":Ljdk/internal/vm/ThreadContainer;
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    .line 211
    .local v4, "more":Z
    invoke-static {v3, p0, v4}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToJson(Ljdk/internal/vm/ThreadContainer;Ljava/io/PrintStream;Z)V

    .line 212
    .end local v3    # "container":Ljdk/internal/vm/ThreadContainer;
    .end local v4    # "more":Z
    goto :goto_3d

    .line 213
    :cond_51
    const-string v3, "    ]"

    invoke-virtual {p0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 215
    const-string v3, "  }"

    invoke-virtual {p0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 216
    const-string v3, "}"

    invoke-virtual {p0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 217
    return-void
.end method

.method private static blacklist dumpThreadsToJson(Ljdk/internal/vm/ThreadContainer;Ljava/io/PrintStream;Z)V
    .registers 11
    .param p0, "container"    # Ljdk/internal/vm/ThreadContainer;
    .param p1, "out"    # Ljava/io/PrintStream;
    .param p2, "more"    # Z

    .line 225
    const-string v0, "      {"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 226
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljdk/internal/vm/ThreadDumper;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "        \"container\": \"%s\",%n"

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 228
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->parent()Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    .line 229
    .local v0, "parent":Ljdk/internal/vm/ThreadContainer;
    const/4 v1, 0x0

    if-nez v0, :cond_25

    .line 230
    const-string v2, "        \"parent\": null,%n"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v2, v3}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_36

    .line 232
    :cond_25
    invoke-virtual {v0}, Ljdk/internal/vm/ThreadContainer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljdk/internal/vm/ThreadDumper;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "        \"parent\": \"%s\",%n"

    invoke-virtual {p1, v3, v2}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 235
    :goto_36
    invoke-virtual {p0}, Ljdk/internal/vm/StackableScope;->owner()Ljava/lang/Thread;

    move-result-object v2

    .line 236
    .local v2, "owner":Ljava/lang/Thread;
    if-nez v2, :cond_44

    .line 237
    const-string v3, "        \"owner\": null,%n"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v3, v1}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_55

    .line 239
    :cond_44
    invoke-virtual {v2}, Ljava/lang/Thread;->threadId()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "        \"owner\": \"%d\",%n"

    invoke-virtual {p1, v3, v1}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 242
    :goto_55
    const-wide/16 v3, 0x0

    .line 243
    .local v3, "threadCount":J
    const-string v1, "        \"threads\": ["

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 244
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->threads()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/BaseStream;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 245
    .local v1, "threads":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Thread;>;"
    :goto_64
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7b

    .line 246
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Thread;

    .line 247
    .local v5, "thread":Ljava/lang/Thread;
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    invoke-static {v5, p1, v6}, Ljdk/internal/vm/ThreadDumper;->dumpThreadToJson(Ljava/lang/Thread;Ljava/io/PrintStream;Z)V

    .line 248
    const-wide/16 v6, 0x1

    add-long/2addr v3, v6

    .line 249
    .end local v5    # "thread":Ljava/lang/Thread;
    goto :goto_64

    .line 250
    :cond_7b
    const-string v5, "        ],"

    invoke-virtual {p1, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 253
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->trackAllThreads()Z

    move-result v5

    if-nez v5, :cond_8e

    .line 254
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->threadCount()J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Long;->max(JJ)J

    move-result-wide v3

    .line 256
    :cond_8e
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "        \"threadCount\": \"%d\"%n"

    invoke-virtual {p1, v6, v5}, Ljava/io/PrintStream;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    .line 258
    if-eqz p2, :cond_a3

    .line 259
    const-string v5, "      },"

    invoke-virtual {p1, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_a8

    .line 261
    :cond_a3
    const-string v5, "      }"

    invoke-virtual {p1, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 263
    :goto_a8
    return-void
.end method

.method public static blacklist dumpThreadsToJson(Ljava/lang/String;Z)[B
    .registers 4
    .param p0, "file"    # Ljava/lang/String;
    .param p1, "okayToOverwrite"    # Z

    .line 84
    const/4 v0, 0x1

    if-eqz p0, :cond_b

    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    :cond_b
    goto :goto_11

    .line 87
    :cond_c
    invoke-static {p0, p1, v0}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToFile(Ljava/lang/String;ZZ)[B

    move-result-object v0

    return-object v0

    .line 85
    :goto_11
    const/16 v1, 0x3e80

    invoke-static {v0, v1}, Ljdk/internal/vm/ThreadDumper;->dumpThreadsToByteArray(ZI)[B

    move-result-object v0

    return-object v0
.end method

.method private static blacklist escape(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "value"    # Ljava/lang/String;

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_60

    .line 316
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 317
    .local v2, "c":C
    sparse-switch v2, :sswitch_data_66

    .line 327
    const/16 v3, 0x1f

    if-gt v2, v3, :cond_2a

    .line 330
    int-to-short v3, v2

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "\\u%04x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 332
    :cond_2a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 319
    :sswitch_2e
    const-string v3, "\\\\"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 320
    :sswitch_34
    const-string v3, "\\/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 318
    :sswitch_3a
    const-string v3, "\\\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 324
    :sswitch_40
    const-string v3, "\\r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 322
    :sswitch_46
    const-string v3, "\\f"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 323
    :sswitch_4c
    const-string v3, "\\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 325
    :sswitch_52
    const-string v3, "\\t"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5d

    .line 321
    :sswitch_58
    const-string v3, "\\b"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    .end local v2    # "c":C
    :goto_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_60
    nop

    .line 337
    .end local v1    # "i":I
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :sswitch_data_66
    .sparse-switch
        0x8 -> :sswitch_58
        0x9 -> :sswitch_52
        0xa -> :sswitch_4c
        0xc -> :sswitch_46
        0xd -> :sswitch_40
        0x22 -> :sswitch_3a
        0x2f -> :sswitch_34
        0x5c -> :sswitch_2e
    .end sparse-switch
.end method

.method static synthetic blacklist lambda$collect$2(Ljava/util/List;Ljdk/internal/vm/ThreadContainer;)V
    .registers 2
    .param p0, "containers"    # Ljava/util/List;
    .param p1, "c"    # Ljdk/internal/vm/ThreadContainer;

    .line 307
    invoke-static {p1, p0}, Ljdk/internal/vm/ThreadDumper;->collect(Ljdk/internal/vm/ThreadContainer;Ljava/util/List;)V

    return-void
.end method

.method static synthetic blacklist lambda$dumpThreads$0(Ljava/io/PrintStream;Ljava/lang/Thread;)V
    .registers 2
    .param p0, "ps"    # Ljava/io/PrintStream;
    .param p1, "t"    # Ljava/lang/Thread;

    .line 161
    invoke-static {p1, p0}, Ljdk/internal/vm/ThreadDumper;->dumpThread(Ljava/lang/Thread;Ljava/io/PrintStream;)V

    return-void
.end method

.method static synthetic blacklist lambda$dumpThreads$1(Ljava/io/PrintStream;Ljdk/internal/vm/ThreadContainer;)V
    .registers 2
    .param p0, "ps"    # Ljava/io/PrintStream;
    .param p1, "c"    # Ljdk/internal/vm/ThreadContainer;

    .line 162
    invoke-static {p1, p0}, Ljdk/internal/vm/ThreadDumper;->dumpThreads(Ljdk/internal/vm/ThreadContainer;Ljava/io/PrintStream;)V

    return-void
.end method

.method private static blacklist processId()J
    .registers 3

    .line 374
    :try_start_0
    invoke-static {}, Landroid/system/Os;->getpid()I

    move-result v0
    :try_end_4
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_4} :catch_6

    int-to-long v0, v0

    return-wide v0

    .line 375
    :catch_6
    move-exception v0

    .line 376
    .local v0, "e":Ljava/lang/UnsupportedOperationException;
    const-wide/16 v1, -0x1

    return-wide v1
.end method
