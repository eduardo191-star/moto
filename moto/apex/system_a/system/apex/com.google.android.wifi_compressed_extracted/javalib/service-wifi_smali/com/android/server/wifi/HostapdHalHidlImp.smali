.class public Lcom/android/server/wifi/HostapdHalHidlImp;
.super Ljava/lang/Object;
.source "HostapdHalHidlImp.java"

# interfaces
.implements Lcom/android/server/wifi/IHostapdHal;


# static fields
.field public static final HAL_INSTANCE_NAME:Ljava/lang/String; = "default"

.field public static final WAIT_FOR_DEATH_TIMEOUT_MS:J = 0x32L


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

.field private mDeathRecipientCookie:J

.field private final mEventHandler:Landroid/os/Handler;

.field private mHostapdDeathRecipient:Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;

.field private mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

.field private mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

.field private final mLock:Ljava/lang/Object;

.field private final mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

.field private mServiceManagerDeathRecipient:Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;

.field private final mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

.field private mSoftApFailureListeners:Ljava/util/HashMap;

.field private mSoftApHalCallbacks:Ljava/util/HashMap;

.field private mVerboseHalLoggingEnabled:Z

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$kZ1MecAQujDRXd696zMmEDYRzMg(JLjava/util/concurrent/CountDownLatch;J)V
    .registers 7

    .line 696
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IHostapd died: cookie="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HostapdHalHidlImp"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    cmp-long p0, p3, p0

    if-eqz p0, :cond_18

    return-void

    .line 698
    :cond_18
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDeathRecipientCookie(Lcom/android/server/wifi/HostapdHalHidlImp;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HostapdHalHidlImp;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mEventHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApFailureListeners(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApHalCallbacks(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/HostapdHalHidlImp;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIServiceManager(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$mhostapdServiceDiedHandler(Lcom/android/server/wifi/HostapdHalHidlImp;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->hostapdServiceDiedHandler(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitHostapdService(Lcom/android/server/wifi/HostapdHalHidlImp;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->initHostapdService()Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V
    .registers 5

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseLoggingEnabled:Z

    .line 78
    iput-boolean v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseHalLoggingEnabled:Z

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    .line 86
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    const-wide/16 v0, 0x0

    .line 91
    iput-wide v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    .line 94
    new-instance v0, Lcom/android/server/wifi/HostapdHalHidlImp$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/HostapdHalHidlImp$1;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V

    iput-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    .line 138
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mContext:Landroid/net/wifi/WifiContext;

    .line 139
    iput-object p2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mEventHandler:Landroid/os/Handler;

    .line 140
    new-instance p2, Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/server/wifi/HostapdHalHidlImp-IA;)V

    iput-object p2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mServiceManagerDeathRecipient:Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;

    .line 141
    new-instance p2, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;

    invoke-direct {p2, p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/server/wifi/HostapdHalHidlImp-IA;)V

    iput-object p2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mHostapdDeathRecipient:Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;

    .line 142
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    .line 143
    const-string p0, "HostapdHalHidlImp"

    const-string p1, "init HostapdHalHidlImp"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private checkHalVersionByInterfaceName(Ljava/lang/String;)Z
    .registers 7

    .line 181
    const-string v0, "Exception while operating on IServiceManager: "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-nez p1, :cond_c

    .line 182
    :try_start_8
    monitor-exit v1

    return v2

    :catchall_a
    move-exception p0

    goto :goto_3d

    .line 183
    :cond_c
    iget-object v3, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    if-nez v3, :cond_19

    .line 184
    const-string p0, "HostapdHalHidlImp"

    const-string p1, "checkHalVersionByInterfaceName called but mServiceManager is null!?"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_a

    return v2

    .line 188
    :cond_19
    :try_start_19
    const-string v4, "default"

    invoke-interface {v3, p1, v4}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getTransport(Ljava/lang/String;Ljava/lang/String;)B

    move-result p0
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_1f} :catch_24
    .catchall {:try_start_19 .. :try_end_1f} :catchall_a

    if-eqz p0, :cond_22

    const/4 v2, 0x1

    :cond_22
    :try_start_22
    monitor-exit v1

    return v2

    :catch_24
    move-exception p1

    .line 193
    const-string v3, "HostapdHalHidlImp"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    const-string v0, "getTransport"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 195
    monitor-exit v1

    return v2

    .line 197
    :goto_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_22 .. :try_end_3e} :catchall_a

    throw p0
.end method

.method private checkHostapdAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 1140
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1141
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    if-nez p0, :cond_24

    .line 1142
    const-string p0, "HostapdHalHidlImp"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", IHostapd is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 1143
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 1145
    monitor-exit v1

    return p0

    .line 1146
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method private checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;Ljava/lang/String;)Z
    .registers 7

    .line 1155
    const-string v0, "IHostapd."

    const-string v1, "IHostapd."

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1156
    :try_start_7
    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->code:I

    if-eqz v3, :cond_35

    .line 1157
    const-string p0, "HostapdHalHidlImp"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->code:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;->debugMessage:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 1159
    monitor-exit v2

    return p0

    :catchall_33
    move-exception p0

    goto :goto_52

    .line 1161
    :cond_35
    iget-boolean p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_4f

    .line 1162
    const-string p0, "HostapdHalHidlImp"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " succeeded"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4f
    const/4 p0, 0x1

    .line 1164
    monitor-exit v2

    return p0

    .line 1166
    :goto_52
    monitor-exit v2
    :try_end_53
    .catchall {:try_start_7 .. :try_end_53} :catchall_33

    throw p0
.end method

.method private checkStatusAndLogFailure12(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;Ljava/lang/String;)Z
    .registers 7

    .line 1175
    const-string v0, "IHostapd."

    const-string v1, "IHostapd."

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1176
    :try_start_7
    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->code:I

    if-eqz v3, :cond_35

    .line 1177
    const-string p0, "HostapdHalHidlImp"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->code:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->debugMessage:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 1179
    monitor-exit v2

    return p0

    :catchall_33
    move-exception p0

    goto :goto_52

    .line 1181
    :cond_35
    iget-boolean p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_4f

    .line 1182
    const-string p0, "HostapdHalHidlImp"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " succeeded"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4f
    const/4 p0, 0x1

    .line 1184
    monitor-exit v2

    return p0

    .line 1186
    :goto_52
    monitor-exit v2
    :try_end_53
    .catchall {:try_start_7 .. :try_end_53} :catchall_33

    throw p0
.end method

.method private static getEncryptionType(Landroid/net/wifi/SoftApConfiguration;)I
    .registers 4

    .line 940
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_15

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq p0, v1, :cond_14

    const/4 v1, 0x3

    if-eq p0, v2, :cond_13

    if-eq p0, v1, :cond_11

    return v0

    :cond_11
    const/4 p0, 0x4

    return p0

    :cond_13
    return v1

    :cond_14
    return v2

    :cond_15
    return v0
.end method

.method private static getHalBand(I)I
    .registers 3

    .line 988
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-eq p0, v1, :cond_d

    return v1

    :cond_d
    return v0

    :cond_e
    const/4 p0, 0x0

    return p0

    .line 989
    :cond_10
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return p0
.end method

.method private static getHalBandMask(I)I
    .registers 3

    .line 967
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x1

    .line 971
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v0

    const/4 v1, 0x2

    .line 974
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v1

    if-eqz v1, :cond_14

    or-int/lit8 v0, v0, 0x2

    :cond_14
    const/4 v1, 0x4

    .line 977
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v1

    if-eqz v1, :cond_1d

    or-int/lit8 v0, v0, 0x4

    :cond_1d
    const/16 v1, 0x8

    .line 980
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result p0

    if-eqz p0, :cond_28

    or-int/lit8 p0, v0, 0x8

    return p0

    :cond_28
    return v0

    .line 968
    :cond_29
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return p0
.end method

.method private getVersion()Ljava/lang/String;
    .registers 2

    .line 205
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_3()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 206
    const-string p0, "1.3"

    return-object p0

    .line 207
    :cond_9
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_2()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 208
    const-string p0, "1.2"

    return-object p0

    .line 209
    :cond_12
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_1()Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 210
    const-string p0, "1.1"

    return-object p0

    .line 213
    :cond_1b
    const-string p0, "1.0"

    return-object p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 7

    .line 1190
    const-string v0, "IHostapd."

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1191
    :try_start_5
    iget-wide v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/HostapdHalHidlImp;->hostapdServiceDiedHandler(J)V

    .line 1192
    const-string p0, "HostapdHalHidlImp"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with exception"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1193
    monitor-exit v1

    return-void

    :catchall_22
    move-exception p0

    monitor-exit v1
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_22

    throw p0
.end method

.method private hostapdServiceDiedHandler(J)V
    .registers 6

    .line 630
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 631
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    cmp-long p1, v1, p1

    if-eqz p1, :cond_14

    .line 632
    const-string p0, "HostapdHalHidlImp"

    const-string p1, "Ignoring stale death recipient notification"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    goto :goto_20

    :cond_14
    const/4 p1, 0x0

    .line 635
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    .line 636
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    if-eqz p0, :cond_1e

    .line 637
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;->onDeath()V

    .line 639
    :cond_1e
    monitor-exit v0

    return-void

    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_12

    throw p0
.end method

.method private initHostapdService()Z
    .registers 9

    .line 361
    const-string v0, "IHostapd.getService exception: "

    const-string v1, "IHostapd.getService exception: "

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    .line 363
    :try_start_8
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockable()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_e} :catch_80
    .catch Ljava/util/NoSuchElementException; {:try_start_8 .. :try_end_e} :catch_7e
    .catchall {:try_start_8 .. :try_end_e} :catchall_19

    if-nez v4, :cond_1c

    .line 372
    :try_start_10
    const-string p0, "HostapdHalHidlImp"

    const-string v0, "Got null IHostapd service. Stopping hostapd HIDL startup"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    monitor-exit v2

    return v3

    :catchall_19
    move-exception p0

    goto/16 :goto_a8

    .line 375
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mHostapdDeathRecipient:Lcom/android/server/wifi/HostapdHalHidlImp$HostapdDeathRecipient;

    iget-wide v4, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    invoke-direct {p0, v0, v4, v5}, Lcom/android/server/wifi/HostapdHalHidlImp;->linkToHostapdDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_37

    .line 376
    const-string v0, "HostapdHalHidlImp"

    const-string v4, "Fail to link to Hostapd Death, Stopping hostapd HIDL startup"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    .line 378
    monitor-exit v2

    return v3

    .line 381
    :cond_37
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_3()Z

    move-result v0

    if-eqz v0, :cond_53

    .line 382
    new-instance v0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/server/wifi/HostapdHalHidlImp-IA;)V

    invoke-direct {p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->registerCallback_1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;)Z

    move-result v0

    if-nez v0, :cond_6f

    .line 383
    const-string v0, "HostapdHalHidlImp"

    const-string v4, "Fail to register Callback 1_3, Stopping hostapd HIDL startup"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    .line 385
    monitor-exit v2

    return v3

    .line 387
    :cond_53
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_1()Z

    move-result v0

    if-eqz v0, :cond_6f

    new-instance v0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/server/wifi/HostapdHalHidlImp-IA;)V

    invoke-direct {p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;)Z

    move-result v0

    if-nez v0, :cond_6f

    .line 388
    const-string v0, "HostapdHalHidlImp"

    const-string v4, "Fail to register Callback, Stopping hostapd HIDL startup"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    .line 390
    monitor-exit v2

    return v3

    .line 394
    :cond_6f
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_2()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 395
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->setDebugParams()Z

    move-result p0

    monitor-exit v2

    return p0

    .line 397
    :cond_7b
    monitor-exit v2

    const/4 p0, 0x1

    return p0

    :catch_7e
    move-exception p0

    goto :goto_82

    :catch_80
    move-exception p0

    goto :goto_95

    .line 368
    :goto_82
    const-string v0, "HostapdHalHidlImp"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    monitor-exit v2

    return v3

    .line 365
    :goto_95
    const-string v1, "HostapdHalHidlImp"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    monitor-exit v2

    return v3

    .line 397
    :goto_a8
    monitor-exit v2
    :try_end_a9
    .catchall {:try_start_10 .. :try_end_a9} :catchall_19

    throw p0
.end method

.method private isV1_1()Z
    .registers 2

    .line 166
    const-string v0, "android.hardware.wifi.hostapd@1.1::IHostapd"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isV1_2()Z
    .registers 2

    .line 171
    const-string v0, "android.hardware.wifi.hostapd@1.2::IHostapd"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isV1_3()Z
    .registers 2

    .line 176
    const-string v0, "android.hardware.wifi.hostapd@1.3::IHostapd"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private linkToHostapdDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 7

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 302
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_2e

    .line 304
    :cond_c
    :try_start_c
    invoke-interface {v1, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p1

    if-nez p1, :cond_22

    .line 305
    const-string p1, "HostapdHalHidlImp"

    const-string p2, "Error on linkToDeath on IHostapd"

    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    iget-wide p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->hostapdServiceDiedHandler(J)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_1e} :catch_20
    .catchall {:try_start_c .. :try_end_1e} :catchall_a

    .line 307
    :try_start_1e
    monitor-exit v0

    return v2

    :catch_20
    move-exception p0

    goto :goto_25

    :cond_22
    const/4 p0, 0x1

    .line 313
    monitor-exit v0

    return p0

    .line 310
    :goto_25
    const-string p1, "HostapdHalHidlImp"

    const-string p2, "IHostapd.linkToDeath exception"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 311
    monitor-exit v0

    return v2

    .line 314
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1e .. :try_end_2f} :catchall_a

    throw p0
.end method

.method private linkToServiceManagerDeath()Z
    .registers 8

    .line 222
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 223
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_37

    :cond_c
    const/4 v3, 0x0

    .line 225
    :try_start_d
    iget-object v4, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mServiceManagerDeathRecipient:Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;

    const-wide/16 v5, 0x0

    invoke-interface {v1, v4, v5, v6}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v1

    if-nez v1, :cond_29

    .line 226
    const-string v1, "HostapdHalHidlImp"

    const-string v4, "Error on linkToDeath on IServiceManager"

    invoke-static {v1, v4}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    iget-wide v4, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    invoke-direct {p0, v4, v5}, Lcom/android/server/wifi/HostapdHalHidlImp;->hostapdServiceDiedHandler(J)V

    .line 228
    iput-object v3, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_25} :catch_27
    .catchall {:try_start_d .. :try_end_25} :catchall_a

    .line 229
    :try_start_25
    monitor-exit v0

    return v2

    :catch_27
    move-exception v1

    goto :goto_2c

    :cond_29
    const/4 p0, 0x1

    .line 236
    monitor-exit v0

    return p0

    .line 232
    :goto_2c
    const-string v4, "HostapdHalHidlImp"

    const-string v5, "IServiceManager.linkToDeath exception"

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 233
    iput-object v3, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    .line 234
    monitor-exit v0

    return v2

    .line 237
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_25 .. :try_end_38} :catchall_a

    throw p0
.end method

.method private prepareAcsChannelFreqRangesMhz(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;ILandroid/net/wifi/SoftApConfiguration;)V
    .registers 6

    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_e

    .line 1049
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    const/4 v1, 0x1

    .line 1050
    invoke-direct {p0, v1, p3}, Lcom/android/server/wifi/HostapdHalHidlImp;->toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;

    move-result-object v1

    .line 1049
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_e
    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_1c

    .line 1053
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    const/4 v1, 0x2

    .line 1054
    invoke-direct {p0, v1, p3}, Lcom/android/server/wifi/HostapdHalHidlImp;->toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;

    move-result-object v1

    .line 1053
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_1c
    const/4 v0, 0x4

    and-int/2addr p2, v0

    if-eqz p2, :cond_29

    .line 1057
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    .line 1058
    invoke-direct {p0, v0, p3}, Lcom/android/server/wifi/HostapdHalHidlImp;->toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;

    move-result-object p0

    .line 1057
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_29
    return-void
.end method

.method private prepareIfaceParamsV1_0(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;
    .registers 7

    .line 813
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;-><init>()V

    .line 814
    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->ifaceName:Ljava/lang/String;

    .line 815
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;

    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211N:Z

    .line 816
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f02008c

    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211AC:Z

    .line 818
    iget-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isAcsSupported(Landroid/net/wifi/WifiContext;)Z

    move-result p1

    if-eqz p1, :cond_35

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result p1

    if-nez p1, :cond_35

    .line 820
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    iput-boolean v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    .line 821
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f020058

    .line 822
    invoke-virtual {p0, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    xor-int/2addr p0, v1

    iput-boolean p0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->acsShouldExcludeDfs:Z

    .line 824
    :cond_35
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->channel:I

    .line 825
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHalBand(I)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

    return-object v0
.end method

.method private prepareIfaceParamsV1_1(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;
    .registers 6

    .line 833
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;-><init>()V

    .line 835
    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    .line 836
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHalBand(I)I

    move-result v2

    iput v2, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

    .line 838
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    if-eqz p1, :cond_51

    .line 839
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p1

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_35

    .line 840
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f08000d

    .line 841
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->toAcsChannelRanges(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 840
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 844
    :cond_35
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p1

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_51

    .line 845
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f08000e

    .line 846
    invoke-virtual {p2, v1}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->toAcsChannelRanges(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 845
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_51
    return-object v0
.end method

.method private prepareIfaceParamsV1_2(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;
    .registers 7

    .line 857
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;-><init>()V

    .line 859
    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    .line 860
    invoke-direct {p0, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->updateIfaceParams_1_2FromResource(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;)V

    .line 862
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-boolean v2, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211axEnabledInternal()Z

    move-result v3

    and-int/2addr v2, v3

    iput-boolean v2, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    .line 864
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHalBandMask(I)I

    move-result v2

    iput v2, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    .line 867
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    if-eqz p1, :cond_3e

    .line 868
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p1

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mContext:Landroid/net/wifi/WifiContext;

    .line 867
    invoke-static {p1, v1, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->isSendFreqRangesNeeded(ILandroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 869
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v1

    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->prepareAcsChannelFreqRangesMhz(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;ILandroid/net/wifi/SoftApConfiguration;)V

    :cond_3e
    return-object v0
.end method

.method private prepareIfaceParamsV1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;
    .registers 9

    .line 878
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;-><init>()V

    .line 880
    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    .line 882
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 883
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-nez v1, :cond_13

    return-object v0

    :cond_13
    const/4 v1, 0x0

    move v2, v1

    .line 886
    :goto_15
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v3

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_7c

    .line 887
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;-><init>()V

    .line 890
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v4

    iput v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

    .line 892
    iget-object v4, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v4}, Lcom/android/server/wifi/util/ApConfigUtil;->isAcsSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v4

    if-eqz v4, :cond_3c

    iget v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

    if-nez v4, :cond_3c

    const/4 v4, 0x1

    goto :goto_3d

    :cond_3c
    move v4, v1

    :goto_3d
    iput-boolean v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    .line 895
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    invoke-static {v5}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHalBandMask(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    .line 896
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    iget v4, v4, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    iput v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->bandMask:I

    .line 898
    iget-boolean v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    if-eqz v4, :cond_76

    .line 899
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    iget-object v5, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mContext:Landroid/net/wifi/WifiContext;

    .line 898
    invoke-static {v4, v5, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->isSendFreqRangesNeeded(ILandroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;)Z

    move-result v4

    if-eqz v4, :cond_76

    .line 900
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    .line 901
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    .line 900
    invoke-direct {p0, v4, v5, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->prepareAcsChannelFreqRangesMhz(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;ILandroid/net/wifi/SoftApConfiguration;)V

    .line 903
    :cond_76
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 905
    :cond_7c
    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

    return-object v0
.end method

.method private prepareNetworkParamsV1_2(Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;
    .registers 6

    .line 911
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;-><init>()V

    .line 913
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->ssid:Ljava/util/ArrayList;

    .line 914
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v2

    .line 913
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 915
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result v2

    iput-boolean v2, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->isHidden:Z

    .line 916
    invoke-static {p1}, Lcom/android/server/wifi/HostapdHalHidlImp;->getEncryptionType(Landroid/net/wifi/SoftApConfiguration;)I

    move-result v1

    .line 917
    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->encryptionType:I

    .line 918
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    if-eqz v2, :cond_33

    .line 919
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v2

    goto :goto_34

    :cond_33
    move-object v2, v3

    :goto_34
    iput-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->passphrase:Ljava/lang/String;

    const/4 v2, 0x4

    if-eq v1, v2, :cond_4e

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3d

    goto :goto_4e

    .line 931
    :cond_3d
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    iput v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->encryptionType:I

    .line 932
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4b

    .line 933
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v3

    :cond_4b
    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->pskPassphrase:Ljava/lang/String;

    return-object v0

    .line 924
    :cond_4e
    :goto_4e
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_2()Z

    move-result p0

    if-nez p0, :cond_69

    .line 926
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported Configuration found: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HostapdHalHidlImp"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_69
    return-object v0
.end method

.method private registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;)Z
    .registers 6

    .line 319
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 320
    :try_start_3
    const-string v1, "registerCallback_1_1"

    .line 321
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 322
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_28

    .line 325
    :cond_10
    :try_start_10
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;

    move-result-object v2
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_14} :catch_22
    .catchall {:try_start_10 .. :try_end_14} :catchall_e

    if-nez v2, :cond_18

    .line 326
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_e

    return v3

    .line 327
    :cond_18
    :try_start_18
    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    move-result-object p1

    .line 328
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_20} :catch_22
    .catchall {:try_start_18 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0

    return p0

    :catch_22
    move-exception p1

    .line 330
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 331
    monitor-exit v0

    return v3

    .line 333
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_20 .. :try_end_29} :catchall_e

    throw p0
.end method

.method private registerCallback_1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;)Z
    .registers 6

    .line 338
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 339
    :try_start_3
    const-string v1, "registerCallback_1_3"

    .line 340
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 341
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_28

    .line 344
    :cond_10
    :try_start_10
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockableV1_3()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;

    move-result-object v2
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_14} :catch_22
    .catchall {:try_start_10 .. :try_end_14} :catchall_e

    if-nez v2, :cond_18

    .line 345
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_e

    return v3

    .line 347
    :cond_18
    :try_start_18
    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;->registerCallback_1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    move-result-object p1

    .line 348
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkStatusAndLogFailure12(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_20} :catch_22
    .catchall {:try_start_18 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0

    return p0

    :catch_22
    move-exception p1

    .line 350
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 351
    monitor-exit v0

    return v3

    .line 353
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_20 .. :try_end_29} :catchall_e

    throw p0
.end method

.method public static serviceDeclared()Z
    .registers 4

    const/4 v0, 0x0

    .line 726
    :try_start_1
    invoke-static {}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getService()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v1

    .line 727
    const-string v2, "android.hardware.wifi.hostapd@1.0::IHostapd"

    .line 728
    const-string v3, "default"

    invoke-interface {v1, v2, v3}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getTransport(Ljava/lang/String;Ljava/lang/String;)B

    move-result v1
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_d} :catch_11

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 734
    :catch_11
    const-string v1, "HostapdHalHidlImp"

    const-string v2, "Unable to check for existence of HIDL service."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private setDebugParams()Z
    .registers 5

    .line 1321
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1323
    :try_start_3
    const-string v1, "setDebugParams"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_41

    .line 1324
    :cond_10
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_2()Z

    move-result v1
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    if-eqz v1, :cond_38

    .line 1327
    :try_start_16
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockableV1_2()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;

    move-result-object v1
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1a} :catch_31
    .catchall {:try_start_16 .. :try_end_1a} :catchall_e

    if-nez v1, :cond_1e

    .line 1328
    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_e

    return v2

    .line 1330
    :cond_1e
    :try_start_1e
    iget-boolean v3, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseHalLoggingEnabled:Z

    if-eqz v3, :cond_24

    const/4 v3, 0x2

    goto :goto_25

    :cond_24
    const/4 v3, 0x3

    :goto_25
    invoke-interface {v1, v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;->setDebugParams(I)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    move-result-object v1

    .line 1333
    const-string v3, "setDebugParams"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkStatusAndLogFailure12(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_2f} :catch_31
    .catchall {:try_start_1e .. :try_end_2f} :catchall_e

    :try_start_2f
    monitor-exit v0

    return p0

    :catch_31
    move-exception v1

    .line 1335
    const-string v3, "setDebugParams"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    goto :goto_3f

    .line 1338
    :cond_38
    const-string p0, "HostapdHalHidlImp"

    const-string v1, "HIDL doesn\'t support setDebugParams"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1340
    :goto_3f
    monitor-exit v0

    return v2

    .line 1341
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_2f .. :try_end_42} :catchall_e

    throw p0
.end method

.method private toAcsChannelRanges(Ljava/lang/String;)Ljava/util/List;
    .registers 11

    .line 1007
    const-string p0, "-"

    const-string v0, "HostapdHalHidlImp"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1010
    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v4, v2, :cond_a5

    aget-object v5, p1, v4

    .line 1011
    new-instance v6, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;

    invoke-direct {v6}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;-><init>()V

    .line 1014
    :try_start_1b
    invoke-virtual {v5, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7a

    .line 1015
    invoke-virtual {v5, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1016
    array-length v7, v5

    const/4 v8, 0x2

    if-eq v7, v8, :cond_41

    .line 1017
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unrecognized channel range, length is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a1

    :catch_3f
    move-exception v5

    goto :goto_90

    .line 1020
    :cond_41
    aget-object v7, v5, v3

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x1

    .line 1021
    aget-object v5, v5, v8

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-le v7, v5, :cond_75

    .line 1023
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid channel range, from "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a1

    .line 1026
    :cond_75
    iput v7, v6, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;->start:I

    .line 1027
    iput v5, v6, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;->end:I

    goto :goto_8c

    .line 1028
    :cond_7a
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_8c

    .line 1029
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v6, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;->start:I

    .line 1030
    iput v5, v6, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;->end:I
    :try_end_8c
    .catch Ljava/lang/NumberFormatException; {:try_start_1b .. :try_end_8c} :catch_3f

    .line 1037
    :cond_8c
    :goto_8c
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    .line 1034
    :goto_90
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Malformed channel value detected: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_a1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_12

    :cond_a5
    return-object v1
.end method

.method private toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;
    .registers 9

    .line 1068
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1071
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v1

    const-string v2, "HostapdHalHidlImp"

    if-eqz v1, :cond_9b

    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isMultiband(I)Z

    move-result v1

    if-eqz v1, :cond_15

    goto/16 :goto_9b

    :cond_15
    const/4 v1, 0x1

    if-eq p1, v1, :cond_33

    const/4 v3, 0x2

    if-eq p1, v3, :cond_29

    const/4 v3, 0x4

    if-eq p1, v3, :cond_1f

    return-object v0

    .line 1087
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f080010

    invoke-virtual {p0, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_3c

    .line 1083
    :cond_29
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f08000e

    invoke-virtual {p0, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_3c

    .line 1079
    :cond_33
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f08000d

    invoke-virtual {p0, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 1095
    :goto_3c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_48

    .line 1096
    invoke-virtual {p2, p1}, Landroid/net/wifi/SoftApConfiguration;->getAllowedAcsChannels(I)[I

    move-result-object p2

    goto :goto_4a

    :cond_48
    new-array p2, v4, [I

    .line 1094
    :goto_4a
    invoke-static {p1, p0, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->collectAllowedAcsChannels(ILjava/lang/String;[I)Ljava/util/List;

    move-result-object p0

    .line 1097
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5a

    .line 1098
    const-string p0, "Empty list of allowed channels"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1101
    :cond_5a
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1108
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p2, -0x1

    const/4 v2, 0x0

    :goto_63
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_91

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v4, :cond_84

    add-int/lit8 v5, p2, 0x1

    if-ne v3, v5, :cond_7b

    :goto_79
    move p2, v3

    goto :goto_63

    .line 1117
    :cond_7b
    invoke-static {p2, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result p2

    iput p2, v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

    .line 1118
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1123
    :cond_84
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;-><init>()V

    .line 1124
    invoke-static {v3, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result p2

    iput p2, v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->start:I

    move v4, v1

    goto :goto_79

    .line 1130
    :cond_91
    invoke-static {p2, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result p0

    iput p0, v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

    .line 1131
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 1072
    :cond_9b
    :goto_9b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Invalid band : "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private updateIfaceParams_1_2FromResource(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;)V
    .registers 5

    .line 795
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v1}, Lcom/android/server/wifi/util/ApConfigUtil;->isIeee80211axSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    .line 796
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mContext:Landroid/net/wifi/WifiContext;

    .line 797
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable6GhzBand:Z

    .line 798
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02005d

    .line 799
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformer:Z

    .line 801
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02005c

    .line 802
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformee:Z

    .line 804
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02005b

    .line 805
    invoke-virtual {v1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeMultiUserBeamformer:Z

    .line 807
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02005e

    .line 808
    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    iput-boolean p0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeTargetWakeTime:Z

    return-void
.end method


# virtual methods
.method public addAccessPoint(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZZLjava/util/List;Ljava/lang/Runnable;)Z
    .registers 11

    .line 444
    const-string p4, "Unrecognized apBand: "

    iget-object p5, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter p5

    .line 446
    :try_start_5
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->prepareIfaceParamsV1_0(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    move-result-object v0

    .line 448
    invoke-direct {p0, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->prepareNetworkParamsV1_2(Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 449
    monitor-exit p5

    return v2

    :catchall_12
    move-exception p0

    goto/16 :goto_bb

    .line 450
    :cond_15
    const-string v3, "addAccessPoint"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1f

    monitor-exit p5
    :try_end_1e
    .catchall {:try_start_5 .. :try_end_1e} :catchall_12

    return v2

    .line 453
    :cond_1f
    :try_start_1f
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_1()Z

    move-result v3

    if-nez v3, :cond_39

    .line 455
    iget-object p3, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    invoke-interface {p3, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->addAccessPoint(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    move-result-object p3

    .line 456
    const-string v0, "addAccessPoint"

    invoke-direct {p0, p3, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;Ljava/lang/String;)Z

    move-result p3
    :try_end_33
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_33} :catch_a4
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_33} :catch_37
    .catchall {:try_start_1f .. :try_end_33} :catchall_12

    if-nez p3, :cond_95

    .line 457
    :try_start_35
    monitor-exit p5
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_12

    return v2

    :catch_37
    move-exception p1

    goto :goto_9d

    .line 461
    :cond_39
    :try_start_39
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->prepareIfaceParamsV1_1(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    move-result-object v0

    .line 462
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_2()Z

    move-result v3

    if-nez v3, :cond_5b

    .line 465
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;

    move-result-object p3
    :try_end_47
    .catch Ljava/lang/IllegalArgumentException; {:try_start_39 .. :try_end_47} :catch_a4
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_47} :catch_37
    .catchall {:try_start_39 .. :try_end_47} :catchall_12

    if-nez p3, :cond_4b

    .line 466
    :try_start_49
    monitor-exit p5
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_12

    return v2

    .line 467
    :cond_4b
    :try_start_4b
    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    invoke-interface {p3, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;->addAccessPoint_1_1(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    move-result-object p3

    .line 469
    const-string v0, "addAccessPoint"

    invoke-direct {p0, p3, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;Ljava/lang/String;)Z

    move-result p3
    :try_end_57
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4b .. :try_end_57} :catch_a4
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_57} :catch_37
    .catchall {:try_start_4b .. :try_end_57} :catchall_12

    if-nez p3, :cond_95

    .line 470
    :try_start_59
    monitor-exit p5
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_12

    return v2

    .line 476
    :cond_5b
    :try_start_5b
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->prepareIfaceParamsV1_2(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    move-result-object v0

    .line 477
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_3()Z

    move-result v3

    if-nez v3, :cond_72

    .line 480
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockableV1_2()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;

    move-result-object p3
    :try_end_69
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5b .. :try_end_69} :catch_a4
    .catch Landroid/os/RemoteException; {:try_start_5b .. :try_end_69} :catch_37
    .catchall {:try_start_5b .. :try_end_69} :catchall_12

    if-nez p3, :cond_6d

    .line 481
    :try_start_6b
    monitor-exit p5
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_12

    return v2

    .line 482
    :cond_6d
    :try_start_6d
    invoke-interface {p3, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;->addAccessPoint_1_2(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    move-result-object p3

    goto :goto_8b

    .line 487
    :cond_72
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$NetworkParams;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$NetworkParams;-><init>()V

    .line 490
    iput-object v1, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$NetworkParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;

    .line 491
    iput-boolean p3, v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$NetworkParams;->isMetered:Z

    .line 493
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->prepareIfaceParamsV1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;

    move-result-object p3

    .line 495
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockableV1_3()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;

    move-result-object v0
    :try_end_83
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6d .. :try_end_83} :catch_a4
    .catch Landroid/os/RemoteException; {:try_start_6d .. :try_end_83} :catch_37
    .catchall {:try_start_6d .. :try_end_83} :catchall_12

    if-nez v0, :cond_87

    .line 496
    :try_start_85
    monitor-exit p5
    :try_end_86
    .catchall {:try_start_85 .. :try_end_86} :catchall_12

    return v2

    .line 497
    :cond_87
    :try_start_87
    invoke-interface {v0, p3, v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;->addAccessPoint_1_3(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    move-result-object p3

    .line 500
    :goto_8b
    const-string v0, "addAccessPoint"

    invoke-direct {p0, p3, v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkStatusAndLogFailure12(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;Ljava/lang/String;)Z

    move-result p3
    :try_end_91
    .catch Ljava/lang/IllegalArgumentException; {:try_start_87 .. :try_end_91} :catch_a4
    .catch Landroid/os/RemoteException; {:try_start_87 .. :try_end_91} :catch_37
    .catchall {:try_start_87 .. :try_end_91} :catchall_12

    if-nez p3, :cond_95

    .line 501
    :try_start_93
    monitor-exit p5
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_12

    return v2

    .line 506
    :cond_95
    :try_start_95
    iget-object p3, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    invoke-virtual {p3, p1, p6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_95 .. :try_end_9a} :catch_a4
    .catch Landroid/os/RemoteException; {:try_start_95 .. :try_end_9a} :catch_37
    .catchall {:try_start_95 .. :try_end_9a} :catchall_12

    const/4 p0, 0x1

    .line 507
    :try_start_9b
    monitor-exit p5

    return p0

    .line 512
    :goto_9d
    const-string p2, "addAccessPoint"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 513
    monitor-exit p5

    return v2

    .line 509
    :catch_a4
    const-string p0, "HostapdHalHidlImp"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    monitor-exit p5

    return v2

    .line 515
    :goto_bb
    monitor-exit p5
    :try_end_bc
    .catchall {:try_start_9b .. :try_end_bc} :catchall_12

    throw p0
.end method

.method public deregisterDeathHandler()Z
    .registers 4

    .line 617
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 618
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    if-nez v1, :cond_11

    .line 619
    const-string v1, "HostapdHalHidlImp"

    const-string v2, "No Death handler present"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_17

    :cond_11
    :goto_11
    const/4 v1, 0x0

    .line 621
    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    const/4 p0, 0x1

    .line 622
    monitor-exit v0

    return p0

    .line 623
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 1348
    const-string v0, "HIDL interface version: "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1349
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getVersion()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1350
    monitor-exit v1

    return-void

    :catchall_1a
    move-exception p0

    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 4

    .line 152
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 153
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseLoggingEnabled:Z

    .line 154
    iput-boolean p2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseHalLoggingEnabled:Z

    .line 155
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->setDebugParams()Z

    .line 156
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z
    .registers 11

    .line 555
    const-string v0, "Unknown disconnect reason code:"

    const-string v1, "Error when call forceClientDisconnect, status.code = "

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 557
    :try_start_7
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_2()Z

    move-result v3
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_16

    const/4 v4, 0x0

    if-eqz v3, :cond_5f

    .line 560
    :try_start_e
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockableV1_2()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;

    move-result-object v3
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_12} :catch_38
    .catchall {:try_start_e .. :try_end_12} :catchall_16

    if-nez v3, :cond_18

    .line 561
    :try_start_14
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_16

    return v4

    :catchall_16
    move-exception p0

    goto :goto_68

    .line 562
    :cond_18
    :try_start_18
    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz p3, :cond_3b

    if-eq p3, v6, :cond_3a

    if-ne p3, v5, :cond_26

    move v5, v6

    goto :goto_3b

    .line 575
    :cond_26
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_38
    move-exception p1

    goto :goto_59

    :cond_3a
    const/4 v5, 0x5

    .line 579
    :cond_3b
    :goto_3b
    invoke-interface {v3, p1, p2, v5}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;->forceClientDisconnect(Ljava/lang/String;[BS)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;

    move-result-object p1

    .line 581
    iget p2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->code:I
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_41} :catch_38
    .catchall {:try_start_18 .. :try_end_41} :catchall_16

    if-nez p2, :cond_45

    .line 582
    :try_start_43
    monitor-exit v2
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_16

    return v6

    .line 584
    :cond_45
    :try_start_45
    const-string p2, "HostapdHalHidlImp"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/HostapdStatus;->code:I

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_45 .. :try_end_58} :catch_38
    .catchall {:try_start_45 .. :try_end_58} :catchall_16

    goto :goto_66

    .line 587
    :goto_59
    :try_start_59
    const-string p2, "forceClientDisconnect"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    goto :goto_66

    .line 590
    :cond_5f
    const-string p0, "HostapdHalHidlImp"

    const-string p1, "HIDL doesn\'t support forceClientDisconnect"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 592
    :goto_66
    monitor-exit v2

    return v4

    .line 593
    :goto_68
    monitor-exit v2
    :try_end_69
    .catchall {:try_start_59 .. :try_end_69} :catchall_16

    throw p0
.end method

.method protected getHostapdMockable()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 749
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 750
    :try_start_3
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->getService()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    .line 751
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v0
.end method

.method protected getHostapdMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 757
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 759
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd;

    move-result-object p0
    :try_end_9
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_9} :catch_d
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    :try_start_9
    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    goto :goto_18

    :catch_d
    move-exception p0

    .line 761
    const-string v1, "HostapdHalHidlImp"

    const-string v2, "Failed to get IHostapd"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 762
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 764
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_b

    throw p0
.end method

.method protected getHostapdMockableV1_2()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 770
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 772
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd;

    move-result-object p0
    :try_end_9
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_9} :catch_d
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    :try_start_9
    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    goto :goto_18

    :catch_d
    move-exception p0

    .line 774
    const-string v1, "HostapdHalHidlImp"

    const-string v2, "Failed to get IHostapd"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 775
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 777
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_b

    throw p0
.end method

.method protected getHostapdMockableV1_3()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 783
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 785
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd;

    move-result-object p0
    :try_end_9
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_9} :catch_d
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    :try_start_9
    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    goto :goto_18

    :catch_d
    move-exception p0

    .line 787
    const-string v1, "HostapdHalHidlImp"

    const-string v2, "Failed to get IHostapd"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 788
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 790
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_b

    throw p0
.end method

.method protected getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 744
    invoke-static {}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getService()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object p0

    return-object p0
.end method

.method public initialize()Z
    .registers 10

    .line 257
    const-string v0, "Exception while trying to register a listener for IHostapd service: "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 258
    :try_start_5
    iget-boolean v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_13

    .line 259
    const-string v2, "HostapdHalHidlImp"

    const-string v3, "Registering IHostapd service ready callback."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    :catchall_11
    move-exception p0

    goto :goto_6e

    :cond_13
    :goto_13
    const/4 v2, 0x0

    .line 261
    iput-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    .line 262
    iget-object v3, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const/4 v4, 0x1

    if-eqz v3, :cond_1d

    .line 265
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_11

    return v4

    :cond_1d
    const/4 v3, 0x0

    .line 268
    :try_start_1e
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v5

    iput-object v5, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    if-nez v5, :cond_31

    .line 270
    const-string v4, "HostapdHalHidlImp"

    const-string v5, "Failed to get HIDL Service Manager"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_2d} :catch_2f
    .catchall {:try_start_1e .. :try_end_2d} :catchall_11

    .line 271
    :try_start_2d
    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_11

    return v3

    :catch_2f
    move-exception v4

    goto :goto_54

    .line 273
    :cond_31
    :try_start_31
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->linkToServiceManagerDeath()Z

    move-result v5
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_35} :catch_2f
    .catchall {:try_start_31 .. :try_end_35} :catchall_11

    if-nez v5, :cond_39

    .line 274
    :try_start_37
    monitor-exit v1
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_11

    return v3

    .line 278
    :cond_39
    :try_start_39
    iget-object v5, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const-string v6, "android.hardware.wifi.hostapd@1.0::IHostapd"

    const-string v7, ""

    iget-object v8, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    invoke-interface {v5, v6, v7, v8}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->registerForNotifications(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;)Z

    move-result v5

    if-nez v5, :cond_52

    .line 280
    const-string v4, "HostapdHalHidlImp"

    const-string v5, "Failed to register for notifications to android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iput-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    :try_end_50
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_50} :catch_2f
    .catchall {:try_start_39 .. :try_end_50} :catchall_11

    .line 283
    :try_start_50
    monitor-exit v1

    return v3

    .line 292
    :cond_52
    monitor-exit v1

    return v4

    .line 286
    :goto_54
    const-string v5, "HostapdHalHidlImp"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    iget-wide v4, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    invoke-direct {p0, v4, v5}, Lcom/android/server/wifi/HostapdHalHidlImp;->hostapdServiceDiedHandler(J)V

    .line 289
    iput-object v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    .line 290
    monitor-exit v1

    return v3

    .line 293
    :goto_6e
    monitor-exit v1
    :try_end_6f
    .catchall {:try_start_50 .. :try_end_6f} :catchall_11

    throw p0
.end method

.method public isApInfoCallbackSupported()Z
    .registers 2

    .line 245
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 246
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_3()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 247
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 2

    .line 657
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 658
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 659
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 647
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 649
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public mapHalBandwidthToSoftApInfo(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_1c

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0xa

    return p0

    :pswitch_8
    const/16 p0, 0x9

    return p0

    :pswitch_b
    const/16 p0, 0x8

    return p0

    :pswitch_e
    const/4 p0, 0x7

    return p0

    :pswitch_10
    const/4 p0, 0x6

    return p0

    :pswitch_12
    const/4 p0, 0x5

    return p0

    :pswitch_14
    const/4 p0, 0x4

    return p0

    :pswitch_16
    const/4 p0, 0x3

    return p0

    :pswitch_18
    const/4 p0, 0x2

    return p0

    :pswitch_1a
    const/4 p0, 0x1

    return p0

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public mapHalGenerationToWifiStandard(I)I
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_17

    const/4 v0, 0x4

    if-eq p1, p0, :cond_16

    const/4 p0, 0x2

    if-eq p1, p0, :cond_14

    const/4 p0, 0x3

    if-eq p1, p0, :cond_12

    if-eq p1, v0, :cond_10

    const/4 p0, 0x0

    return p0

    :cond_10
    const/4 p0, 0x7

    return p0

    :cond_12
    const/4 p0, 0x6

    return p0

    :cond_14
    const/4 p0, 0x5

    return p0

    :cond_16
    return v0

    :cond_17
    return p0
.end method

.method public registerApCallback(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)Z
    .registers 7

    .line 414
    const-string v0, "registerApCallback Successful in "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-nez p2, :cond_13

    .line 416
    :try_start_8
    const-string p0, "HostapdHalHidlImp"

    const-string p1, "registerApCallback called with a null callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    monitor-exit v1

    return v2

    :catchall_11
    move-exception p0

    goto :goto_3b

    .line 420
    :cond_13
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->isV1_3()Z

    move-result v3

    if-nez v3, :cond_22

    .line 421
    const-string p0, "HostapdHalHidlImp"

    const-string p1, "The current HAL doesn\'t support event callback."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    monitor-exit v1

    return v2

    .line 424
    :cond_22
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    const-string p0, "HostapdHalHidlImp"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 426
    monitor-exit v1

    return p0

    .line 427
    :goto_3b
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_8 .. :try_end_3c} :catchall_11

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;)Z
    .registers 5

    .line 602
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 603
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    if-eqz v1, :cond_11

    .line 604
    const-string v1, "HostapdHalHidlImp"

    const-string v2, "Death handler already present"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_16

    .line 606
    :cond_11
    :goto_11
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    const/4 p0, 0x1

    .line 607
    monitor-exit v0

    return p0

    .line 608
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    throw p0
.end method

.method public removeAccessPoint(Ljava/lang/String;)Z
    .registers 6

    .line 526
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 528
    :try_start_3
    const-string v1, "removeAccessPoint"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_35

    .line 530
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->removeAccessPoint(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;

    move-result-object v1

    .line 531
    const-string v3, "removeAccessPoint"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;Ljava/lang/String;)Z

    move-result v1
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_2d
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    if-nez v1, :cond_20

    .line 532
    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_e

    return v2

    .line 534
    :cond_20
    :try_start_20
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_2a} :catch_2d
    .catchall {:try_start_20 .. :try_end_2a} :catchall_e

    const/4 p0, 0x1

    .line 536
    :try_start_2b
    monitor-exit v0

    return p0

    :catch_2d
    move-exception p1

    .line 538
    const-string v1, "removeAccessPoint"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 539
    monitor-exit v0

    return v2

    .line 541
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_e

    throw p0
.end method

.method public startDaemon()Z
    .registers 6

    .line 669
    const-string v0, "Exception while trying to start hostapd: "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 672
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->getHostapdMockable()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_15
    .catch Ljava/util/NoSuchElementException; {:try_start_5 .. :try_end_8} :catch_b
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_12

    :catchall_9
    move-exception p0

    goto :goto_2f

    .line 680
    :catch_b
    :try_start_b
    const-string p0, "HostapdHalHidlImp"

    const-string v0, "Successfully triggered start of hostapd using HIDL"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 682
    :goto_12
    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :catch_15
    move-exception v2

    .line 674
    const-string v3, "HostapdHalHidlImp"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    iget-wide v2, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mDeathRecipientCookie:J

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/HostapdHalHidlImp;->hostapdServiceDiedHandler(J)V

    .line 677
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 683
    :goto_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_b .. :try_end_30} :catchall_9

    throw p0
.end method

.method public terminate()V
    .registers 6

    .line 691
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 693
    :try_start_3
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextLong()J

    move-result-wide v1

    .line 694
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 695
    new-instance v4, Lcom/android/server/wifi/HostapdHalHidlImp$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v2, v3}, Lcom/android/server/wifi/HostapdHalHidlImp$$ExternalSyntheticLambda0;-><init>(JLjava/util/concurrent/CountDownLatch;)V

    invoke-direct {p0, v4, v1, v2}, Lcom/android/server/wifi/HostapdHalHidlImp;->linkToHostapdDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    .line 702
    const-string v1, "terminate"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalHidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_24

    return-void

    :catchall_24
    move-exception p0

    goto :goto_4d

    .line 704
    :cond_26
    :try_start_26
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->terminate()V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2b} :catch_2c
    .catchall {:try_start_26 .. :try_end_2b} :catchall_24

    goto :goto_32

    :catch_2c
    move-exception v1

    .line 706
    :try_start_2d
    const-string v2, "terminate"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/HostapdHalHidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_2d .. :try_end_32} :catchall_24

    .line 711
    :goto_32
    :try_start_32
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x32

    invoke-virtual {v3, v1, v2, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_4b

    .line 712
    const-string p0, "HostapdHalHidlImp"

    const-string v1, "Timed out waiting for confirmation of hostapd death"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_43
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_43} :catch_44
    .catchall {:try_start_32 .. :try_end_43} :catchall_24

    goto :goto_4b

    .line 715
    :catch_44
    :try_start_44
    const-string p0, "HostapdHalHidlImp"

    const-string v1, "Failed to wait for hostapd death"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    :cond_4b
    :goto_4b
    monitor-exit v0

    return-void

    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_44 .. :try_end_4e} :catchall_24

    throw p0
.end method
