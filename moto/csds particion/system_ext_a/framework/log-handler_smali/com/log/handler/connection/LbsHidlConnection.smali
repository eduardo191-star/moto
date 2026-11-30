.class public Lcom/log/handler/connection/LbsHidlConnection;
.super Lcom/log/handler/connection/AbstractLogConnection;
.source "LbsHidlConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/log/handler/connection/LbsHidlConnection$HidlDeathRecipient;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "LogHandler/LbsHidlConnection"


# instance fields
.field mHidlDeathRecipient:Lcom/log/handler/connection/LbsHidlConnection$HidlDeathRecipient;

.field private mLbsCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbsCallback;

.field private mLbsHIDLCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

.field private mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;


# direct methods
.method static bridge synthetic -$$Nest$mcovertArrayListToString(Lcom/log/handler/connection/LbsHidlConnection;Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/log/handler/connection/LbsHidlConnection;->covertArrayListToString(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "serverName"    # Ljava/lang/String;

    .line 29
    invoke-direct {p0, p1}, Lcom/log/handler/connection/AbstractLogConnection;-><init>(Ljava/lang/String;)V

    .line 99
    new-instance v0, Lcom/log/handler/connection/LbsHidlConnection$HidlDeathRecipient;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LbsHidlConnection$HidlDeathRecipient;-><init>(Lcom/log/handler/connection/LbsHidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LbsHidlConnection;->mHidlDeathRecipient:Lcom/log/handler/connection/LbsHidlConnection$HidlDeathRecipient;

    .line 113
    new-instance v0, Lcom/log/handler/connection/LbsHidlConnection$1;

    invoke-direct {v0, p0}, Lcom/log/handler/connection/LbsHidlConnection$1;-><init>(Lcom/log/handler/connection/LbsHidlConnection;)V

    iput-object v0, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbsCallback;

    .line 30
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

    .line 124
    .local p1, "dataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    .line 125
    .local v0, "bytes":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 126
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v0, v1

    .line 125
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 128
    .end local v1    # "i":I
    :cond_1c
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method private covertStringToArrayList(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 8
    .param p1, "dataStr"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 133
    .local v0, "bytes":[B
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 134
    .local v1, "dataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    array-length v2, v0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_19

    aget-byte v4, v0, v3

    .line 135
    .local v4, "bytee":B
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    .end local v4    # "bytee":B
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 137
    :cond_19
    return-object v1
.end method


# virtual methods
.method public declared-synchronized connect()Z
    .registers 6

    monitor-enter p0

    .line 35
    const/4 v0, 0x0

    :try_start_2
    const-string v1, "LogHandler/LbsHidlConnection"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LbsHidlConnection serverName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/log/handler/connection/LbsHidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mServerName:Ljava/lang/String;

    invoke-static {v1}, Lvendor/mediatek/hardware/lbs/V1_0/ILbs;->getService(Ljava/lang/String;)Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    move-result-object v1

    iput-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    .line 38
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    if-nez v1, :cond_47

    .line 39
    const-string v1, "LogHandler/LbsHidlConnection"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get server fail for serverName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/log/handler/connection/LbsHidlConnection;->mServerName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsHidlConnection;->disConnect()V
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_45} :catch_8c
    .catch Ljava/util/NoSuchElementException; {:try_start_2 .. :try_end_45} :catch_83
    .catchall {:try_start_2 .. :try_end_45} :catchall_81

    .line 41
    monitor-exit p0

    return v0

    .line 43
    .end local p0    # "this":Lcom/log/handler/connection/LbsHidlConnection;
    :cond_47
    :try_start_47
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    iget-object v2, p0, Lcom/log/handler/connection/LbsHidlConnection;->mHidlDeathRecipient:Lcom/log/handler/connection/LbsHidlConnection$HidlDeathRecipient;

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Lvendor/mediatek/hardware/lbs/V1_0/ILbs;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    .line 45
    const-string v1, "mtk_mnld2mtklogger"

    invoke-static {v1}, Lvendor/mediatek/hardware/lbs/V1_0/ILbs;->getService(Ljava/lang/String;)Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    move-result-object v1

    iput-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    .line 46
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    if-nez v1, :cond_68

    .line 47
    const-string v1, "LogHandler/LbsHidlConnection"

    const-string v2, "get lbs server fail for mtk_mnld2mtklogger"

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsHidlConnection;->disConnect()V
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_66} :catch_8c
    .catch Ljava/util/NoSuchElementException; {:try_start_47 .. :try_end_66} :catch_83
    .catchall {:try_start_47 .. :try_end_66} :catchall_81

    .line 49
    monitor-exit p0

    return v0

    .line 51
    :cond_68
    :try_start_68
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    iget-object v2, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbsCallback;

    invoke-interface {v1, v2}, Lvendor/mediatek/hardware/lbs/V1_0/ILbs;->setCallback(Lvendor/mediatek/hardware/lbs/V1_0/ILbsCallback;)V

    .line 52
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    iget-object v2, p0, Lcom/log/handler/connection/LbsHidlConnection;->mHidlDeathRecipient:Lcom/log/handler/connection/LbsHidlConnection$HidlDeathRecipient;

    invoke-interface {v1, v2, v3, v4}, Lvendor/mediatek/hardware/lbs/V1_0/ILbs;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    .line 53
    const-string v1, "LogHandler/LbsHidlConnection"

    const-string v2, "mLogHIDLService.setCallback() done!"

    invoke-static {v1, v2}, Lcom/log/handler/LogHandlerUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7d
    .catch Landroid/os/RemoteException; {:try_start_68 .. :try_end_7d} :catch_8c
    .catch Ljava/util/NoSuchElementException; {:try_start_68 .. :try_end_7d} :catch_83
    .catchall {:try_start_68 .. :try_end_7d} :catchall_81

    .line 62
    nop

    .line 63
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 34
    :catchall_81
    move-exception v0

    goto :goto_95

    .line 58
    :catch_83
    move-exception v1

    .line 59
    .local v1, "e":Ljava/util/NoSuchElementException;
    :try_start_84
    invoke-virtual {v1}, Ljava/util/NoSuchElementException;->printStackTrace()V

    .line 60
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsHidlConnection;->disConnect()V
    :try_end_8a
    .catchall {:try_start_84 .. :try_end_8a} :catchall_81

    .line 61
    monitor-exit p0

    return v0

    .line 54
    .end local v1    # "e":Ljava/util/NoSuchElementException;
    :catch_8c
    move-exception v1

    .line 55
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_8d
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 56
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsHidlConnection;->disConnect()V
    :try_end_93
    .catchall {:try_start_8d .. :try_end_93} :catchall_81

    .line 57
    monitor-exit p0

    return v0

    .line 34
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_95
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized disConnect()V
    .registers 2

    monitor-enter p0

    .line 94
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    .line 95
    iput-object v0, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    .line 96
    invoke-super {p0}, Lcom/log/handler/connection/AbstractLogConnection;->disConnect()V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_b

    .line 97
    monitor-exit p0

    return-void

    .line 93
    .end local p0    # "this":Lcom/log/handler/connection/LbsHidlConnection;
    :catchall_b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isConnection()Z
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLCallback:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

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

    .line 73
    :try_start_1
    const-string v0, "LogHandler/LbsHidlConnection"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendDataToServer() mServerName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/log/handler/connection/LbsHidlConnection;->mServerName:Ljava/lang/String;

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

    .line 75
    const/4 v0, 0x0

    .line 77
    .local v0, "sendSuccess":Z
    const-wide/16 v1, 0x32

    :try_start_28
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 78
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2d} :catch_43
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_2d} :catch_3e
    .catchall {:try_start_28 .. :try_end_2d} :catchall_69

    if-nez v1, :cond_32

    .line 79
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 81
    :cond_32
    :try_start_32
    iget-object v1, p0, Lcom/log/handler/connection/LbsHidlConnection;->mLbsHIDLService:Lvendor/mediatek/hardware/lbs/V1_0/ILbs;

    invoke-direct {p0, p1}, Lcom/log/handler/connection/LbsHidlConnection;->covertStringToArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-interface {v1, v2}, Lvendor/mediatek/hardware/lbs/V1_0/ILbs;->sendToServer(Ljava/util/ArrayList;)Z

    move-result v1
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_3c} :catch_43
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_3c} :catch_3e
    .catchall {:try_start_32 .. :try_end_3c} :catchall_69

    move v0, v1

    .line 87
    goto :goto_4f

    .line 85
    .end local p0    # "this":Lcom/log/handler/connection/LbsHidlConnection;
    :catch_3e
    move-exception v1

    .line 86
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_3f
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_4f

    .line 82
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catch_43
    move-exception v1

    .line 83
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "LogHandler/LbsHidlConnection"

    const-string v3, "RemoteException while sending command to native."

    invoke-static {v2, v3, v1}, Lcom/log/handler/LogHandlerUtils;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 84
    invoke-virtual {p0}, Lcom/log/handler/connection/LbsHidlConnection;->disConnect()V

    .line 87
    .end local v1    # "e":Landroid/os/RemoteException;
    nop

    .line 88
    :goto_4f
    const-string v1, "LogHandler/LbsHidlConnection"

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

    .line 89
    monitor-exit p0

    return v0

    .line 72
    .end local v0    # "sendSuccess":Z
    .end local p1    # "data":Ljava/lang/String;
    :catchall_69
    move-exception p1

    monitor-exit p0

    throw p1
.end method
