.class public final Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;
.super Ljava/lang/Object;
.source "MBrainServiceWrapperAidl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;,
        Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;
    }
.end annotation


# static fields
.field static final SERVICE_NAME:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "MBrainServiceWrapperAidl"


# instance fields
.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mLastService:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lvendor/mediatek/hardware/mbrain/IMBrain;",
            ">;"
        }
    .end annotation
.end field

.field private final mRegCallback:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

.field private final mServiceCallback:Landroid/os/IServiceCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLastService(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Ljava/util/concurrent/atomic/AtomicReference;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRegCallback(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mRegCallback:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckMBrainAvailable(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->checkMBrainAvailable()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckMTKDBGAvailable(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->checkMTKDBGAvailable()Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 30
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

    sput-object v0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->SERVICE_NAME:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;)V
    .registers 6
    .param p1, "regCallback"    # Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;
    .param p2, "serviceManager"    # Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "MBrainServiceBinder"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mHandlerThread:Landroid/os/HandlerThread;

    .line 32
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    .line 33
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback-IA;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mServiceCallback:Landroid/os/IServiceCallback;

    .line 52
    const-string v0, "MBrainInitGetServiceAidl"

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceBegin(Ljava/lang/String;)V

    .line 55
    :try_start_20
    sget-object v0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->SERVICE_NAME:Ljava/lang/String;

    invoke-interface {p2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;->getService(Ljava/lang/String;)Lvendor/mediatek/hardware/mbrain/IMBrain;

    move-result-object v0
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_5f

    .line 57
    .local v0, "newService":Lvendor/mediatek/hardware/mbrain/IMBrain;
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceEnd()V

    .line 58
    nop

    .line 60
    if-eqz v0, :cond_57

    .line 64
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 65
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mRegCallback:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    .line 66
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mRegCallback:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    if-eqz v2, :cond_3c

    .line 67
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mRegCallback:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    invoke-virtual {v2, v1, v0}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->onRegistration(Lvendor/mediatek/hardware/mbrain/IMBrain;Lvendor/mediatek/hardware/mbrain/IMBrain;)V

    .line 70
    :cond_3c
    const-string v1, "MBrainInitRegisterNotificationAidl"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceBegin(Ljava/lang/String;)V

    .line 71
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 73
    :try_start_46
    sget-object v1, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->SERVICE_NAME:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mServiceCallback:Landroid/os/IServiceCallback;

    invoke-interface {p2, v1, v2}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;->registerForNotifications(Ljava/lang/String;Landroid/os/IServiceCallback;)V
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_52

    .line 75
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceEnd()V

    .line 76
    nop

    .line 78
    return-void

    .line 75
    :catchall_52
    move-exception v1

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceEnd()V

    .line 76
    throw v1

    .line 61
    :cond_57
    new-instance v1, Ljava/util/NoSuchElementException;

    const-string v2, "IMBrain service instance isn\'t available. Perhaps no permission?"

    invoke-direct {v1, v2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 57
    .end local v0    # "newService":Lvendor/mediatek/hardware/mbrain/IMBrain;
    :catchall_5f
    move-exception v0

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceEnd()V

    .line 58
    throw v0
.end method

.method private checkMBrainAvailable()Z
    .registers 5

    .line 236
    const-string v0, "MBrainServiceWrapperAidl"

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isVendorFreezeConditionPass()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 237
    return v2

    .line 240
    :cond_a
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->isMBrainenable()Z

    move-result v1

    if-nez v1, :cond_18

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->isValidCustomizeMode()Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_18

    .line 257
    :cond_17
    return v2

    .line 242
    :cond_18
    :goto_18
    :try_start_18
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 243
    .local v1, "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-nez v1, :cond_28

    .line 244
    const-string v3, "no mBrain service"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    return v2

    .line 247
    :cond_28
    invoke-interface {v1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->IsMBrainSupport()I

    move-result v0
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2c} :catch_38
    .catch Landroid/os/ServiceSpecificException; {:try_start_18 .. :try_end_2c} :catch_38
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_2c} :catch_31

    const/4 v3, 0x1

    if-ne v0, v3, :cond_30

    move v2, v3

    :cond_30
    return v2

    .line 251
    .end local v1    # "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    :catch_31
    move-exception v1

    .line 252
    .local v1, "ex":Ljava/lang/Exception;
    const-string v3, "unknown mbrain AIDL exception"

    invoke-static {v0, v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 253
    return v2

    .line 248
    .end local v1    # "ex":Ljava/lang/Exception;
    :catch_38
    move-exception v1

    .line 249
    .restart local v1    # "ex":Ljava/lang/Exception;
    const-string v3, "Cannot call update on mbrain AIDL"

    invoke-static {v0, v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    return v2
.end method

.method private checkMTKDBGAvailable()Z
    .registers 7

    .line 280
    const-string v0, "MBrainServiceWrapperAidl"

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isVendorFreezeConditionPass()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 281
    return v2

    .line 284
    :cond_a
    const-string v1, "vendor.mtkdbgv.enabled"

    const-string v3, "0"

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 285
    .local v1, "mtkdbgvEnabled":Ljava/lang/String;
    const-string v4, "vendor.mtkdbgo.enabled"

    invoke-static {v4, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 286
    .local v3, "mtkdbgoEnabled":Ljava/lang/String;
    const-string v4, "1"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_28

    .line 303
    :cond_27
    return v2

    .line 288
    :cond_28
    :goto_28
    :try_start_28
    iget-object v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 289
    .local v4, "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-nez v4, :cond_38

    .line 290
    const-string v5, "no MTK DBG service"

    invoke-static {v0, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catch Landroid/os/ServiceSpecificException; {:try_start_28 .. :try_end_37} :catch_41
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_37} :catch_3a

    .line 291
    return v2

    .line 293
    :cond_38
    const/4 v0, 0x1

    return v0

    .line 297
    .end local v4    # "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    :catch_3a
    move-exception v4

    .line 298
    .local v4, "ex":Ljava/lang/Exception;
    const-string v5, "unknown AIDL exception"

    invoke-static {v0, v5, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 299
    return v2

    .line 294
    .end local v4    # "ex":Ljava/lang/Exception;
    :catch_41
    move-exception v4

    .line 295
    .local v4, "ex":Landroid/os/ServiceSpecificException;
    const-string v5, "Cannot call update on AIDL"

    invoke-static {v0, v5, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 296
    return v2
.end method

.method private isMBrainenable()Z
    .registers 3

    .line 261
    const-string v0, "vendor.mbrain.enabled"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isValidCustomizeMode()Z
    .registers 5

    .line 266
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isVendorOverV()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 267
    return v1

    .line 270
    :cond_8
    const-string v0, "persist.vendor.mbrain.mode"

    const-string v2, "0"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 271
    .local v0, "mbrainCustomizeMode":Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 273
    .local v2, "curMode":I
    const/4 v3, 0x3

    if-le v2, v3, :cond_21

    const/16 v3, 0xe

    if-ge v2, v3, :cond_21

    .line 274
    const/4 v1, 0x1

    return v1

    .line 276
    :cond_21
    return v1
.end method

.method private static traceBegin(Ljava/lang/String;)V
    .registers 3
    .param p0, "name"    # Ljava/lang/String;

    .line 228
    const-wide/32 v0, 0x80000

    invoke-static {v0, v1, p0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 229
    return-void
.end method

.method private static traceEnd()V
    .registers 2

    .line 232
    const-wide/32 v0, 0x80000

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 233
    return-void
.end method


# virtual methods
.method public getHandlerThread()Landroid/os/HandlerThread;
    .registers 2

    .line 82
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mHandlerThread:Landroid/os/HandlerThread;

    return-object v0
.end method

.method public notifyAPIGetDataToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 164
    const/16 v0, 0x1d

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyApiGetDataToNativeService(BLjava/lang/String;)V

    .line 165
    return-void
.end method

.method public notifyApiGetDataToNativeService(BLjava/lang/String;)V
    .registers 5
    .param p1, "event"    # B
    .param p2, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 197
    invoke-virtual {p0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->getHandlerThread()Landroid/os/HandlerThread;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$2;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;BLjava/lang/String;)V

    .line 199
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 225
    return-void
.end method

.method public notifyAppStateChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 124
    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 125
    return-void
.end method

.method public notifyAppSwitchToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 109
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 110
    return-void
.end method

.method public notifyAudioRouteChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 154
    const/16 v0, 0x16

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 155
    return-void
.end method

.method public notifyChargeChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 114
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 115
    return-void
.end method

.method public notifyControlMsgToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 139
    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 140
    return-void
.end method

.method public notifyDeviceShutDownToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 149
    const/16 v0, 0x14

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 150
    return-void
.end method

.method public notifyEventToNativeService(BLjava/lang/String;)V
    .registers 5
    .param p1, "event"    # B
    .param p2, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 168
    invoke-virtual {p0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->getHandlerThread()Landroid/os/HandlerThread;

    move-result-object v0

    .line 169
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;BLjava/lang/String;)V

    .line 170
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 194
    return-void
.end method

.method public notifyNetworkChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 120
    return-void
.end method

.method public notifyScreenChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 134
    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 135
    return-void
.end method

.method public notifyTelephonyStateChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 159
    const/16 v0, 0x57

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 160
    return-void
.end method

.method public notifyTimeChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 144
    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 145
    return-void
.end method

.method public notifyUsbChangeToService(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 129
    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyEventToNativeService(BLjava/lang/String;)V

    .line 130
    return-void
.end method

.method public sendMessageToService(Ljava/lang/String;)V
    .registers 7
    .param p1, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 87
    const-string v0, "MBrain: MBrainServiceWrapper sendMessageToService end"

    const-string v1, "MBrainServiceWrapperAidl"

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->checkMBrainAvailable()Z

    move-result v2

    if-eqz v2, :cond_44

    .line 89
    :try_start_a
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 90
    .local v2, "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    if-nez v2, :cond_20

    .line 91
    const-string v3, "no mBrain service"

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_19} :catch_2f
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_19} :catch_2f
    .catchall {:try_start_a .. :try_end_19} :catchall_2d

    .line 101
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceEnd()V

    .line 92
    return-void

    .line 94
    :cond_20
    const/4 v3, 0x0

    .line 95
    .local v3, "passEvent":B
    :try_start_21
    new-instance v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    invoke-direct {v4}, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;-><init>()V

    .line 96
    .local v4, "passData":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    iput-object p1, v4, Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;->privData:Ljava/lang/String;

    .line 97
    invoke-interface {v2, v3, v4}, Lvendor/mediatek/hardware/mbrain/IMBrain;->Notify(BLvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)I
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_2b} :catch_2f
    .catch Landroid/os/ServiceSpecificException; {:try_start_21 .. :try_end_2b} :catch_2f
    .catchall {:try_start_21 .. :try_end_2b} :catchall_2d

    .line 101
    nop

    .end local v2    # "service":Lvendor/mediatek/hardware/mbrain/IMBrain;
    .end local v3    # "passEvent":B
    .end local v4    # "passData":Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    goto :goto_36

    :catchall_2d
    move-exception v2

    goto :goto_3d

    .line 98
    :catch_2f
    move-exception v2

    .line 99
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_30
    const-string v3, "Cannot call update on mbrain AIDL"

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_35
    .catchall {:try_start_30 .. :try_end_35} :catchall_2d

    .line 101
    nop

    .end local v2    # "ex":Ljava/lang/Exception;
    :goto_36
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceEnd()V

    .line 103
    goto :goto_44

    .line 101
    :goto_3d
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->traceEnd()V

    .line 103
    throw v2

    .line 105
    :cond_44
    :goto_44
    return-void
.end method
