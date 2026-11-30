.class public Lcom/android/server/uwb/UwbServiceCore;
.super Ljava/lang/Object;
.source "UwbServiceCore.java"

# interfaces
.implements Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;
.implements Lcom/android/server/uwb/jni/INativeUwbManager$VendorNotification;
.implements Lcom/android/server/uwb/UwbCountryCode$CountryCodeChangedListener;


# static fields
.field public static final TASK_DISABLE:I = 0x2

.field public static final TASK_ENABLE:I = 0x1

.field public static final TASK_GET_POWER_STATS:I = 0x4

.field public static final TASK_HW_DISABLE:I = 0x6

.field public static final TASK_HW_ENABLE:I = 0x5

.field public static final TASK_RESTART:I = 0x3

.field public static final WATCHDOG_MS:I = 0x2710


# instance fields
.field private final mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

.field private mCachedSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

.field private mCallBack:Landroid/uwb/IUwbVendorUciCallback;

.field private final mChannelSessionCounter:Ljava/util/Map;

.field private final mChannelUsageCbList:Landroid/os/RemoteCallbackList;

.field private mChipIdToDeviceInfoResponseMap:Ljava/util/Map;

.field private final mChipIdToStateMap:Ljava/util/Map;

.field private final mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

.field private final mContext:Landroid/content/Context;

.field private mDiagramsFrameReportsFieldsFlags:B

.field private final mHandler:Landroid/os/Handler;

.field private mIsDiagnosticsEnabled:Z

.field private mLastAdapterStateChangedReason:I

.field private mLastAdapterStateNotification:I

.field private mLastChannelUsageList:Ljava/util/List;

.field private final mListeners:Ljava/util/Set;

.field private final mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

.field private mNeedCachedSpecParamsUpdate:Z

.field private mOemExtensionCallback:Landroid/uwb/IUwbOemExtensionCallback;

.field private final mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

.field private mSetEnabled:Z

.field private final mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

.field private final mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private final mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

.field private final mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

.field private final mUwbWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public static synthetic $r8$lambda$9WgaWO7DAsm8BgmBeLELBQeSVjI(Lcom/android/server/uwb/UwbServiceCore;III[BLjava/lang/String;)Ljava/lang/Integer;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/UwbServiceCore;->lambda$sendVendorUciMessage$1(III[BLjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DEc54gE5UwXFR83IWsWRphUKwtk(Lcom/android/server/uwb/UwbServiceCore;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLastAdapterStateNotification(Lcom/android/server/uwb/UwbServiceCore;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateNotification:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmListeners(Lcom/android/server/uwb/UwbServiceCore;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mListeners:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/jni/NativeUwbManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionManager(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbSessionManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSetEnabled(Lcom/android/server/uwb/UwbServiceCore;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSetEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbCountryCode(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbCountryCode;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbTask(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbTask;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbWakeLock:Landroid/os/PowerManager$WakeLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmChipIdToDeviceInfoResponseMap(Lcom/android/server/uwb/UwbServiceCore;Ljava/util/Map;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToDeviceInfoResponseMap:Ljava/util/Map;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSetEnabled(Lcom/android/server/uwb/UwbServiceCore;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mSetEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcomputeAdapterState(Lcom/android/server/uwb/UwbServiceCore;Ljava/lang/String;Ljava/util/Optional;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->computeAdapterState(Ljava/lang/String;Ljava/util/Optional;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minvokeUwbActivityEnergyInfoListener(Lcom/android/server/uwb/UwbServiceCore;Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->invokeUwbActivityEnergyInfoListener(Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misUwbEnabledInternal(Lcom/android/server/uwb/UwbServiceCore;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabledInternal()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mtakeBugReportAfterDeviceError(Lcom/android/server/uwb/UwbServiceCore;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->takeBugReportAfterDeviceError(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateHwState(Lcom/android/server/uwb/UwbServiceCore;Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->updateHwState(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/uwb/jni/NativeUwbManager;Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/UwbCountryCode;Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbConfigurationManager;Lcom/android/server/uwb/UwbInjector;Landroid/os/Looper;)V
    .registers 14

    .line 300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 329
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 133
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mIsDiagnosticsEnabled:Z

    .line 134
    iput-byte v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mDiagramsFrameReportsFieldsFlags:B

    .line 138
    new-instance v2, Landroid/os/RemoteCallbackList;

    invoke-direct {v2}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    .line 151
    new-instance v2, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;-><init>(Lcom/android/server/uwb/UwbServiceCore;Lcom/android/server/uwb/UwbServiceCore-IA;)V

    iput-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    .line 152
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToDeviceInfoResponseMap:Ljava/util/Map;

    .line 153
    iput v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateChangedReason:I

    const/4 v2, -0x1

    .line 154
    iput v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateNotification:I

    .line 155
    iput-object v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mCallBack:Landroid/uwb/IUwbVendorUciCallback;

    .line 156
    iput-object v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mOemExtensionCallback:Landroid/uwb/IUwbOemExtensionCallback;

    .line 157
    new-instance v2, Ljava/util/TreeMap;

    invoke-direct {v2}, Ljava/util/TreeMap;-><init>()V

    invoke-static {v2}, Ljava/util/Collections;->synchronizedSortedMap(Ljava/util/SortedMap;)Ljava/util/SortedMap;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    .line 159
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastChannelUsageList:Ljava/util/List;

    .line 160
    new-instance v3, Landroid/os/RemoteCallbackList;

    invoke-direct {v3}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    const/4 v3, 0x1

    .line 164
    iput-boolean v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mNeedCachedSpecParamsUpdate:Z

    .line 165
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSetEnabled:Z

    .line 166
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mListeners:Ljava/util/Set;

    .line 301
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mContext:Landroid/content/Context;

    .line 303
    const-string v0, "UwbServiceCore"

    const-string v4, "Starting Uwb"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const-string v0, "UwbServiceCore:mUwbWakeLock"

    invoke-virtual {p1, v3, v0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 308
    iput-object p2, p0, Lcom/android/server/uwb/UwbServiceCore;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 310
    invoke-virtual {p2, p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->setDeviceListener(Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;)V

    .line 311
    invoke-virtual {p2, p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->setVendorListener(Lcom/android/server/uwb/jni/INativeUwbManager$VendorNotification;)V

    .line 312
    iput-object p3, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    .line 313
    iput-object p4, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 314
    invoke-virtual {p4, p0}, Lcom/android/server/uwb/UwbCountryCode;->addListener(Lcom/android/server/uwb/UwbCountryCode$CountryCodeChangedListener;)V

    .line 315
    iput-object p5, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    .line 316
    iput-object p6, p0, Lcom/android/server/uwb/UwbServiceCore;->mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

    .line 317
    iput-object p7, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 319
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToStateMap:Ljava/util/Map;

    .line 320
    invoke-virtual {p7}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object p1

    new-instance p2, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/UwbServiceCore;)V

    invoke-virtual {p1, p2}, Lcom/android/server/uwb/multchip/UwbMultichipData;->setOnInitializedListener(Lcom/android/server/uwb/multchip/UwbMultichipData$OnInitializedListener;)V

    .line 327
    new-instance p1, Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    invoke-direct {p1, p0, p8}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;-><init>(Lcom/android/server/uwb/UwbServiceCore;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    .line 328
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p8}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mHandler:Landroid/os/Handler;

    const/16 p1, 0x9

    .line 329
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x5

    .line 330
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getChannelUsageState()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastChannelUsageList:Ljava/util/List;

    return-void
.end method

.method private checkPauseOrResumeParams(Landroid/os/PersistableBundle;I)V
    .registers 5

    .line 924
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result p0

    if-eqz p0, :cond_31

    .line 928
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;

    move-result-object p0

    .line 929
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->getSuspendRangingRounds()I

    move-result p1

    if-ne p1, p2, :cond_11

    return-void

    .line 930
    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 932
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->getSuspendRangingRounds()I

    move-result p0

    .line 930
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Incorrect SuspendRangingRound value "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 932
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", expected value = "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 925
    :cond_31
    const-string p0, "Incorrect protocol type in given params"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private computeAdapterState(Ljava/lang/String;Ljava/util/Optional;)I
    .registers 5

    .line 993
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getInternalAdapterState()I

    move-result v0

    if-nez v0, :cond_14

    .line 994
    iget-boolean v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mSetEnabled:Z

    if-eqz v1, :cond_14

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    .line 995
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->shouldHwBeEnabled()Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x3

    return p0

    .line 1003
    :cond_14
    invoke-static {p1}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2e

    .line 1004
    invoke-virtual {p2}, Ljava/util/Optional;->isPresent()Z

    move-result p0

    if-eqz p0, :cond_2d

    .line 1005
    invoke-virtual {p2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_2d

    goto :goto_2e

    :cond_2d
    return v0

    :cond_2e
    :goto_2e
    const/4 p0, 0x0

    return p0
.end method

.method private getChannelUsageState()Ljava/util/List;
    .registers 5

    .line 605
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 606
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 607
    new-instance v2, Landroid/uwb/ChannelUsage;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_35

    const/4 v1, 0x1

    goto :goto_36

    :cond_35
    const/4 v1, 0x0

    :goto_36
    invoke-direct {v2, v3, v1}, Landroid/uwb/ChannelUsage;-><init>(IZ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_3d
    return-object v0
.end method

.method private getInternalAdapterState()I
    .registers 7

    .line 1036
    monitor-enter p0

    .line 1037
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToStateMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 1038
    monitor-exit p0

    return v1

    :catchall_c
    move-exception v0

    goto :goto_38

    .line 1042
    :cond_e
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToStateMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :cond_19
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v3, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_2f

    .line 1044
    monitor-exit p0

    return v1

    :cond_2f
    if-ne v3, v5, :cond_19

    move v2, v4

    goto :goto_19

    :cond_33
    if-eqz v2, :cond_36

    move v4, v5

    .line 1051
    :cond_36
    monitor-exit p0

    return v4

    .line 1052
    :goto_38
    monitor-exit p0
    :try_end_39
    .catchall {:try_start_1 .. :try_end_39} :catchall_c

    throw v0
.end method

.method private getUwbActivityEnergyInfo()Landroid/uwb/UwbActivityEnergyInfo;
    .registers 6

    .line 1578
    const-string v0, " getUwbActivityEnergyInfo:  tx_time_millis="

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getDefaultChipId()Ljava/lang/String;

    move-result-object v2

    .line 1579
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/UwbServiceCore;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 1580
    invoke-static {v3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v3

    .line 1581
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v4

    if-eqz v4, :cond_a7

    if-eqz v3, :cond_a7

    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->hasPowerStatsSupport()Z

    move-result v3

    if-nez v3, :cond_25

    goto/16 :goto_a7

    .line 1584
    :cond_25
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {v3, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->getPowerStats(Ljava/lang/String;)Lcom/android/server/uwb/info/UwbPowerStats;

    move-result-object v2

    if-nez v2, :cond_2e

    return-object v1

    .line 1589
    :cond_2e
    const-string v3, "UwbServiceCore"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1590
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getTxTimeMs()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " rx_time_millis="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1591
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getRxTimeMs()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " rxIdleTimeMillis="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1592
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getIdleTimeMs()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " wake_count="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1593
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getTotalWakeCount()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1589
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1595
    new-instance v0, Landroid/uwb/UwbActivityEnergyInfo$Builder;

    invoke-direct {v0}, Landroid/uwb/UwbActivityEnergyInfo$Builder;-><init>()V

    .line 1596
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/uwb/UwbActivityEnergyInfo$Builder;->setTimeSinceBootMillis(J)Landroid/uwb/UwbActivityEnergyInfo$Builder;

    move-result-object v0

    .line 1597
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getInternalAdapterState()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/uwb/UwbActivityEnergyInfo$Builder;->setStackState(I)Landroid/uwb/UwbActivityEnergyInfo$Builder;

    move-result-object p0

    .line 1598
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getTxTimeMs()I

    move-result v0

    int-to-long v3, v0

    invoke-virtual {p0, v3, v4}, Landroid/uwb/UwbActivityEnergyInfo$Builder;->setControllerTxDurationMillis(J)Landroid/uwb/UwbActivityEnergyInfo$Builder;

    move-result-object p0

    .line 1599
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getRxTimeMs()I

    move-result v0

    int-to-long v3, v0

    invoke-virtual {p0, v3, v4}, Landroid/uwb/UwbActivityEnergyInfo$Builder;->setControllerRxDurationMillis(J)Landroid/uwb/UwbActivityEnergyInfo$Builder;

    move-result-object p0

    .line 1600
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getIdleTimeMs()I

    move-result v0

    int-to-long v3, v0

    invoke-virtual {p0, v3, v4}, Landroid/uwb/UwbActivityEnergyInfo$Builder;->setControllerIdleDurationMillis(J)Landroid/uwb/UwbActivityEnergyInfo$Builder;

    move-result-object p0

    .line 1601
    invoke-virtual {v2}, Lcom/android/server/uwb/info/UwbPowerStats;->getTotalWakeCount()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {p0, v2, v3}, Landroid/uwb/UwbActivityEnergyInfo$Builder;->setControllerWakeCount(J)Landroid/uwb/UwbActivityEnergyInfo$Builder;

    move-result-object p0

    .line 1602
    invoke-virtual {p0}, Landroid/uwb/UwbActivityEnergyInfo$Builder;->build()Landroid/uwb/UwbActivityEnergyInfo;

    move-result-object p0
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_a4} :catch_a5

    return-object p0

    :catch_a5
    move-exception p0

    goto :goto_a8

    :cond_a7
    :goto_a7
    return-object v1

    .line 1604
    :goto_a8
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1
.end method

.method private invokeUwbActivityEnergyInfoListener(Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V
    .registers 3

    .line 1570
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getUwbActivityEnergyInfo()Landroid/uwb/UwbActivityEnergyInfo;

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/uwb/IOnUwbActivityEnergyInfoListener;->onUwbActivityEnergyInfo(Landroid/uwb/UwbActivityEnergyInfo;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 1572
    const-string p1, "UwbServiceCore"

    const-string v0, "onUwbActivityEnergyInfo: RemoteException -- "

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private isUwbEnabled()Z
    .registers 1

    .line 371
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private isUwbEnabledInternal()Z
    .registers 2

    .line 375
    monitor-enter p0

    .line 376
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getInternalAdapterState()I

    move-result v0

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    monitor-exit p0

    return v0

    :catchall_c
    move-exception v0

    .line 377
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_c

    throw v0
.end method

.method private synthetic lambda$new$0()V
    .registers 4

    .line 322
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    .line 323
    invoke-direct {p0, v2, v1}, Lcom/android/server/uwb/UwbServiceCore;->updateState(ILjava/lang/String;)V

    goto :goto_e

    :cond_1f
    return-void
.end method

.method private synthetic lambda$sendVendorUciMessage$1(III[BLjava/lang/String;)Ljava/lang/Integer;
    .registers 12

    .line 1136
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1137
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/uwb/jni/NativeUwbManager;->sendRawVendorCmd(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbVendorUciResponse;

    move-result-object p1

    .line 1138
    iget-byte p2, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->status:B

    if-nez p2, :cond_18

    .line 1139
    iget p2, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->gid:I

    iget p3, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->oid:I

    iget-object p4, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->payload:[B

    invoke-direct {p0, p2, p3, p4}, Lcom/android/server/uwb/UwbServiceCore;->sendVendorUciResponse(II[B)V

    .line 1141
    :cond_18
    iget-byte p0, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->status:B

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private pauseOrResumeSession(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 948
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 952
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 954
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;

    move-result-object p2

    .line 955
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 956
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSuspendRangingParams;->getSuspendRangingRounds()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSuspendRangingRounds(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object p2

    .line 957
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p2

    goto :goto_27

    :cond_26
    const/4 p2, 0x0

    .line 959
    :goto_27
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->reconfigure(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)I

    return-void

    .line 949
    :cond_2d
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private sendVendorUciResponse(II[B)V
    .registers 6

    .line 1104
    const-string v0, "onVendorUciResponseReceived"

    const-string v1, "UwbServiceCore"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1105
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mCallBack:Landroid/uwb/IUwbVendorUciCallback;

    if-eqz p0, :cond_15

    .line 1107
    :try_start_b
    invoke-interface {p0, p1, p2, p3}, Landroid/uwb/IUwbVendorUciCallback;->onVendorResponseReceived(II[B)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 1109
    const-string p1, "Failed to send vendor response"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_15
    return-void
.end method

.method private takeBugReportAfterDeviceError(Ljava/lang/String;)V
    .registers 3

    .line 1539
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isDeviceErrorBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1540
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbDiagnostics()Lcom/android/server/uwb/UwbDiagnostics;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbDiagnostics;->takeBugReport(Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method private updateHwState(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;Z)V
    .registers 7

    .line 1087
    const-string v0, "mUwbClientHwState= "

    const-string v1, "UwbServiceCore"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateHwState(): state="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", attributionSource="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    monitor-enter p0

    .line 1090
    :try_start_1e
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    invoke-virtual {v1, p1, p2}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->setEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;Z)V

    .line 1091
    const-string p1, "UwbServiceCore"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1092
    monitor-exit p0

    return-void

    :catchall_38
    move-exception p1

    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_1e .. :try_end_3a} :catchall_38

    throw p1
.end method

.method private updateState(ILjava/lang/String;)V
    .registers 7

    .line 363
    const-string v0, "chipIdToStateMap = "

    const-string v1, "UwbServiceCore"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateState(): state="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", chipId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    monitor-enter p0

    .line 365
    :try_start_1e
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToStateMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    const-string p1, "UwbServiceCore"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToStateMap:Ljava/util/Map;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    monitor-exit p0

    return-void

    :catchall_3c
    move-exception p1

    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_1e .. :try_end_3e} :catchall_3c

    throw p1
.end method


# virtual methods
.method public addControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 889
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 893
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 894
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;

    move-result-object p2

    .line 895
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 896
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v0

    .line 897
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getAddressList()[Landroid/uwb/UwbAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v0

    .line 898
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getSubSessionIdList()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionIdList([I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v0

    .line 899
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getSubSessionKeyList()[B

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionKeyList([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object p2

    .line 900
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p2

    goto :goto_3b

    :cond_3a
    const/4 p2, 0x0

    .line 902
    :goto_3b
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->reconfigure(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)I

    return-void

    .line 890
    :cond_41
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public addInitializationFailureListener(Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;)V
    .registers 2

    .line 343
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearSessions(Landroid/content/AttributionSource;)V
    .registers 3

    .line 882
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 885
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->clearSessions(Landroid/content/AttributionSource;)V

    return-void

    .line 883
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public closeLogicalLink(Landroid/uwb/SessionHandle;I)V
    .registers 4

    .line 1204
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1207
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->closeLogicalLink(Landroid/uwb/SessionHandle;I)V

    return-void

    .line 1205
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public closeRanging(Landroid/uwb/SessionHandle;)V
    .registers 3

    .line 871
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 874
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->hasSession(Landroid/uwb/SessionHandle;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 875
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->closeRanging(Landroid/uwb/SessionHandle;)V

    return-void

    .line 877
    :cond_1c
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->deInitSession(Landroid/uwb/SessionHandle;)V

    return-void

    .line 872
    :cond_22
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public createLogicalLink(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;)V
    .registers 4

    .line 1193
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1197
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->createLogicalLink(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;)V

    return-void

    .line 1194
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    monitor-enter p0

    .line 1548
    :try_start_1
    const-string p1, "---- Dump of UwbServiceCore ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1549
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 1550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Device state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToStateMap:Ljava/util/Map;

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbServiceCore;->getDeviceStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for chip id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_14

    :catchall_4d
    move-exception p1

    goto :goto_ae

    .line 1553
    :cond_4f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mSetEnabled = "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/server/uwb/UwbServiceCore;->mSetEnabled:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1554
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mUwbClientHwState = "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1555
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mLastAdapterStateChangedReason = "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateChangedReason:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1556
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mLastAdapterStateNotification = "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateNotification:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1557
    const-string p1, "---- Dump of UwbServiceCore ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_ac
    .catchall {:try_start_1 .. :try_end_ac} :catchall_4d

    .line 1558
    monitor-exit p0

    return-void

    :goto_ae
    :try_start_ae
    monitor-exit p0
    :try_end_af
    .catchall {:try_start_ae .. :try_end_af} :catchall_4d

    throw p1
.end method

.method public enableDiagnostics(ZB)V
    .registers 3

    .line 719
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mIsDiagnosticsEnabled:Z

    .line 720
    iput-byte p2, p0, Lcom/android/server/uwb/UwbServiceCore;->mDiagramsFrameReportsFieldsFlags:B

    return-void
.end method

.method public getAdapterState()I
    .registers 3

    .line 988
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 989
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode;->getCountryCodeStatus()Ljava/util/Optional;

    move-result-object v1

    .line 988
    invoke-direct {p0, v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->computeAdapterState(Ljava/lang/String;Ljava/util/Optional;)I

    move-result p0

    return p0
.end method

.method getAdapterStateFromDeviceState(I)I
    .registers 3

    .line 0
    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    :cond_4
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    return v0

    :cond_8
    const/4 v0, 0x2

    if-ne p1, v0, :cond_c

    return v0

    :cond_c
    return p0
.end method

.method public getCachedDeviceInfoResponse(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbDeviceInfoResponse;
    .registers 2

    .line 666
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChipIdToDeviceInfoResponseMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;

    return-object p0
.end method

.method public getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;
    .registers 4

    .line 652
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mCachedSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    if-eqz v0, :cond_9

    iget-boolean v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mNeedCachedSpecParamsUpdate:Z

    if-nez v1, :cond_9

    return-object v0

    .line 656
    :cond_9
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    const/4 p1, 0x0

    .line 657
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mNeedCachedSpecParamsUpdate:Z

    .line 658
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mCachedSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    return-object p0
.end method

.method getDeviceStateString(I)Ljava/lang/String;
    .registers 2

    const/4 p0, -0x2

    if-eq p1, p0, :cond_1a

    const/4 p0, -0x1

    if-eq p1, p0, :cond_1a

    if-eqz p1, :cond_17

    const/4 p0, 0x1

    if-eq p1, p0, :cond_14

    const/4 p0, 0x2

    if-eq p1, p0, :cond_11

    .line 397
    const-string p0, ""

    return-object p0

    .line 390
    :cond_11
    const-string p0, "ACTIVE"

    return-object p0

    .line 387
    :cond_14
    const-string p0, "READY"

    return-object p0

    .line 384
    :cond_17
    const-string p0, "OFF"

    return-object p0

    .line 394
    :cond_1a
    const-string p0, "ERROR"

    return-object p0
.end method

.method public getHandler()Landroid/os/Handler;
    .registers 1

    .line 351
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public getLogicalLinkCreationParams(Landroid/uwb/SessionHandle;I)Landroid/uwb/LogicalLinkConnectionParams;
    .registers 4

    .line 1216
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1220
    :try_start_6
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->getLogicalLinkCreationParams(Landroid/uwb/SessionHandle;I)Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_c} :catch_d

    return-object p0

    :catch_d
    move-exception p0

    .line 1222
    const-string p1, "UwbServiceCore"

    const-string p2, "Failed to get logical link parameters"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_15
    const/4 p0, 0x0

    return-object p0

    .line 1217
    :cond_17
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_15
.end method

.method public declared-synchronized getOemExtensionCallback()Landroid/uwb/IUwbOemExtensionCallback;
    .registers 2

    monitor-enter p0

    .line 359
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mOemExtensionCallback:Landroid/uwb/IUwbOemExtensionCallback;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method getReasonFromDeviceState(I)I
    .registers 3

    .line 0
    const/4 p0, 0x3

    if-nez p1, :cond_4

    return p0

    :cond_4
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    return p0

    :cond_8
    const/4 p0, 0x2

    if-ne p1, p0, :cond_c

    return v0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;
    .registers 6

    .line 673
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 676
    const-string v0, "UWB#getSpecificationInfo"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 678
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    .line 681
    invoke-virtual {v1, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v1

    .line 679
    const-string v2, "generic"

    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    invoke-virtual {v0, v2, v3, p1, v1}, Lcom/android/server/uwb/UwbConfigurationManager;->getCapsInfo(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object p1

    .line 682
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 683
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_8f

    iget-object v0, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v0, :cond_2d

    goto :goto_8f

    .line 688
    :cond_2d
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v0

    if-eqz v0, :cond_81

    .line 689
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 690
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getDefaultChipId()Ljava/lang/String;

    move-result-object v0

    .line 689
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbServiceCore;->getCachedDeviceInfoResponse(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbDeviceInfoResponse;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, v0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    .line 691
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    iget-object v2, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    .line 693
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)V

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 694
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v2

    .line 695
    invoke-virtual {v2}, Lcom/android/server/uwb/DeviceConfigFacade;->isBackgroundRangingEnabled()Z

    move-result v2

    .line 694
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setBackgroundRangingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const/16 v2, 0x64

    if-le v0, v2, :cond_68

    const/4 v0, 0x1

    .line 696
    :cond_68
    invoke-virtual {v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setUciVersionSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 697
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setCountryCode(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v0

    .line 698
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v0

    .line 699
    iget-object v1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    invoke-virtual {v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->setFiraSpecificationParams(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)V

    .line 701
    :cond_81
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    iput-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mCachedSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    .line 702
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0

    .line 685
    :cond_8f
    :goto_8f
    const-string p0, "UwbServiceCore"

    const-string p1, "Failed to retrieve specification params"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    new-instance p0, Landroid/os/PersistableBundle;

    invoke-direct {p0}, Landroid/os/PersistableBundle;-><init>()V

    return-object p0

    .line 674
    :cond_9c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTimestampResolutionNanos()J
    .registers 3

    .line 714
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->getTimestampResolutionNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method public isHwEnableRequested(Landroid/content/AttributionSource;)Z
    .registers 4

    .line 1096
    monitor-enter p0

    .line 1097
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    const/4 v1, 0x0

    .line 1098
    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->getOrCreate(Landroid/content/AttributionSource;Landroid/os/IBinder;)Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;

    move-result-object p1

    .line 1099
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->isEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)Z

    move-result p1

    monitor-exit p0

    return p1

    :catchall_10
    move-exception p1

    .line 1100
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_10

    throw p1
.end method

.method public declared-synchronized isOemExtensionCbRegistered()Z
    .registers 2

    monitor-enter p0

    .line 355
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mOemExtensionCallback:Landroid/uwb/IUwbOemExtensionCallback;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_a

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method notifyAdapterState(II)V
    .registers 8

    .line 471
    const-string v0, "UwbServiceCore"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "notifyAdapterState(): adapterState = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", reason = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 474
    :try_start_1e
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    if-lez v1, :cond_4a

    .line 475
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_2c
    .catchall {:try_start_1e .. :try_end_2c} :catchall_3b

    const/4 v2, 0x0

    .line 484
    :goto_2d
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    if-ge v2, v1, :cond_47

    .line 478
    :try_start_31
    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/uwb/IUwbAdapterStateCallbacks;

    .line 479
    invoke-interface {v3, p1, p2}, Landroid/uwb/IUwbAdapterStateCallbacks;->onAdapterStateChanged(II)V
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_3a} :catch_3d
    .catchall {:try_start_31 .. :try_end_3a} :catchall_3b

    goto :goto_44

    :catchall_3b
    move-exception p0

    goto :goto_50

    .line 481
    :catch_3d
    :try_start_3d
    const-string v3, "UwbServiceCore"

    const-string v4, "onAdapterStateChanged is failed"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 484
    :cond_47
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 486
    :cond_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_3b

    .line 488
    iput p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateNotification:I

    .line 489
    iput p2, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateChangedReason:I

    return-void

    .line 486
    :goto_50
    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_3b

    throw p0
.end method

.method oemExtensionDeviceStatusUpdate(ILjava/lang/String;)V
    .registers 4

    .line 455
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getOemExtensionCallback()Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object p0

    if-eqz p0, :cond_27

    .line 457
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;-><init>()V

    .line 458
    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->setDeviceState(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;

    move-result-object p1

    .line 459
    invoke-virtual {p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->setChipId(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;

    move-result-object p1

    .line 460
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;

    move-result-object p1

    .line 461
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/DeviceStatus;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    .line 463
    :try_start_1b
    invoke-interface {p0, p1}, Landroid/uwb/IUwbOemExtensionCallback;->onDeviceStatusNotificationReceived(Landroid/os/PersistableBundle;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p0

    .line 465
    const-string p1, "UwbServiceCore"

    const-string p2, "Failed to send status notification to oem"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_27
    return-void
.end method

.method public onCoreGenericErrorNotificationReceived(ILjava/lang/String;)V
    .registers 5

    .line 518
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "UwbServiceCore"

    if-nez v0, :cond_29

    .line 519
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "onCoreGenericErrorNotificationReceived with invalid chipId "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 523
    :cond_29
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onCoreGenericErrorNotificationReceived status = "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbMetrics;->incrementUciGenericErrorCount()V

    return-void
.end method

.method public onCountryCodeChanged(ILjava/lang/String;)V
    .registers 6

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received onCountryCodeChanged() with countryCode = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbServiceCore"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    .line 537
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getInternalAdapterState()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/server/uwb/UwbServiceCore;->getReasonFromDeviceState(I)I

    move-result v2

    .line 539
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    .line 536
    invoke-static {v0, v2, p2, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->-$$Nest$mcomputeAndNotifyAdapterStateChange(Lcom/android/server/uwb/UwbServiceCore$UwbTask;ILjava/lang/String;Ljava/util/Optional;)V

    .line 540
    const-string p1, "Resetting cached specifications"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 541
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mNeedCachedSpecParamsUpdate:Z

    return-void
.end method

.method public onDeviceStatusNotificationReceived(ILjava/lang/String;)V
    .registers 7

    .line 415
    const-string v0, "UwbServiceCore"

    const-string v1, "onDeviceStatusNotificationReceived with invalid chipId "

    const-string v2, "onDeviceStatusNotificationReceived(): deviceState = "

    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", current country code = "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 416
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 415
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    .line 421
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_48
    int-to-byte v1, p1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_65

    .line 427
    const-string v1, "Error device status received. Restarting..."

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbMetrics;->incrementDeviceStatusErrorCount()V

    .line 429
    const-string v1, "UWB Bugreport: restarting UWB due to device error"

    invoke-direct {p0, v1}, Lcom/android/server/uwb/UwbServiceCore;->takeBugReportAfterDeviceError(Ljava/lang/String;)V

    .line 430
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->execute(I)V

    .line 431
    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->oemExtensionDeviceStatusUpdate(ILjava/lang/String;)V

    return-void

    .line 435
    :cond_65
    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->updateDeviceState(ILjava/lang/String;)V

    .line 437
    iget-object p2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    .line 438
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getReasonFromDeviceState(I)I

    move-result p1

    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 439
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 440
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbCountryCode;->getCountryCodeStatus()Ljava/util/Optional;

    move-result-object p0

    .line 437
    invoke-static {p2, p1, v1, p0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->-$$Nest$mcomputeAndNotifyAdapterStateChange(Lcom/android/server/uwb/UwbServiceCore$UwbTask;ILjava/lang/String;Ljava/util/Optional;)V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_7d} :catch_7e

    return-void

    .line 442
    :catch_7e
    const-string p0, "Exception in onDeviceStatusNotificationReceived"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onVendorUciNotificationReceived(II[B)V
    .registers 6

    .line 402
    const-string v0, "onVendorUciNotificationReceived"

    const-string v1, "UwbServiceCore"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mCallBack:Landroid/uwb/IUwbVendorUciCallback;

    if-eqz p0, :cond_15

    .line 405
    :try_start_b
    invoke-interface {p0, p1, p2, p3}, Landroid/uwb/IUwbVendorUciCallback;->onVendorNotificationReceived(II[B)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 407
    const-string p1, "Failed to send vendor notification"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_15
    return-void
.end method

.method public openRanging(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/PersistableBundle;Ljava/lang/String;)V
    .registers 15

    .line 729
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v1

    if-eqz v1, :cond_17b

    .line 735
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->isUuidBundle(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 736
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;

    move-result-object v1

    .line 737
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object v0

    .line 740
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->getServiceInstanceID()Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/util/UUID;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p5

    .line 737
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/uwb/pm/ProfileManager;->activateProfile(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Ljava/util/UUID;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    return-void

    .line 744
    :cond_29
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-eqz v1, :cond_8a

    .line 745
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 746
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V

    .line 747
    invoke-virtual {p0, p5}, Lcom/android/server/uwb/UwbServiceCore;->getCachedDeviceInfoResponse(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbDeviceInfoResponse;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_44

    .line 748
    iget v2, v2, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    const/4 v4, 0x2

    if-ge v2, v4, :cond_52

    .line 749
    :cond_44
    invoke-virtual {p0, p5}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v2

    .line 750
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->hasRssiReportingSupport()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 751
    :cond_52
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsRssiReportingEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 753
    :cond_55
    iget-boolean v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mIsDiagnosticsEnabled:Z

    if-eqz v2, :cond_6f

    invoke-virtual {p0, p5}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v2

    .line 754
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->hasDiagnosticsSupport()Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 755
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsDiagnosticsEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 756
    iget-byte v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mDiagramsFrameReportsFieldsFlags:B

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDiagramsFrameReportsFieldsFlags(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 758
    :cond_6f
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v6

    .line 759
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionId()I

    move-result v3

    .line 760
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionType()I

    move-result v1

    .line 761
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    int-to-byte v4, v1

    .line 762
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->getProtocolName()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v7, p3

    move-object v8, p5

    .line 761
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/uwb/UwbSessionManager;->initSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    return-void

    .line 764
    :cond_8a
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-eqz v1, :cond_d9

    .line 765
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object v1

    .line 766
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/DeviceConfigFacade;->isRandomHopmodekeySupported()Z

    move-result v2

    if-eqz v2, :cond_c1

    .line 767
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getHoppingConfigMode()I

    move-result v2

    if-eqz v2, :cond_c1

    .line 769
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getHopModeKey()I

    move-result v2

    if-nez v2, :cond_c1

    .line 770
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    invoke-direct {v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)V

    .line 772
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 773
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object v1

    :cond_c1
    move-object v6, v1

    .line 775
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getSessionId()I

    move-result v3

    .line 776
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getSessionType()I

    move-result v1

    .line 777
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    int-to-byte v4, v1

    .line 778
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->getProtocolName()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v7, p3

    move-object v8, p5

    .line 777
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/uwb/UwbSessionManager;->initSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    return-void

    .line 780
    :cond_d9
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-eqz v1, :cond_128

    .line 782
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object v1

    .line 783
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/DeviceConfigFacade;->isRandomHopmodekeySupported()Z

    move-result v2

    if-eqz v2, :cond_110

    .line 784
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getHoppingConfigMode()I

    move-result v2

    if-eqz v2, :cond_110

    .line 786
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getHopModeKey()I

    move-result v2

    if-nez v2, :cond_110

    .line 787
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    invoke-direct {v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)V

    .line 789
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    .line 790
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object v1

    :cond_110
    move-object v6, v1

    .line 792
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getSessionId()I

    move-result v3

    .line 793
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getSessionType()I

    move-result v1

    .line 794
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    int-to-byte v4, v1

    .line 795
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->getProtocolName()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v7, p3

    move-object v8, p5

    .line 794
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/uwb/UwbSessionManager;->initSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    return-void

    .line 797
    :cond_128
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-eqz v1, :cond_149

    .line 799
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    move-result-object v6

    .line 800
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSessionId()I

    move-result v3

    .line 801
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSessionType()I

    move-result v1

    .line 802
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    int-to-byte v4, v1

    .line 803
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;->getProtocolName()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v7, p3

    move-object v8, p5

    .line 802
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/uwb/UwbSessionManager;->initSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    return-void

    .line 805
    :cond_149
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-eqz v1, :cond_16a

    .line 807
    invoke-static {p4}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    move-result-object v6

    .line 808
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSessionId()I

    move-result v3

    .line 809
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSessionType()I

    move-result v1

    .line 810
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    int-to-byte v4, v1

    .line 811
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->getProtocolName()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v7, p3

    move-object v8, p5

    .line 810
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/uwb/UwbSessionManager;->initSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    return-void

    .line 814
    :cond_16a
    const-string v0, "UwbServiceCore"

    const-string v1, "openRanging - Wrong parameters"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    :try_start_171
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    const/4 v1, 0x6

    invoke-interface {p3, p2, v1, v0}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    :try_end_17a
    .catch Landroid/os/RemoteException; {:try_start_171 .. :try_end_17a} :catch_17a

    :catch_17a
    return-void

    .line 730
    :cond_17b
    const-string v0, "Uwb is not enabled"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public pause(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    const/4 v0, 0x1

    .line 938
    invoke-direct {p0, p2, v0}, Lcom/android/server/uwb/UwbServiceCore;->checkPauseOrResumeParams(Landroid/os/PersistableBundle;I)V

    .line 939
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->pauseOrResumeSession(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public queryLogicalLinkMaxDataSizeBytes(Landroid/uwb/SessionHandle;I)I
    .registers 4

    .line 1181
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1185
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->queryLogicalLinkMaxDataSizeBytes(Landroid/uwb/SessionHandle;I)I

    move-result p0

    return p0

    .line 1182
    :cond_d
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public queryMaxDataSizeBytes(Landroid/uwb/SessionHandle;)I
    .registers 3

    .line 1169
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1173
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->queryMaxDataSizeBytes(Landroid/uwb/SessionHandle;)I

    move-result p0

    return p0

    .line 1170
    :cond_d
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public queryUwbsTimestampMicros()J
    .registers 3

    .line 709
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getDefaultChipId()Ljava/lang/String;

    move-result-object v0

    .line 710
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/jni/NativeUwbManager;->queryUwbsTimestamp(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public rangingRoundsUpdateDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 1159
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1162
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->rangingRoundsUpdateDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 1160
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public reconfigureRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 844
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 848
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 849
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p2

    goto :goto_28

    .line 850
    :cond_11
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 851
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    move-result-object p2

    goto :goto_28

    .line 852
    :cond_1c
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 853
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;

    move-result-object p2

    goto :goto_28

    :cond_27
    const/4 p2, 0x0

    .line 856
    :goto_28
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->reconfigure(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)I

    return-void

    .line 845
    :cond_2e
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public registerAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V
    .registers 6

    .line 546
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 547
    :try_start_3
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 548
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_30

    .line 550
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result v0

    .line 551
    const-string v1, "UwbServiceCore"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "registerAdapterStateCallbacks(): notify adapterState = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", reason = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateChangedReason:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    iget p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastAdapterStateChangedReason:I

    invoke-interface {p1, v0, p0}, Landroid/uwb/IUwbAdapterStateCallbacks;->onAdapterStateChanged(II)V

    return-void

    :catchall_30
    move-exception p0

    .line 548
    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw p0
.end method

.method public declared-synchronized registerChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V
    .registers 4

    monitor-enter p0

    .line 588
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_12

    .line 589
    :try_start_4
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 590
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_1d

    .line 592
    :try_start_a
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getChannelUsageState()Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/uwb/IChannelUsageCallback;->onChannelUsageUpdated(Ljava/util/List;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_11} :catch_14
    .catchall {:try_start_a .. :try_end_11} :catchall_12

    goto :goto_1b

    :catchall_12
    move-exception p1

    goto :goto_20

    .line 594
    :catch_14
    :try_start_14
    const-string p1, "UwbServiceCore"

    const-string v0, "Failed to update channel usage"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b
    .catchall {:try_start_14 .. :try_end_1b} :catchall_12

    .line 596
    :goto_1b
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception p1

    .line 590
    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    :try_start_1f
    throw p1

    :goto_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_1f .. :try_end_21} :catchall_12

    throw p1
.end method

.method public declared-synchronized registerOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V
    .registers 4

    monitor-enter p0

    .line 575
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->isOemExtensionCbRegistered()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 576
    const-string v0, "UwbServiceCore"

    const-string v1, "Oem extension callback being re-registered"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p1

    goto :goto_1c

    .line 578
    :cond_11
    :goto_11
    const-string v0, "UwbServiceCore"

    const-string v1, "Register Oem Extension callback"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mOemExtensionCallback:Landroid/uwb/IUwbOemExtensionCallback;
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_f

    .line 580
    monitor-exit p0

    return-void

    :goto_1c
    :try_start_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_f

    throw p1
.end method

.method public registerVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V
    .registers 4

    .line 565
    const-string v0, "UwbServiceCore"

    const-string v1, "Register the callback"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mCallBack:Landroid/uwb/IUwbVendorUciCallback;

    return-void
.end method

.method public removeControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 906
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 910
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 911
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;

    move-result-object p2

    .line 912
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 913
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v0

    .line 914
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getAddressList()[Landroid/uwb/UwbAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v0

    .line 915
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getSubSessionIdList()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionIdList([I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v0

    .line 916
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->getSubSessionKeyList()[B

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionKeyList([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object p2

    .line 917
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p2

    goto :goto_3b

    :cond_3a
    const/4 p2, 0x0

    .line 919
    :goto_3b
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->reconfigure(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)I

    return-void

    .line 907
    :cond_41
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public removeInitializationFailureListener(Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;)V
    .registers 2

    .line 347
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public declared-synchronized reportUwbActivityEnergyInfo(Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V
    .registers 4

    monitor-enter p0

    .line 1565
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->execute(ILjava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 1566
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public declared-synchronized requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V
    .registers 10

    const-string v0, "Uwb hardware is already disabled by "

    const-string v1, "Uwb hardware is already enabled by "

    const-string v2, "requestHwEnabled: "

    monitor-enter p0

    if-eqz p1, :cond_b

    const/4 v3, 0x5

    goto :goto_c

    :cond_b
    const/4 v3, 0x6

    .line 1075
    :goto_c
    :try_start_c
    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    .line 1076
    invoke-virtual {v4, p2, p3}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->getOrCreate(Landroid/content/AttributionSource;Landroid/os/IBinder;)Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;

    move-result-object p3

    .line 1077
    const-string v4, "UwbServiceCore"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", source: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_49

    .line 1078
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    invoke-virtual {v2, p3}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->isEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 1079
    const-string p1, "UwbServiceCore"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_64

    :catchall_47
    move-exception p1

    goto :goto_6b

    :cond_49
    if-nez p1, :cond_64

    .line 1080
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbClientHwState:Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    invoke-virtual {p1, p3}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->isEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)Z

    move-result p1

    if-nez p1, :cond_64

    .line 1081
    const-string p1, "UwbServiceCore"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    :cond_64
    :goto_64
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    invoke-virtual {p1, v3, p3}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->execute(ILjava/lang/Object;)V
    :try_end_69
    .catchall {:try_start_c .. :try_end_69} :catchall_47

    .line 1084
    monitor-exit p0

    return-void

    :goto_6b
    :try_start_6b
    monitor-exit p0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_47

    throw p1
.end method

.method public declared-synchronized restart()V
    .registers 4

    const-string v0, "restart callingUid: "

    monitor-enter p0

    .line 1068
    :try_start_3
    const-string v1, "UwbServiceCore"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1069
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->execute(I)V
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_20

    .line 1070
    monitor-exit p0

    return-void

    :catchall_20
    move-exception v0

    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw v0
.end method

.method public resume(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    const/4 v0, 0x0

    .line 943
    invoke-direct {p0, p2, v0}, Lcom/android/server/uwb/UwbServiceCore;->checkPauseOrResumeParams(Landroid/os/PersistableBundle;I)V

    .line 944
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->pauseOrResumeSession(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public sendData(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 6

    .line 965
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 969
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/UwbSessionManager;->sendData(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    return-void

    .line 966
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized sendVendorUciMessage(III[BLjava/lang/String;)I
    .registers 16

    const-string v0, "Message Type  "

    monitor-enter p0

    .line 1121
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabledInternal()Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_78

    const/4 v2, 0x2

    if-nez v1, :cond_18

    .line 1122
    :try_start_a
    const-string p1, "UwbServiceCore"

    const-string p2, "sendRawVendor : Uwb is not enabled"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_13

    .line 1123
    monitor-exit p0

    return v2

    :catchall_13
    move-exception v0

    move-object p1, v0

    move-object v4, p0

    goto/16 :goto_7b

    :cond_18
    const/4 v1, 0x1

    if-eq p1, v1, :cond_45

    .line 1126
    :try_start_1b
    invoke-virtual {p0, p5}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v1

    .line 1127
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v1

    .line 1128
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMaxMacVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v1

    .line 1129
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    if-ge v1, v2, :cond_45

    .line 1130
    const-string p2, "UwbServiceCore"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not supported in this FiRa version"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_43
    .catchall {:try_start_1b .. :try_end_43} :catchall_13

    .line 1131
    monitor-exit p0

    return v2

    .line 1134
    :cond_45
    :try_start_45
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v3, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;
    :try_end_49
    .catchall {:try_start_45 .. :try_end_49} :catchall_78

    move-object v4, p0

    move v5, p1

    move v6, p2

    move v7, p3

    move-object v8, p4

    move-object v9, p5

    :try_start_4f
    invoke-direct/range {v3 .. v9}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/UwbServiceCore;III[BLjava/lang/String;)V

    invoke-direct {v0, v3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V
    :try_end_55
    .catchall {:try_start_4f .. :try_end_55} :catchall_5e

    .line 1145
    :try_start_55
    iget-object p0, v4, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 p1, 0x2710

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v2
    :try_end_5d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_55 .. :try_end_5d} :catch_6f
    .catch Ljava/lang/InterruptedException; {:try_start_55 .. :try_end_5d} :catch_64
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_55 .. :try_end_5d} :catch_61
    .catchall {:try_start_55 .. :try_end_5d} :catchall_5e

    goto :goto_76

    :catchall_5e
    move-exception v0

    :goto_5f
    move-object p1, v0

    goto :goto_7b

    :catch_61
    move-exception v0

    move-object p0, v0

    goto :goto_67

    :catch_64
    move-exception v0

    move-object p0, v0

    goto :goto_6b

    .line 1152
    :goto_67
    :try_start_67
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_76

    .line 1150
    :goto_6b
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_76

    .line 1148
    :catch_6f
    const-string p0, "UwbServiceCore"

    const-string p1, "Failed to send vendor command - status : TIMEOUT"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_76
    .catchall {:try_start_67 .. :try_end_76} :catchall_5e

    .line 1154
    :goto_76
    monitor-exit v4

    return v2

    :catchall_78
    move-exception v0

    move-object v4, p0

    goto :goto_5f

    :goto_7b
    :try_start_7b
    monitor-exit v4
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_5e

    throw p1
.end method

.method public setDataTransferPhaseConfig(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 977
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 981
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->setDataTransferPhaseConfig(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 978
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized setEnabled(Z)V
    .registers 6

    const-string v0, "setEnabled: "

    monitor-enter p0

    if-eqz p1, :cond_7

    const/4 v1, 0x1

    goto :goto_8

    :cond_7
    const/4 v1, 0x2

    .line 1057
    :goto_8
    :try_start_8
    const-string v2, "UwbServiceCore"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "callingUid: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_37

    .line 1058
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabledInternal()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 1059
    const-string p1, "UwbServiceCore"

    const-string v0, "Uwb is already enabled"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_46

    :catchall_35
    move-exception p1

    goto :goto_4d

    :cond_37
    if-nez p1, :cond_46

    .line 1060
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabledInternal()Z

    move-result p1

    if-nez p1, :cond_46

    .line 1061
    const-string p1, "UwbServiceCore"

    const-string v0, "Uwb is already disabled"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1064
    :cond_46
    :goto_46
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbTask:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    invoke-virtual {p1, v1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->execute(I)V
    :try_end_4b
    .catchall {:try_start_8 .. :try_end_4b} :catchall_35

    .line 1065
    monitor-exit p0

    return-void

    :goto_4d
    :try_start_4d
    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_35

    throw p1
.end method

.method public setHybridSessionControleeConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 1028
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1032
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->setHybridSessionControleeConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 1029
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setHybridSessionControllerConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 1016
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1020
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->setHybridSessionControllerConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 1017
    :cond_c
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 824
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 828
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 829
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    move-result-object p2

    goto :goto_28

    .line 830
    :cond_11
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 831
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    move-result-object p2

    goto :goto_28

    .line 832
    :cond_1c
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 833
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    move-result-object p2

    goto :goto_28

    :cond_27
    const/4 p2, 0x0

    .line 836
    :goto_28
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->hasSession(Landroid/uwb/SessionHandle;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 837
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->startRanging(Landroid/uwb/SessionHandle;)V

    return-void

    .line 839
    :cond_3e
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->startRanging(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    return-void

    .line 825
    :cond_44
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public stopRanging(Landroid/uwb/SessionHandle;)V
    .registers 3

    .line 860
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 863
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->hasSession(Landroid/uwb/SessionHandle;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 864
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->stopRanging(Landroid/uwb/SessionHandle;)V

    return-void

    .line 866
    :cond_1c
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->stopRanging(Landroid/uwb/SessionHandle;)V

    return-void

    .line 861
    :cond_22
    const-string p0, "Uwb is not enabled"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public unregisterAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V
    .registers 3

    .line 559
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 560
    :try_start_3
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mAdapterStateCallbacksList:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 561
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public declared-synchronized unregisterChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V
    .registers 4

    monitor-enter p0

    .line 599
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_f

    .line 600
    :try_start_4
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 601
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_c

    .line 602
    monitor-exit p0

    return-void

    :catchall_c
    move-exception p1

    .line 601
    :try_start_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    :try_start_e
    throw p1

    :catchall_f
    move-exception p1

    monitor-exit p0
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_f

    throw p1
.end method

.method public declared-synchronized unregisterOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V
    .registers 3

    monitor-enter p0

    .line 583
    :try_start_1
    const-string p1, "UwbServiceCore"

    const-string v0, "Unregister Oem Extension callback"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 584
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mOemExtensionCallback:Landroid/uwb/IUwbOemExtensionCallback;
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 585
    monitor-exit p0

    return-void

    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method

.method public unregisterVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V
    .registers 3

    .line 570
    const-string p1, "UwbServiceCore"

    const-string v0, "Unregister the callback"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 571
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore;->mCallBack:Landroid/uwb/IUwbVendorUciCallback;

    return-void
.end method

.method public updateChannelStateIfNeeded()V
    .registers 6

    .line 613
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastChannelUsageList:Ljava/util/List;

    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getChannelUsageState()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_66

    .line 616
    :cond_d
    const-string v0, "UwbServiceCore"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Channel usage status updated: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getChannelUsageState()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", previous: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastChannelUsageList:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getChannelUsageState()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastChannelUsageList:Ljava/util/List;

    .line 619
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 620
    :try_start_37
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    if-lez v1, :cond_65

    .line 621
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_45
    .catchall {:try_start_37 .. :try_end_45} :catchall_56

    const/4 v2, 0x0

    .line 630
    :goto_46
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelUsageCbList:Landroid/os/RemoteCallbackList;

    if-ge v2, v1, :cond_62

    .line 624
    :try_start_4a
    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/uwb/IChannelUsageCallback;

    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore;->mLastChannelUsageList:Ljava/util/List;

    .line 625
    invoke-interface {v3, v4}, Landroid/uwb/IChannelUsageCallback;->onChannelUsageUpdated(Ljava/util/List;)V
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_55} :catch_58
    .catchall {:try_start_4a .. :try_end_55} :catchall_56

    goto :goto_5f

    :catchall_56
    move-exception p0

    goto :goto_67

    .line 627
    :catch_58
    :try_start_58
    const-string v3, "UwbServiceCore"

    const-string v4, "onChannelUsageUpdated failed"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5f
    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    .line 630
    :cond_62
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 632
    :cond_65
    monitor-exit v0

    :goto_66
    return-void

    :goto_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_58 .. :try_end_68} :catchall_56

    throw p0
.end method

.method public updateChannelUsageOnRangingStartCalled(I)V
    .registers 6

    .line 636
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, p1, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 637
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->updateChannelStateIfNeeded()V

    return-void
.end method

.method public updateChannelUsageOnRangingStopped(I)V
    .registers 5

    .line 641
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    .line 642
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_3d

    .line 643
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore;->mChannelSessionCounter:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    :cond_3d
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->updateChannelStateIfNeeded()V

    return-void
.end method

.method updateDeviceState(ILjava/lang/String;)V
    .registers 5

    .line 447
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateDeviceState(): deviceState = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getDeviceStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", current internal adapter state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore;->getInternalAdapterState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 447
    const-string v1, "UwbServiceCore"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterStateFromDeviceState(I)I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/android/server/uwb/UwbServiceCore;->updateState(ILjava/lang/String;)V

    .line 451
    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->oemExtensionDeviceStatusUpdate(ILjava/lang/String;)V

    return-void
.end method

.method public updatePose(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 1232
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore;->mSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->updatePose(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method
