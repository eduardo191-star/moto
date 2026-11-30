.class public Lcom/android/server/uwb/timesync/TimesyncManager;
.super Ljava/lang/Object;
.source "TimesyncManager.java"


# static fields
.field private static final HAL_INSTANCE_NAME:Ljava/lang/String;

.field public static final SUPPORTED_VERSIONS:[Landroid/uwb/timesync/Version;

.field private static final TAG:Ljava/lang/String; = "TimesyncManager"

.field private static TIMEOUT:J

.field private static TIMEOUT_UNIT:Ljava/util/concurrent/TimeUnit;


# instance fields
.field private mBluetoothCccCallback:Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

.field private mBtCccHal:Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

.field private mCccDkTimeSyncImpl:Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;

.field private final mContext:Landroid/content/Context;

.field private mServiceDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private mUwbManager:Landroid/uwb/UwbManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBluetoothCccCallback(Lcom/android/server/uwb/timesync/TimesyncManager;)Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mBluetoothCccCallback:Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBtCccHal(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mBtCccHal:Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbManager(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/uwb/UwbManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mUwbManager:Landroid/uwb/UwbManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBluetoothCccCallback(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mBluetoothCccCallback:Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmBtCccHal(Lcom/android/server/uwb/timesync/TimesyncManager;Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mBtCccHal:Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/uwb/timesync/TimesyncManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTIMEOUT()J
    .registers 2

    .line 0
    sget-wide v0, Lcom/android/server/uwb/timesync/TimesyncManager;->TIMEOUT:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetTIMEOUT_UNIT()Ljava/util/concurrent/TimeUnit;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/uwb/timesync/TimesyncManager;->TIMEOUT_UNIT:Ljava/util/concurrent/TimeUnit;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smencodeTimeUncertainty(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->encodeTimeUncertainty(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->enforceUwbPrivilegedPermission(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/timesync/TimesyncManager;->HAL_INSTANCE_NAME:Ljava/lang/String;

    const-wide/16 v0, 0x5

    .line 103
    sput-wide v0, Lcom/android/server/uwb/timesync/TimesyncManager;->TIMEOUT:J

    .line 104
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    sput-object v0, Lcom/android/server/uwb/timesync/TimesyncManager;->TIMEOUT_UNIT:Ljava/util/concurrent/TimeUnit;

    const/4 v0, 0x2

    .line 106
    new-array v0, v0, [Landroid/uwb/timesync/Version;

    new-instance v1, Landroid/uwb/timesync/Version;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v2}, Landroid/uwb/timesync/Version;-><init>(II)V

    const/4 v3, 0x0

    aput-object v1, v0, v3

    new-instance v1, Landroid/uwb/timesync/Version;

    invoke-direct {v1, v2, v3}, Landroid/uwb/timesync/Version;-><init>(II)V

    aput-object v1, v0, v2

    sput-object v0, Lcom/android/server/uwb/timesync/TimesyncManager;->SUPPORTED_VERSIONS:[Landroid/uwb/timesync/Version;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;)V
    .registers 6

    .line 511
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 512
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mContext:Landroid/content/Context;

    .line 513
    iput-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 516
    :try_start_7
    const-class p2, Landroid/uwb/UwbManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/uwb/UwbManager;

    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mUwbManager:Landroid/uwb/UwbManager;

    if-nez p1, :cond_1b

    .line 518
    sget-object p0, Lcom/android/server/uwb/timesync/TimesyncManager;->TAG:Ljava/lang/String;

    const-string p1, "Unable to obtain UwbManager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 522
    :cond_1b
    sget-object p1, Lcom/android/server/uwb/timesync/TimesyncManager;->HAL_INSTANCE_NAME:Ljava/lang/String;

    .line 523
    invoke-static {p1}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    .line 522
    invoke-static {p1}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    move-result-object p1

    if-nez p1, :cond_2f

    .line 525
    sget-object p0, Lcom/android/server/uwb/timesync/TimesyncManager;->TAG:Ljava/lang/String;

    const-string p1, "Unable to obtain IBluetoothLmpEvent"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 528
    :cond_2f
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    if-nez p2, :cond_3d

    .line 530
    sget-object p0, Lcom/android/server/uwb/timesync/TimesyncManager;->TAG:Ljava/lang/String;

    const-string p1, "Unable to obtain service binder"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 533
    :cond_3d
    new-instance v0, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccDeathRecipient;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccDeathRecipient;-><init>(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V

    iput-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mServiceDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    const/4 v2, 0x0

    .line 534
    invoke-interface {p2, v0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 536
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mBtCccHal:Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    .line 537
    new-instance p1, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;

    invoke-direct {p1, p0, v1}, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;-><init>(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V

    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mCccDkTimeSyncImpl:Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_52} :catch_68
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_52} :catch_53

    return-void

    :catch_53
    move-exception p0

    .line 541
    sget-object p1, Lcom/android/server/uwb/timesync/TimesyncManager;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed with exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7c

    :catch_68
    move-exception p0

    .line 539
    sget-object p1, Lcom/android/server/uwb/timesync/TimesyncManager;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed with remote exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7c
    return-void
.end method

.method private static final encodeTimeUncertainty(I)I
    .registers 5

    if-gtz p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    int-to-double v0, p0

    .line 129
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p0, v0

    const/16 v0, 0xff

    if-le p0, v0, :cond_1d

    return v0

    :cond_1d
    return p0
.end method

.method private static enforceUwbPrivilegedPermission(Landroid/content/Context;)V
    .registers 3

    .line 140
    const-string v0, "android.permission.UWB_PRIVILEGED"

    const-string v1, "UwbService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static mockTimeout(JLjava/util/concurrent/TimeUnit;)V
    .registers 3

    .line 554
    sput-wide p0, Lcom/android/server/uwb/timesync/TimesyncManager;->TIMEOUT:J

    .line 555
    sput-object p2, Lcom/android/server/uwb/timesync/TimesyncManager;->TIMEOUT_UNIT:Ljava/util/concurrent/TimeUnit;

    return-void
.end method


# virtual methods
.method public mockCreate(Landroid/uwb/UwbManager;Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;)V
    .registers 3

    .line 547
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mUwbManager:Landroid/uwb/UwbManager;

    .line 548
    iput-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mBtCccHal:Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    .line 549
    new-instance p1, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;-><init>(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V

    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager;->mCccDkTimeSyncImpl:Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;

    return-void
.end method
