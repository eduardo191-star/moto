.class public Lcom/log/handler/connection/LbsAidlConnection;
.super Lcom/log/handler/connection/AbstractLogConnection;
.source "LbsAidlConnection.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LogHandler/LbsAidlConnection"


# instance fields
.field private mAidlDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private mLbsAIDLCallback:Lvendor/mediatek/hardware/lbs/ILbsCallback;

.field private mLbsAIDLCallbackService:Lvendor/mediatek/hardware/lbs/ILbs;

.field private mLbsAIDLService:Lvendor/mediatek/hardware/lbs/ILbs;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "serverName"    # Ljava/lang/String;

    .line 32
    invoke-direct {p0, p1}, Lcom/log/handler/connection/AbstractLogConnection;-><init>(Ljava/lang/String;)V

    .line 125
    new-instance v0, Lcom/log/handler/connection/LbsAidlConnection$1;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LbsAidlConnection$1;-><init>(Lcom/log/handler/connection/LbsAidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LbsAidlConnection;->mAidlDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 135
    new-instance v0, Lcom/log/handler/connection/LbsAidlConnection$2;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LbsAidlConnection$2;-><init>(Lcom/log/handler/connection/LbsAidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLCallback:Lvendor/mediatek/hardware/lbs/ILbsCallback;

    .line 33
    return-void
.end method

.method private covertArrayListToString(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 159
    .local p1, "dataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    .line 160
    .local v0, "bytes":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 161
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    .line 160
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 163
    .end local v1    # "i":I
    :cond_1c
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method private declared-synchronized doConnect()Z
    .registers 6

    monitor-enter p0

    .line 52
    const/4 v0, 0x0

    :try_start_2
    const-string v1, "LogHandler/LbsAidlConnection"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LbsAidlConnection serverName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/log/handler/connection/LbsAidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lvendor/mediatek/hardware/lbs/ILbs;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/log/handler/connection/LbsAidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-static {v1}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 53
    invoke-static {v1}, Landroid/os/Binder;->allowBlocking(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v1

    .line 55
    .local v1, "binder":Landroid/os/IBinder;
    if-nez v1, :cond_4a

    .line 56
    const-string v2, "LogHandler/LbsAidlConnection"

    const-string v3, "LbsAIDLConnection get binder failed!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_48} :catch_c1
    .catch Ljava/util/NoSuchElementException; {:try_start_2 .. :try_end_48} :catch_b4
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_48} :catch_a7
    .catchall {:try_start_2 .. :try_end_48} :catchall_a5

    .line 57
    monitor-exit p0

    return v0

    .line 59
    .end local p0    # "this":Lcom/log/handler/connection/LbsAidlConnection;
    :cond_4a
    :try_start_4a
    invoke-static {v1}, Lvendor/mediatek/hardware/lbs/ILbs$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/lbs/ILbs;

    move-result-object v2

    iput-object v2, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLService:Lvendor/mediatek/hardware/lbs/ILbs;

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lvendor/mediatek/hardware/lbs/ILbs;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/mtk_mnld2mtklogger"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 62
    invoke-static {v2}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 61
    invoke-static {v2}, Landroid/os/Binder;->allowBlocking(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v2

    .line 63
    .local v2, "callbackBinder":Landroid/os/IBinder;
    if-nez v2, :cond_78

    .line 64
    const-string v3, "LogHandler/LbsAidlConnection"

    const-string v4, "LbsAIDLConnection get callbackBinder failed!"

    invoke-static {v3, v4}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_76
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_76} :catch_c1
    .catch Ljava/util/NoSuchElementException; {:try_start_4a .. :try_end_76} :catch_b4
    .catch Ljava/lang/SecurityException; {:try_start_4a .. :try_end_76} :catch_a7
    .catchall {:try_start_4a .. :try_end_76} :catchall_a5

    .line 65
    monitor-exit p0

    return v0

    .line 67
    :cond_78
    :try_start_78
    invoke-static {v2}, Lvendor/mediatek/hardware/lbs/ILbs$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/lbs/ILbs;

    move-result-object v3

    iput-object v3, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLCallbackService:Lvendor/mediatek/hardware/lbs/ILbs;

    .line 68
    iget-object v3, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLCallbackService:Lvendor/mediatek/hardware/lbs/ILbs;

    if-eqz v3, :cond_99

    .line 69
    iget-object v3, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLCallbackService:Lvendor/mediatek/hardware/lbs/ILbs;

    iget-object v4, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLCallback:Lvendor/mediatek/hardware/lbs/ILbsCallback;

    invoke-interface {v3, v4}, Lvendor/mediatek/hardware/lbs/ILbs;->setCallback(Lvendor/mediatek/hardware/lbs/ILbsCallback;)V

    .line 70
    iget-object v3, p0, Lcom/log/handler/connection/LbsAidlConnection;->mAidlDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v2, v3, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 71
    const-string v3, "LogHandler/LbsAidlConnection"

    const-string v4, "mLbsAIDLCallbackService.setCallback() done!"

    invoke-static {v3, v4}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_95
    .catch Landroid/os/RemoteException; {:try_start_78 .. :try_end_95} :catch_c1
    .catch Ljava/util/NoSuchElementException; {:try_start_78 .. :try_end_95} :catch_b4
    .catch Ljava/lang/SecurityException; {:try_start_78 .. :try_end_95} :catch_a7
    .catchall {:try_start_78 .. :try_end_95} :catchall_a5

    .line 89
    .end local v1    # "binder":Landroid/os/IBinder;
    .end local v2    # "callbackBinder":Landroid/os/IBinder;
    nop

    .line 90
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 73
    .restart local v1    # "binder":Landroid/os/IBinder;
    .restart local v2    # "callbackBinder":Landroid/os/IBinder;
    :cond_99
    :try_start_99
    const-string v3, "LogHandler/LbsAidlConnection"

    const-string v4, "mLbsAIDLCallbackService get fail!"

    invoke-static {v3, v4}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsAidlConnection;->disConnect()V
    :try_end_a3
    .catch Landroid/os/RemoteException; {:try_start_99 .. :try_end_a3} :catch_c1
    .catch Ljava/util/NoSuchElementException; {:try_start_99 .. :try_end_a3} :catch_b4
    .catch Ljava/lang/SecurityException; {:try_start_99 .. :try_end_a3} :catch_a7
    .catchall {:try_start_99 .. :try_end_a3} :catchall_a5

    .line 75
    monitor-exit p0

    return v0

    .line 51
    .end local v1    # "binder":Landroid/os/IBinder;
    .end local v2    # "callbackBinder":Landroid/os/IBinder;
    :catchall_a5
    move-exception v0

    goto :goto_ce

    .line 85
    :catch_a7
    move-exception v1

    .line 86
    .local v1, "e":Ljava/lang/SecurityException;
    :try_start_a8
    const-string v2, "LogHandler/LbsAidlConnection"

    const-string v3, "LbsAIDLService SecurityException!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsAidlConnection;->disConnect()V
    :try_end_b2
    .catchall {:try_start_a8 .. :try_end_b2} :catchall_a5

    .line 88
    monitor-exit p0

    return v0

    .line 81
    .end local v1    # "e":Ljava/lang/SecurityException;
    :catch_b4
    move-exception v1

    .line 82
    .local v1, "e":Ljava/util/NoSuchElementException;
    :try_start_b5
    const-string v2, "LogHandler/LbsAidlConnection"

    const-string v3, "LbsAIDLService NoSuchElementException!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsAidlConnection;->disConnect()V
    :try_end_bf
    .catchall {:try_start_b5 .. :try_end_bf} :catchall_a5

    .line 84
    monitor-exit p0

    return v0

    .line 77
    .end local v1    # "e":Ljava/util/NoSuchElementException;
    :catch_c1
    move-exception v1

    .line 78
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_c2
    const-string v2, "LogHandler/LbsAidlConnection"

    const-string v3, "LbsAIDLService RemoteException!"

    invoke-static {v2, v3}, Lcom/log/handler/LogHandlerUtils;->logw(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsAidlConnection;->disConnect()V
    :try_end_cc
    .catchall {:try_start_c2 .. :try_end_cc} :catchall_a5

    .line 80
    monitor-exit p0

    return v0

    .line 51
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_ce
    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public connect()Z
    .registers 4

    .line 37
    const/16 v0, 0x12c

    .line 38
    .local v0, "connectTimeout":I
    :goto_2
    if-lez v0, :cond_17

    invoke-direct {p0}, Lcom/log/handler/connection/LbsAidlConnection;->doConnect()Z

    move-result v1

    if-nez v1, :cond_17

    .line 41
    add-int/lit8 v0, v0, -0x64

    .line 42
    const-wide/16 v1, 0x64

    :try_start_e
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_11} :catch_12

    .line 45
    :goto_11
    goto :goto_2

    .line 43
    :catch_12
    move-exception v1

    .line 44
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_11

    .line 47
    :cond_17
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsAidlConnection;->isConnection()Z

    move-result v1

    return v1
.end method

.method public declared-synchronized disConnect()V
    .registers 2

    monitor-enter p0

    .line 121
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLService:Lvendor/mediatek/hardware/lbs/ILbs;

    .line 122
    invoke-super {p0}, Lcom/log/handler/connection/AbstractLogConnection;->disConnect()V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_9

    .line 123
    monitor-exit p0

    return-void

    .line 120
    .end local p0    # "this":Lcom/log/handler/connection/LbsAidlConnection;
    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isConnection()Z
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLService:Lvendor/mediatek/hardware/lbs/ILbs;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLCallbackService:Lvendor/mediatek/hardware/lbs/ILbs;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method protected declared-synchronized sendDataToServer(Ljava/lang/String;)Z
    .registers 6
    .param p1, "data"    # Ljava/lang/String;

    monitor-enter p0

    .line 100
    :try_start_1
    const-string v0, "LogHandler/LbsAidlConnection"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendDataToServer() mServerName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/log/handler/connection/LbsAidlConnection;->mServerName:Ljava/lang/String;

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
    .catchall {:try_start_1 .. :try_end_25} :catchall_69

    .line 102
    const/4 v0, 0x0

    .line 104
    .local v0, "sendSuccess":Z
    const-wide/16 v1, 0x32

    :try_start_28
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 105
    iget-object v1, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLService:Lvendor/mediatek/hardware/lbs/ILbs;
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2d} :catch_43
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_2d} :catch_3e
    .catchall {:try_start_28 .. :try_end_2d} :catchall_69

    if-nez v1, :cond_32

    .line 106
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 108
    :cond_32
    :try_start_32
    iget-object v1, p0, Lcom/log/handler/connection/LbsAidlConnection;->mLbsAIDLService:Lvendor/mediatek/hardware/lbs/ILbs;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-interface {v1, v2}, Lvendor/mediatek/hardware/lbs/ILbs;->sendToServer([B)Z

    move-result v1
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3c} :catch_43
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_3c} :catch_3e
    .catchall {:try_start_32 .. :try_end_3c} :catchall_69

    move v0, v1

    .line 114
    goto :goto_4f

    .line 112
    .end local p0    # "this":Lcom/log/handler/connection/LbsAidlConnection;
    :catch_3e
    move-exception v1

    .line 113
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_3f
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_4f

    .line 109
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catch_43
    move-exception v1

    .line 110
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "LogHandler/LbsAidlConnection"

    const-string v3, "RemoteException while sending command to native."

    invoke-static {v2, v3, v1}, Lcom/log/handler/LogHandlerUtils;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 111
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsAidlConnection;->disConnect()V

    .line 114
    .end local v1    # "e":Landroid/os/RemoteException;
    nop

    .line 115
    :goto_4f
    const-string v1, "LogHandler/LbsAidlConnection"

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
    :try_end_67
    .catchall {:try_start_3f .. :try_end_67} :catchall_69

    .line 116
    monitor-exit p0

    return v0

    .line 99
    .end local v0    # "sendSuccess":Z
    .end local p1    # "data":Ljava/lang/String;
    :catchall_69
    move-exception p1

    monitor-exit p0

    throw p1
.end method
