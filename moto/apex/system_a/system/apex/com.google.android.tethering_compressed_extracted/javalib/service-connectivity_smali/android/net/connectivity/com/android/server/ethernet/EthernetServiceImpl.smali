.class public Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;
.super Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;
.source "EthernetServiceImpl.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field final mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V
    .registers 6

    .line 68
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;-><init>()V

    .line 61
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 69
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    .line 70
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mHandler:Landroid/os/Handler;

    .line 71
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    return-void
.end method

.method private enforceAdminPermission(Ljava/lang/String;)V
    .registers 3

    .line 319
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 320
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->enforceManageTestNetworksPermission()V

    return-void

    .line 322
    :cond_c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->enforceNetworkManagementPermission()V

    return-void
.end method

.method private enforceAutomotiveDevice()V
    .registers 3

    .line 75
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.hardware.type.automotive"

    const-string v1, "Only available on automotive devices."

    invoke-static {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceSystemFeature(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceManageTestNetworksPermission()V
    .registers 3

    .line 275
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.MANAGE_TEST_NETWORKS"

    const-string v1, "EthernetServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceNetworkManagementPermission()V
    .registers 3

    .line 269
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.MANAGE_ETHERNET_NETWORKS"

    const-string v1, "EthernetServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private hasUseRestrictedNetworksPermission()Z
    .registers 2

    .line 81
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.CONNECTIVITY_USE_RESTRICTED_NETWORKS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private maybeEnforceAutomotiveDevice(Ljava/lang/String;)V
    .registers 3

    .line 314
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 315
    :cond_9
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->enforceAutomotiveDevice()V

    return-void
.end method

.method private maybeValidateEthernetTransport(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 305
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_10

    :cond_9
    const/4 p0, 0x3

    .line 308
    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities;->hasSingleTransport(I)Z

    move-result p0

    if-eqz p0, :cond_11

    :goto_10
    return-void

    .line 309
    :cond_11
    const-string p0, "Invalid transport type for request."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private maybeValidateTestCapabilities(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 295
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_10

    :cond_9
    const/4 p0, 0x7

    .line 298
    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_11

    :goto_10
    return-void

    .line 299
    :cond_11
    const-string p0, "Updates to test interfaces must have NetworkCapabilities.TRANSPORT_TEST."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private throwIfEthernetNotStarted()V
    .registers 1

    .line 92
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_9

    return-void

    .line 93
    :cond_9
    const-string p0, "System isn\'t ready to change ethernet configurations"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private validateOrSetNetworkSpecifier(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 281
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p0

    if-nez p0, :cond_f

    .line 283
    new-instance p0, Landroid/net/EthernetNetworkSpecifier;

    invoke-direct {p0, p1}, Landroid/net/EthernetNetworkSpecifier;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities;

    return-void

    .line 286
    :cond_f
    instance-of p2, p0, Landroid/net/EthernetNetworkSpecifier;

    if-eqz p2, :cond_26

    .line 289
    check-cast p0, Landroid/net/EthernetNetworkSpecifier;

    invoke-virtual {p0}, Landroid/net/EthernetNetworkSpecifier;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_20

    return-void

    .line 290
    :cond_20
    const-string p0, "Invalid interface name set on specifier."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 287
    :cond_26
    const-string p0, "Invalid specifier type for request."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addListener(Landroid/net/IEthernetServiceListener;I)V
    .registers 7

    .line 172
    const-string v0, "listener must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 173
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 174
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->hasUseRestrictedNetworksPermission()Z

    move-result v0

    .line 176
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 178
    :try_start_14
    new-instance v3, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;

    invoke-direct {v3, p1, v0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;-><init>(Landroid/net/IEthernetServiceListener;ZI)V

    .line 180
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->addListener(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_22

    .line 182
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_22
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 183
    throw p0
.end method

.method public disableInterface(Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    .registers 6

    .line 375
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "disableInterface called with: iface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EthernetServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    .line 379
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->enforceAdminPermission(Ljava/lang/String;)V

    .line 381
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 383
    :try_start_28
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    new-instance v2, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;

    invoke-direct {v2, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;-><init>(Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setInterfaceEnabled(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    :try_end_33
    .catchall {:try_start_28 .. :try_end_33} :catchall_37

    .line 385
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_37
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 386
    throw p0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 254
    new-instance v0, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 255
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {p2, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result p2

    if-nez p2, :cond_12

    return-void

    .line 257
    :cond_12
    const-string p2, "Current Ethernet state: "

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 258
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 259
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V

    .line 260
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 262
    const-string p1, "Handler:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 263
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 264
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mHandler:Landroid/os/Handler;

    new-instance p1, Landroid/util/PrintWriterPrinter;

    invoke-direct {p1, v0}, Landroid/util/PrintWriterPrinter;-><init>(Ljava/io/PrintWriter;)V

    invoke-virtual {p0, p1, v1}, Landroid/os/Handler;->dump(Landroid/util/Printer;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method

.method public enableInterface(Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    .registers 6

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableInterface called with: iface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EthernetServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    .line 362
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->enforceAdminPermission(Ljava/lang/String;)V

    .line 364
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 366
    :try_start_28
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    new-instance v2, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;

    invoke-direct {v2, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;-><init>(Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setInterfaceEnabled(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    :try_end_33
    .catchall {:try_start_28 .. :try_end_33} :catchall_37

    .line 368
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_37
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 369
    throw p0
.end method

.method public getAvailableInterfaces()[Ljava/lang/String;
    .registers 4

    .line 99
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 101
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 103
    :try_start_b
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->hasUseRestrictedNetworksPermission()Z

    move-result p0

    invoke-virtual {v2, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getClientModeInterfacesSorted(Z)[Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_19

    .line 105
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_19
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 106
    throw p0
.end method

.method public getConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 5

    .line 115
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 117
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceRestrictedNetworkPermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 120
    :cond_14
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 122
    :try_start_18
    new-instance v2, Landroid/net/IpConfiguration;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object p0

    invoke-direct {v2, p0}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V
    :try_end_23
    .catchall {:try_start_18 .. :try_end_23} :catchall_27

    .line 124
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v2

    :catchall_27
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 125
    throw p0
.end method

.method public getInterfaceList()Ljava/util/List;
    .registers 3

    .line 404
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 406
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 408
    :try_start_b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getEthernetInterfaceList()Ljava/util/List;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_15

    .line 410
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_15
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 411
    throw p0
.end method

.method public isAvailable(Ljava/lang/String;)Z
    .registers 4

    .line 153
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 154
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 155
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceRestrictedNetworkPermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 158
    :cond_14
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 160
    :try_start_18
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isTrackingInterfaceByRegex(Ljava/lang/String;)Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_22

    .line 162
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_22
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 163
    throw p0
.end method

.method public releaseTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 240
    const-string v0, "callback must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 241
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 244
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 246
    :try_start_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->releaseTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    :try_end_19
    .catchall {:try_start_14 .. :try_end_19} :catchall_1d

    .line 248
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1d
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 249
    throw p0
.end method

.method public removeListener(Landroid/net/IEthernetServiceListener;)V
    .registers 7

    .line 192
    const-string v0, "listener must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 193
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 194
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->hasUseRestrictedNetworksPermission()Z

    move-result v0

    .line 196
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 203
    :try_start_14
    new-instance v3, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;

    const/4 v4, 0x0

    invoke-direct {v3, p1, v0, v4}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;-><init>(Landroid/net/IEthernetServiceListener;ZI)V

    .line 205
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->removeListener(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_23

    .line 207
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_23
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 208
    throw p0
.end method

.method public requestTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 226
    const-string v0, "callback must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 227
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 230
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 232
    :try_start_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->requestTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    :try_end_19
    .catchall {:try_start_14 .. :try_end_19} :catchall_1d

    .line 234
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1d
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 235
    throw p0
.end method

.method public setConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 6

    .line 133
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    .line 135
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 136
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 137
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImpl"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceRestrictedNetworkPermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 140
    :cond_17
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 142
    :try_start_1b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    new-instance v2, Landroid/net/IpConfiguration;

    invoke-direct {v2, p2}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    invoke-virtual {p0, p1, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->updateIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_29

    .line 144
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_29
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 145
    throw p0
.end method

.method public setEthernetEnabled(Z)V
    .registers 4

    .line 391
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 394
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 396
    :try_start_f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setEthernetEnabled(Z)V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_18

    .line 398
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_18
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 399
    throw p0
.end method

.method public setIncludeTestInterfaces(I)V
    .registers 4

    .line 213
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 216
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 218
    :try_start_f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setIncludeTestInterfaces(I)V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_18

    .line 220
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_18
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 221
    throw p0
.end method

.method public start()V
    .registers 3

    .line 86
    const-string v0, "EthernetServiceImpl"

    const-string v1, "Starting Ethernet service"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->start()V

    .line 88
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public updateConfiguration(Ljava/lang/String;Landroid/net/EthernetNetworkUpdateRequest;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    .registers 8

    .line 330
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    .line 336
    invoke-virtual {p2}, Landroid/net/EthernetNetworkUpdateRequest;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 337
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->enforceAdminPermission(Ljava/lang/String;)V

    if-eqz v0, :cond_1e

    .line 340
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->maybeEnforceAutomotiveDevice(Ljava/lang/String;)V

    .line 341
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->validateOrSetNetworkSpecifier(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 342
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->maybeValidateTestCapabilities(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 343
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->maybeValidateEthernetTransport(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 346
    :cond_1e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 348
    :try_start_22
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    .line 349
    invoke-virtual {p2}, Landroid/net/EthernetNetworkUpdateRequest;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object p2

    new-instance v3, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;

    invoke-direct {v3, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;-><init>(Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V

    .line 348
    invoke-virtual {p0, p1, p2, v0, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->updateConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    :try_end_30
    .catchall {:try_start_22 .. :try_end_30} :catchall_34

    .line 351
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_34
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 352
    throw p0
.end method
