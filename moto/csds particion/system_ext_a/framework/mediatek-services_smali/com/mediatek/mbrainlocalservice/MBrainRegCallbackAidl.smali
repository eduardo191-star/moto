.class public Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;
.super Ljava/lang/Object;
.source "MBrainRegCallbackAidl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MBrainRegCallbackAidl"


# instance fields
.field private final mHalInfoCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

.field private final mServiceInfoCallback:Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmServiceInfoCallback(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;)Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->mServiceInfoCallback:Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;

    return-object p0
.end method

.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;)V
    .registers 4
    .param p1, "mbrainInfoCallback"    # Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback-IA;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->mHalInfoCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    .line 50
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->mServiceInfoCallback:Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;

    .line 51
    return-void
.end method

.method private static registerCallback(Lvendor/mediatek/hardware/mbrain/IMBrain;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)V
    .registers 5
    .param p0, "newService"    # Lvendor/mediatek/hardware/mbrain/IMBrain;
    .param p1, "cb"    # Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    .line 95
    const/4 v0, 0x1

    :try_start_1
    invoke-interface {p0, v0, p1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->RegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_4} :catch_6

    .line 103
    nop

    .line 104
    return-void

    .line 96
    :catch_6
    move-exception v0

    .line 97
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MBrainRegCallbackAidl"

    const-string v2, "MBrain: cannot register callback, framework may cease to receive updates on mbrain info!"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    return-void
.end method

.method private static unregisterCallback(Lvendor/mediatek/hardware/mbrain/IMBrain;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)V
    .registers 5
    .param p0, "oldService"    # Lvendor/mediatek/hardware/mbrain/IMBrain;
    .param p1, "cb"    # Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    .line 81
    if-nez p0, :cond_3

    return-void

    .line 83
    :cond_3
    const/4 v0, 0x1

    :try_start_4
    invoke-interface {p0, v0, p1}, Lvendor/mediatek/hardware/mbrain/IMBrain;->UnRegisterCallback(BLvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)I
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    .line 90
    goto :goto_25

    .line 84
    :catch_8
    move-exception v0

    .line 86
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MBrain: cannot unregister previous callback (transaction error): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 89
    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 86
    const-string v2, "MBrainRegCallbackAidl"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_25
    return-void
.end method


# virtual methods
.method public onRegistration(Lvendor/mediatek/hardware/mbrain/IMBrain;Lvendor/mediatek/hardware/mbrain/IMBrain;)V
    .registers 6
    .param p1, "oldService"    # Lvendor/mediatek/hardware/mbrain/IMBrain;
    .param p2, "newService"    # Lvendor/mediatek/hardware/mbrain/IMBrain;

    .line 63
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->mServiceInfoCallback:Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;

    if-nez v0, :cond_5

    return-void

    .line 65
    :cond_5
    const-string v0, "MBrainUnregisterCallbackAidl"

    const-wide/32 v1, 0x80000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 67
    :try_start_d
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->mHalInfoCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    invoke-static {p1, v0}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->unregisterCallback(Lvendor/mediatek/hardware/mbrain/IMBrain;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)V
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_2a

    .line 69
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 70
    nop

    .line 72
    const-string v0, "MBrainRegisterCallbackAidl"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 74
    :try_start_1b
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->mHalInfoCallback:Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;

    invoke-static {p2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->registerCallback(Lvendor/mediatek/hardware/mbrain/IMBrain;Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_25

    .line 76
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 77
    nop

    .line 78
    return-void

    .line 76
    :catchall_25
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 77
    throw v0

    .line 69
    :catchall_2a
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 70
    throw v0
.end method
