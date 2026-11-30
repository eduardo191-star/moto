.class public final Landroid/uwb/UwbManager;
.super Ljava/lang/Object;
.source "UwbManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/UwbManager$AdapterStateCallback;,
        Landroid/uwb/UwbManager$UwbVendorUciCallback;,
        Landroid/uwb/UwbManager$UwbOemExtensionCallback;,
        Landroid/uwb/UwbManager$AdfProvisionStateCallback;,
        Landroid/uwb/UwbManager$OnUwbActivityEnergyInfoProxy;,
        Landroid/uwb/UwbManager$MessageType;,
        Landroid/uwb/UwbManager$SendVendorUciStatus;,
        Landroid/uwb/UwbManager$RemoveProfileAdf;,
        Landroid/uwb/UwbManager$RemoveServiceProfile;,
        Landroid/uwb/UwbManager$UwbChannel;,
        Landroid/uwb/UwbManager$VendorConfigStatus;
    }
.end annotation


# static fields
.field public static final whitelist MESSAGE_TYPE_COMMAND:I = 0x1

.field public static final whitelist MESSAGE_TYPE_TEST_1:I = 0x4

.field public static final whitelist MESSAGE_TYPE_TEST_2:I = 0x5

.field public static final whitelist REMOVE_PROFILE_ADF_ERROR_INTERNAL:I = 0x2

.field public static final whitelist REMOVE_PROFILE_ADF_ERROR_UNKNOWN_SERVICE:I = 0x1

.field public static final whitelist REMOVE_PROFILE_ADF_SUCCESS:I = 0x0

.field public static final whitelist REMOVE_SERVICE_PROFILE_ERROR_INTERNAL:I = 0x2

.field public static final whitelist REMOVE_SERVICE_PROFILE_ERROR_UNKNOWN_SERVICE:I = 0x1

.field public static final whitelist REMOVE_SERVICE_PROFILE_SUCCESS:I = 0x0

.field public static final whitelist SEND_VENDOR_UCI_ERROR_HW:I = 0x1

.field public static final whitelist SEND_VENDOR_UCI_ERROR_INVALID_ARGS:I = 0x3

.field public static final whitelist SEND_VENDOR_UCI_ERROR_INVALID_GID:I = 0x4

.field public static final whitelist SEND_VENDOR_UCI_ERROR_OFF:I = 0x2

.field public static final whitelist SEND_VENDOR_UCI_SUCCESS:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "UwbManager"

.field public static final whitelist UWB_CHANNEL_10:I = 0xa

.field public static final whitelist UWB_CHANNEL_12:I = 0xc

.field public static final whitelist UWB_CHANNEL_13:I = 0xd

.field public static final whitelist UWB_CHANNEL_14:I = 0xe

.field public static final whitelist UWB_CHANNEL_5:I = 0x5

.field public static final whitelist UWB_CHANNEL_6:I = 0x6

.field public static final whitelist UWB_CHANNEL_8:I = 0x8

.field public static final whitelist UWB_CHANNEL_9:I = 0x9

.field public static final blacklist VENDOR_SET_SESSION_CONFIGURATION_FAILURE:I = 0x1

.field public static final blacklist VENDOR_SET_SESSION_CONFIGURATION_SUCCESS:I


# instance fields
.field private final blacklist mAdapterStateListener:Landroid/uwb/AdapterStateListener;

.field private final blacklist mChannelUsageCallbackListener:Landroid/uwb/ChannelUsageCallbackListener;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mRangingManager:Landroid/uwb/RangingManager;

.field private final blacklist mUwbAdapter:Landroid/uwb/IUwbAdapter;

.field private final blacklist mUwbOemExtensionCallbackListener:Landroid/uwb/UwbOemExtensionCallbackListener;

.field private final blacklist mUwbVendorUciCallbackListener:Landroid/uwb/UwbVendorUciCallbackListener;


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Landroid/uwb/IUwbAdapter;)V
    .registers 4
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "adapter"    # Landroid/uwb/IUwbAdapter;

    .line 468
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 469
    iput-object p1, p0, Landroid/uwb/UwbManager;->mContext:Landroid/content/Context;

    .line 470
    iput-object p2, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    .line 471
    new-instance v0, Landroid/uwb/AdapterStateListener;

    invoke-direct {v0, p2}, Landroid/uwb/AdapterStateListener;-><init>(Landroid/uwb/IUwbAdapter;)V

    iput-object v0, p0, Landroid/uwb/UwbManager;->mAdapterStateListener:Landroid/uwb/AdapterStateListener;

    .line 472
    new-instance v0, Landroid/uwb/RangingManager;

    invoke-direct {v0, p2}, Landroid/uwb/RangingManager;-><init>(Landroid/uwb/IUwbAdapter;)V

    iput-object v0, p0, Landroid/uwb/UwbManager;->mRangingManager:Landroid/uwb/RangingManager;

    .line 473
    new-instance v0, Landroid/uwb/UwbVendorUciCallbackListener;

    invoke-direct {v0, p2}, Landroid/uwb/UwbVendorUciCallbackListener;-><init>(Landroid/uwb/IUwbAdapter;)V

    iput-object v0, p0, Landroid/uwb/UwbManager;->mUwbVendorUciCallbackListener:Landroid/uwb/UwbVendorUciCallbackListener;

    .line 474
    new-instance v0, Landroid/uwb/UwbOemExtensionCallbackListener;

    invoke-direct {v0, p2}, Landroid/uwb/UwbOemExtensionCallbackListener;-><init>(Landroid/uwb/IUwbAdapter;)V

    iput-object v0, p0, Landroid/uwb/UwbManager;->mUwbOemExtensionCallbackListener:Landroid/uwb/UwbOemExtensionCallbackListener;

    .line 475
    new-instance v0, Landroid/uwb/ChannelUsageCallbackListener;

    invoke-direct {v0, p2}, Landroid/uwb/ChannelUsageCallbackListener;-><init>(Landroid/uwb/IUwbAdapter;)V

    iput-object v0, p0, Landroid/uwb/UwbManager;->mChannelUsageCallbackListener:Landroid/uwb/ChannelUsageCallbackListener;

    .line 476
    return-void
.end method

.method private blacklist elapsedRealtimeResolutionNanosInternal(Ljava/lang/String;)J
    .registers 4
    .param p1, "chipId"    # Ljava/lang/String;

    .line 692
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1}, Landroid/uwb/IUwbAdapter;->getTimestampResolutionNanos(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-wide v0

    .line 693
    :catch_7
    move-exception v0

    .line 694
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private blacklist getSpecificationInfoInternal(Ljava/lang/String;)Landroid/os/PersistableBundle;
    .registers 4
    .param p1, "chipId"    # Ljava/lang/String;

    .line 639
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1}, Landroid/uwb/IUwbAdapter;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 640
    :catch_7
    move-exception v0

    .line 641
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private blacklist openRangingSessionInternal(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Ljava/lang/String;)Landroid/os/CancellationSignal;
    .registers 11
    .param p1, "parameters"    # Landroid/os/PersistableBundle;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callbacks"    # Landroid/uwb/RangingSession$Callback;
    .param p4, "chipId"    # Ljava/lang/String;

    .line 777
    iget-object v0, p0, Landroid/uwb/UwbManager;->mRangingManager:Landroid/uwb/RangingManager;

    iget-object v1, p0, Landroid/uwb/UwbManager;->mContext:Landroid/content/Context;

    .line 778
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 777
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .end local p1    # "parameters":Landroid/os/PersistableBundle;
    .end local p2    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "callbacks":Landroid/uwb/RangingSession$Callback;
    .end local p4    # "chipId":Ljava/lang/String;
    .local v2, "parameters":Landroid/os/PersistableBundle;
    .local v3, "executor":Ljava/util/concurrent/Executor;
    .local v4, "callbacks":Landroid/uwb/RangingSession$Callback;
    .local v5, "chipId":Ljava/lang/String;
    invoke-virtual/range {v0 .. v5}, Landroid/uwb/RangingManager;->openSession(Landroid/content/AttributionSource;Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Ljava/lang/String;)Landroid/os/CancellationSignal;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public whitelist addServiceProfile(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;
    .registers 4
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 995
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1}, Landroid/uwb/IUwbAdapter;->addServiceProfile(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 996
    :catch_7
    move-exception v0

    .line 997
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist clearSessions()V
    .registers 3

    .line 794
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 795
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/UwbManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/uwb/IUwbAdapter;->clearSessions(Landroid/content/AttributionSource;)V

    .line 801
    nop

    .line 802
    return-void

    .line 797
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "attributionTag must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/uwb/UwbManager;
    throw v0
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_21} :catch_21

    .line 799
    .restart local p0    # "this":Landroid/uwb/UwbManager;
    :catch_21
    move-exception v0

    .line 800
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist elapsedRealtimeResolutionNanos()J
    .registers 3

    .line 671
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/uwb/UwbManager;->elapsedRealtimeResolutionNanosInternal(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist elapsedRealtimeResolutionNanos(Ljava/lang/String;)J
    .registers 4
    .param p1, "chipId"    # Ljava/lang/String;

    .line 686
    invoke-static {p1}, Lcom/android/x/uwb/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    invoke-direct {p0, p1}, Landroid/uwb/UwbManager;->elapsedRealtimeResolutionNanosInternal(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist getAdapterState()I
    .registers 2

    .line 815
    iget-object v0, p0, Landroid/uwb/UwbManager;->mAdapterStateListener:Landroid/uwb/AdapterStateListener;

    invoke-virtual {v0}, Landroid/uwb/AdapterStateListener;->getAdapterState()I

    move-result v0

    return v0
.end method

.method public whitelist getAdfCertificateInfo(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;
    .registers 4
    .param p1, "serviceProfileBundle"    # Landroid/os/PersistableBundle;

    .line 1091
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1}, Landroid/uwb/IUwbAdapter;->getAdfCertificateAndInfo(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1092
    :catch_7
    move-exception v0

    .line 1093
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getAdfProvisioningAuthorities(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;
    .registers 4
    .param p1, "serviceProfileBundle"    # Landroid/os/PersistableBundle;

    .line 1072
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1}, Landroid/uwb/IUwbAdapter;->getAdfProvisioningAuthorities(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1073
    :catch_7
    move-exception v0

    .line 1074
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getAllServiceProfiles()Landroid/os/PersistableBundle;
    .registers 3

    .line 1053
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0}, Landroid/uwb/IUwbAdapter;->getAllServiceProfiles()Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1054
    :catch_7
    move-exception v0

    .line 1055
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getChipInfos()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/PersistableBundle;",
            ">;"
        }
    .end annotation

    .line 957
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0}, Landroid/uwb/IUwbAdapter;->getChipInfos()Ljava/util/List;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 958
    :catch_7
    move-exception v0

    .line 959
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getDefaultChipId()Ljava/lang/String;
    .registers 3

    .line 977
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0}, Landroid/uwb/IUwbAdapter;->getDefaultChipId()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 978
    :catch_7
    move-exception v0

    .line 979
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getSpecificationInfo()Landroid/os/PersistableBundle;
    .registers 2

    .line 617
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/uwb/UwbManager;->getSpecificationInfoInternal(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;
    .registers 3
    .param p1, "chipId"    # Ljava/lang/String;

    .line 633
    invoke-static {p1}, Lcom/android/x/uwb/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 634
    invoke-direct {p0, p1}, Landroid/uwb/UwbManager;->getSpecificationInfoInternal(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getUwbActivityEnergyInfoAsync(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/uwb/UwbActivityEnergyInfo;",
            ">;)V"
        }
    .end annotation

    .line 1320
    .local p2, "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/uwb/UwbActivityEnergyInfo;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1321
    const-string v0, "listener cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1323
    :try_start_a
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    new-instance v1, Landroid/uwb/UwbManager$OnUwbActivityEnergyInfoProxy;

    invoke-direct {v1, p1, p2}, Landroid/uwb/UwbManager$OnUwbActivityEnergyInfoProxy;-><init>(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/uwb/IUwbAdapter;->getUwbActivityEnergyInfoAsync(Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 1327
    nop

    .line 1328
    return-void

    .line 1325
    :catch_16
    move-exception v0

    .line 1326
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isUwbEnabled()Z
    .registers 3

    .line 833
    invoke-virtual {p0}, Landroid/uwb/UwbManager;->getAdapterState()I

    move-result v0

    .line 834
    .local v0, "adapterState":I
    if-eqz v0, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method public whitelist isUwbHwEnableRequested()Z
    .registers 3

    .line 901
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/UwbManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/uwb/IUwbAdapter;->isHwEnableRequested(Landroid/content/AttributionSource;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 902
    :catch_d
    move-exception v0

    .line 903
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isUwbHwIdleTurnOffEnabled()Z
    .registers 3

    .line 874
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0}, Landroid/uwb/IUwbAdapter;->isHwIdleTurnOffEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 875
    :catch_7
    move-exception v0

    .line 876
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist openRangingSession(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;)Landroid/os/CancellationSignal;
    .registers 5
    .param p1, "parameters"    # Landroid/os/PersistableBundle;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callbacks"    # Landroid/uwb/RangingSession$Callback;

    .line 742
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/uwb/UwbManager;->openRangingSessionInternal(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Ljava/lang/String;)Landroid/os/CancellationSignal;

    move-result-object v0

    return-object v0
.end method

.method public whitelist openRangingSession(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Ljava/lang/String;)Landroid/os/CancellationSignal;
    .registers 6
    .param p1, "parameters"    # Landroid/os/PersistableBundle;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callbacks"    # Landroid/uwb/RangingSession$Callback;
    .param p4, "chipId"    # Ljava/lang/String;

    .line 771
    invoke-static {p4}, Lcom/android/x/uwb/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 772
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/uwb/UwbManager;->openRangingSessionInternal(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Ljava/lang/String;)Landroid/os/CancellationSignal;

    move-result-object v0

    return-object v0
.end method

.method public whitelist provisionProfileAdfByScript(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdfProvisionStateCallback;)V
    .registers 7
    .param p1, "serviceProfileBundle"    # Landroid/os/PersistableBundle;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/uwb/UwbManager$AdfProvisionStateCallback;

    .line 1108
    if-eqz p2, :cond_20

    .line 1109
    if-eqz p3, :cond_18

    .line 1110
    invoke-virtual {p3}, Landroid/uwb/UwbManager$AdfProvisionStateCallback;->getProxy()Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;

    move-result-object v0

    .line 1111
    .local v0, "proxy":Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;
    invoke-virtual {v0, p2, p3}, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->initProxy(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdfProvisionStateCallback;)V

    .line 1113
    :try_start_b
    iget-object v1, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v1, p1, v0}, Landroid/uwb/IUwbAdapter;->provisionProfileAdfByScript(Landroid/os/PersistableBundle;Landroid/uwb/IUwbAdfProvisionStateCallbacks;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_12

    .line 1116
    nop

    .line 1117
    return-void

    .line 1114
    :catch_12
    move-exception v1

    .line 1115
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1109
    .end local v0    # "proxy":Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1108
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist queryUwbsTimestampMicros()J
    .registers 3

    .line 655
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0}, Landroid/uwb/IUwbAdapter;->queryUwbsTimestampMicros()J

    move-result-wide v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-wide v0

    .line 656
    :catch_7
    move-exception v0

    .line 657
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist registerAdapterStateCallback(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdapterStateCallback;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/uwb/UwbManager$AdapterStateCallback;

    .line 493
    iget-object v0, p0, Landroid/uwb/UwbManager;->mAdapterStateListener:Landroid/uwb/AdapterStateListener;

    invoke-virtual {v0, p1, p2}, Landroid/uwb/AdapterStateListener;->register(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdapterStateCallback;)V

    .line 494
    return-void
.end method

.method public whitelist registerChannelUsageCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 586
    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    iget-object v0, p0, Landroid/uwb/UwbManager;->mChannelUsageCallbackListener:Landroid/uwb/ChannelUsageCallbackListener;

    invoke-virtual {v0, p1, p2}, Landroid/uwb/ChannelUsageCallbackListener;->register(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 587
    return-void
.end method

.method public whitelist registerUwbOemExtensionCallback(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$UwbOemExtensionCallback;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/uwb/UwbManager$UwbOemExtensionCallback;

    .line 552
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbOemExtensionCallbackListener:Landroid/uwb/UwbOemExtensionCallbackListener;

    invoke-virtual {v0, p1, p2}, Landroid/uwb/UwbOemExtensionCallbackListener;->register(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$UwbOemExtensionCallback;)V

    .line 553
    return-void
.end method

.method public whitelist registerUwbVendorUciCallback(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$UwbVendorUciCallback;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/uwb/UwbManager$UwbVendorUciCallback;

    .line 524
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbVendorUciCallbackListener:Landroid/uwb/UwbVendorUciCallbackListener;

    invoke-virtual {v0, p1, p2}, Landroid/uwb/UwbVendorUciCallbackListener;->register(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$UwbVendorUciCallback;)V

    .line 525
    return-void
.end method

.method public whitelist removeProfileAdf(Landroid/os/PersistableBundle;)I
    .registers 4
    .param p1, "serviceProfileBundle"    # Landroid/os/PersistableBundle;

    .line 1154
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1}, Landroid/uwb/IUwbAdapter;->removeProfileAdf(Landroid/os/PersistableBundle;)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 1155
    :catch_7
    move-exception v0

    .line 1156
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeServiceProfile(Landroid/os/PersistableBundle;)I
    .registers 4
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 1038
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1}, Landroid/uwb/IUwbAdapter;->removeServiceProfile(Landroid/os/PersistableBundle;)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 1039
    :catch_7
    move-exception v0

    .line 1040
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist requestUwbHwEnabled(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 930
    :try_start_0
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/UwbManager;->mContext:Landroid/content/Context;

    .line 931
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/os/Binder;

    iget-object v3, p0, Landroid/uwb/UwbManager;->mContext:Landroid/content/Context;

    .line 932
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Binder;-><init>(Ljava/lang/String;)V

    .line 930
    invoke-interface {v0, p1, v1, v2}, Landroid/uwb/IUwbAdapter;->requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_16} :catch_18

    .line 935
    nop

    .line 936
    return-void

    .line 933
    :catch_18
    move-exception v0

    .line 934
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist sendVendorUciMessage(III[B)I
    .registers 7
    .param p1, "mt"    # I
    .param p2, "gid"    # I
    .param p3, "oid"    # I
    .param p4, "payload"    # [B

    .line 1269
    const-string v0, "Payload must not be null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1271
    :try_start_5
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/uwb/IUwbAdapter;->sendVendorUciMessage(III[B)I

    move-result v0
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_b} :catch_c

    return v0

    .line 1272
    :catch_c
    move-exception v0

    .line 1273
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist sendVendorUciMessage(II[B)I
    .registers 6
    .param p1, "gid"    # I
    .param p2, "oid"    # I
    .param p3, "payload"    # [B

    .line 1241
    const-string v0, "Payload must not be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1243
    :try_start_5
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbAdapter:Landroid/uwb/IUwbAdapter;

    const/4 v1, 0x1

    invoke-interface {v0, v1, p1, p2, p3}, Landroid/uwb/IUwbAdapter;->sendVendorUciMessage(III[B)I

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_c} :catch_d

    return v0

    .line 1244
    :catch_d
    move-exception v0

    .line 1245
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setUwbEnabled(Z)V
    .registers 3
    .param p1, "enabled"    # Z

    .line 850
    iget-object v0, p0, Landroid/uwb/UwbManager;->mAdapterStateListener:Landroid/uwb/AdapterStateListener;

    invoke-virtual {v0, p1}, Landroid/uwb/AdapterStateListener;->setEnabled(Z)V

    .line 851
    return-void
.end method

.method public whitelist unregisterAdapterStateCallback(Landroid/uwb/UwbManager$AdapterStateCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/uwb/UwbManager$AdapterStateCallback;

    .line 507
    iget-object v0, p0, Landroid/uwb/UwbManager;->mAdapterStateListener:Landroid/uwb/AdapterStateListener;

    invoke-virtual {v0, p1}, Landroid/uwb/AdapterStateListener;->unregister(Landroid/uwb/UwbManager$AdapterStateCallback;)V

    .line 508
    return-void
.end method

.method public whitelist unregisterChannelUsageCallback(Ljava/util/function/Consumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 603
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    iget-object v0, p0, Landroid/uwb/UwbManager;->mChannelUsageCallbackListener:Landroid/uwb/ChannelUsageCallbackListener;

    invoke-virtual {v0, p1}, Landroid/uwb/ChannelUsageCallbackListener;->unregister(Ljava/util/function/Consumer;)V

    .line 604
    return-void
.end method

.method public whitelist unregisterUwbOemExtensionCallback(Landroid/uwb/UwbManager$UwbOemExtensionCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/uwb/UwbManager$UwbOemExtensionCallback;

    .line 568
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbOemExtensionCallbackListener:Landroid/uwb/UwbOemExtensionCallbackListener;

    invoke-virtual {v0, p1}, Landroid/uwb/UwbOemExtensionCallbackListener;->unregister(Landroid/uwb/UwbManager$UwbOemExtensionCallback;)V

    .line 569
    return-void
.end method

.method public whitelist unregisterUwbVendorUciCallback(Landroid/uwb/UwbManager$UwbVendorUciCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/uwb/UwbManager$UwbVendorUciCallback;

    .line 538
    iget-object v0, p0, Landroid/uwb/UwbManager;->mUwbVendorUciCallbackListener:Landroid/uwb/UwbVendorUciCallbackListener;

    invoke-virtual {v0, p1}, Landroid/uwb/UwbVendorUciCallbackListener;->unregister(Landroid/uwb/UwbManager$UwbVendorUciCallback;)V

    .line 539
    return-void
.end method
