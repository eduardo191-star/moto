.class public final Lcom/mediatek/bt/BluetoothLeCallControl;
.super Ljava/lang/Object;
.source "BluetoothLeCallControl.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/bt/BluetoothLeCallControl$Callback;,
        Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;,
        Lcom/mediatek/bt/BluetoothLeCallControl$TerminationReason;,
        Lcom/mediatek/bt/BluetoothLeCallControl$Result;
    }
.end annotation


# static fields
.field public static final blacklist ACTION_ACTIVE_DEVICE_CHANGED:Ljava/lang/String; = "com.mediatek.bt.action.ACTIVE_DEVICE_CHANGED"

.field public static final blacklist ACTION_AUDIO_STATE_CHANGED:Ljava/lang/String; = "com.mediatek.bt.action.AUDIO_STATE_CHANGED"

.field public static final blacklist CAPABILITY_HOLD_CALL:I = 0x1

.field public static final blacklist CAPABILITY_JOIN_CALLS:I = 0x2

.field private static final blacklist DBG:Z = true

.field private static final blacklist REG_TIMEOUT:I = 0x2710

.field public static final blacklist RESULT_ERROR_APPLICATION:I = 0x3

.field public static final blacklist RESULT_ERROR_INVALID_URI:I = 0x2

.field public static final blacklist RESULT_ERROR_UNKNOWN_CALL_ID:I = 0x1

.field public static final blacklist RESULT_SUCCESS:I = 0x0

.field public static final blacklist STATE_AUDIO_CONNECTED:I = 0xc

.field public static final blacklist STATE_AUDIO_CONNECTING:I = 0xb

.field public static final blacklist STATE_AUDIO_DISCONNECTED:I = 0xa

.field private static final blacklist SYNC_CALLS_TIMEOUT:Ljava/time/Duration;

.field private static final blacklist TAG:Ljava/lang/String; = "MtkBluetoothLeCallControl"

.field public static final blacklist TERMINATION_REASON_CLIENT_HANGUP:I = 0x6

.field public static final blacklist TERMINATION_REASON_FAIL:I = 0x1

.field public static final blacklist TERMINATION_REASON_INVALID_URI:I = 0x0

.field public static final blacklist TERMINATION_REASON_LINE_BUSY:I = 0x4

.field public static final blacklist TERMINATION_REASON_NETWORK_CONGESTION:I = 0x5

.field public static final blacklist TERMINATION_REASON_NO_ANSWER:I = 0x8

.field public static final blacklist TERMINATION_REASON_NO_SERVICE:I = 0x7

.field public static final blacklist TERMINATION_REASON_REMOTE_HANGUP:I = 0x2

.field public static final blacklist TERMINATION_REASON_SERVER_HANGUP:I = 0x3

.field private static final blacklist VDBG:Z = true


# instance fields
.field private blacklist mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private blacklist mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

.field private blacklist mCcid:I

.field private blacklist mService:Lcom/mediatek/bt/IBluetoothLeCallControl;

.field private blacklist mToken:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmCcid(Lcom/mediatek/bt/BluetoothLeCallControl;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 206
    const-wide/16 v0, 0x5

    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/mediatek/bt/BluetoothLeCallControl;->SYNC_CALLS_TIMEOUT:Ljava/time/Duration;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothAdapter;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "adapter"    # Landroid/bluetooth/BluetoothAdapter;

    .line 480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 469
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    .line 471
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    .line 481
    iput-object p2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 482
    iget-object v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 483
    iput-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mService:Lcom/mediatek/bt/IBluetoothLeCallControl;

    .line 484
    return-void
.end method

.method private blacklist getService()Lcom/mediatek/bt/IBluetoothLeCallControl;
    .registers 2

    .line 506
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mService:Lcom/mediatek/bt/IBluetoothLeCallControl;

    return-object v0
.end method

.method private blacklist getSyncTimeout()Ljava/time/Duration;
    .registers 2

    .line 1289
    sget-object v0, Lcom/mediatek/bt/BluetoothLeCallControl;->SYNC_CALLS_TIMEOUT:Ljava/time/Duration;

    return-object v0
.end method

.method private blacklist getUidPidString()Ljava/lang/String;
    .registers 3

    .line 1285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ":uid/pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist isDisabled()Z
    .registers 3

    .line 1272
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private blacklist isEnabled()Z
    .registers 3

    .line 1268
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static blacklist isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 2
    .param p0, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 1277
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "msg"    # Ljava/lang/String;

    .line 1281
    const-string v0, "MtkBluetoothLeCallControl"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1282
    return-void
.end method


# virtual methods
.method public blacklist close()V
    .registers 2

    .line 488
    const-string v0, "close()"

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 490
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(Landroid/bluetooth/BluetoothProfile;)V

    .line 491
    return-void
.end method

.method public blacklist connectAudio()Z
    .registers 6

    .line 991
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connectAudio()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 993
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 994
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 995
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 996
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 997
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 999
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->connectAudio(Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 1000
    :catch_41
    move-exception v2

    .line 1001
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist connectCgAudio()Z
    .registers 6

    .line 1225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connectCgAudio()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1227
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1228
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1229
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1230
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 1231
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 1233
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->connectCgAudio(Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 1234
    :catch_41
    move-exception v2

    .line 1235
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1238
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist currentCallsList(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothLeCall;",
            ">;)V"
        }
    .end annotation

    .line 788
    .local p1, "calls":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothLeCall;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "currentCallsList() mCcid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 791
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_26

    .line 792
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    return-void

    .line 797
    :cond_26
    :try_start_26
    iget v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2, p1, v3}, Lcom/mediatek/bt/IBluetoothLeCallControl;->currentCallsList(ILjava/util/List;Landroid/content/AttributionSource;)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2d} :catch_2e

    .line 800
    goto :goto_56

    .line 798
    :catch_2e
    move-exception v2

    .line 799
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_56
    return-void
.end method

.method public blacklist disconnectAudio()Z
    .registers 6

    .line 1017
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disconnectAudio()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1019
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1020
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1021
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 1023
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 1025
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->disconnectAudio(Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 1026
    :catch_41
    move-exception v2

    .line 1027
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist disconnectCgAudio()Z
    .registers 6

    .line 1251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disconnectCgAudio()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1253
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1254
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1255
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1256
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 1257
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 1259
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->disconnectCgAudio(Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 1260
    :catch_41
    move-exception v2

    .line 1261
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1264
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist getAdapter()Landroid/bluetooth/BluetoothAdapter;
    .registers 2

    .line 512
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method public blacklist getAudioState(Landroid/bluetooth/BluetoothDevice;)I
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 1200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAudioState()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1202
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1203
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1204
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1205
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_6f

    .line 1206
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-static {p1}, Lcom/mediatek/bt/BluetoothLeCallControl;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 1208
    :try_start_40
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->getAudioState(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)I

    move-result v1
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_46} :catch_47

    return v1

    .line 1209
    :catch_47
    move-exception v2

    .line 1210
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1213
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_6f
    :goto_6f
    const/16 v1, 0xa

    return v1
.end method

.method public whitelist getConnectedDevices()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 532
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getConnectionState(Landroid/bluetooth/BluetoothDevice;)I
    .registers 4
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 522
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getContentControlId()I
    .registers 2

    .line 677
    iget v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    return v0
.end method

.method public whitelist getDevicesMatchingConnectionStates([I)Ljava/util/List;
    .registers 4
    .param p1, "states"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 543
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist isAudioOn()Z
    .registers 6

    .line 966
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isAudioOn()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 968
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 969
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 970
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 971
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 972
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 974
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->isAudioOn(Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 975
    :catch_41
    move-exception v2

    .line 976
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 979
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist isInbandRingingEnabled()Z
    .registers 6

    .line 940
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isInbandRingingEnabled()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 943
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 944
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_34

    .line 945
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 946
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 947
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 949
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->isInbandRingingEnabled(Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 950
    :catch_41
    move-exception v2

    .line 951
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist networkStateChanged(Ljava/lang/String;I)V
    .registers 8
    .param p1, "provider"    # Ljava/lang/String;
    .param p2, "technology"    # I

    .line 820
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "networkStateChanged: provider="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", technology="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCcid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    iget v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    if-nez v0, :cond_33

    .line 824
    return-void

    .line 827
    :cond_33
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 828
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_3f

    .line 829
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    return-void

    .line 834
    :cond_3f
    :try_start_3f
    iget v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2, p1, p2, v3}, Lcom/mediatek/bt/IBluetoothLeCallControl;->networkStateChanged(ILjava/lang/String;ILandroid/content/AttributionSource;)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_46} :catch_47

    .line 837
    goto :goto_6f

    .line 835
    :catch_47
    move-exception v2

    .line 836
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 838
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_6f
    return-void
.end method

.method public blacklist onCallAdded(Landroid/bluetooth/BluetoothLeCall;)V
    .registers 7
    .param p1, "call"    # Landroid/bluetooth/BluetoothLeCall;

    .line 693
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCallAdded: call="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mCcid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    iget v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    if-nez v0, :cond_29

    .line 696
    return-void

    .line 699
    :cond_29
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 700
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_35

    .line 701
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    return-void

    .line 706
    :cond_35
    :try_start_35
    iget v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2, p1, v3}, Lcom/mediatek/bt/IBluetoothLeCallControl;->callAdded(ILandroid/bluetooth/BluetoothLeCall;Landroid/content/AttributionSource;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_3c} :catch_3d

    .line 709
    goto :goto_65

    .line 707
    :catch_3d
    move-exception v2

    .line 708
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_65
    return-void
.end method

.method public blacklist onCallRemoved(Ljava/util/UUID;I)V
    .registers 8
    .param p1, "callId"    # Ljava/util/UUID;
    .param p2, "reason"    # I

    .line 726
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callRemoved: callId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mCcid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    iget v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    if-nez v0, :cond_29

    .line 729
    return-void

    .line 732
    :cond_29
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 733
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_35

    .line 734
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    return-void

    .line 738
    :cond_35
    :try_start_35
    iget v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    new-instance v3, Landroid/os/ParcelUuid;

    invoke-direct {v3, p1}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    iget-object v4, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2, v3, p2, v4}, Lcom/mediatek/bt/IBluetoothLeCallControl;->callRemoved(ILandroid/os/ParcelUuid;ILandroid/content/AttributionSource;)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_41} :catch_42

    .line 741
    goto :goto_6a

    .line 739
    :catch_42
    move-exception v2

    .line 740
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 742
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_6a
    return-void
.end method

.method public blacklist onCallStateChanged(Ljava/util/UUID;I)V
    .registers 8
    .param p1, "callId"    # Ljava/util/UUID;
    .param p2, "state"    # I

    .line 758
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callStateChanged: callId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mCcid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    iget v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    if-nez v0, :cond_33

    .line 761
    return-void

    .line 764
    :cond_33
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 765
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_3f

    .line 766
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    return-void

    .line 771
    :cond_3f
    :try_start_3f
    iget v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    new-instance v3, Landroid/os/ParcelUuid;

    invoke-direct {v3, p1}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    iget-object v4, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2, v3, p2, v4}, Lcom/mediatek/bt/IBluetoothLeCallControl;->callStateChanged(ILandroid/os/ParcelUuid;ILandroid/content/AttributionSource;)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_4b} :catch_4c

    .line 774
    goto :goto_74

    .line 772
    :catch_4c
    move-exception v2

    .line 773
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_74
    return-void
.end method

.method public blacklist onServiceConnected(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "service"    # Landroid/os/IBinder;

    .line 496
    invoke-static {p1}, Lcom/mediatek/bt/IBluetoothLeCallControl$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mService:Lcom/mediatek/bt/IBluetoothLeCallControl;

    .line 497
    return-void
.end method

.method public blacklist onServiceDisconnected()V
    .registers 2

    .line 502
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mService:Lcom/mediatek/bt/IBluetoothLeCallControl;

    .line 503
    return-void
.end method

.method public blacklist phoneStateChanged(IIILjava/lang/String;ILjava/lang/String;)V
    .registers 23
    .param p1, "numActive"    # I
    .param p2, "numHeld"    # I
    .param p3, "callState"    # I
    .param p4, "number"    # Ljava/lang/String;
    .param p5, "type"    # I
    .param p6, "name"    # Ljava/lang/String;

    .line 910
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "phoneStateChanged: numActive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v9, p1

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", numHeld="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v10, p2

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", callState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v11, p3

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v12, p5

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v13, "MtkBluetoothLeCallControl"

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 914
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v14

    .line 915
    .local v14, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v14, :cond_4a

    .line 916
    const-string v0, "Proxy not attached to service"

    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 917
    return-void

    .line 921
    :cond_4a
    move-object/from16 v15, p0

    :try_start_4c
    iget-object v8, v15, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    move-object v1, v14

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    invoke-interface/range {v1 .. v8}, Lcom/mediatek/bt/IBluetoothLeCallControl;->phoneStateChanged(IIILjava/lang/String;ILjava/lang/String;Landroid/content/AttributionSource;)V
    :try_end_5e
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_5e} :catch_5f

    .line 924
    goto :goto_87

    .line 922
    :catch_5f
    move-exception v0

    .line 923
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_87
    return-void
.end method

.method public blacklist registerBearer(Ljava/lang/String;Ljava/util/List;ILjava/lang/String;ILjava/util/concurrent/Executor;Lcom/mediatek/bt/BluetoothLeCallControl$Callback;)Z
    .registers 24
    .param p1, "uci"    # Ljava/lang/String;
    .param p3, "capabilities"    # I
    .param p4, "provider"    # Ljava/lang/String;
    .param p5, "technology"    # I
    .param p6, "executor"    # Ljava/util/concurrent/Executor;
    .param p7, "callback"    # Lcom/mediatek/bt/BluetoothLeCallControl$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/concurrent/Executor;",
            "Lcom/mediatek/bt/BluetoothLeCallControl$Callback;",
            ")Z"
        }
    .end annotation

    .line 586
    .local p2, "uriSchemes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p7

    const-string v0, "registerBearer"

    const-string v3, "MtkBluetoothLeCallControl"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    if-eqz v2, :cond_9d

    .line 591
    iget v0, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    const/4 v4, 0x0

    if-eqz v0, :cond_13

    .line 592
    return v4

    .line 595
    :cond_13
    move-object/from16 v14, p1

    iput-object v14, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mToken:Ljava/lang/String;

    .line 597
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v15

    .line 598
    .local v15, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v15, :cond_23

    .line 599
    const-string v0, "Proxy not attached to service"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    return v4

    .line 603
    :cond_23
    iget-object v0, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    if-eqz v0, :cond_2d

    .line 604
    const-string v0, "Bearer can be opened only once"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    return v4

    .line 608
    :cond_2d
    iput-object v2, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    .line 610
    const/4 v13, 0x0

    :try_start_30
    new-instance v7, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;

    move-object/from16 v12, p6

    invoke-direct {v7, v1, v12, v2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;-><init>(Lcom/mediatek/bt/BluetoothLeCallControl;Ljava/util/concurrent/Executor;Lcom/mediatek/bt/BluetoothLeCallControl$Callback;)V

    .line 611
    .local v7, "callbackWrapper":Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;
    iget-object v6, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mToken:Ljava/lang/String;

    iget-object v0, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_3b} :catch_70

    move-object v5, v15

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    move-object v4, v13

    move-object v13, v0

    :try_start_48
    invoke-interface/range {v5 .. v13}, Lcom/mediatek/bt/IBluetoothLeCallControl;->registerBearer(Ljava/lang/String;Lcom/mediatek/bt/IBluetoothLeCallControlCallback;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;ILandroid/content/AttributionSource;)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_48 .. :try_end_4b} :catch_6e

    .line 625
    .end local v7    # "callbackWrapper":Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;
    nop

    .line 628
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "registerBearer out: mCcid="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    iget v0, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    if-nez v0, :cond_6c

    .line 631
    iput-object v4, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    .line 632
    const/4 v3, 0x0

    return v3

    .line 635
    :cond_6c
    const/4 v0, 0x1

    return v0

    .line 621
    :catch_6e
    move-exception v0

    goto :goto_72

    :catch_70
    move-exception v0

    move-object v4, v13

    .line 622
    .local v0, "e":Landroid/os/RemoteException;
    :goto_72
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    new-instance v6, Ljava/lang/Throwable;

    invoke-direct {v6}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v6}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    iput-object v4, v1, Lcom/mediatek/bt/BluetoothLeCallControl;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    .line 624
    const/4 v3, 0x0

    return v3

    .line 589
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v15    # "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    :cond_9d
    move-object/from16 v14, p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "null parameter: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist requestResult(II)V
    .registers 8
    .param p1, "requestId"    # I
    .param p2, "result"    # I

    .line 861
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestResult: requestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mCcid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    iget v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    if-nez v0, :cond_33

    .line 864
    return-void

    .line 867
    :cond_33
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 868
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_3f

    .line 869
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    return-void

    .line 874
    :cond_3f
    :try_start_3f
    iget v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v2, p1, p2, v3}, Lcom/mediatek/bt/IBluetoothLeCallControl;->requestResult(IIILandroid/content/AttributionSource;)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_46} :catch_47

    .line 877
    goto :goto_6f

    .line 875
    :catch_47
    move-exception v2

    .line 876
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_6f
    return-void
.end method

.method public blacklist startIsoUsingVirtualVoiceCall()Z
    .registers 7

    .line 1096
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startIsoUsingVirtualVoiceCall()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1098
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1099
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const/4 v1, 0x0

    const-string v2, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_35

    .line 1100
    const-string v3, "Proxy not attached to service"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_6a

    .line 1102
    :cond_35
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 1104
    :try_start_3b
    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1, v3}, Lcom/mediatek/bt/IBluetoothLeCallControl;->startIsoUsingVirtualVoiceCall(ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_41} :catch_42

    return v1

    .line 1105
    :catch_42
    move-exception v3

    .line 1106
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v5}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1109
    .end local v3    # "e":Landroid/os/RemoteException;
    :cond_6a
    :goto_6a
    return v1
.end method

.method public blacklist startIsoUsingVirtualVoiceCall(I)Z
    .registers 7
    .param p1, "sampleRate"    # I

    .line 1123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startIsoUsingVirtualVoiceCall()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1125
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1126
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1127
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1128
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 1129
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 1131
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->startIsoUsingVirtualVoiceCall(ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 1132
    :catch_41
    move-exception v2

    .line 1133
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1136
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist startVoiceRecognition(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 1044
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startVoiceRecognition()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1046
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1047
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1048
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1049
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_6f

    .line 1050
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-static {p1}, Lcom/mediatek/bt/BluetoothLeCallControl;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 1052
    :try_start_40
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->startVoiceRecognition(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_46} :catch_47

    return v1

    .line 1053
    :catch_47
    move-exception v2

    .line 1054
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1057
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_6f
    :goto_6f
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist stopIsoUsingVirtualVoiceCall()Z
    .registers 7

    .line 1148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stopIsoUsingVirtualVoiceCall()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1150
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1151
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const/4 v1, 0x0

    const-string v2, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_35

    .line 1152
    const-string v3, "Proxy not attached to service"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1153
    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_6a

    .line 1154
    :cond_35
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 1156
    :try_start_3b
    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v1, v3}, Lcom/mediatek/bt/IBluetoothLeCallControl;->stopIsoUsingVirtualVoiceCall(ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_41} :catch_42

    return v1

    .line 1157
    :catch_42
    move-exception v3

    .line 1158
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v5}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1161
    .end local v3    # "e":Landroid/os/RemoteException;
    :cond_6a
    :goto_6a
    return v1
.end method

.method public blacklist stopIsoUsingVirtualVoiceCall(I)Z
    .registers 7
    .param p1, "sampleRate"    # I

    .line 1174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stopIsoUsingVirtualVoiceCall()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1176
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1177
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1178
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1179
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_69

    .line 1180
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 1182
    :try_start_3a
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->stopIsoUsingVirtualVoiceCall(ILandroid/content/AttributionSource;)Z

    move-result v1
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_40} :catch_41

    return v1

    .line 1183
    :catch_41
    move-exception v2

    .line 1184
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_69
    :goto_69
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist stopVoiceRecognition(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 1070
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stopVoiceRecognition()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getUidPidString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    .line 1072
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 1073
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    const-string v1, "MtkBluetoothLeCallControl"

    if-nez v0, :cond_34

    .line 1074
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1075
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->log(Ljava/lang/String;)V

    goto :goto_6f

    .line 1076
    :cond_34
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-static {p1}, Lcom/mediatek/bt/BluetoothLeCallControl;->isValidDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 1078
    :try_start_40
    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, p1, v2}, Lcom/mediatek/bt/IBluetoothLeCallControl;->stopVoiceRecognition(Landroid/bluetooth/BluetoothDevice;Landroid/content/AttributionSource;)Z

    move-result v1
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_46} :catch_47

    return v1

    .line 1079
    :catch_47
    move-exception v2

    .line 1080
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_6f
    :goto_6f
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist unregisterBearer()V
    .registers 7

    .line 646
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterBearer mCcid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkBluetoothLeCallControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    iget v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    if-nez v0, :cond_1f

    .line 649
    return-void

    .line 652
    :cond_1f
    invoke-direct {p0}, Lcom/mediatek/bt/BluetoothLeCallControl;->getService()Lcom/mediatek/bt/IBluetoothLeCallControl;

    move-result-object v0

    .line 653
    .local v0, "service":Lcom/mediatek/bt/IBluetoothLeCallControl;
    if-nez v0, :cond_2b

    .line 654
    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 655
    return-void

    .line 658
    :cond_2b
    iget v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    .line 659
    .local v2, "ccid":I
    const/4 v3, 0x0

    iput v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCcid:I

    .line 660
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mCallback:Lcom/mediatek/bt/BluetoothLeCallControl$Callback;

    .line 663
    :try_start_33
    iget-object v3, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mToken:Ljava/lang/String;

    iget-object v4, p0, Lcom/mediatek/bt/BluetoothLeCallControl;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-interface {v0, v3, v4}, Lcom/mediatek/bt/IBluetoothLeCallControl;->unregisterBearer(Ljava/lang/String;Landroid/content/AttributionSource;)V
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_3a} :catch_3b

    .line 666
    goto :goto_63

    .line 664
    :catch_3b
    move-exception v3

    .line 665
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v5}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_63
    return-void
.end method
