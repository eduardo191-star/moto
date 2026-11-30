.class public Lcom/mediatek/view/impl/MbrainDebugManagerImpl;
.super Lcom/mediatek/view/MbrainDebugManager;
.source "MbrainDebugManagerImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;,
        Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;
    }
.end annotation


# static fields
.field private static final blacklist MSG_GET_INFO:I = 0x0

.field private static final blacklist MSG_SEND_INFO:I = 0x1

.field private static final blacklist SERVICE_NAME:Ljava/lang/String;

.field private static final blacklist TAG:Ljava/lang/String; = "MbrainDebugManagerImpl"


# instance fields
.field private blacklist mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

.field private blacklist mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

.field private blacklist mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

.field private blacklist mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

.field private blacklist mHandler:Landroid/os/Handler;

.field private blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private blacklist mInDoFrame:Z

.field private blacklist mInTouching:Z

.field private blacklist mInputRecored:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/StringBuilder;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsTouchDebugEnabled:Z

.field private blacklist mRefreshRate:I

.field private blacklist mServiceEnable:Z

.field private blacklist mStartHandler:Z

.field private blacklist mT2Datas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mTimeOut:Z

.field private blacklist mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

.field private blacklist mViewRootVisible:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$YgwAzCSpRRvoXRwhiIFgKDccnak(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->lambda$onFrameEnd$1(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$xZT4HpdXXWBWx9jXuJwLPwx63Vs(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->lambda$onDeliverInputEventEnd$0(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsTouchDebugEnabled(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mIsTouchDebugEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsTouchDebugEnabled(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mIsTouchDebugEnabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msendData(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->sendData()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 71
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

    sput-object v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->SERVICE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 4

    .line 91
    invoke-direct {p0}, Lcom/mediatek/view/MbrainDebugManager;-><init>()V

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInputRecored:Ljava/util/ArrayList;

    .line 74
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DebugT2"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mHandlerThread:Landroid/os/HandlerThread;

    .line 80
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mViewRootVisible:Ljava/util/Set;

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mServiceEnable:Z

    .line 82
    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mStartHandler:Z

    .line 83
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTimeOut:Z

    .line 84
    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mIsTouchDebugEnabled:Z

    .line 85
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    .line 86
    new-instance v1, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data-IA;)V

    iput-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    .line 87
    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInTouching:Z

    .line 88
    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInDoFrame:Z

    .line 89
    iput v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mRefreshRate:I

    .line 92
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->initMBrainHook()V

    .line 93
    return-void
.end method

.method private blacklist getData(Ljava/lang/StringBuilder;)V
    .registers 6
    .param p1, "sb"    # Ljava/lang/StringBuilder;

    .line 141
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInputRecored:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInputRecored:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x14

    if-lt v0, v1, :cond_12

    .line 143
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->sendData()V

    .line 145
    :cond_12
    iget-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTimeOut:Z

    if-eqz v0, :cond_24

    .line 146
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->startHandler()V

    .line 147
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTimeOut:Z

    .line 150
    :cond_24
    return-void
.end method

.method private blacklist getService()Lvendor/mediatek/hardware/mbrain/IMBrain;
    .registers 4

    .line 216
    sget-object v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->SERVICE_NAME:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mbrain/IMBrain$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v0

    .line 217
    .local v0, "newService":Lvendor/mediatek/hardware/mbrain/IMBrain;
    const-string v1, "MbrainDebugManagerImpl"

    if-nez v0, :cond_14

    .line 218
    const-string v2, "getService failed"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    .line 220
    :cond_14
    const-string v2, "getService"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    :goto_19
    iput-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 223
    return-object v0
.end method

.method private blacklist getServiceAvaliable(Lvendor/mediatek/hardware/mbrain/IMBrain;)Z
    .registers 7
    .param p1, "service"    # Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 228
    const-string v0, "MbrainDebugManagerImpl"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IsMBrainSupport="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->IsMBrainSupport()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_17

    move v3, v4

    goto :goto_18

    :cond_17
    move v3, v1

    :goto_18
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    invoke-interface {p1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->IsMBrainSupport()I

    move-result v0
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_27} :catch_32
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_27} :catch_32
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_27} :catch_2b

    if-ne v0, v4, :cond_2a

    move v1, v4

    :cond_2a
    return v1

    .line 233
    :catch_2b
    move-exception v2

    .line 234
    .local v2, "ex":Ljava/lang/Exception;
    const-string v3, "unknown mbrain AIDL exception"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    return v1

    .line 230
    .end local v2    # "ex":Ljava/lang/Exception;
    :catch_32
    move-exception v2

    .line 231
    .restart local v2    # "ex":Ljava/lang/Exception;
    const-string v3, "Cannot call update on mbrain AIDL"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    return v1
.end method

.method private blacklist initMBrainHook()V
    .registers 4

    .line 96
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->getService()Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v0

    .line 97
    .local v0, "mbrain":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-eqz v0, :cond_c

    .line 98
    invoke-direct {p0, v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->getServiceAvaliable(Lvendor/mediatek/hardware/mbrain/IMBrain;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mServiceEnable:Z

    .line 100
    :cond_c
    iget-boolean v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mServiceEnable:Z

    if-eqz v1, :cond_28

    iget-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    if-eqz v1, :cond_28

    .line 101
    const-string v1, "MbrainDebugManagerImpl"

    const-string v2, "Init MbrainDebugManagerImpl"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    new-instance v1, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    invoke-direct {v1}, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;-><init>()V

    iput-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    .line 103
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->startHandler()V

    .line 104
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->registerCallbackByHashID()V

    .line 106
    :cond_28
    return-void
.end method

.method private synthetic blacklist lambda$onDeliverInputEventEnd$0(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V
    .registers 2
    .param p1, "curT2Data"    # Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    .line 466
    invoke-direct {p0, p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->onSendToMbrain(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V

    .line 467
    return-void
.end method

.method private synthetic blacklist lambda$onFrameEnd$1(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V
    .registers 2
    .param p1, "curT2Data"    # Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    .line 499
    invoke-direct {p0, p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->onSendToMbrain(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V

    .line 500
    return-void
.end method

.method private blacklist notifyMBrain(Lvendor/mediatek/hardware/mbrain/IMBrain;)V
    .registers 10
    .param p1, "brain"    # Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 182
    const-string v0, "MBrainServiceWrapper notifyEventToNativeService end"

    iget-boolean v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTimeOut:Z

    const-string v2, "MbrainDebugManagerImpl"

    if-eqz v1, :cond_e

    .line 183
    const-string v0, "notifyMBrain return"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    return-void

    .line 187
    :cond_e
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 188
    .local v1, "pid":I
    new-instance v3, Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"timestamp\": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", \"T2\": {\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\":["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    .local v3, "stb":Ljava/lang/StringBuilder;
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInputRecored:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7d

    .line 191
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInputRecored:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/StringBuilder;

    .line 192
    .local v5, "item":Ljava/lang/StringBuilder;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .end local v5    # "item":Ljava/lang/StringBuilder;
    goto :goto_4c

    .line 194
    :cond_6f
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 195
    const-string v4, "]}}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    :cond_7d
    :try_start_7d
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    const/4 v5, 0x0

    iput v5, v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->eventHint:I

    .line 200
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->privData:Ljava/lang/String;

    .line 201
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    iget-object v4, v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->privData:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mData:Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    const/16 v5, 0x30

    invoke-interface {p1, v5, v4}, Lvendor/mediatek/hardware/mbrain/IMBrain;->Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I

    .line 203
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInputRecored:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V
    :try_end_9d
    .catch Landroid/os/RemoteException; {:try_start_7d .. :try_end_9d} :catch_ab
    .catch Landroid/os/ServiceSpecificException; {:try_start_7d .. :try_end_9d} :catch_ab
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_9d} :catch_a0
    .catchall {:try_start_7d .. :try_end_9d} :catchall_9e

    .line 210
    goto :goto_a7

    :catchall_9e
    move-exception v4

    goto :goto_b6

    .line 207
    :catch_a0
    move-exception v4

    .line 208
    .local v4, "ex":Ljava/lang/Exception;
    :try_start_a1
    const-string v5, "unknown AIDL exception"

    invoke-static {v2, v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a6
    .catchall {:try_start_a1 .. :try_end_a6} :catchall_9e

    .line 210
    :goto_a6
    nop

    .end local v4    # "ex":Ljava/lang/Exception;
    :goto_a7
    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    goto :goto_b5

    .line 204
    :catch_ab
    move-exception v4

    .line 205
    .restart local v4    # "ex":Ljava/lang/Exception;
    :try_start_ac
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->initMBrainHook()V

    .line 206
    const-string v5, "Cannot call update on AIDL"

    invoke-static {v2, v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b4
    .catchall {:try_start_ac .. :try_end_b4} :catchall_9e

    goto :goto_a6

    .line 212
    .end local v4    # "ex":Ljava/lang/Exception;
    :goto_b5
    return-void

    .line 210
    :goto_b6
    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    throw v4
.end method

.method private blacklist onSendToMbrain(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V
    .registers 15
    .param p1, "data"    # Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    .line 350
    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v0

    .line 351
    .local v0, "curEventId":I
    const-wide v1, 0x7fffffffffffffffL

    .line 352
    .local v1, "timeout":J
    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2a

    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v3

    if-ne v3, v4, :cond_17

    goto :goto_2a

    .line 355
    :cond_17
    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v3

    const/4 v5, 0x2

    if-ne v3, v5, :cond_2c

    .line 356
    const v3, 0xf4240

    iget v5, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mRefreshRate:I

    div-int/2addr v3, v5

    int-to-long v5, v3

    const-wide/16 v7, 0x1b58

    add-long v1, v5, v7

    goto :goto_2c

    .line 354
    :cond_2a
    :goto_2a
    const-wide/16 v1, 0x1388

    .line 358
    :cond_2c
    :goto_2c
    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmTotal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    cmp-long v3, v5, v1

    if-ltz v3, :cond_44

    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmTotal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v3, v5, v7

    if-eqz v3, :cond_44

    .line 359
    invoke-static {p1, v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmAbnormal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 361
    :cond_44
    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v3

    if-nez v3, :cond_4e

    .line 362
    const/4 v3, -0x1

    invoke-static {p1, v3}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmPreEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 365
    :cond_4e
    invoke-virtual {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->getMBrainData()Ljava/lang/StringBuilder;

    move-result-object v3

    .line 366
    .local v3, "curData":Ljava/lang/StringBuilder;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "id=0x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 368
    .local v5, "msg":Ljava/lang/String;
    const-wide/16 v6, 0x8

    invoke-static {v6, v7}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v8

    if-eqz v8, :cond_7f

    .line 369
    invoke-static {v6, v7, v5}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 370
    invoke-static {v6, v7}, Landroid/os/Trace;->traceEnd(J)V

    .line 373
    :cond_7f
    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmAbnormal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v6

    if-ne v6, v4, :cond_f8

    .line 374
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 375
    .local v6, "sendToMBrainDatas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;>;"
    invoke-static {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v7

    if-nez v7, :cond_ab

    .line 376
    iget-object v7, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lez v7, :cond_d4

    .line 377
    iget-object v7, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    iget-object v8, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v4

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d4

    .line 380
    :cond_ab
    iget-object v7, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v4

    .local v7, "i":I
    :goto_b2
    if-ltz v7, :cond_d4

    .line 381
    iget-object v8, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    .line 382
    .local v8, "t2Data":Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 383
    invoke-static {v8}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmDeliverStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-gtz v9, :cond_d4

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x4

    if-le v9, v10, :cond_d1

    .line 384
    goto :goto_d4

    .line 380
    .end local v8    # "t2Data":Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
    :cond_d1
    add-int/lit8 v7, v7, -0x1

    goto :goto_b2

    .line 388
    .end local v7    # "i":I
    :cond_d4
    :goto_d4
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v4

    .restart local v7    # "i":I
    :goto_d9
    if-ltz v7, :cond_eb

    .line 389
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->getMBrainData()Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->getData(Ljava/lang/StringBuilder;)V

    .line 388
    add-int/lit8 v7, v7, -0x1

    goto :goto_d9

    .line 391
    .end local v7    # "i":I
    :cond_eb
    invoke-virtual {p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->getMBrainData()Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->getData(Ljava/lang/StringBuilder;)V

    .line 392
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 393
    .end local v6    # "sendToMBrainDatas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;>;"
    goto :goto_13f

    .line 394
    :cond_f8
    iget-object v6, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/16 v7, 0x1e

    if-lt v6, v7, :cond_13a

    .line 395
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 396
    .local v6, "cacheDatas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;>;"
    iget-object v7, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v4

    .restart local v7    # "i":I
    :goto_10e
    const/16 v8, 0x19

    if-lt v7, v8, :cond_120

    .line 397
    iget-object v8, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 396
    add-int/lit8 v7, v7, -0x1

    goto :goto_10e

    .line 399
    .end local v7    # "i":I
    :cond_120
    iget-object v7, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    .line 400
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v4

    .restart local v7    # "i":I
    :goto_12a
    if-ltz v7, :cond_13a

    .line 401
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 400
    add-int/lit8 v7, v7, -0x1

    goto :goto_12a

    .line 404
    .end local v6    # "cacheDatas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;>;"
    .end local v7    # "i":I
    :cond_13a
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mT2Datas:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 406
    :goto_13f
    return-void
.end method

.method private blacklist registerCallback()V
    .registers 2

    .line 409
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    if-eqz v0, :cond_f

    .line 410
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->registerCallbackByHashID()V

    .line 412
    :cond_f
    return-void
.end method

.method private blacklist registerCallbackByHashID()V
    .registers 7

    .line 109
    const-string v0, ""

    const-string v1, "MbrainDebugManagerImpl"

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
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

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

    if-ne v2, v3, :cond_2d

    .line 121
    const-string v0, "registerToken==-1 return.."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    return-void

    .line 126
    :cond_2d
    :try_start_2d
    new-instance v3, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback-IA;)V

    .line 127
    .local v3, "callback":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    new-instance v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    invoke-direct {v4}, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;-><init>()V

    .line 128
    .local v4, "config":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    iput v2, v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->configToken:I

    .line 129
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    iput v5, v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->configSubToken:I

    .line 130
    iput-object v0, v4, Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;->configData:Ljava/lang/String;

    .line 131
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    invoke-interface {v0, v4, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain;->RegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    .line 132
    iput-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    .line 133
    iput-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_4b} :catch_4c

    .line 136
    .end local v3    # "callback":Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    .end local v4    # "config":Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;
    goto :goto_52

    .line 134
    :catch_4c
    move-exception v0

    .line 135
    .local v0, "e":Landroid/os/RemoteException;
    const-string v3, "RegisterCallbackByHashID failed"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_52
    return-void
.end method

.method private blacklist sendData()V
    .registers 2

    .line 177
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    invoke-direct {p0, v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->notifyMBrain(Lvendor/mediatek/hardware/mbrain/IMBrain;)V

    .line 178
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTimeOut:Z

    .line 179
    return-void
.end method

.method private blacklist startHandler()V
    .registers 3

    .line 153
    iget-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mStartHandler:Z

    if-eqz v0, :cond_5

    .line 154
    return-void

    .line 156
    :cond_5
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 157
    new-instance v0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$1;

    iget-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$1;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mHandler:Landroid/os/Handler;

    .line 173
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mStartHandler:Z

    .line 174
    return-void
.end method

.method private blacklist unRegisterCallback()V
    .registers 5

    .line 415
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    if-nez v0, :cond_d

    goto :goto_2a

    .line 418
    :cond_d
    const-string v0, "MBrainCallback unRegisterCallback"

    const-string v1, "MbrainDebugManagerImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    :try_start_14
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mBrain:Lvendor/mediatek/hardware/mbrain/IMBrain;

    iget-object v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    invoke-interface {v0, v2, v3}, Lvendor/mediatek/hardware/mbrain/IMBrain;->UnRegisterCallbackByHashID(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I

    .line 421
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mConfig:Lvendor/mediatek/hardware/mbrain/MBrain_CallbackConfigData;

    .line 422
    iput-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_22} :catch_23

    .line 425
    goto :goto_29

    .line 423
    :catch_23
    move-exception v0

    .line 424
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "UnRegisterCallbackByHashID failed"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_29
    return-void

    .line 416
    :cond_2a
    :goto_2a
    return-void
.end method


# virtual methods
.method public blacklist onDeliverInputEventEnd(Landroid/view/MotionEvent;)V
    .registers 6
    .param p1, "motionEvent"    # Landroid/view/MotionEvent;

    .line 461
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmDeliverEnd(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 462
    iget-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInDoFrame:Z

    if-nez v0, :cond_33

    .line 463
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->startHandler()V

    .line 464
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->getCopy()Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    move-result-object v0

    .line 465
    .local v0, "curT2Data":Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
    iget-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 468
    iget-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v1

    .line 469
    .local v1, "curEventId":I
    new-instance v2, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data-IA;)V

    iput-object v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    .line 470
    iget-object v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v2, v1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmPreEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 472
    .end local v0    # "curT2Data":Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
    .end local v1    # "curEventId":I
    :cond_33
    return-void
.end method

.method public blacklist onDeliverInputEventStart(Landroid/view/MotionEvent;)V
    .registers 10
    .param p1, "motionEvent"    # Landroid/view/MotionEvent;

    .line 434
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 435
    .local v0, "eventAction":I
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_b

    .line 436
    iput-boolean v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInTouching:Z

    goto :goto_12

    .line 437
    :cond_b
    if-eq v0, v2, :cond_10

    const/4 v3, 0x3

    if-ne v0, v3, :cond_12

    .line 439
    :cond_10
    iput-boolean v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInTouching:Z

    .line 441
    :cond_12
    :goto_12
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmDeliverStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 442
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmCurrentTimeMillis(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 443
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTimeNanos()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmEventTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 444
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getReadTimeNanos()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmReadTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 445
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDispatchTimeNanos()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmDispatchTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 446
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSendTimeNanos()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmSendTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 447
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v4

    invoke-static {v3, v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmDeviceId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 448
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getId()I

    move-result v4

    const/4 v5, -0x1

    and-int/2addr v4, v5

    invoke-static {v3, v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 449
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v3, v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmAction(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 450
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v3

    if-lez v3, :cond_70

    .line 451
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getHistoricalEventTimeNanos(I)J

    move-result-wide v6

    invoke-static {v3, v6, v7}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmEventTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 453
    :cond_70
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v3

    if-eq v3, v5, :cond_82

    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v3}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmReadTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_83

    :cond_82
    move v1, v2

    .line 454
    .local v1, "isInjectEvent":Z
    :cond_83
    iget-object v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    if-eqz v1, :cond_95

    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v3}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmDeliverStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v3

    iget-object v5, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmEventTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    goto :goto_a2

    .line 455
    :cond_95
    iget-object v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v3}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmDeliverStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v3

    iget-object v5, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmReadTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    :goto_a2
    invoke-static {v2, v3, v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmTotal(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 456
    iget-object v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    iget v3, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mRefreshRate:I

    invoke-static {v2, v3}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmRefreshRate(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 457
    return-void
.end method

.method public blacklist onFrameEnd()V
    .registers 5

    .line 495
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmDoFrameEnd(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 496
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->startHandler()V

    .line 497
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-virtual {v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->getCopy()Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    move-result-object v0

    .line 498
    .local v0, "curT2Data":Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;
    iget-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 501
    iget-object v1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)I

    move-result v1

    .line 502
    .local v1, "curEventId":I
    new-instance v2, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data-IA;)V

    iput-object v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    .line 503
    iget-object v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v2, v1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmPreEventId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;I)V

    .line 504
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInDoFrame:Z

    .line 505
    return-void
.end method

.method public blacklist onFrameStart(J)V
    .registers 6
    .param p1, "frameTime"    # J

    .line 488
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmCurrentTimeMillis(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 489
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mInDoFrame:Z

    .line 490
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmDoFrameStart(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 491
    return-void
.end method

.method public blacklist onInputFrameTime(J)V
    .registers 4
    .param p1, "frameTime"    # J

    .line 476
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v0, p1, p2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmInputFrameTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 477
    return-void
.end method

.method public blacklist onInputVsync(JJI)V
    .registers 9
    .param p1, "vsyncFrameTime"    # J
    .param p3, "vsyncId"    # J
    .param p5, "reshRate"    # I

    .line 509
    iput p5, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mRefreshRate:I

    .line 510
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v0, p3, p4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmVsyncId(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 511
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v0, p1, p2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmOnVsyncFrameTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 512
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmOnVsyncTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 513
    return-void
.end method

.method public blacklist onPostInputCallTime()V
    .registers 5

    .line 481
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fgetmPostInputCallTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_15

    .line 482
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mTmpT2Data:Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;

    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;->-$$Nest$fputmPostInputCallTime(Lcom/mediatek/view/impl/MbrainDebugManagerImpl$T2Data;J)V

    .line 484
    :cond_15
    return-void
.end method

.method public blacklist setViewRootVisible(IZ)V
    .registers 5
    .param p1, "ViewRootImplTag"    # I
    .param p2, "visible"    # Z

    .line 517
    if-eqz p2, :cond_f

    .line 518
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mViewRootVisible:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 519
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->registerCallback()V

    goto :goto_23

    .line 521
    :cond_f
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mViewRootVisible:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 522
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->mViewRootVisible:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_23

    .line 523
    invoke-direct {p0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->unRegisterCallback()V

    .line 526
    :cond_23
    :goto_23
    return-void
.end method
