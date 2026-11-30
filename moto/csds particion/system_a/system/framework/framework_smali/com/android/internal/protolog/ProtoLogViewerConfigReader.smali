.class public Lcom/android/internal/protolog/ProtoLogViewerConfigReader;
.super Ljava/lang/Object;
.source "ProtoLogViewerConfigReader.java"


# instance fields
.field private blacklist mLogMessageMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mViewerConfigInputStreamProvider:Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;)V
    .registers 3
    .param p1, "viewerConfigInputStreamProvider"    # Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;

    .line 21
    iput-object p1, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mViewerConfigInputStreamProvider:Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;

    .line 22
    return-void
.end method

.method private blacklist doLoadViewerConfig()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;

    .line 62
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mViewerConfigInputStreamProvider:Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;

    invoke-interface {v0}, Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;->getInputStream()Landroid/util/proto/ProtoInputStream;

    move-result-object v0

    .line 64
    .local v0, "pis":Landroid/util/proto/ProtoInputStream;
    :cond_d
    :goto_d
    invoke-virtual {v0}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_6f

    .line 65
    invoke-virtual {v0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_d

    .line 66
    const-wide v3, 0x20b00000001L

    invoke-virtual {v0, v3, v4}, Landroid/util/proto/ProtoInputStream;->start(J)J

    move-result-wide v3

    .line 68
    .local v3, "inMessageToken":J
    const-wide/16 v5, 0x0

    .line 69
    .local v5, "messageId":J
    const/4 v1, 0x0

    .line 70
    .local v1, "message":Ljava/lang/String;
    :goto_27
    invoke-virtual {v0}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v7

    if-eq v7, v2, :cond_4a

    .line 71
    invoke-virtual {v0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v7

    packed-switch v7, :pswitch_data_70

    goto :goto_49

    .line 76
    :pswitch_35
    const-wide v7, 0x10900000002L

    invoke-virtual {v0, v7, v8}, Landroid/util/proto/ProtoInputStream;->readString(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_49

    .line 73
    :pswitch_3f
    const-wide v7, 0x10600000001L

    invoke-virtual {v0, v7, v8}, Landroid/util/proto/ProtoInputStream;->readLong(J)J

    move-result-wide v5

    .line 74
    nop

    .line 77
    :goto_49
    goto :goto_27

    .line 81
    :cond_4a
    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-eqz v2, :cond_67

    .line 85
    if-eqz v1, :cond_5f

    .line 89
    iget-object v2, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v2, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    invoke-virtual {v0, v3, v4}, Landroid/util/proto/ProtoInputStream;->end(J)V

    .line 92
    .end local v1    # "message":Ljava/lang/String;
    .end local v3    # "inMessageToken":J
    .end local v5    # "messageId":J
    goto :goto_d

    .line 86
    .restart local v1    # "message":Ljava/lang/String;
    .restart local v3    # "inMessageToken":J
    .restart local v5    # "messageId":J
    :cond_5f
    new-instance v2, Ljava/io/IOException;

    const-string v7, "Failed to get message string"

    invoke-direct {v2, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 82
    :cond_67
    new-instance v2, Ljava/io/IOException;

    const-string v7, "Failed to get message id"

    invoke-direct {v2, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 94
    .end local v1    # "message":Ljava/lang/String;
    .end local v3    # "inMessageToken":J
    .end local v5    # "messageId":J
    :cond_6f
    return-void

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_35
    .end packed-switch
.end method


# virtual methods
.method public declared-synchronized blacklist getViewerString(J)Ljava/lang/String;
    .registers 5
    .param p1, "messageHash"    # J

    monitor-enter p0

    .line 29
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;

    if-eqz v0, :cond_13

    .line 30
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_16

    monitor-exit p0

    return-object v0

    .line 32
    .end local p0    # "this":Lcom/android/internal/protolog/ProtoLogViewerConfigReader;
    :cond_13
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 28
    .end local p1    # "messageHash":J
    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist loadViewerConfig(Lcom/android/internal/protolog/common/ILogger;)V
    .registers 5
    .param p1, "logger"    # Lcom/android/internal/protolog/common/ILogger;

    monitor-enter p0

    .line 40
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_46

    if-eqz v0, :cond_7

    .line 41
    monitor-exit p0

    return-void

    .line 45
    :cond_7
    :try_start_7
    invoke-direct {p0}, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->doLoadViewerConfig()V

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Loaded "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " log definitions"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/android/internal/protolog/common/ILogger;->log(Ljava/lang/String;)V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_2c} :catch_2d
    .catchall {:try_start_7 .. :try_end_2c} :catchall_46

    .line 50
    goto :goto_44

    .line 47
    .end local p0    # "this":Lcom/android/internal/protolog/ProtoLogViewerConfigReader;
    :catch_2d
    move-exception v0

    .line 48
    .local v0, "e":Ljava/io/IOException;
    :try_start_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to load log definitions: IOException while processing viewer config"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/android/internal/protolog/common/ILogger;->log(Ljava/lang/String;)V
    :try_end_44
    .catchall {:try_start_2e .. :try_end_44} :catchall_46

    .line 51
    .end local v0    # "e":Ljava/io/IOException;
    :goto_44
    monitor-exit p0

    return-void

    .line 39
    .end local p1    # "logger":Lcom/android/internal/protolog/common/ILogger;
    :catchall_46
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist unloadViewerConfig()V
    .registers 2

    monitor-enter p0

    .line 57
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->mLogMessageMap:Ljava/util/Map;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 58
    monitor-exit p0

    return-void

    .line 56
    .end local p0    # "this":Lcom/android/internal/protolog/ProtoLogViewerConfigReader;
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method
