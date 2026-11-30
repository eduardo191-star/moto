.class public Lcom/android/internal/protolog/ProtoLogDataSource;
.super Landroid/tracing/perfetto/DataSource;
.source "ProtoLogDataSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;,
        Lcom/android/internal/protolog/ProtoLogDataSource$Instance;,
        Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;,
        Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;,
        Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/tracing/perfetto/DataSource<",
        "Lcom/android/internal/protolog/ProtoLogDataSource$Instance;",
        "Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;",
        "Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;",
        ">;"
    }
.end annotation


# instance fields
.field private final blacklist mOnFlush:Ljava/lang/Runnable;

.field private final blacklist mOnStart:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mOnStop:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/Consumer;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V
    .registers 5
    .param p2, "onFlush"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;)V"
        }
    .end annotation

    .line 57
    .local p1, "onStart":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;>;"
    .local p3, "onStop":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;>;"
    const-string v0, "android.protolog"

    invoke-direct {p0, v0}, Landroid/tracing/perfetto/DataSource;-><init>(Ljava/lang/String;)V

    .line 58
    iput-object p1, p0, Lcom/android/internal/protolog/ProtoLogDataSource;->mOnStart:Ljava/util/function/Consumer;

    .line 59
    iput-object p2, p0, Lcom/android/internal/protolog/ProtoLogDataSource;->mOnFlush:Ljava/lang/Runnable;

    .line 60
    iput-object p3, p0, Lcom/android/internal/protolog/ProtoLogDataSource;->mOnStop:Ljava/util/function/Consumer;

    .line 61
    return-void
.end method

.method private blacklist readProtoLogConfig(Landroid/util/proto/ProtoInputStream;)Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    .registers 20
    .param p1, "configStream"    # Landroid/util/proto/ProtoInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    move-object/from16 v0, p1

    const-wide v1, 0x10b0000007eL

    invoke-virtual {v0, v1, v2}, Landroid/util/proto/ProtoInputStream;->start(J)J

    move-result-wide v1

    .line 186
    .local v1, "config_token":J
    sget-object v3, Lcom/android/internal/protolog/common/LogLevel;->WTF:Lcom/android/internal/protolog/common/LogLevel;

    .line 187
    .local v3, "defaultLogFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 189
    .local v4, "groupConfigs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;>;"
    :cond_12
    :goto_12
    invoke-virtual/range {p1 .. p1}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_c4

    .line 190
    invoke-virtual/range {p1 .. p1}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v5

    const-wide v7, 0x10e00000002L

    const/4 v9, 0x2

    if-ne v5, v9, :cond_38

    .line 191
    invoke-virtual {v0, v7, v8}, Landroid/util/proto/ProtoInputStream;->readInt(J)I

    move-result v5

    .line 192
    .local v5, "tracingMode":I
    packed-switch v5, :pswitch_data_ce

    .line 199
    new-instance v6, Ljava/lang/RuntimeException;

    const-string v7, "Unhandled ProtoLog tracing mode type"

    invoke-direct {v6, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 196
    :pswitch_34
    sget-object v3, Lcom/android/internal/protolog/common/LogLevel;->DEBUG:Lcom/android/internal/protolog/common/LogLevel;

    .line 197
    goto :goto_38

    .line 194
    :pswitch_37
    nop

    .line 202
    .end local v5    # "tracingMode":I
    :cond_38
    :goto_38
    invoke-virtual/range {p1 .. p1}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v5

    const/4 v10, 0x1

    if-ne v5, v10, :cond_12

    .line 203
    const-wide v11, 0x20b00000001L

    invoke-virtual {v0, v11, v12}, Landroid/util/proto/ProtoInputStream;->start(J)J

    move-result-wide v11

    .line 205
    .local v11, "group_overrides_token":J
    const/4 v5, 0x0

    .line 206
    .local v5, "tag":Ljava/lang/String;
    move-object v13, v3

    .line 207
    .local v13, "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    const/4 v14, 0x0

    .line 208
    .local v14, "collectStackTrace":Z
    :goto_4b
    invoke-virtual/range {p1 .. p1}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v15

    if-eq v15, v6, :cond_a9

    .line 209
    invoke-virtual/range {p1 .. p1}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v15

    if-ne v15, v10, :cond_63

    .line 210
    move-wide/from16 v16, v11

    .end local v11    # "group_overrides_token":J
    .local v16, "group_overrides_token":J
    const-wide v10, 0x10900000001L

    invoke-virtual {v0, v10, v11}, Landroid/util/proto/ProtoInputStream;->readString(J)Ljava/lang/String;

    move-result-object v5

    goto :goto_65

    .line 209
    .end local v16    # "group_overrides_token":J
    .restart local v11    # "group_overrides_token":J
    :cond_63
    move-wide/from16 v16, v11

    .line 212
    .end local v11    # "group_overrides_token":J
    .restart local v16    # "group_overrides_token":J
    :goto_65
    invoke-virtual/range {p1 .. p1}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v10

    if-ne v10, v9, :cond_91

    .line 213
    invoke-virtual {v0, v7, v8}, Landroid/util/proto/ProtoInputStream;->readInt(J)I

    move-result v10

    .line 214
    .local v10, "logFromInt":I
    packed-switch v10, :pswitch_data_d6

    .line 240
    new-instance v6, Ljava/lang/RuntimeException;

    const-string v7, "Unhandled log level"

    invoke-direct {v6, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 236
    :pswitch_7a
    sget-object v11, Lcom/android/internal/protolog/common/LogLevel;->WTF:Lcom/android/internal/protolog/common/LogLevel;

    .line 237
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .local v11, "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    move-object v13, v11

    goto :goto_91

    .line 232
    .end local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    :pswitch_7e
    sget-object v11, Lcom/android/internal/protolog/common/LogLevel;->ERROR:Lcom/android/internal/protolog/common/LogLevel;

    .line 233
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    move-object v13, v11

    goto :goto_91

    .line 228
    .end local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    :pswitch_82
    sget-object v11, Lcom/android/internal/protolog/common/LogLevel;->WARN:Lcom/android/internal/protolog/common/LogLevel;

    .line 229
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    move-object v13, v11

    goto :goto_91

    .line 224
    .end local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    :pswitch_86
    sget-object v11, Lcom/android/internal/protolog/common/LogLevel;->INFO:Lcom/android/internal/protolog/common/LogLevel;

    .line 225
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    move-object v13, v11

    goto :goto_91

    .line 220
    .end local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    :pswitch_8a
    sget-object v11, Lcom/android/internal/protolog/common/LogLevel;->VERBOSE:Lcom/android/internal/protolog/common/LogLevel;

    .line 221
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    move-object v13, v11

    goto :goto_91

    .line 216
    .end local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    :pswitch_8e
    sget-object v11, Lcom/android/internal/protolog/common/LogLevel;->DEBUG:Lcom/android/internal/protolog/common/LogLevel;

    .line 217
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    move-object v13, v11

    .line 244
    .end local v10    # "logFromInt":I
    .end local v11    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    :cond_91
    :goto_91
    invoke-virtual/range {p1 .. p1}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v10

    const/4 v11, 0x3

    if-ne v10, v11, :cond_a5

    .line 245
    const-wide v10, 0x10800000003L

    invoke-virtual {v0, v10, v11}, Landroid/util/proto/ProtoInputStream;->readBoolean(J)Z

    move-result v14

    move-wide/from16 v11, v16

    const/4 v10, 0x1

    goto :goto_4b

    .line 244
    :cond_a5
    move-wide/from16 v11, v16

    const/4 v10, 0x1

    goto :goto_4b

    .line 249
    .end local v16    # "group_overrides_token":J
    .local v11, "group_overrides_token":J
    :cond_a9
    move-wide/from16 v16, v11

    .end local v11    # "group_overrides_token":J
    .restart local v16    # "group_overrides_token":J
    if-eqz v5, :cond_bc

    .line 254
    new-instance v6, Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;

    invoke-direct {v6, v13, v14}, Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;-><init>(Lcom/android/internal/protolog/common/LogLevel;Z)V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    move-wide/from16 v6, v16

    .end local v16    # "group_overrides_token":J
    .local v6, "group_overrides_token":J
    invoke-virtual {v0, v6, v7}, Landroid/util/proto/ProtoInputStream;->end(J)V

    .line 257
    .end local v5    # "tag":Ljava/lang/String;
    .end local v6    # "group_overrides_token":J
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .end local v14    # "collectStackTrace":Z
    goto/16 :goto_12

    .line 250
    .restart local v5    # "tag":Ljava/lang/String;
    .restart local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v14    # "collectStackTrace":Z
    .restart local v16    # "group_overrides_token":J
    :cond_bc
    new-instance v8, Ljava/lang/RuntimeException;

    const-string v9, "Failed to decode proto config. Got a group override without a group tag."

    invoke-direct {v8, v9}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 260
    .end local v5    # "tag":Ljava/lang/String;
    .end local v13    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    .end local v14    # "collectStackTrace":Z
    .end local v16    # "group_overrides_token":J
    :cond_c4
    invoke-virtual {v0, v1, v2}, Landroid/util/proto/ProtoInputStream;->end(J)V

    .line 262
    new-instance v5, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    const/4 v6, 0x0

    invoke-direct {v5, v3, v4, v6}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;-><init>(Lcom/android/internal/protolog/common/LogLevel;Ljava/util/Map;Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig-IA;)V

    return-object v5

    :pswitch_data_ce
    .packed-switch 0x0
        :pswitch_37
        :pswitch_34
    .end packed-switch

    :pswitch_data_d6
    .packed-switch 0x1
        :pswitch_8e
        :pswitch_8a
        :pswitch_86
        :pswitch_82
        :pswitch_7e
        :pswitch_7a
    .end packed-switch
.end method


# virtual methods
.method public blacklist createIncrementalState(Landroid/tracing/perfetto/CreateIncrementalStateArgs;)Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/tracing/perfetto/CreateIncrementalStateArgs<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$Instance;",
            ">;)",
            "Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;"
        }
    .end annotation

    .line 106
    .local p1, "args":Landroid/tracing/perfetto/CreateIncrementalStateArgs;, "Landroid/tracing/perfetto/CreateIncrementalStateArgs<Lcom/android/internal/protolog/ProtoLogDataSource$Instance;>;"
    new-instance v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;

    invoke-direct {v0}, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;-><init>()V

    return-object v0
.end method

.method public bridge synthetic blacklist createIncrementalState(Landroid/tracing/perfetto/CreateIncrementalStateArgs;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1}, Lcom/android/internal/protolog/ProtoLogDataSource;->createIncrementalState(Landroid/tracing/perfetto/CreateIncrementalStateArgs;)Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist createInstance(Landroid/util/proto/ProtoInputStream;I)Landroid/tracing/perfetto/DataSourceInstance;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/protolog/ProtoLogDataSource;->createInstance(Landroid/util/proto/ProtoInputStream;I)Lcom/android/internal/protolog/ProtoLogDataSource$Instance;

    move-result-object p1

    return-object p1
.end method

.method public blacklist createInstance(Landroid/util/proto/ProtoInputStream;I)Lcom/android/internal/protolog/ProtoLogDataSource$Instance;
    .registers 12
    .param p1, "configStream"    # Landroid/util/proto/ProtoInputStream;
    .param p2, "instanceIndex"    # I

    .line 65
    const/4 v0, 0x0

    .line 68
    .local v0, "config":Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_5} :catch_41

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2a

    .line 70
    :try_start_8
    invoke-virtual {p1}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v1

    const/16 v2, 0x7e

    if-ne v1, v2, :cond_20

    .line 71
    if-nez v0, :cond_18

    .line 74
    invoke-direct {p0, p1}, Lcom/android/internal/protolog/ProtoLogDataSource;->readProtoLogConfig(Landroid/util/proto/ProtoInputStream;)Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    move-result-object v1

    move-object v0, v1

    goto :goto_20

    .line 72
    :cond_18
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "ProtoLog config already set in loop"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v0    # "config":Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    .end local p0    # "this":Lcom/android/internal/protolog/ProtoLogDataSource;
    .end local p1    # "configStream":Landroid/util/proto/ProtoInputStream;
    .end local p2    # "instanceIndex":I
    throw v1
    :try_end_20
    .catch Landroid/util/proto/WireTypeMismatchException; {:try_start_8 .. :try_end_20} :catch_21
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_20} :catch_41

    .line 78
    .restart local v0    # "config":Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    .restart local p0    # "this":Lcom/android/internal/protolog/ProtoLogDataSource;
    .restart local p1    # "configStream":Landroid/util/proto/ProtoInputStream;
    .restart local p2    # "instanceIndex":I
    :cond_20
    :goto_20
    goto :goto_1

    .line 76
    :catch_21
    move-exception v1

    .line 77
    .local v1, "e":Landroid/util/proto/WireTypeMismatchException;
    :try_start_22
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Failed to parse ProtoLog DataSource config"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "config":Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    .end local p0    # "this":Lcom/android/internal/protolog/ProtoLogDataSource;
    .end local p1    # "configStream":Landroid/util/proto/ProtoInputStream;
    .end local p2    # "instanceIndex":I
    throw v2
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_2a} :catch_41

    .line 82
    .end local v1    # "e":Landroid/util/proto/WireTypeMismatchException;
    .restart local v0    # "config":Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    .restart local p0    # "this":Lcom/android/internal/protolog/ProtoLogDataSource;
    .restart local p1    # "configStream":Landroid/util/proto/ProtoInputStream;
    .restart local p2    # "instanceIndex":I
    :cond_2a
    nop

    .line 84
    if-nez v0, :cond_31

    .line 86
    invoke-static {}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->-$$Nest$sfgetDEFAULT()Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    move-result-object v0

    .line 89
    :cond_31
    new-instance v8, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;

    iget-object v5, p0, Lcom/android/internal/protolog/ProtoLogDataSource;->mOnStart:Ljava/util/function/Consumer;

    iget-object v6, p0, Lcom/android/internal/protolog/ProtoLogDataSource;->mOnFlush:Ljava/lang/Runnable;

    iget-object v7, p0, Lcom/android/internal/protolog/ProtoLogDataSource;->mOnStop:Ljava/util/function/Consumer;

    move-object v1, v8

    move-object v2, p0

    move v3, p2

    move-object v4, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;-><init>(Landroid/tracing/perfetto/DataSource;ILcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;Ljava/util/function/Consumer;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V

    return-object v8

    .line 80
    :catch_41
    move-exception v1

    .line 81
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Failed to read ProtoLog DataSource config"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public blacklist createTlsState(Landroid/tracing/perfetto/CreateTlsStateArgs;)Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/tracing/perfetto/CreateTlsStateArgs<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$Instance;",
            ">;)",
            "Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;"
        }
    .end annotation

    .line 95
    .local p1, "args":Landroid/tracing/perfetto/CreateTlsStateArgs;, "Landroid/tracing/perfetto/CreateTlsStateArgs<Lcom/android/internal/protolog/ProtoLogDataSource$Instance;>;"
    invoke-virtual {p1}, Landroid/tracing/perfetto/CreateTlsStateArgs;->getDataSourceInstanceLocked()Landroid/tracing/perfetto/DataSourceInstance;

    move-result-object v0

    check-cast v0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;

    .line 96
    .local v0, "dsInstance":Lcom/android/internal/protolog/ProtoLogDataSource$Instance;
    const/4 v1, 0x0

    if-nez v0, :cond_18

    .line 98
    :try_start_9
    new-instance v2, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;

    invoke-static {}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->-$$Nest$sfgetDEFAULT()Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;-><init>(Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;Lcom/android/internal/protolog/ProtoLogDataSource$TlsState-IA;)V
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_27

    .line 101
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->close()V

    .line 98
    :cond_17
    return-object v2

    .line 100
    :cond_18
    :try_start_18
    new-instance v2, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;

    invoke-static {v0}, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->-$$Nest$fgetmConfig(Lcom/android/internal/protolog/ProtoLogDataSource$Instance;)Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;-><init>(Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;Lcom/android/internal/protolog/ProtoLogDataSource$TlsState-IA;)V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_27

    .line 101
    if-eqz v0, :cond_26

    invoke-virtual {v0}, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->close()V

    .line 100
    :cond_26
    return-object v2

    .line 95
    :catchall_27
    move-exception v1

    if-eqz v0, :cond_32

    :try_start_2a
    invoke-virtual {v0}, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    throw v1
.end method

.method public bridge synthetic blacklist createTlsState(Landroid/tracing/perfetto/CreateTlsStateArgs;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1}, Lcom/android/internal/protolog/ProtoLogDataSource;->createTlsState(Landroid/tracing/perfetto/CreateTlsStateArgs;)Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;

    move-result-object p1

    return-object p1
.end method
