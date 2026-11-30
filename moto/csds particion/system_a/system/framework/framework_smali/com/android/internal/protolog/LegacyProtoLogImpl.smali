.class public Lcom/android/internal/protolog/LegacyProtoLogImpl;
.super Ljava/lang/Object;
.source "LegacyProtoLogImpl.java"

# interfaces
.implements Lcom/android/internal/protolog/common/IProtoLog;


# static fields
.field private static final blacklist BUFFER_CAPACITY:I = 0x100000

.field private static final blacklist MAGIC_NUMBER_VALUE:J = 0x474f4c4f544f5250L

.field private static final blacklist PER_CHUNK_SIZE:I = 0x400

.field static final blacklist PROTOLOG_VERSION:Ljava/lang/String; = "2.0.0"

.field private static final blacklist TAG:Ljava/lang/String; = "ProtoLog"


# instance fields
.field private final blacklist mBuffer:Lcom/android/internal/util/TraceBuffer;

.field private final blacklist mCacheUpdater:Ljava/lang/Runnable;

.field private final blacklist mLegacyViewerConfigFilename:Ljava/lang/String;

.field private final blacklist mLogFile:Ljava/io/File;

.field private final blacklist mLogGroups:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPerChunkSize:I

.field private blacklist mProtoLogEnabled:Z

.field private final blacklist mProtoLogEnabledLock:Ljava/lang/Object;

.field private blacklist mProtoLogEnabledLockFree:Z

.field private final blacklist mViewerConfig:Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;


# direct methods
.method public constructor blacklist <init>(Ljava/io/File;Ljava/lang/String;ILcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;ILjava/util/TreeMap;Ljava/lang/Runnable;)V
    .registers 9
    .param p1, "file"    # Ljava/io/File;
    .param p2, "viewerConfigFilename"    # Ljava/lang/String;
    .param p3, "bufferCapacity"    # I
    .param p4, "viewerConfig"    # Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;
    .param p5, "perChunkSize"    # I
    .param p7, "cacheUpdater"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "I",
            "Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;",
            "I",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 84
    .local p6, "logGroups":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Lcom/android/internal/protolog/common/IProtoLogGroup;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabledLock:Ljava/lang/Object;

    .line 85
    iput-object p1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogFile:Ljava/io/File;

    .line 86
    new-instance v0, Lcom/android/internal/util/TraceBuffer;

    invoke-direct {v0, p3}, Lcom/android/internal/util/TraceBuffer;-><init>(I)V

    iput-object v0, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mBuffer:Lcom/android/internal/util/TraceBuffer;

    .line 87
    iput-object p2, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLegacyViewerConfigFilename:Ljava/lang/String;

    .line 88
    iput-object p4, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mViewerConfig:Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;

    .line 89
    iput p5, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mPerChunkSize:I

    .line 90
    iput-object p6, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    .line 91
    iput-object p7, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mCacheUpdater:Ljava/lang/Runnable;

    .line 92
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/TreeMap;Ljava/lang/Runnable;)V
    .registers 13
    .param p1, "outputFile"    # Ljava/lang/String;
    .param p2, "viewerConfigFilename"    # Ljava/lang/String;
    .param p4, "cacheUpdater"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 78
    .local p3, "logGroups":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Lcom/android/internal/protolog/common/IProtoLogGroup;>;"
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;

    invoke-direct {v4}, Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;-><init>()V

    const/16 v5, 0x400

    const/high16 v3, 0x100000

    move-object v0, p0

    move-object v2, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/protolog/LegacyProtoLogImpl;-><init>(Ljava/io/File;Ljava/lang/String;ILcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;ILjava/util/TreeMap;Ljava/lang/Runnable;)V

    .line 80
    return-void
.end method

.method static synthetic blacklist lambda$getStatus$3(Lcom/android/internal/protolog/common/IProtoLogGroup;)Z
    .registers 2
    .param p0, "it"    # Lcom/android/internal/protolog/common/IProtoLogGroup;

    .line 355
    invoke-interface {p0}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {p0}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToProto()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method static synthetic blacklist lambda$getStatus$4(Lcom/android/internal/protolog/common/IProtoLogGroup;)Z
    .registers 2
    .param p0, "it"    # Lcom/android/internal/protolog/common/IProtoLogGroup;

    .line 359
    invoke-interface {p0}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {p0}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToLogcat()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method static synthetic blacklist lambda$logToProto$0(Ljava/lang/Long;)J
    .registers 3
    .param p0, "i"    # Ljava/lang/Long;

    .line 204
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic blacklist lambda$logToProto$1(Ljava/lang/Double;)D
    .registers 3
    .param p0, "i"    # Ljava/lang/Double;

    .line 208
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic blacklist lambda$onShellCommand$2(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 2
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "msg"    # Ljava/lang/String;

    .line 321
    invoke-static {p0, p1}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void
.end method

.method static blacklist logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 3
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "msg"    # Ljava/lang/String;

    .line 379
    const-string v0, "ProtoLog"

    invoke-static {v0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    if-eqz p0, :cond_d

    .line 381
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 382
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    .line 384
    :cond_d
    return-void
.end method

.method private blacklist logToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;JLjava/lang/String;[Ljava/lang/Object;)V
    .registers 13
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p3, "messageHash"    # J
    .param p5, "messageString"    # Ljava/lang/String;
    .param p6, "args"    # [Ljava/lang/Object;

    .line 111
    const/4 v0, 0x0

    .line 112
    .local v0, "message":Ljava/lang/String;
    if-nez p5, :cond_9

    .line 113
    iget-object v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mViewerConfig:Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;

    invoke-virtual {v1, p3, p4}, Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;->getViewerString(J)Ljava/lang/String;

    move-result-object p5

    .line 115
    :cond_9
    if-eqz p5, :cond_1d

    .line 116
    if-eqz p6, :cond_1c

    .line 118
    :try_start_d
    invoke-static {p5, p6}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_11} :catch_13

    move-object v0, v1

    .line 121
    :goto_12
    goto :goto_1d

    .line 119
    :catch_13
    move-exception v1

    .line 120
    .local v1, "ex":Ljava/lang/Exception;
    const-string v2, "ProtoLog"

    const-string v3, "Invalid ProtoLog format string."

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v1    # "ex":Ljava/lang/Exception;
    goto :goto_12

    .line 123
    :cond_1c
    move-object v0, p5

    .line 126
    :cond_1d
    :goto_1d
    if-nez v0, :cond_53

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UNKNOWN MESSAGE ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    .local v1, "builder":Ljava/lang/StringBuilder;
    array-length v2, p6

    const/4 v3, 0x0

    :goto_3f
    if-ge v3, v2, :cond_4f

    aget-object v4, p6, v3

    .line 129
    .local v4, "o":Ljava/lang/Object;
    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 128
    .end local v4    # "o":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    .line 131
    :cond_4f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 133
    .end local v1    # "builder":Ljava/lang/StringBuilder;
    :cond_53
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->passToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;)V

    .line 134
    return-void
.end method

.method private blacklist logToProto(JI[Ljava/lang/Object;)V
    .registers 24
    .param p1, "messageHash"    # J
    .param p3, "paramsMask"    # I
    .param p4, "args"    # [Ljava/lang/Object;

    .line 164
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    const-string v3, "ProtoLog"

    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->isProtoEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    .line 165
    return-void

    .line 168
    :cond_d
    :try_start_d
    new-instance v0, Landroid/util/proto/ProtoOutputStream;

    iget v4, v1, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mPerChunkSize:I

    invoke-direct {v0, v4}, Landroid/util/proto/ProtoOutputStream;-><init>(I)V

    move-object v4, v0

    .line 169
    .local v4, "os":Landroid/util/proto/ProtoOutputStream;
    const-wide v5, 0x20b00000004L

    invoke-virtual {v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v5

    .line 170
    .local v5, "token":J
    const-wide v7, 0x11000000007L

    move-wide/from16 v9, p1

    invoke-virtual {v4, v7, v8, v9, v10}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 171
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v7

    const-wide v11, 0x10600000002L

    invoke-virtual {v4, v11, v12, v7, v8}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_34} :catch_141

    .line 173
    if-eqz v2, :cond_132

    .line 174
    const/4 v0, 0x0

    .line 175
    .local v0, "argIndex":I
    :try_start_37
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 176
    .local v7, "longParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Long;>;"
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 177
    .local v8, "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 178
    .local v11, "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    array-length v12, v2

    const/4 v13, 0x0

    move v14, v13

    move v13, v0

    .end local v0    # "argIndex":I
    .local v13, "argIndex":I
    :goto_4a
    if-ge v14, v12, :cond_c8

    aget-object v0, v2, v14

    move-object v15, v0

    .line 179
    .local v15, "o":Ljava/lang/Object;
    move/from16 v2, p3

    invoke-static {v2, v13}, Lcom/android/internal/protolog/common/LogDataType;->bitmaskToLogDataType(II)I

    move-result v0
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_55} :catch_13d

    move/from16 v16, v0

    .line 181
    .local v16, "type":I
    const-wide v9, 0x20900000003L

    packed-switch v16, :pswitch_data_148

    goto :goto_bb

    .line 192
    :pswitch_60
    :try_start_60
    move-object v0, v15

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_bb

    .line 189
    :pswitch_6f
    move-object v0, v15

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    goto :goto_bb

    .line 186
    :pswitch_7e
    move-object v0, v15

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    goto :goto_bb

    .line 183
    :pswitch_8d
    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v9, v10, v0}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V
    :try_end_94
    .catch Ljava/lang/ClassCastException; {:try_start_60 .. :try_end_94} :catch_95
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_94} :catch_141

    .line 184
    goto :goto_bb

    .line 195
    :catch_95
    move-exception v0

    .line 197
    .local v0, "ex":Ljava/lang/ClassCastException;
    :try_start_96
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "(INVALID PARAMS_MASK) "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-wide v1, 0x20900000003L

    invoke-virtual {v4, v1, v2, v9}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 198
    const-string v1, "Invalid ProtoLog paramsMask"

    invoke-static {v3, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_bc

    .line 199
    .end local v0    # "ex":Ljava/lang/ClassCastException;
    :goto_bb
    nop

    .line 200
    :goto_bc
    nop

    .end local v15    # "o":Ljava/lang/Object;
    .end local v16    # "type":I
    add-int/lit8 v13, v13, 0x1

    .line 178
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move-wide/from16 v9, p1

    move-object/from16 v2, p4

    goto :goto_4a

    .line 202
    :cond_c8
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_e8

    .line 203
    nop

    .line 204
    invoke-virtual {v7}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToLong(Ljava/util/function/ToLongFunction;)Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/LongStream;->toArray()[J

    move-result-object v0

    .line 203
    const-wide v1, 0x51200000004L

    invoke-virtual {v4, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->writePackedSInt64(J[J)V

    .line 206
    :cond_e8
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_108

    .line 207
    nop

    .line 208
    invoke-virtual {v8}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->toArray()[D

    move-result-object v0

    .line 207
    const-wide v1, 0x50100000005L

    invoke-virtual {v4, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->writePackedDouble(J[D)V

    .line 210
    :cond_108
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_132

    .line 211
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Z

    .line 212
    .local v0, "arr":[Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_115
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_12a

    .line 213
    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v0, v1

    .line 212
    add-int/lit8 v1, v1, 0x1

    goto :goto_115

    .line 215
    .end local v1    # "i":I
    :cond_12a
    const-wide v1, 0x50800000006L

    invoke-virtual {v4, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->writePackedBool(J[Z)V

    .line 218
    .end local v0    # "arr":[Z
    .end local v7    # "longParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Long;>;"
    .end local v8    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .end local v11    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .end local v13    # "argIndex":I
    :cond_132
    invoke-virtual {v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->end(J)V
    :try_end_135
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_135} :catch_13d

    .line 219
    move-object/from16 v1, p0

    :try_start_137
    iget-object v0, v1, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mBuffer:Lcom/android/internal/util/TraceBuffer;

    invoke-virtual {v0, v4}, Lcom/android/internal/util/TraceBuffer;->add(Ljava/lang/Object;)V
    :try_end_13c
    .catch Ljava/lang/Exception; {:try_start_137 .. :try_end_13c} :catch_141

    .line 222
    .end local v4    # "os":Landroid/util/proto/ProtoOutputStream;
    .end local v5    # "token":J
    goto :goto_147

    .line 220
    :catch_13d
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_142

    :catch_141
    move-exception v0

    .line 221
    .local v0, "e":Ljava/lang/Exception;
    :goto_142
    const-string v2, "Exception while logging to proto"

    invoke-static {v3, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 223
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_147
    return-void

    :pswitch_data_148
    .packed-switch 0x0
        :pswitch_8d
        :pswitch_7e
        :pswitch_6f
        :pswitch_60
    .end packed-switch
.end method

.method private varargs blacklist setLogging(ZZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I
    .registers 10
    .param p1, "setTextLogging"    # Z
    .param p2, "value"    # Z
    .param p3, "logger"    # Lcom/android/internal/protolog/common/ILogger;
    .param p4, "groups"    # [Ljava/lang/String;

    .line 276
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v1, p4

    if-ge v0, v1, :cond_34

    .line 277
    aget-object v1, p4, v0

    .line 278
    .local v1, "group":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    invoke-virtual {v2, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/protolog/common/IProtoLogGroup;

    .line 279
    .local v2, "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    if-eqz v2, :cond_1c

    .line 280
    if-eqz p1, :cond_16

    .line 281
    invoke-interface {v2, p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->setLogToLogcat(Z)V

    goto :goto_19

    .line 283
    :cond_16
    invoke-interface {v2, p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->setLogToProto(Z)V

    .line 276
    .end local v1    # "group":Ljava/lang/String;
    .end local v2    # "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    :goto_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 286
    .restart local v1    # "group":Ljava/lang/String;
    .restart local v2    # "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    :cond_1c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No IProtoLogGroup named "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p3, v3}, Lcom/android/internal/protolog/common/ILogger;->log(Ljava/lang/String;)V

    .line 287
    const/4 v3, -0x1

    return v3

    .line 291
    .end local v0    # "i":I
    .end local v1    # "group":Ljava/lang/String;
    .end local v2    # "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    :cond_34
    iget-object v0, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mCacheUpdater:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 292
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist unknownCommand(Ljava/io/PrintWriter;)I
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 296
    const-string v0, "Unknown command"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 297
    const-string v0, "Window manager logging options:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 298
    const-string v0, "  start: Start proto logging"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 299
    const-string v0, "  stop: Stop proto logging"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 300
    const-string v0, "  enable [group...]: Enable proto logging for given groups"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 301
    const-string v0, "  disable [group...]: Disable proto logging for given groups"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 302
    const-string v0, "  enable-text [group...]: Enable logcat logging for given groups"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 303
    const-string v0, "  disable-text [group...]: Disable logcat logging for given groups"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 304
    const/4 v0, -0x1

    return v0
.end method

.method private blacklist writeProtoLogToFileLocked()V
    .registers 8

    .line 367
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    sub-long/2addr v0, v2

    .line 368
    .local v0, "offset":J
    new-instance v2, Landroid/util/proto/ProtoOutputStream;

    iget v3, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mPerChunkSize:I

    invoke-direct {v2, v3}, Landroid/util/proto/ProtoOutputStream;-><init>(I)V

    .line 369
    .local v2, "proto":Landroid/util/proto/ProtoOutputStream;
    const-wide v3, 0x10600000001L

    const-wide v5, 0x474f4c4f544f5250L

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 370
    const-string v3, "2.0.0"

    const-wide v4, 0x10900000002L

    invoke-virtual {v2, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 371
    const-wide v3, 0x10600000003L

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 372
    iget-object v3, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mBuffer:Lcom/android/internal/util/TraceBuffer;

    iget-object v4, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogFile:Ljava/io/File;

    invoke-virtual {v3, v4, v2}, Lcom/android/internal/util/TraceBuffer;->writeTraceToFile(Ljava/io/File;Ljava/lang/Object;)V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3a} :catch_3b

    .line 375
    .end local v0    # "offset":J
    .end local v2    # "proto":Landroid/util/proto/ProtoOutputStream;
    goto :goto_43

    .line 373
    :catch_3b
    move-exception v0

    .line 374
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "ProtoLog"

    const-string v2, "Unable to write buffer to file"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 376
    .end local v0    # "e":Ljava/io/IOException;
    :goto_43
    return-void
.end method


# virtual methods
.method public blacklist getStatus()Ljava/lang/String;
    .registers 5

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProtoLog status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 352
    invoke-virtual {p0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->isProtoEnabled()Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "Enabled"

    goto :goto_16

    :cond_14
    const-string v1, "Disabled"

    :goto_16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nEnabled log groups: \n  Proto: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    .line 354
    invoke-virtual {v1}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda1;-><init>()V

    .line 356
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, " "

    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n  Logcat: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    .line 358
    invoke-virtual {v1}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda1;-><init>()V

    .line 360
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nLogging definitions loaded: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mViewerConfig:Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;

    .line 361
    invoke-virtual {v1}, Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;->knownViewerStringsNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 351
    return-object v0
.end method

.method public blacklist isEnabled(Lcom/android/internal/protolog/common/IProtoLogGroup;Lcom/android/internal/protolog/common/LogLevel;)Z
    .registers 4
    .param p1, "group"    # Lcom/android/internal/protolog/common/IProtoLogGroup;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;

    .line 411
    invoke-interface {p1}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToLogcat()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-interface {p1}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToProto()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->isProtoEnabled()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method public blacklist isProtoEnabled()Z
    .registers 2

    .line 271
    iget-boolean v0, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabledLockFree:Z

    return v0
.end method

.method public blacklist log(Lcom/android/internal/protolog/common/LogLevel;Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V
    .registers 16
    .param p1, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p2, "group"    # Lcom/android/internal/protolog/common/IProtoLogGroup;
    .param p3, "messageHash"    # J
    .param p5, "paramsMask"    # I
    .param p6, "messageString"    # Ljava/lang/String;
    .param p7, "args"    # [Ljava/lang/Object;

    .line 101
    invoke-interface {p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToProto()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 102
    invoke-direct {p0, p3, p4, p5, p7}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logToProto(JI[Ljava/lang/Object;)V

    .line 104
    :cond_9
    invoke-interface {p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToLogcat()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 105
    invoke-interface {p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->getTag()Ljava/lang/String;

    move-result-object v2

    move-object v1, p0

    move-object v3, p1

    move-wide v4, p3

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;JLjava/lang/String;[Ljava/lang/Object;)V

    .line 107
    :cond_1b
    return-void
.end method

.method public blacklist onShellCommand(Landroid/os/ShellCommand;)I
    .registers 11
    .param p1, "shell"    # Landroid/os/ShellCommand;

    .line 311
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 312
    .local v0, "pw":Ljava/io/PrintWriter;
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v1

    .line 313
    .local v1, "cmd":Ljava/lang/String;
    if-nez v1, :cond_f

    .line 314
    invoke-direct {p0, v0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->unknownCommand(Ljava/io/PrintWriter;)I

    move-result v2

    return v2

    .line 316
    :cond_f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 318
    .local v2, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_14
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "arg":Ljava/lang/String;
    if-eqz v3, :cond_1f

    .line 319
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 321
    :cond_1f
    new-instance v3, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lcom/android/internal/protolog/LegacyProtoLogImpl$$ExternalSyntheticLambda3;-><init>(Ljava/io/PrintWriter;)V

    .line 322
    .local v3, "logger":Lcom/android/internal/protolog/common/ILogger;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 323
    .local v5, "groups":[Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    sparse-switch v6, :sswitch_data_b4

    :cond_39
    goto :goto_80

    :sswitch_3a
    const-string v6, "disable"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    const/4 v6, 0x5

    goto :goto_81

    :sswitch_44
    const-string v6, "start"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    move v6, v8

    goto :goto_81

    :sswitch_4e
    const-string v6, "stop"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    move v6, v7

    goto :goto_81

    :sswitch_58
    const-string v6, "status"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    const/4 v6, 0x2

    goto :goto_81

    :sswitch_62
    const-string v6, "disable-text"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    const/4 v6, 0x6

    goto :goto_81

    :sswitch_6c
    const-string v6, "enable"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    const/4 v6, 0x3

    goto :goto_81

    :sswitch_76
    const-string v6, "enable-text"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_39

    const/4 v6, 0x4

    goto :goto_81

    :goto_80
    const/4 v6, -0x1

    :goto_81
    packed-switch v6, :pswitch_data_d2

    .line 343
    invoke-direct {p0, v0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->unknownCommand(Ljava/io/PrintWriter;)I

    move-result v6

    return v6

    .line 341
    :pswitch_89
    invoke-direct {p0, v7, v8, v3, v5}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->setLogging(ZZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v6

    return v6

    .line 339
    :pswitch_8e
    invoke-direct {p0, v8, v8, v3, v5}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->setLogging(ZZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v6

    return v6

    .line 336
    :pswitch_93
    iget-object v6, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mViewerConfig:Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;

    iget-object v8, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLegacyViewerConfigFilename:Ljava/lang/String;

    invoke-virtual {v6, v3, v8}, Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;->loadViewerConfig(Lcom/android/internal/protolog/common/ILogger;Ljava/lang/String;)V

    .line 337
    invoke-direct {p0, v7, v7, v3, v5}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->setLogging(ZZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v6

    return v6

    .line 334
    :pswitch_9f
    invoke-direct {p0, v8, v7, v3, v5}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->setLogging(ZZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v6

    return v6

    .line 331
    :pswitch_a4
    invoke-virtual {p0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->getStatus()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 332
    return v8

    .line 328
    :pswitch_ac
    invoke-virtual {p0, v0, v7}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->stopProtoLog(Ljava/io/PrintWriter;Z)V

    .line 329
    return v8

    .line 325
    :pswitch_b0
    invoke-virtual {p0, v0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->startProtoLog(Ljava/io/PrintWriter;)V

    .line 326
    return v8

    :sswitch_data_b4
    .sparse-switch
        -0x57eac4c9 -> :sswitch_76
        -0x4d6ada7d -> :sswitch_6c
        -0x3d842b0e -> :sswitch_62
        -0x3532300e -> :sswitch_58
        0x360802 -> :sswitch_4e
        0x68ac462 -> :sswitch_44
        0x639e22e8 -> :sswitch_3a
    .end sparse-switch

    :pswitch_data_d2
    .packed-switch 0x0
        :pswitch_b0
        :pswitch_ac
        :pswitch_a4
        :pswitch_9f
        :pswitch_93
        :pswitch_8e
        :pswitch_89
    .end packed-switch
.end method

.method public blacklist passToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;)V
    .registers 6
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p3, "message"    # Ljava/lang/String;

    .line 141
    sget-object v0, Lcom/android/internal/protolog/LegacyProtoLogImpl$1;->$SwitchMap$com$android$internal$protolog$common$LogLevel:[I

    invoke-virtual {p2}, Lcom/android/internal/protolog/common/LogLevel;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_26

    goto :goto_24

    .line 158
    :pswitch_c
    invoke-static {p1, p3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_24

    .line 155
    :pswitch_10
    invoke-static {p1, p3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    goto :goto_24

    .line 152
    :pswitch_14
    invoke-static {p1, p3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    goto :goto_24

    .line 149
    :pswitch_18
    invoke-static {p1, p3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    goto :goto_24

    .line 146
    :pswitch_1c
    invoke-static {p1, p3}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    goto :goto_24

    .line 143
    :pswitch_20
    invoke-static {p1, p3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    nop

    .line 161
    :goto_24
    return-void

    nop

    :pswitch_data_26
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1c
        :pswitch_18
        :pswitch_14
        :pswitch_10
        :pswitch_c
    .end packed-switch
.end method

.method public blacklist startLoggingToLogcat([Ljava/lang/String;Lcom/android/internal/protolog/common/ILogger;)I
    .registers 5
    .param p1, "groups"    # [Ljava/lang/String;
    .param p2, "logger"    # Lcom/android/internal/protolog/common/ILogger;

    .line 393
    iget-object v0, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mViewerConfig:Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;

    iget-object v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLegacyViewerConfigFilename:Ljava/lang/String;

    invoke-virtual {v0, p2, v1}, Lcom/android/internal/protolog/LegacyProtoLogViewerConfigReader;->loadViewerConfig(Lcom/android/internal/protolog/common/ILogger;Ljava/lang/String;)V

    .line 394
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0, p2, p1}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->setLogging(ZZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist startProtoLog(Ljava/io/PrintWriter;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 231
    invoke-virtual {p0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->isProtoEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 232
    return-void

    .line 234
    :cond_7
    iget-object v0, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 235
    :try_start_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Start logging to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 236
    iget-object v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mBuffer:Lcom/android/internal/util/TraceBuffer;

    invoke-virtual {v1}, Lcom/android/internal/util/TraceBuffer;->resetBuffer()V

    .line 237
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabled:Z

    .line 238
    iput-boolean v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabledLockFree:Z

    .line 239
    monitor-exit v0

    .line 240
    return-void

    .line 239
    :catchall_34
    move-exception v1

    monitor-exit v0
    :try_end_36
    .catchall {:try_start_a .. :try_end_36} :catchall_34

    throw v1
.end method

.method public blacklist stopLoggingToLogcat([Ljava/lang/String;Lcom/android/internal/protolog/common/ILogger;)I
    .registers 5
    .param p1, "groups"    # [Ljava/lang/String;
    .param p2, "logger"    # Lcom/android/internal/protolog/common/ILogger;

    .line 404
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2, p1}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->setLogging(ZZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist stopProtoLog(Ljava/io/PrintWriter;Z)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "writeToFile"    # Z

    .line 249
    invoke-virtual {p0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->isProtoEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 250
    return-void

    .line 252
    :cond_7
    iget-object v0, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 253
    :try_start_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stop logging to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Waiting for log to flush."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 254
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabledLockFree:Z

    iput-boolean v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabled:Z

    .line 255
    if-eqz p2, :cond_55

    .line 256
    invoke-direct {p0}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->writeProtoLogToFileLocked()V

    .line 257
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Log written to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mLogFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 258
    iget-object v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mBuffer:Lcom/android/internal/util/TraceBuffer;

    invoke-virtual {v1}, Lcom/android/internal/util/TraceBuffer;->resetBuffer()V

    .line 260
    :cond_55
    iget-boolean v1, p0, Lcom/android/internal/protolog/LegacyProtoLogImpl;->mProtoLogEnabled:Z

    if-nez v1, :cond_5b

    .line 264
    monitor-exit v0

    .line 265
    return-void

    .line 261
    :cond_5b
    const-string v1, "ERROR: logging was re-enabled while waiting for flush."

    invoke-static {p1, v1}, Lcom/android/internal/protolog/LegacyProtoLogImpl;->logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 262
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "logging enabled while waiting for flush."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/internal/protolog/LegacyProtoLogImpl;
    .end local p1    # "pw":Ljava/io/PrintWriter;
    .end local p2    # "writeToFile":Z
    throw v1

    .line 264
    .restart local p0    # "this":Lcom/android/internal/protolog/LegacyProtoLogImpl;
    .restart local p1    # "pw":Ljava/io/PrintWriter;
    .restart local p2    # "writeToFile":Z
    :catchall_68
    move-exception v1

    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_a .. :try_end_6a} :catchall_68

    throw v1
.end method
