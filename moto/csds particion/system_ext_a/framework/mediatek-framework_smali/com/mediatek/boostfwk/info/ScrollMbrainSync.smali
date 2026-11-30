.class public Lcom/mediatek/boostfwk/info/ScrollMbrainSync;
.super Ljava/lang/Object;
.source "ScrollMbrainSync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback;,
        Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
    }
.end annotation


# static fields
.field private static final blacklist DATA_SEND_THRESHOLD:I = 0xa

.field private static final blacklist LOCK:Ljava/lang/Object;

.field private static final blacklist MSG_SEND_INFO:I = 0x1

.field private static final blacklist SERVICE_NAME:Ljava/lang/String;

.field private static final blacklist TAG:Ljava/lang/String; = "ScrollMbrainSync"

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;


# instance fields
.field private blacklist mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

.field private blacklist mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

.field private blacklist mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

.field private blacklist mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

.field private blacklist mHandler:Landroid/os/Handler;

.field private blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private blacklist mServiceEnable:Z

.field private blacklist mStartHandler:Z

.field private blacklist mT3Datas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmBrain(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;)Lvendor/mediatek/hardware/mbrain/IMBrain;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mnotifyMBrain(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;Lvendor/mediatek/hardware/mbrain/IMBrain;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->notifyMBrain(Lvendor/mediatek/hardware/mbrain/IMBrain;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lvendor/mediatek/hardware/mbrain/IMBrain;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->SERVICE_NAME:Ljava/lang/String;

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->LOCK:Ljava/lang/Object;

    .line 79
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mServiceEnable:Z

    .line 72
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mStartHandler:Z

    .line 74
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DebugT3SBE"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mHandlerThread:Landroid/os/HandlerThread;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mT3Datas:Ljava/util/ArrayList;

    .line 93
    invoke-direct {p0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->initMBrainHook()V

    .line 94
    return-void
.end method

.method private blacklist checkSendDataOrNot()V
    .registers 4

    .line 314
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mT3Datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 315
    .local v0, "size":I
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_22

    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "current data SIZE = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ScrollMbrainSync"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    :cond_22
    const/16 v1, 0xa

    if-lt v0, v1, :cond_2f

    .line 319
    invoke-direct {p0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->startHandler()V

    .line 320
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 322
    :cond_2f
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/info/ScrollMbrainSync;
    .registers 2

    .line 82
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    if-nez v0, :cond_17

    .line 83
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 84
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    if-nez v1, :cond_12

    .line 85
    new-instance v1, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    .line 87
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 89
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    return-object v0
.end method

.method private blacklist getService()Lvendor/mediatek/hardware/mbrain/IMBrain;
    .registers 4

    .line 160
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->SERVICE_NAME:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v0

    .line 161
    .local v0, "newService":Lvendor/mediatek/hardware/mbrain/IMBrain;
    const-string v1, "ScrollMbrainSync"

    if-nez v0, :cond_14

    .line 162
    const-string v2, "getService failed"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19

    .line 164
    :cond_14
    const-string v2, "getService success"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    :goto_19
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 167
    return-object v0
.end method

.method private blacklist getServiceAvaliable(Lvendor/mediatek/hardware/mbrain/IMBrain;)Z
    .registers 7
    .param p1, "service"    # Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 171
    const-string v0, "ScrollMbrainSync"

    const/4 v1, 0x0

    if-nez p1, :cond_6

    .line 172
    return v1

    .line 176
    :cond_6
    :try_start_6
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_2a

    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IsMBrainSupport="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->IsMBrainSupport()I

    move-result v4

    if-ne v4, v3, :cond_1e

    move v4, v3

    goto :goto_1f

    :cond_1e
    move v4, v1

    :goto_1f
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    :cond_2a
    invoke-interface {p1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->IsMBrainSupport()I

    move-result v0
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_2e} :catch_39
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_2e} :catch_39
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_2e} :catch_32

    if-ne v0, v3, :cond_31

    move v1, v3

    :cond_31
    return v1

    .line 183
    :catch_32
    move-exception v2

    .line 184
    .local v2, "ex":Ljava/lang/Exception;
    const-string v3, "unknown mbrain AIDL exception"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 185
    return v1

    .line 180
    .end local v2    # "ex":Ljava/lang/Exception;
    :catch_39
    move-exception v2

    .line 181
    .restart local v2    # "ex":Ljava/lang/Exception;
    const-string v3, "Cannot call update on mbrain AIDL"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    return v1
.end method

.method private blacklist initMBrainHook()V
    .registers 4

    .line 97
    invoke-direct {p0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->getService()Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v0

    .line 98
    .local v0, "mbrain":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-eqz v0, :cond_c

    .line 99
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->getServiceAvaliable(Lvendor/mediatek/hardware/mbrain/IMBrain;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mServiceEnable:Z

    .line 101
    :cond_c
    iget-boolean v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mServiceEnable:Z

    if-eqz v1, :cond_25

    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    if-eqz v1, :cond_25

    .line 102
    const-string v1, "ScrollMbrainSync"

    const-string v2, "Init MbrainDebugManagerImpl"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance v1, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    invoke-direct {v1}, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;-><init>()V

    iput-object v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    .line 104
    invoke-direct {p0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->registerCallbackByHashID()V

    .line 106
    :cond_25
    return-void
.end method

.method private blacklist notifyMBrain(Lvendor/mediatek/hardware/mbrain/IMBrain;)V
    .registers 9
    .param p1, "brain"    # Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 270
    const-string v0, "ScrollMbrainSync"

    if-nez p1, :cond_f

    .line 271
    const-string v1, "mbrain is null, cancel this send"

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogi(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mT3Datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 274
    return-void

    .line 277
    :cond_f
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 278
    .local v1, "pid":I
    new-instance v2, Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"timestamp\": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", \"SBE\": {\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\":["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 280
    .local v2, "stb":Ljava/lang/StringBuilder;
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mT3Datas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_82

    .line 281
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mT3Datas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_74

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    .line 282
    .local v4, "data":Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->getMBrainData()Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    .end local v4    # "data":Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
    goto :goto_4d

    .line 284
    :cond_74
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 285
    const-string v3, "]}}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    :cond_82
    :try_start_82
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    if-eqz v3, :cond_bd

    .line 290
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    const/4 v4, 0x0

    iput v4, v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->eventHint:I

    .line 291
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->privData:Ljava/lang/String;

    .line 293
    sget-boolean v3, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v3, :cond_b1

    .line 294
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sent data at last: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    iget-object v4, v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->privData:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    :cond_b1
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    const/16 v4, 0x30

    invoke-interface {p1, v4, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain;->Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I

    .line 297
    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mT3Datas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V
    :try_end_bd
    .catch Landroid/os/RemoteException; {:try_start_82 .. :try_end_bd} :catch_cb
    .catch Landroid/os/ServiceSpecificException; {:try_start_82 .. :try_end_bd} :catch_cb
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_bd} :catch_c0
    .catchall {:try_start_82 .. :try_end_bd} :catchall_be

    .line 310
    :cond_bd
    :goto_bd
    goto :goto_d9

    .line 308
    :catchall_be
    move-exception v0

    goto :goto_da

    .line 304
    :catch_c0
    move-exception v3

    .line 305
    .local v3, "ex":Ljava/lang/Exception;
    :try_start_c1
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_bd

    .line 306
    const-string v4, "unknown AIDL exception"

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_bd

    .line 299
    .end local v3    # "ex":Ljava/lang/Exception;
    :catch_cb
    move-exception v3

    .line 300
    .restart local v3    # "ex":Ljava/lang/Exception;
    invoke-direct {p0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->initMBrainHook()V

    .line 301
    sget-boolean v4, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v4, :cond_bd

    .line 302
    const-string v4, "Cannot call update on AIDL"

    invoke-static {v0, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_d8
    .catchall {:try_start_c1 .. :try_end_d8} :catchall_be

    goto :goto_bd

    .line 311
    .end local v3    # "ex":Ljava/lang/Exception;
    :goto_d9
    return-void

    .line 310
    :goto_da
    throw v0
.end method

.method private blacklist registerCallbackByHashID()V
    .registers 7

    .line 109
    const-string v0, ""

    const-string v1, "ScrollMbrainSync"

    const/4 v2, -0x1

    .line 111
    .local v2, "registerToken":I
    :try_start_5
    new-instance v3, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;

    invoke-direct {v3}, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;-><init>()V

    .line 112
    .local v3, "data":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;
    const/16 v4, 0x30

    iput-byte v4, v3, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;->registerEvent:B

    .line 113
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    iput v4, v3, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;->registerSubType:I

    .line 114
    iput-object v0, v3, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;->registerData:Ljava/lang/String;

    .line 115
    iget-object v4, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    invoke-interface {v4, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain;->GetRegisterToken(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;)I

    move-result v4
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_1c} :catch_1e

    move v2, v4

    .line 118
    .end local v3    # "data":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackRegisterData;
    goto :goto_24

    .line 116
    :catch_1e
    move-exception v3

    .line 117
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "GetRegisterToken failed"

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_24
    const/4 v3, -0x1

    if-ne v2, v3, :cond_28

    .line 121
    return-void

    .line 124
    :cond_28
    :try_start_28
    new-instance v3, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback;-><init>(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback-IA;)V

    .line 125
    .local v3, "callback":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    new-instance v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    invoke-direct {v4}, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;-><init>()V

    .line 126
    .local v4, "config":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    iput v2, v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->configToken:I

    .line 127
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    iput v5, v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->configSubToken:I

    .line 128
    iput-object v0, v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->configData:Ljava/lang/String;

    .line 129
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    invoke-interface {v0, v4, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain;->RegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    .line 130
    const-string v0, "RegisterCallbackByHashID  success"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iput-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    .line 132
    iput-object v4, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_4b} :catch_4c

    .line 135
    .end local v3    # "callback":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .end local v4    # "config":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    goto :goto_52

    .line 133
    :catch_4c
    move-exception v0

    .line 134
    .local v0, "e":Landroid/os/RemoteException;
    const-string v3, "RegisterCallbackByHashID failed"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_52
    return-void
.end method

.method private blacklist startHandler()V
    .registers 3

    .line 328
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mStartHandler:Z

    if-eqz v0, :cond_5

    .line 329
    return-void

    .line 331
    :cond_5
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 332
    new-instance v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$1;

    iget-object v1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$1;-><init>(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mHandler:Landroid/os/Handler;

    .line 347
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mStartHandler:Z

    .line 348
    return-void
.end method

.method public static blacklist tryunRegisterCallback()V
    .registers 1

    .line 139
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    if-eqz v0, :cond_9

    .line 140
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->sInstance:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->unRegisterCallback()V

    .line 142
    :cond_9
    return-void
.end method


# virtual methods
.method public blacklist onSendToMbrain(Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;)V
    .registers 3
    .param p1, "data"    # Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    .line 263
    if-eqz p1, :cond_7

    .line 264
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mT3Datas:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 266
    :cond_7
    invoke-direct {p0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->checkSendDataOrNot()V

    .line 267
    return-void
.end method

.method public blacklist unRegisterCallback()V
    .registers 5

    .line 145
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    if-nez v0, :cond_d

    goto :goto_2a

    .line 148
    :cond_d
    const-string v0, "MBrainCallback unRegisterCallback"

    const-string v1, "ScrollMbrainSync"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :try_start_14
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    iget-object v2, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    iget-object v3, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    invoke-interface {v0, v2, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain;->UnRegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    .line 151
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    .line 152
    iput-object v0, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_22} :catch_23

    .line 155
    goto :goto_29

    .line 153
    :catch_23
    move-exception v0

    .line 154
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "UnRegisterCallbackByHashID failed"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_29
    return-void

    .line 146
    :cond_2a
    :goto_2a
    return-void
.end method
