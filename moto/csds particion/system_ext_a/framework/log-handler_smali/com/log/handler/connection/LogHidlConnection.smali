.class public Lcom/log/handler/connection/LogHidlConnection;
.super Lcom/log/handler/connection/AbstractLogConnection;
.source "LogHidlConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/log/handler/connection/LogHidlConnection$HidlDeathRecipient;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "LogHandler/LogHidlConnection"


# instance fields
.field mHidlDeathRecipient:Lcom/log/handler/connection/LogHidlConnection$HidlDeathRecipient;

.field private mLogCallback:Lvendor/mediatek/hardware/log/V1_0/ILogCallback;

.field private mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "serverName"    # Ljava/lang/String;

    .line 27
    invoke-direct {p0, p1}, Lcom/log/handler/connection/AbstractLogConnection;-><init>(Ljava/lang/String;)V

    .line 102
    new-instance v0, Lcom/log/handler/connection/LogHidlConnection$HidlDeathRecipient;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LogHidlConnection$HidlDeathRecipient;-><init>(Lcom/log/handler/connection/LogHidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LogHidlConnection;->mHidlDeathRecipient:Lcom/log/handler/connection/LogHidlConnection$HidlDeathRecipient;

    .line 116
    new-instance v0, Lcom/log/handler/connection/LogHidlConnection$1;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LogHidlConnection$1;-><init>(Lcom/log/handler/connection/LogHidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogCallback:Lvendor/mediatek/hardware/log/V1_0/ILogCallback;

    .line 28
    return-void
.end method

.method private declared-synchronized doConnect()Z
    .registers 6

    monitor-enter p0

    .line 47
    const/4 v0, 0x0

    :try_start_2
    const-string v1, "LogHandler/LogHidlConnection"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LogHIDLConnection serverName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/log/handler/connection/LogHidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    iget-object v1, p0, Lcom/log/handler/connection/LogHidlConnection;->mServerName:Ljava/lang/String;

    invoke-static {v1}, Lvendor/mediatek/hardware/log/V1_0/ILog;->getService(Ljava/lang/String;)Lvendor/mediatek/hardware/log/V1_0/ILog;

    move-result-object v1

    iput-object v1, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;

    .line 49
    iget-object v1, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;

    if-eqz v1, :cond_43

    .line 50
    iget-object v1, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;

    iget-object v2, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogCallback:Lvendor/mediatek/hardware/log/V1_0/ILogCallback;

    invoke-interface {v1, v2}, Lvendor/mediatek/hardware/log/V1_0/ILog;->setCallback(Lvendor/mediatek/hardware/log/V1_0/ILogCallback;)V

    .line 51
    iget-object v1, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;

    iget-object v2, p0, Lcom/log/handler/connection/LogHidlConnection;->mHidlDeathRecipient:Lcom/log/handler/connection/LogHidlConnection$HidlDeathRecipient;

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Lvendor/mediatek/hardware/log/V1_0/ILog;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    .line 52
    const-string v1, "LogHandler/LogHidlConnection"

    const-string v2, "mLogHIDLService.setCallback() done!"

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3f
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_3f} :catch_5a
    .catch Ljava/util/NoSuchElementException; {:try_start_2 .. :try_end_3f} :catch_51
    .catchall {:try_start_2 .. :try_end_3f} :catchall_4f

    .line 66
    nop

    .line 67
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 54
    .end local p0    # "this":Lcom/log/handler/connection/LogHidlConnection;
    :cond_43
    :try_start_43
    const-string v1, "LogHandler/LogHidlConnection"

    const-string v2, "mLogHIDLService get fail!"

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Lcom/log/handler/connection/LogHidlConnection;->disConnect()V
    :try_end_4d
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_4d} :catch_5a
    .catch Ljava/util/NoSuchElementException; {:try_start_43 .. :try_end_4d} :catch_51
    .catchall {:try_start_43 .. :try_end_4d} :catchall_4f

    .line 56
    monitor-exit p0

    return v0

    .line 46
    :catchall_4f
    move-exception v0

    goto :goto_63

    .line 62
    :catch_51
    move-exception v1

    .line 63
    .local v1, "e":Ljava/util/NoSuchElementException;
    :try_start_52
    invoke-virtual {v1}, Ljava/util/NoSuchElementException;->printStackTrace()V

    .line 64
    invoke-virtual {p0}, Lcom/log/handler/connection/LogHidlConnection;->disConnect()V
    :try_end_58
    .catchall {:try_start_52 .. :try_end_58} :catchall_4f

    .line 65
    monitor-exit p0

    return v0

    .line 58
    .end local v1    # "e":Ljava/util/NoSuchElementException;
    :catch_5a
    move-exception v1

    .line 59
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_5b
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 60
    invoke-virtual {p0}, Lcom/log/handler/connection/LogHidlConnection;->disConnect()V
    :try_end_61
    .catchall {:try_start_5b .. :try_end_61} :catchall_4f

    .line 61
    monitor-exit p0

    return v0

    .line 46
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_63
    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public connect()Z
    .registers 4

    .line 32
    const/16 v0, 0x12c

    .line 33
    .local v0, "connectTimeout":I
    :goto_2
    if-lez v0, :cond_17

    invoke-direct {p0}, Lcom/log/handler/connection/LogHidlConnection;->doConnect()Z

    move-result v1

    if-nez v1, :cond_17

    .line 36
    add-int/lit8 v0, v0, -0x64

    .line 37
    const-wide/16 v1, 0x64

    :try_start_e
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_11} :catch_12

    .line 40
    :goto_11
    goto :goto_2

    .line 38
    :catch_12
    move-exception v1

    .line 39
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_11

    .line 42
    :cond_17
    invoke-virtual {p0}, Lcom/log/handler/connection/LogHidlConnection;->isConnection()Z

    move-result v1

    return v1
.end method

.method public declared-synchronized disConnect()V
    .registers 2

    monitor-enter p0

    .line 98
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;

    .line 99
    invoke-super {p0}, Lcom/log/handler/connection/AbstractLogConnection;->disConnect()V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_9

    .line 100
    monitor-exit p0

    return-void

    .line 97
    .end local p0    # "this":Lcom/log/handler/connection/LogHidlConnection;
    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isConnection()Z
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method protected declared-synchronized sendDataToServer(Ljava/lang/String;)Z
    .registers 6
    .param p1, "data"    # Ljava/lang/String;

    monitor-enter p0

    .line 77
    :try_start_1
    const-string v0, "LogHandler/LogHidlConnection"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendDataToServer() mServerName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/log/handler/connection/LogHidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", data = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/log/handler/LogHandlerUtils;->logd(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_65

    .line 79
    const/4 v0, 0x0

    .line 81
    .local v0, "sendSuccess":Z
    const-wide/16 v1, 0x32

    :try_start_28
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 82
    iget-object v1, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2d} :catch_3f
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_2d} :catch_3a
    .catchall {:try_start_28 .. :try_end_2d} :catchall_65

    if-nez v1, :cond_32

    .line 83
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 85
    :cond_32
    :try_start_32
    iget-object v1, p0, Lcom/log/handler/connection/LogHidlConnection;->mLogHIDLService:Lvendor/mediatek/hardware/log/V1_0/ILog;

    invoke-interface {v1, p1}, Lvendor/mediatek/hardware/log/V1_0/ILog;->sendToServer(Ljava/lang/String;)Z

    move-result v1
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_38} :catch_3f
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_38} :catch_3a
    .catchall {:try_start_32 .. :try_end_38} :catchall_65

    move v0, v1

    .line 91
    goto :goto_4b

    .line 89
    .end local p0    # "this":Lcom/log/handler/connection/LogHidlConnection;
    :catch_3a
    move-exception v1

    .line 90
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_3b
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_4b

    .line 86
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catch_3f
    move-exception v1

    .line 87
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "LogHandler/LogHidlConnection"

    const-string v3, "RemoteException while sending command to native."

    invoke-static {v2, v3, v1}, Lcom/log/handler/LogHandlerUtils;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 88
    invoke-virtual {p0}, Lcom/log/handler/connection/LogHidlConnection;->disConnect()V

    .line 91
    .end local v1    # "e":Landroid/os/RemoteException;
    nop

    .line 92
    :goto_4b
    const-string v1, "LogHandler/LogHidlConnection"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sendToServer done! sendSuccess = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logd(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_63
    .catchall {:try_start_3b .. :try_end_63} :catchall_65

    .line 93
    monitor-exit p0

    return v0

    .line 76
    .end local v0    # "sendSuccess":Z
    .end local p1    # "data":Ljava/lang/String;
    :catchall_65
    move-exception p1

    monitor-exit p0

    throw p1
.end method
