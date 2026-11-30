.class public Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;
.super Ljava/lang/Object;
.source "CarrierPrivilegeAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;,
        Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CarrierPrivilegeAuthenticator"


# instance fields
.field private final mCarrierPrivilegesChangedListeners:Ljava/util/List;

.field private final mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mListener:Ljava/util/function/BiConsumer;

.field private final mLock:Ljava/lang/Object;

.field private mModemCount:I

.field private final mRequestRestrictedWifiEnabled:Z

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mTelephonyManagerShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;


# direct methods
.method public static synthetic $r8$lambda$GpaduED2_HIDAKR3MNPSD67wNzM(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->simConfigChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCarrierServiceUidWithSubId(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Ljava/util/function/BiConsumer;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mListener:Ljava/util/function/BiConsumer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msimConfigChanged(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->simConfigChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$Dependencies;Landroid/telephony/TelephonyManager;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;ZLjava/util/function/BiConsumer;Landroid/os/Handler;)V
    .registers 10

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 77
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mModemCount:I

    .line 79
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mLock:Ljava/lang/Object;

    .line 81
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierPrivilegesChangedListeners:Ljava/util/List;

    .line 94
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mContext:Landroid/content/Context;

    .line 95
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 96
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mTelephonyManagerShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;

    .line 97
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mRequestRestrictedWifiEnabled:Z

    .line 98
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mListener:Ljava/util/function/BiConsumer;

    if-eqz p5, :cond_2b

    .line 100
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mHandler:Landroid/os/Handler;

    return-void

    .line 102
    :cond_2b
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$Dependencies;->makeHandlerThread()Landroid/os/HandlerThread;

    move-result-object p1

    .line 103
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 104
    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mHandler:Landroid/os/Handler;

    .line 105
    monitor-enter v0

    .line 106
    :try_start_3e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->registerSimConfigChangedReceiver()V

    .line 107
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->simConfigChanged()V

    .line 108
    monitor-exit v0

    return-void

    :catchall_46
    move-exception p0

    monitor-exit v0
    :try_end_48
    .catchall {:try_start_3e .. :try_end_48} :catchall_46

    throw p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;ZLjava/util/function/BiConsumer;Landroid/os/Handler;)V
    .registers 14

    .line 144
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$Dependencies;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$Dependencies;-><init>()V

    invoke-static {p2}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/TelephonyManagerShimImpl;->newInstance(Landroid/telephony/TelephonyManager;)Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$Dependencies;Landroid/telephony/TelephonyManager;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;ZLjava/util/function/BiConsumer;Landroid/os/Handler;)V

    return-void
.end method

.method private addCarrierPrivilegesListener(Ljava/util/concurrent/Executor;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;)V
    .registers 4

    .line 396
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mTelephonyManagerShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;

    iget v0, p2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    invoke-interface {p0, v0, p1, p2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;->addCarrierPrivilegesListener(ILjava/util/concurrent/Executor;Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
    :try_end_7
    .catch Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    .line 400
    :catch_8
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->TAG:Ljava/lang/String;

    const-string p1, "addCarrierPrivilegesListener API is not available"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private getCarrierServicePackageNameForLogicalSlot(I)Ljava/lang/String;
    .registers 2

    .line 251
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mTelephonyManagerShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;->getCarrierServicePackageNameForLogicalSlot(I)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catch Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    .line 255
    :catch_7
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->TAG:Ljava/lang/String;

    const-string p1, "getCarrierServicePackageNameForLogicalSlot API is not available"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private registerCarrierPrivilegesListeners(I)V
    .registers 6

    .line 221
    new-instance v0, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    const/4 v1, 0x0

    :goto_8
    if-ge v1, p1, :cond_22

    .line 224
    :try_start_a
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;

    invoke-direct {v2, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;I)V

    .line 225
    invoke-direct {p0, v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->addCarrierPrivilegesListener(Ljava/util/concurrent/Executor;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;)V

    .line 226
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierPrivilegesChangedListeners:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_17} :catch_1a

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :catch_1a
    move-exception p0

    .line 229
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->TAG:Ljava/lang/String;

    const-string v0, "Encountered exception registering carrier privileges listeners"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_22
    return-void
.end method

.method private registerSimConfigChangedReceiver()V
    .registers 5

    .line 113
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 114
    const-string v1, "android.telephony.action.MULTI_SIM_CONFIG_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 116
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$1;

    invoke-direct {v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V

    const/4 v3, 0x0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v0, v3, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private removeCarrierPrivilegesListener(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;)V
    .registers 2

    .line 406
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mTelephonyManagerShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim;->removeCarrierPrivilegesListener(Landroid/net/connectivity/com/android/networkstack/apishim/common/TelephonyManagerShim$CarrierPrivilegesListenerShim;)V
    :try_end_5
    .catch Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    .line 409
    :catch_6
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->TAG:Ljava/lang/String;

    const-string p1, "removeCarrierPrivilegesListener API is not available"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private simConfigChanged()V
    .registers 3

    .line 159
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mRequestRestrictedWifiEnabled:Z

    if-eqz v0, :cond_9

    .line 160
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 162
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 163
    :try_start_c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->unregisterCarrierPrivilegesListeners()V

    .line 164
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mModemCount:I

    .line 165
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->registerCarrierPrivilegesListeners(I)V

    .line 166
    monitor-exit v0

    return-void

    :catchall_1c
    move-exception p0

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_1c

    throw p0
.end method

.method private unregisterCarrierPrivilegesListeners()V
    .registers 6

    .line 235
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierPrivilegesChangedListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;

    .line 236
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->removeCarrierPrivilegesListener(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;)V

    .line 237
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    iget v3, v1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    .line 238
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    .line 239
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    iget v1, v1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$PrivilegeListener;->mLogicalSlot:I

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->remove(I)V

    if-eqz v2, :cond_6

    .line 240
    iget v1, v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_6

    iget v4, v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    if-eq v4, v3, :cond_6

    .line 243
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mListener:Ljava/util/function/BiConsumer;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v1, v2}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6

    .line 246
    :cond_41
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierPrivilegesChangedListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 9

    .line 414
    const-string v0, "CarrierPrivilegeAuthenticator:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mRequestRestrictedWifiEnabled = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mRequestRestrictedWifiEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 416
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 417
    :goto_1c
    :try_start_1c
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_67

    .line 418
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 419
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    iget v3, v3, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    .line 420
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    iget v4, v4, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    .line 421
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Logical slot = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " : uid = "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " : subId = "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :catchall_65
    move-exception p0

    goto :goto_69

    .line 424
    :cond_67
    monitor-exit v0

    return-void

    :goto_69
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_1c .. :try_end_6a} :catchall_65

    throw p0
.end method

.method getCarrierServicePackageUidForSlot(I)I
    .registers 2

    .line 374
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->getCarrierServicePackageNameForLogicalSlot(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->getUidForPackage(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method getCarrierServiceUidForSubId(I)I
    .registers 5

    .line 342
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 343
    :goto_4
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 344
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    iget v2, v2, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    if-ne v2, p1, :cond_26

    .line 345
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mCarrierServiceUidWithSubId:Landroid/util/SparseArray;

    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    monitor-exit v0

    return p0

    :catchall_24
    move-exception p0

    goto :goto_2c

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_29
    const/4 p0, -0x1

    .line 348
    monitor-exit v0

    return p0

    .line 349
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_4 .. :try_end_2d} :catchall_24

    throw p0
.end method

.method protected getSubId(I)I
    .registers 3

    .line 328
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 329
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result p0

    return p0

    .line 331
    :cond_b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mContext:Landroid/content/Context;

    const-class v0, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/SubscriptionManager;

    .line 332
    invoke-virtual {p0, p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionIds(I)[I

    move-result-object p0

    if-eqz p0, :cond_22

    .line 333
    array-length p1, p0

    if-lez p1, :cond_22

    const/4 p1, 0x0

    .line 334
    aget p0, p0, p1

    return p0

    :cond_22
    const/4 p0, -0x1

    return p0
.end method

.method public getSubIdFromNetworkCapabilities(Landroid/net/NetworkCapabilities;)I
    .registers 6

    const/4 v0, 0x0

    .line 299
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasSingleTransportBesidesTest(I)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eqz v1, :cond_12

    .line 300
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->getSubIdFromTelephonySpecifier(Landroid/net/NetworkSpecifier;)I

    move-result v1

    goto :goto_22

    .line 301
    :cond_12
    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities;->hasSingleTransportBesidesTest(I)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 302
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->getSubIdFromWifiTransportInfo(Landroid/net/TransportInfo;)I

    move-result v1

    goto :goto_22

    :cond_21
    move v1, v3

    :goto_22
    if-ne v1, v3, :cond_44

    .line 306
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mRequestRestrictedWifiEnabled:Z

    if-eqz p0, :cond_44

    .line 308
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getSubscriptionIds()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    if-ne p0, v2, :cond_44

    .line 309
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getSubscriptionIds()Ljava/util/Set;

    move-result-object p0

    new-array v1, v0, [Ljava/lang/Integer;

    invoke-interface {p0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Integer;

    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_44
    if-eq v1, v3, :cond_67

    .line 313
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getSubscriptionIds()Ljava/util/Set;

    move-result-object p0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_67

    .line 320
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "NetworkCapabilities subIds are inconsistent between specifier/transportInfo and mSubIds : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_67
    return v1
.end method

.method getSubIdFromTelephonySpecifier(Landroid/net/NetworkSpecifier;)I
    .registers 2

    .line 379
    instance-of p0, p1, Landroid/net/TelephonyNetworkSpecifier;

    if-eqz p0, :cond_b

    .line 380
    check-cast p1, Landroid/net/TelephonyNetworkSpecifier;

    invoke-virtual {p1}, Landroid/net/TelephonyNetworkSpecifier;->getSubscriptionId()I

    move-result p0

    return p0

    :cond_b
    const/4 p0, -0x1

    return p0
.end method

.method getSubIdFromWifiTransportInfo(Landroid/net/TransportInfo;)I
    .registers 2

    .line 386
    instance-of p0, p1, Landroid/net/wifi/WifiInfo;

    if-eqz p0, :cond_b

    .line 387
    check-cast p1, Landroid/net/wifi/WifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSubscriptionId()I

    move-result p0

    return p0

    :cond_b
    const/4 p0, -0x1

    return p0
.end method

.method getUidForPackage(Ljava/lang/String;)I
    .registers 4

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    .line 358
    :cond_4
    :try_start_4
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_21

    const/4 v1, 0x0

    .line 360
    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-eqz p0, :cond_21

    .line 362
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_15
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_15} :catch_16

    return p0

    .line 367
    :catch_16
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->TAG:Ljava/lang/String;

    const-string v1, "Unable to find uid for package "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    return v0
.end method

.method public isCarrierServiceUidForNetworkCapabilities(ILandroid/net/NetworkCapabilities;)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p1, v1, :cond_5

    return v0

    .line 284
    :cond_5
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->getSubIdFromNetworkCapabilities(Landroid/net/NetworkCapabilities;)I

    move-result p2

    if-ne v1, p2, :cond_c

    return v0

    .line 288
    :cond_c
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->getCarrierServiceUidForSubId(I)I

    move-result p0

    if-ne p1, p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    return v0
.end method

.method public start()V
    .registers 3

    .line 134
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mRequestRestrictedWifiEnabled:Z

    if-eqz v0, :cond_11

    .line 135
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->registerSimConfigChangedReceiver()V

    .line 136
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_11
    return-void
.end method
