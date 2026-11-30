.class public Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;
.super Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;
.source "EthernetServiceImpl.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field final mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V
    .registers 6

    .line 67
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/BaseEthernetServiceImpl;-><init>()V

    .line 60
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 68
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    .line 69
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mHandler:Landroid/os/Handler;

    .line 70
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    return-void
.end method

.method private enforceAdminPermission(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5

    .line 256
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 257
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->enforceManageTestNetworksPermission()V

    return-void

    .line 259
    :cond_c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->enforceNetworkManagementPermission()V

    if-eqz p2, :cond_14

    .line 261
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->enforceAutomotiveDevice(Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method private enforceAutomotiveDevice(Ljava/lang/String;)V
    .registers 3

    .line 74
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is only available on automotive devices."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.hardware.type.automotive"

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceSystemFeature(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceManageTestNetworksPermission()V
    .registers 3

    .line 216
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.MANAGE_TEST_NETWORKS"

    const-string v1, "EthernetServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceNetworkManagementPermission()V
    .registers 3

    .line 210
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.MANAGE_ETHERNET_NETWORKS"

    const-string v1, "EthernetServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private hasUseRestrictedNetworksPermission()Z
    .registers 2

    .line 80
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.CONNECTIVITY_USE_RESTRICTED_NETWORKS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private maybeValidateEthernetTransport(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 246
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_10

    :cond_9
    const/4 p0, 0x3

    .line 249
    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities;->hasSingleTransport(I)Z

    move-result p0

    if-eqz p0, :cond_11

    :goto_10
    return-void

    .line 250
    :cond_11
    const-string p0, "Invalid transport type for request."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private maybeValidateTestCapabilities(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 236
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_10

    :cond_9
    const/4 p0, 0x7

    .line 239
    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_11

    :goto_10
    return-void

    .line 240
    :cond_11
    const-string p0, "Updates to test interfaces must have NetworkCapabilities.TRANSPORT_TEST."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private throwIfEthernetNotStarted()V
    .registers 1

    .line 91
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_9

    return-void

    .line 92
    :cond_9
    const-string p0, "System isn\'t ready to change ethernet configurations"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private validateOrSetNetworkSpecifier(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 222
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p0

    if-nez p0, :cond_f

    .line 224
    new-instance p0, Landroid/net/EthernetNetworkSpecifier;

    invoke-direct {p0, p1}, Landroid/net/EthernetNetworkSpecifier;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities;

    return-void

    .line 227
    :cond_f
    instance-of p2, p0, Landroid/net/EthernetNetworkSpecifier;

    if-eqz p2, :cond_26

    .line 230
    check-cast p0, Landroid/net/EthernetNetworkSpecifier;

    invoke-virtual {p0}, Landroid/net/EthernetNetworkSpecifier;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_20

    return-void

    .line 231
    :cond_20
    const-string p0, "Invalid interface name set on specifier."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 228
    :cond_26
    const-string p0, "Invalid specifier type for request."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addListener(Landroid/net/IEthernetServiceListener;I)V
    .registers 4

    .line 152
    const-string p2, "listener must not be null"

    invoke-static {p1, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 153
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "EthernetServiceImplLegacy"

    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 154
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->hasUseRestrictedNetworksPermission()Z

    move-result p0

    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->addListener(Landroid/net/IEthernetServiceListener;Z)V

    return-void
.end method

.method public disableInterface(Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    .registers 5

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "disableInterface called with: iface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    .line 308
    const-string v0, "disableInterface()"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->enforceAdminPermission(Ljava/lang/String;ZLjava/lang/String;)V

    .line 310
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;-><init>(Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V

    invoke-virtual {p0, p1, v1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setInterfaceEnabled(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 195
    new-instance v0, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 196
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {p2, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result p2

    if-nez p2, :cond_12

    return-void

    .line 198
    :cond_12
    const-string p2, "Current Ethernet state: "

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 200
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p2, p1, v0, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V

    .line 201
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 203
    const-string p1, "Handler:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 205
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mHandler:Landroid/os/Handler;

    new-instance p1, Landroid/util/PrintWriterPrinter;

    invoke-direct {p1, v0}, Landroid/util/PrintWriterPrinter;-><init>(Ljava/io/PrintWriter;)V

    invoke-virtual {p0, p1, v1}, Landroid/os/Handler;->dump(Landroid/util/Printer;Ljava/lang/String;)V

    .line 206
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method

.method public enableInterface(Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    .registers 5

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableInterface called with: iface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    const/4 v0, 0x0

    .line 296
    const-string v1, "enableInterface()"

    invoke-direct {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->enforceAdminPermission(Ljava/lang/String;ZLjava/lang/String;)V

    .line 298
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;-><init>(Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setInterfaceEnabled(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    return-void
.end method

.method public getAvailableInterfaces()[Ljava/lang/String;
    .registers 3

    .line 98
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->hasUseRestrictedNetworksPermission()Z

    move-result p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getClientModeInterfaces(Z)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 4

    .line 108
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 110
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceRestrictedNetworkPermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 113
    :cond_14
    new-instance v0, Landroid/net/IpConfiguration;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    return-object v0
.end method

.method public getInterfaceList()Ljava/util/List;
    .registers 3

    .line 323
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 324
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getEthernetInterfaceList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public isAvailable(Ljava/lang/String;)Z
    .registers 4

    .line 138
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 140
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceRestrictedNetworkPermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 143
    :cond_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isTrackingInterface(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public releaseTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 187
    const-string v0, "callback must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 188
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 190
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->releaseTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    return-void
.end method

.method public removeListener(Landroid/net/IEthernetServiceListener;)V
    .registers 4

    if-eqz p1, :cond_f

    .line 165
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAccessNetworkStatePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 166
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->removeListener(Landroid/net/IEthernetServiceListener;)V

    return-void

    .line 163
    :cond_f
    const-string p0, "listener must not be null"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public requestTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 179
    const-string v0, "callback must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 180
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 182
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->requestTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    return-void
.end method

.method public setConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 5

    .line 121
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    .line 123
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 124
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 125
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "EthernetServiceImplLegacy"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceRestrictedNetworkPermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 130
    :cond_17
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    new-instance v0, Landroid/net/IpConfiguration;

    invoke-direct {v0, p2}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->updateIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    return-void
.end method

.method public setEthernetEnabled(Z)V
    .registers 4

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 318
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setEthernetEnabled(Z)V

    return-void
.end method

.method public setIncludeTestInterfaces(I)V
    .registers 4

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    .line 172
    :goto_5
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    .line 174
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setIncludeTestInterfaces(Z)V

    return-void
.end method

.method public start()V
    .registers 3

    .line 85
    const-string v0, "EthernetServiceImplLegacy"

    const-string v1, "Starting Ethernet service"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->start()V

    .line 87
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public updateConfiguration(Ljava/lang/String;Landroid/net/EthernetNetworkUpdateRequest;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    .registers 7

    .line 270
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->throwIfEthernetNotStarted()V

    .line 276
    invoke-virtual {p2}, Landroid/net/EthernetNetworkUpdateRequest;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    if-eqz v0, :cond_11

    const/4 v1, 0x1

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    .line 277
    :goto_12
    const-string v2, "updateConfiguration() with non-null capabilities"

    invoke-direct {p0, p1, v1, v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->enforceAdminPermission(Ljava/lang/String;ZLjava/lang/String;)V

    if-eqz v0, :cond_22

    .line 280
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->validateOrSetNetworkSpecifier(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 281
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->maybeValidateTestCapabilities(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 282
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->maybeValidateEthernetTransport(Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 285
    :cond_22
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;->mTracker:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    .line 286
    invoke-virtual {p2}, Landroid/net/EthernetNetworkUpdateRequest;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object p2

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;

    invoke-direct {v1, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;-><init>(Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V

    .line 285
    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->updateConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    return-void
.end method
