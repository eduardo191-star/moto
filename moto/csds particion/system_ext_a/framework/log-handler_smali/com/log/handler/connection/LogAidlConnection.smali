.class public Lcom/log/handler/connection/LogAidlConnection;
.super Lcom/log/handler/connection/AbstractLogConnection;
.source "LogAidlConnection.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LogHandler/LogAidlConnection"


# instance fields
.field mAidlDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;

.field private mLogCallback:Lvendor/mediatek/hardware/log/ILogCallback;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "serverName"    # Ljava/lang/String;

    .line 30
    invoke-direct {p0, p1}, Lcom/log/handler/connection/AbstractLogConnection;-><init>(Ljava/lang/String;)V

    .line 115
    new-instance v0, Lcom/log/handler/connection/LogAidlConnection$1;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LogAidlConnection$1;-><init>(Lcom/log/handler/connection/LogAidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LogAidlConnection;->mAidlDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 123
    new-instance v0, Lcom/log/handler/connection/LogAidlConnection$2;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LogAidlConnection$2;-><init>(Lcom/log/handler/connection/LogAidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogCallback:Lvendor/mediatek/hardware/log/ILogCallback;

    .line 31
    return-void
.end method

.method private declared-synchronized doConnect()Z
    .registers 5

    monitor-enter p0

    .line 50
    const/4 v0, 0x0

    :try_start_2
    const-string v1, "LogHandler/LogAidlConnection"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LogAIDLConnection serverName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/log/handler/connection/LogAidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lvendor/mediatek/hardware/log/ILog;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/log/handler/connection/LogAidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 52
    invoke-static {v1}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 51
    invoke-static {v1}, Landroid/os/Binder;->allowBlocking(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v1

    .line 53
    .local v1, "binder":Landroid/os/IBinder;
    if-nez v1, :cond_4a

    .line 54
    const-string v2, "LogHandler/LogAidlConnection"

    const-string v3, "LogAIDLConnection get binder failed!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_48} :catch_93
    .catch Ljava/util/NoSuchElementException; {:try_start_2 .. :try_end_48} :catch_86
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_48} :catch_79
    .catchall {:try_start_2 .. :try_end_48} :catchall_77

    .line 55
    monitor-exit p0

    return v0

    .line 57
    .end local p0    # "this":Lcom/log/handler/connection/LogAidlConnection;
    :cond_4a
    :try_start_4a
    invoke-static {v1}, Lvendor/mediatek/hardware/log/ILog$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/log/ILog;

    move-result-object v2

    iput-object v2, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;

    .line 58
    iget-object v2, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;

    if-eqz v2, :cond_6b

    .line 59
    iget-object v2, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;

    iget-object v3, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogCallback:Lvendor/mediatek/hardware/log/ILogCallback;

    invoke-interface {v2, v3}, Lvendor/mediatek/hardware/log/ILog;->setCallback(Lvendor/mediatek/hardware/log/ILogCallback;)V

    .line 60
    iget-object v2, p0, Lcom/log/handler/connection/LogAidlConnection;->mAidlDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v1, v2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 61
    const-string v2, "LogHandler/LogAidlConnection"

    const-string v3, "mLogAIDLService.setCallback() done!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_67} :catch_93
    .catch Ljava/util/NoSuchElementException; {:try_start_4a .. :try_end_67} :catch_86
    .catch Ljava/lang/SecurityException; {:try_start_4a .. :try_end_67} :catch_79
    .catchall {:try_start_4a .. :try_end_67} :catchall_77

    .line 79
    .end local v1    # "binder":Landroid/os/IBinder;
    nop

    .line 80
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 63
    .restart local v1    # "binder":Landroid/os/IBinder;
    :cond_6b
    :try_start_6b
    const-string v2, "LogHandler/LogAidlConnection"

    const-string v3, "mLogAIDLService get fail!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/log/handler/connection/LogAidlConnection;->disConnect()V
    :try_end_75
    .catch Landroid/os/RemoteException; {:try_start_6b .. :try_end_75} :catch_93
    .catch Ljava/util/NoSuchElementException; {:try_start_6b .. :try_end_75} :catch_86
    .catch Ljava/lang/SecurityException; {:try_start_6b .. :try_end_75} :catch_79
    .catchall {:try_start_6b .. :try_end_75} :catchall_77

    .line 65
    monitor-exit p0

    return v0

    .line 49
    .end local v1    # "binder":Landroid/os/IBinder;
    :catchall_77
    move-exception v0

    goto :goto_a0

    .line 75
    :catch_79
    move-exception v1

    .line 76
    .local v1, "e":Ljava/lang/SecurityException;
    :try_start_7a
    const-string v2, "LogHandler/LogAidlConnection"

    const-string v3, "LogAIDLConnection SecurityException!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-virtual {p0}, Lcom/log/handler/connection/LogAidlConnection;->disConnect()V
    :try_end_84
    .catchall {:try_start_7a .. :try_end_84} :catchall_77

    .line 78
    monitor-exit p0

    return v0

    .line 71
    .end local v1    # "e":Ljava/lang/SecurityException;
    :catch_86
    move-exception v1

    .line 72
    .local v1, "e":Ljava/util/NoSuchElementException;
    :try_start_87
    const-string v2, "LogHandler/LogAidlConnection"

    const-string v3, "LogAIDLConnection NoSuchElementException!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0}, Lcom/log/handler/connection/LogAidlConnection;->disConnect()V
    :try_end_91
    .catchall {:try_start_87 .. :try_end_91} :catchall_77

    .line 74
    monitor-exit p0

    return v0

    .line 67
    .end local v1    # "e":Ljava/util/NoSuchElementException;
    :catch_93
    move-exception v1

    .line 68
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_94
    const-string v2, "LogHandler/LogAidlConnection"

    const-string v3, "LogAIDLConnection RemoteException!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p0}, Lcom/log/handler/connection/LogAidlConnection;->disConnect()V
    :try_end_9e
    .catchall {:try_start_94 .. :try_end_9e} :catchall_77

    .line 70
    monitor-exit p0

    return v0

    .line 49
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_a0
    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public connect()Z
    .registers 4

    .line 35
    const/16 v0, 0x12c

    .line 36
    .local v0, "connectTimeout":I
    :goto_2
    if-lez v0, :cond_17

    invoke-direct {p0}, Lcom/log/handler/connection/LogAidlConnection;->doConnect()Z

    move-result v1

    if-nez v1, :cond_17

    .line 39
    add-int/lit8 v0, v0, -0x64

    .line 40
    const-wide/16 v1, 0x64

    :try_start_e
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_11} :catch_12

    .line 43
    :goto_11
    goto :goto_2

    .line 41
    :catch_12
    move-exception v1

    .line 42
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_11

    .line 45
    :cond_17
    invoke-virtual {p0}, Lcom/log/handler/connection/LogAidlConnection;->isConnection()Z

    move-result v1

    return v1
.end method

.method public declared-synchronized disConnect()V
    .registers 2

    monitor-enter p0

    .line 111
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;

    .line 112
    invoke-super {p0}, Lcom/log/handler/connection/AbstractLogConnection;->disConnect()V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_9

    .line 113
    monitor-exit p0

    return-void

    .line 110
    .end local p0    # "this":Lcom/log/handler/connection/LogAidlConnection;
    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isConnection()Z
    .registers 2

    .line 85
    iget-object v0, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;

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

    .line 90
    :try_start_1
    const-string v0, "LogHandler/LogAidlConnection"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendDataToServer() mServerName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/log/handler/connection/LogAidlConnection;->mServerName:Ljava/lang/String;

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

    .line 92
    const/4 v0, 0x0

    .line 94
    .local v0, "sendSuccess":Z
    const-wide/16 v1, 0x32

    :try_start_28
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 95
    iget-object v1, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2d} :catch_3f
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_2d} :catch_3a
    .catchall {:try_start_28 .. :try_end_2d} :catchall_65

    if-nez v1, :cond_32

    .line 96
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 98
    :cond_32
    :try_start_32
    iget-object v1, p0, Lcom/log/handler/connection/LogAidlConnection;->mLogAIDLService:Lvendor/mediatek/hardware/log/ILog;

    invoke-interface {v1, p1}, Lvendor/mediatek/hardware/log/ILog;->sendToServer(Ljava/lang/String;)Z

    move-result v1
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_38} :catch_3f
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_38} :catch_3a
    .catchall {:try_start_32 .. :try_end_38} :catchall_65

    move v0, v1

    .line 104
    goto :goto_4b

    .line 102
    .end local p0    # "this":Lcom/log/handler/connection/LogAidlConnection;
    :catch_3a
    move-exception v1

    .line 103
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_3b
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_4b

    .line 99
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catch_3f
    move-exception v1

    .line 100
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "LogHandler/LogAidlConnection"

    const-string v3, "RemoteException while sending command to native."

    invoke-static {v2, v3, v1}, Lcom/log/handler/LogHandlerUtils;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    invoke-virtual {p0}, Lcom/log/handler/connection/LogAidlConnection;->disConnect()V

    .line 104
    .end local v1    # "e":Landroid/os/RemoteException;
    nop

    .line 105
    :goto_4b
    const-string v1, "LogHandler/LogAidlConnection"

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

    .line 106
    monitor-exit p0

    return v0

    .line 89
    .end local v0    # "sendSuccess":Z
    .end local p1    # "data":Ljava/lang/String;
    :catchall_65
    move-exception p1

    monitor-exit p0

    throw p1
.end method
