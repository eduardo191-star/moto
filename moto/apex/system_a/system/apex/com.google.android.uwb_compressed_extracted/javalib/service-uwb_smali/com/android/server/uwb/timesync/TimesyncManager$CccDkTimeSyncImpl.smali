.class Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;
.super Landroid/uwb/timesync/ICccDkTimeSync$Stub;
.source "TimesyncManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/timesync/TimesyncManager;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/timesync/TimesyncManager;)V
    .registers 2

    .line 443
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-direct {p0}, Landroid/uwb/timesync/ICccDkTimeSync$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;-><init>(Lcom/android/server/uwb/timesync/TimesyncManager;)V

    return-void
.end method


# virtual methods
.method public getApiVersion(Landroid/uwb/timesync/Version;Landroid/uwb/timesync/Version;Landroid/uwb/timesync/IVersionListener;)V
    .registers 8

    .line 452
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmContext(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 453
    sget-object p0, Lcom/android/server/uwb/timesync/TimesyncManager;->SUPPORTED_VERSIONS:[Landroid/uwb/timesync/Version;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_d
    if-ge v1, v0, :cond_25

    aget-object v2, p0, v1

    .line 454
    invoke-virtual {p1, v2}, Landroid/uwb/timesync/Version;->isGreaterThan(Landroid/uwb/timesync/Version;)Z

    move-result v3

    if-nez v3, :cond_22

    invoke-virtual {p2, v2}, Landroid/uwb/timesync/Version;->isLessThan(Landroid/uwb/timesync/Version;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_22

    .line 458
    :cond_1e
    invoke-interface {p3, v2}, Landroid/uwb/timesync/IVersionListener;->onVersion(Landroid/uwb/timesync/Version;)V

    return-void

    :cond_22
    :goto_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 462
    :cond_25
    sget-object p0, Landroid/uwb/timesync/CccDkTimeSync;->VERSION_UNSUPPORTED:Landroid/uwb/timesync/Version;

    invoke-interface {p3, p0}, Landroid/uwb/timesync/IVersionListener;->onVersion(Landroid/uwb/timesync/Version;)V

    return-void
.end method

.method public registerBleLmpEventListener([BLandroid/uwb/timesync/IBleLmpEventListener;)V
    .registers 8

    .line 471
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmContext(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 472
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    new-instance v1, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmContext(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {v3}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmUwbManager(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/uwb/UwbManager;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v1, p2, v2, v3, v4}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;-><init>(Landroid/uwb/timesync/IBleLmpEventListener;Landroid/content/Context;Landroid/uwb/UwbManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V

    invoke-static {v0, v1}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fputmBluetoothCccCallback(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;)V

    .line 473
    iget-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {p2}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmBtCccHal(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmBluetoothCccCallback(Lcom/android/server/uwb/timesync/TimesyncManager;)Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

    move-result-object p0

    const/4 v0, 0x2

    new-array v0, v0, [B

    fill-array-data v0, :array_36

    const/4 v1, 0x0

    invoke-interface {p2, p0, v1, p1, v0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->registerForLmpEvents(Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;B[B[B)V

    return-void

    nop

    :array_36
    .array-data 1
        0x0t
        0x1t
    .end array-data
.end method

.method public registerEventCallback([BLandroid/uwb/timesync/IEventCallback;)V
    .registers 8

    .line 483
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmContext(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 484
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    new-instance v1, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmContext(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {v3}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmUwbManager(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/uwb/UwbManager;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v1, p2, v2, v3, v4}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;-><init>(Landroid/uwb/timesync/IEventCallback;Landroid/content/Context;Landroid/uwb/UwbManager;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V

    invoke-static {v0, v1}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fputmBluetoothCccCallback(Lcom/android/server/uwb/timesync/TimesyncManager;Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;)V

    .line 485
    iget-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {p2}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmBtCccHal(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmBluetoothCccCallback(Lcom/android/server/uwb/timesync/TimesyncManager;)Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

    move-result-object p0

    const/4 v0, 0x2

    new-array v0, v0, [B

    fill-array-data v0, :array_36

    const/4 v1, 0x0

    invoke-interface {p2, p0, v1, p1, v0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->registerForLmpEvents(Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;B[B[B)V

    return-void

    nop

    :array_36
    .array-data 1
        0x0t
        0x1t
    .end array-data
.end method

.method public unregisterEventCallback([B)V
    .registers 4

    .line 495
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmContext(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 496
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmBtCccHal(Lcom/android/server/uwb/timesync/TimesyncManager;)Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->unregisterLmpEvents(B[B)V

    .line 499
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$CccDkTimeSyncImpl;->this$0:Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-static {p0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$fgetmBluetoothCccCallback(Lcom/android/server/uwb/timesync/TimesyncManager;)Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/timesync/TimesyncManager$BluetoothCccCallback;->close()V

    return-void
.end method
