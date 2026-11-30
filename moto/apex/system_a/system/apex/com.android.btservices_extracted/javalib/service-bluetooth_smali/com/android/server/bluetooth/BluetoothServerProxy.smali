.class Lcom/android/server/bluetooth/BluetoothServerProxy;
.super Ljava/lang/Object;
.source "BluetoothServerProxy.java"


# static fields
.field private static final INSTANCE_LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "BluetoothServerProxy"

.field private static sInstance:Lcom/android/server/bluetooth/BluetoothServerProxy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothServerProxy;->INSTANCE_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 41
    sget-object v0, Lcom/android/server/bluetooth/BluetoothServerProxy;->INSTANCE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 42
    :try_start_3
    sget-object v1, Lcom/android/server/bluetooth/BluetoothServerProxy;->sInstance:Lcom/android/server/bluetooth/BluetoothServerProxy;

    if-nez v1, :cond_11

    .line 43
    new-instance v1, Lcom/android/server/bluetooth/BluetoothServerProxy;

    invoke-direct {v1}, Lcom/android/server/bluetooth/BluetoothServerProxy;-><init>()V

    sput-object v1, Lcom/android/server/bluetooth/BluetoothServerProxy;->sInstance:Lcom/android/server/bluetooth/BluetoothServerProxy;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    .line 45
    :cond_11
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_f

    .line 46
    sget-object v0, Lcom/android/server/bluetooth/BluetoothServerProxy;->sInstance:Lcom/android/server/bluetooth/BluetoothServerProxy;

    return-object v0

    .line 45
    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_f

    throw v1
.end method

.method static setInstanceForTesting(Lcom/android/server/bluetooth/BluetoothServerProxy;)V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 52
    sget-object v0, Lcom/android/server/bluetooth/BluetoothServerProxy;->INSTANCE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 53
    :try_start_3
    sget-object v1, Lcom/android/server/bluetooth/BluetoothServerProxy;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setInstanceForTesting(), set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    sput-object p0, Lcom/android/server/bluetooth/BluetoothServerProxy;->sInstance:Lcom/android/server/bluetooth/BluetoothServerProxy;

    .line 55
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1d

    throw p0
.end method


# virtual methods
.method createAdapterBinder(Landroid/os/IBinder;)Lcom/android/server/bluetooth/AdapterBinder;
    .registers 2

    .line 59
    new-instance p0, Lcom/android/server/bluetooth/AdapterBinder;

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/AdapterBinder;-><init>(Landroid/os/IBinder;)V

    return-object p0
.end method

.method getBluetoothPersistedState(Landroid/content/ContentResolver;I)I
    .registers 3

    .line 71
    const-string p0, "bluetooth_on"

    invoke-static {p1, p0, p2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method settingsGlobalGetInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 4

    .line 67
    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method settingsSecureGetString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 63
    invoke-static {p1, p2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
