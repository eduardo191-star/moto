.class public Lcom/android/server/wifi/aware/WifiAwareNativeManager;
.super Ljava/lang/Object;
.source "WifiAwareNativeManager.java"


# instance fields
.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private mHandler:Landroid/os/Handler;

.field private mInterfaceDestroyedListener:Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;

.field private final mMainlineSupplicant:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

.field private mReferenceCount:I

.field private final mSupplicantDeathHandler:Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;

.field private mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

.field private final mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private mWifiNativeNanIface:Lcom/android/server/wifi/WifiNative$Iface;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/HalDeviceManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupplicantNanIface(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;
    .registers 1

    .line 0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVendorHalNanIface(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiAwareStateManager(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mawareIsDown(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->awareIsDown(Z)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/aware/WifiAwareNativeCallback;Lcom/android/server/wifi/WifiNative;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;Lcom/android/server/wifi/WifiInjector;)V
    .registers 10

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x0

    .line 49
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    .line 53
    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;

    invoke-direct {v2, p0, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;-><init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeManager-IA;)V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mSupplicantDeathHandler:Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;

    .line 54
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    .line 62
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    .line 63
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 64
    iput-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 65
    iput-object p5, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 66
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

    .line 67
    invoke-virtual {p6}, Lcom/android/server/wifi/WifiInjector;->getMainlineSupplicantAidlManager()Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mMainlineSupplicant:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    return-void
.end method

.method private awareIsDown(Z)V
    .registers 5

    .line 257
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_23

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "awareIsDown: mWifiNanIface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mReferenceCount ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareNativeManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNativeNanIface:Lcom/android/server/wifi/WifiNative$Iface;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    .line 262
    iget v0, v0, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    .line 265
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNativeNanIface:Lcom/android/server/wifi/WifiNative$Iface;

    .line 266
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiNative;->teardownNanIface(I)V

    .line 272
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mMainlineSupplicant:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mSupplicantDeathHandler:Lcom/android/server/wifi/aware/WifiAwareNativeManager$SupplicantDeathHandler;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->unregisterDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)V

    .line 273
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    const/4 v0, 0x0

    .line 274
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    .line 275
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disableUsage(Z)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 311
    const-string v0, "WifiAwareNativeManager:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mWifiNanIface: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mReferenceCount: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 314
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 3

    .line 74
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    .line 75
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    if-eqz p0, :cond_9

    .line 76
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->enableVerboseLogging(Z)V

    :cond_9
    return-void
.end method

.method public getSupplicantNanIface()Lcom/android/server/wifi/aware/AwareIfaceAidlSupplicantImpl;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getWifiNanIface()Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 1

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method public releaseAware()V
    .registers 5

    .line 200
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeManager"

    if-eqz v0, :cond_23

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "releaseAware: mWifiNanIface="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mReferenceCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    if-nez v0, :cond_28

    goto :goto_3a

    .line 208
    :cond_28
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    if-nez v2, :cond_32

    .line 209
    const-string p0, "releaseAware: mHalDeviceManager is null!?"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 213
    :cond_32
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    if-eqz v1, :cond_3b

    :goto_3a
    return-void

    .line 221
    :cond_3b
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mInterfaceDestroyedListener:Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;

    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->active:Z

    const/4 v1, 0x0

    .line 222
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mInterfaceDestroyedListener:Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;

    .line 223
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/HalDeviceManager;->removeIface(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    .line 224
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNativeNanIface:Lcom/android/server/wifi/WifiNative$Iface;

    if-eqz v0, :cond_53

    .line 225
    iget v0, v0, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    .line 228
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNativeNanIface:Lcom/android/server/wifi/WifiNative$Iface;

    .line 229
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiNative;->teardownNanIface(I)V

    .line 231
    :cond_53
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    .line 232
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->resetChannelInfo()V

    return-void
.end method

.method public replaceRequestorWs(Landroid/os/WorkSource;)Z
    .registers 6

    .line 239
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeManager"

    if-eqz v0, :cond_2b

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "replaceRequestorWs: mWifiNanIface="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mReferenceCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", requestorWs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    :cond_2b
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    const/4 v2, 0x0

    if-nez v0, :cond_31

    return v2

    .line 247
    :cond_31
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    if-nez v3, :cond_44

    .line 248
    const-string p1, "tryToGetAware: mHalDeviceManager is null!?"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isD2dAllowedWhenStaDisabled()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->awareIsDown(Z)V

    return v2

    .line 253
    :cond_44
    invoke-virtual {v3, v0, p1}, Lcom/android/server/wifi/HalDeviceManager;->replaceRequestorWsForNanIface(Lcom/android/server/wifi/hal/WifiNanIface;Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method public start(Landroid/os/Handler;)V
    .registers 4

    .line 96
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHandler:Landroid/os/Handler;

    .line 97
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/HalDeviceManager;->initialize()V

    .line 98
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager$1;-><init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/HalDeviceManager;->registerStatusListener(Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListener;Landroid/os/Handler;)V

    .line 112
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/HalDeviceManager;->isStarted()Z

    move-result p1

    if-eqz p1, :cond_20

    .line 113
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->tryToGetAwareCapability()V

    :cond_20
    return-void
.end method

.method public tryToGetAware(Landroid/os/WorkSource;)V
    .registers 8

    .line 130
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareNativeManager"

    if-eqz v0, :cond_2b

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "tryToGetAware: mWifiNanIface="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mReferenceCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", requestorWs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :cond_2b
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    const/4 v2, 0x1

    if-eqz v0, :cond_36

    .line 136
    iget p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    return-void

    .line 139
    :cond_36
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    if-nez v0, :cond_49

    .line 140
    const-string p1, "tryToGetAware: mHalDeviceManager is null!?"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isD2dAllowedWhenStaDisabled()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->awareIsDown(Z)V

    return-void

    .line 149
    :cond_49
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3}, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;-><init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeManager-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mInterfaceDestroyedListener:Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;

    .line 150
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v3, v0, v4, p1, v5}, Lcom/android/server/wifi/WifiNative;->createNanIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Z)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiNativeNanIface:Lcom/android/server/wifi/WifiNative$Iface;

    if-eqz p1, :cond_64

    .line 153
    iget-object p1, p1, Lcom/android/server/wifi/WifiNative$Iface;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    check-cast p1, Lcom/android/server/wifi/hal/WifiNanIface;

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    .line 155
    :cond_64
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    if-nez p1, :cond_71

    .line 156
    const-string p1, "Was not able to obtain a WifiNanIface (even though enabled!?)"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-direct {p0, v2}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->awareIsDown(Z)V

    return-void

    .line 160
    :cond_71
    iget-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_7a

    const-string p1, "Obtained a WifiNanIface"

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    :cond_7a
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/hal/WifiNanIface;->registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z

    move-result p1

    if-nez p1, :cond_9a

    .line 187
    const-string p1, "Unable to register callback with WifiNanIface"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/HalDeviceManager;->removeIface(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    .line 189
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mWifiAwareStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isD2dAllowedWhenStaDisabled()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->awareIsDown(Z)V

    return-void

    .line 192
    :cond_9a
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mReferenceCount:I

    .line 193
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVendorHalNanIface:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/hal/WifiNanIface;->enableVerboseLogging(Z)V

    return-void
.end method
