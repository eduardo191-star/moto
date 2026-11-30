.class public Lcom/android/ranging/rtt/backend/RttRanger;
.super Ljava/lang/Object;
.source "RttRanger.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "com.android.ranging.rtt.backend.RttRanger"


# instance fields
.field private mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private mBaseUpdateRateMs:I

.field private mCurrentUpdateRateMs:I

.field private final mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private mIsRunning:Z

.field private mLastRangingRequestTimestamp:Ljava/util/concurrent/atomic/AtomicLong;

.field private mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

.field private mRangingRequestDelay:I

.field private final mRangingResultCallback:Landroid/net/wifi/rtt/RangingResultCallback;

.field private mResponder:Landroid/net/wifi/rtt/ResponderConfig;

.field private mRttRangerListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

.field private final mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;


# direct methods
.method public static synthetic $r8$lambda$DIV_FVo65XnfVIc90EsUJIW8e7c(Lcom/android/ranging/rtt/backend/RttRanger;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRanger;->lambda$setPeriodicAlarm$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$WETw7JsL-62eaFbhahxY0ssaM3M(Lcom/android/ranging/rtt/backend/RttRanger;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRanger;->startRangingInternal()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentUpdateRateMs(Lcom/android/ranging/rtt/backend/RttRanger;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mCurrentUpdateRateMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsRunning(Lcom/android/ranging/rtt/backend/RttRanger;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mIsRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastRangingRequestTimestamp(Lcom/android/ranging/rtt/backend/RttRanger;)Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mLastRangingRequestTimestamp:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingRequestDelay(Lcom/android/ranging/rtt/backend/RttRanger;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRangingRequestDelay:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttRangerListener(Lcom/android/ranging/rtt/backend/RttRanger;)Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRttRangerListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msetPeriodicAlarm(Lcom/android/ranging/rtt/backend/RttRanger;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/rtt/backend/RttRanger;->setPeriodicAlarm(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/ranging/rtt/backend/RttRanger;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/rtt/WifiRttManager;Ljava/util/concurrent/Executor;Landroid/content/Context;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;)V
    .registers 6

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x200

    .line 54
    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mBaseUpdateRateMs:I

    .line 55
    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mCurrentUpdateRateMs:I

    const/16 v0, 0x1f4

    .line 57
    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRangingRequestDelay:I

    .line 164
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRanger$1;

    invoke-direct {v0, p0}, Lcom/android/ranging/rtt/backend/RttRanger$1;-><init>(Lcom/android/ranging/rtt/backend/RttRanger;)V

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRangingResultCallback:Landroid/net/wifi/rtt/RangingResultCallback;

    .line 62
    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mExecutor:Ljava/util/concurrent/Executor;

    .line 63
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    .line 64
    iput-object p4, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    .line 65
    const-class p1, Landroid/app/AlarmManager;

    invoke-virtual {p3, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmManager:Landroid/app/AlarmManager;

    .line 66
    new-instance p2, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p3

    invoke-direct {p2, p3, p4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mLastRangingRequestTimestamp:Ljava/util/concurrent/atomic/AtomicLong;

    .line 67
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic lambda$setPeriodicAlarm$0()V
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/ranging/rtt/backend/RttRanger$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/ranging/rtt/backend/RttRanger$$ExternalSyntheticLambda1;-><init>(Lcom/android/ranging/rtt/backend/RttRanger;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setPeriodicAlarm(J)V
    .registers 11

    .line 132
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-eqz v0, :cond_9

    .line 133
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-virtual {v1, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    :cond_9
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_13

    .line 136
    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRanger;->startRangingInternal()V

    return-void

    .line 139
    :cond_13
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRanger$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/ranging/rtt/backend/RttRanger$$ExternalSyntheticLambda0;-><init>(Lcom/android/ranging/rtt/backend/RttRanger;)V

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 142
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmManager:Landroid/app/AlarmManager;

    .line 144
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long v3, v2, p1

    iget-object v6, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    const/4 v7, 0x0

    const/4 v2, 0x2

    .line 142
    const-string v5, "RttRangingInterval"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method private startRangingInternal()V
    .registers 4

    .line 107
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {v0}, Landroid/net/wifi/rtt/WifiRttManager;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_24

    .line 108
    sget-object v0, Lcom/android/ranging/rtt/backend/RttRanger;->TAG:Ljava/lang/String;

    const-string v1, "WifiRttManager is not available"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRanger;->stopRanging()V

    .line 110
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    .line 115
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRttRangerListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    if-eq v0, v1, :cond_1f

    const/4 v0, 0x2

    .line 111
    invoke-interface {p0, v0}, Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;->onRangingFailure(I)V

    return-void

    :cond_1f
    const/4 v0, 0x6

    .line 115
    invoke-interface {p0, v0}, Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;->onRangingFailure(I)V

    return-void

    .line 119
    :cond_24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mLastRangingRequestTimestamp:Ljava/util/concurrent/atomic/AtomicLong;

    .line 120
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-ne v0, v1, :cond_45

    .line 122
    new-instance v0, Landroid/net/wifi/rtt/RangingRequest$Builder;

    invoke-direct {v0}, Landroid/net/wifi/rtt/RangingRequest$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mResponder:Landroid/net/wifi/rtt/ResponderConfig;

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingRequest$Builder;->addResponder(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/RangingRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/rtt/RangingRequest$Builder;->build()Landroid/net/wifi/rtt/RangingRequest;

    move-result-object v0

    goto :goto_54

    .line 124
    :cond_45
    new-instance v0, Landroid/net/wifi/rtt/RangingRequest$Builder;

    invoke-direct {v0}, Landroid/net/wifi/rtt/RangingRequest$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    invoke-virtual {v0, v1}, Landroid/net/wifi/rtt/RangingRequest$Builder;->addWifiAwarePeer(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/RangingRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/rtt/RangingRequest$Builder;->build()Landroid/net/wifi/rtt/RangingRequest;

    move-result-object v0

    .line 125
    :goto_54
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRangingResultCallback:Landroid/net/wifi/rtt/RangingResultCallback;

    invoke-virtual {v1, v0, v2, p0}, Landroid/net/wifi/rtt/WifiRttManager;->startRanging(Landroid/net/wifi/rtt/RangingRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/RangingResultCallback;)V

    return-void
.end method


# virtual methods
.method public reconfigureInterval(I)V
    .registers 3

    .line 103
    iget v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mBaseUpdateRateMs:I

    mul-int/2addr p1, v0

    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mCurrentUpdateRateMs:I

    return-void
.end method

.method public startRanging(Landroid/net/wifi/aware/PeerHandle;Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;II)V
    .registers 6

    .line 73
    iget-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mIsRunning:Z

    if-eqz v0, :cond_c

    .line 74
    sget-object p0, Lcom/android/ranging/rtt/backend/RttRanger;->TAG:Ljava/lang/String;

    const-string p1, "startRanging - already running"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mIsRunning:Z

    .line 78
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 79
    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRttRangerListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    .line 80
    iput p3, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mBaseUpdateRateMs:I

    .line 81
    iput p3, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mCurrentUpdateRateMs:I

    .line 82
    iput p4, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRangingRequestDelay:I

    int-to-long p1, p4

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/rtt/backend/RttRanger;->setPeriodicAlarm(J)V

    return-void
.end method

.method public startRangingToAp(Landroid/net/wifi/rtt/ResponderConfig;Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;II)V
    .registers 6

    .line 89
    iget-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mIsRunning:Z

    if-eqz v0, :cond_c

    .line 90
    sget-object p0, Lcom/android/ranging/rtt/backend/RttRanger;->TAG:Ljava/lang/String;

    const-string p1, "startRanging - already running"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    const/4 v0, 0x1

    .line 93
    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mIsRunning:Z

    .line 94
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mResponder:Landroid/net/wifi/rtt/ResponderConfig;

    .line 95
    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRttRangerListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    .line 96
    iput p3, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mBaseUpdateRateMs:I

    .line 97
    iput p3, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mCurrentUpdateRateMs:I

    .line 98
    iput p4, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mRangingRequestDelay:I

    int-to-long p1, p4

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/rtt/backend/RttRanger;->setPeriodicAlarm(J)V

    return-void
.end method

.method public stopRanging()V
    .registers 4

    const/4 v0, 0x0

    .line 152
    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mIsRunning:Z

    .line 153
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 154
    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-virtual {v2, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 155
    iput-object v1, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 159
    :cond_f
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    if-eqz p0, :cond_16

    .line 160
    invoke-virtual {p0, v1}, Landroid/net/wifi/rtt/WifiRttManager;->cancelRanging(Landroid/os/WorkSource;)V

    :cond_16
    return-void
.end method
