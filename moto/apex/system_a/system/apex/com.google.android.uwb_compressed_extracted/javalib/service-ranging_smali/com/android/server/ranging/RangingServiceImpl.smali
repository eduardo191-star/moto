.class public Lcom/android/server/ranging/RangingServiceImpl;
.super Landroid/ranging/IRangingAdapter$Stub;
.source "RangingServiceImpl.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;)V
    .registers 3

    .line 47
    invoke-direct {p0}, Landroid/ranging/IRangingAdapter$Stub;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceImpl;->mContext:Landroid/content/Context;

    .line 49
    iput-object p2, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    return-void
.end method

.method private enforceRangingPermission()V
    .registers 3

    .line 141
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.RANGING"

    const-string v1, "RangingService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addOobDevice(Landroid/ranging/SessionHandle;Landroid/ranging/oob/OobResponderRangingConfig;)V
    .registers 3

    .line 98
    invoke-direct {p0}, Lcom/android/server/ranging/RangingServiceImpl;->enforceRangingPermission()V

    .line 99
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Dynamic addition of oob peer not supported yet"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addRawDevice(Landroid/ranging/SessionHandle;Landroid/ranging/raw/RawResponderRangingConfig;)V
    .registers 3

    .line 92
    invoke-direct {p0}, Lcom/android/server/ranging/RangingServiceImpl;->enforceRangingPermission()V

    .line 93
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager;->addRawPeer(Landroid/ranging/SessionHandle;Landroid/ranging/raw/RawResponderRangingConfig;)V

    return-void
.end method

.method public deviceOobClosed(Landroid/ranging/oob/OobHandle;)V
    .registers 2

    .line 131
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager;->deviceOobClosed(Landroid/ranging/oob/OobHandle;)V

    return-void
.end method

.method public deviceOobDisconnected(Landroid/ranging/oob/OobHandle;)V
    .registers 2

    .line 121
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager;->deviceOobDisconnected(Landroid/ranging/oob/OobHandle;)V

    return-void
.end method

.method public deviceOobReconnected(Landroid/ranging/oob/OobHandle;)V
    .registers 2

    .line 126
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager;->deviceOobReconnected(Landroid/ranging/oob/OobHandle;)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 147
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2c

    .line 149
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Permission Denial: can\'t dump RangingService from pid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 150
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 149
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 153
    :cond_2c
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/ranging/RangingServiceManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 12

    .line 57
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/RangingInjector;->makeRangingShellCommand(Lcom/android/server/ranging/RangingServiceImpl;)Lcom/android/server/ranging/RangingShellCommand;

    move-result-object v1

    .line 58
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    .line 59
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    move-object v2, p0

    move-object v6, p4

    .line 58
    invoke-virtual/range {v1 .. v6}, Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public oobDataReceived(Landroid/ranging/oob/OobHandle;[B)V
    .registers 3

    .line 116
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager;->oobDataReceived(Landroid/ranging/oob/OobHandle;[B)V

    return-void
.end method

.method public reconfigureRangingInterval(Landroid/ranging/SessionHandle;I)V
    .registers 3

    .line 85
    invoke-direct {p0}, Lcom/android/server/ranging/RangingServiceImpl;->enforceRangingPermission()V

    .line 86
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager;->reconfigureInterval(Landroid/ranging/SessionHandle;I)V

    return-void
.end method

.method public registerCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
    .registers 2

    .line 66
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager;->registerCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V

    return-void
.end method

.method public registerOobSendDataListener(Landroid/ranging/oob/IOobSendDataListener;)V
    .registers 2

    .line 136
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager;->registerOobSendDataListener(Landroid/ranging/oob/IOobSendDataListener;)V

    return-void
.end method

.method public removeDevice(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 104
    invoke-direct {p0}, Lcom/android/server/ranging/RangingServiceImpl;->enforceRangingPermission()V

    .line 105
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager;->removePeer(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V

    return-void
.end method

.method public startRanging(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Landroid/ranging/RangingPreference;Landroid/ranging/IRangingCallbacks;)V
    .registers 6

    .line 78
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/RangingInjector;->enforceRangingPermissionForPreflight(Landroid/content/AttributionSource;)V

    .line 79
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/ranging/RangingServiceManager;->startRanging(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Landroid/ranging/RangingPreference;Landroid/ranging/IRangingCallbacks;)V

    return-void
.end method

.method public stopRanging(Landroid/ranging/SessionHandle;)V
    .registers 2

    .line 110
    invoke-direct {p0}, Lcom/android/server/ranging/RangingServiceImpl;->enforceRangingPermission()V

    .line 111
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager;->stopRanging(Landroid/ranging/SessionHandle;)V

    return-void
.end method

.method public unregisterCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
    .registers 2

    .line 72
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceImpl;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager;->unregisterCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V

    return-void
.end method
