.class public Lcom/android/server/uwb/UwbSessionManager$UwbSession;
.super Ljava/lang/Object;
.source "UwbSessionManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;
.implements Ljava/io/Closeable;


# static fields
.field static final ALIRO_SESSION_PRIORITY:I = 0x50

.field static final BG_SESSION_PRIORITY:I = 0x28

.field static final CCC_SESSION_PRIORITY:I = 0x50

.field static final DEFAULT_SESSION_PRIORITY:I = 0x32

.field static final FG_SESSION_PRIORITY:I = 0x3c

.field public static final NON_PRIVILEGED_BG_APP_TIMER_TAG:Ljava/lang/String; = "UwbSessionNonPrivilegedBgAppError"

.field public static final RANGING_RESULT_ERROR_NO_TIMEOUT:J = 0x0L

.field static final SYSTEM_APP_SESSION_PRIORITY:I = 0x46


# instance fields
.field private mAcquiredDefaultPose:Z

.field public final mApiState:Ljava/util/concurrent/atomic/AtomicReference;

.field private final mAttributionSource:Landroid/content/AttributionSource;

.field public final mChannel:I

.field private final mChipId:Ljava/lang/String;

.field private final mControlees:Ljava/util/Map;

.field private final mControleesPendingDisconnection:Ljava/util/Set;

.field private mDataDeliveryPermissionCheckNeeded:Z

.field private mDataRepetitionCount:I

.field private mDataSndSequenceNumber:S

.field private mDeviceType:I

.field private mHasNonPrivilegedFgAppOrService:Z

.field private final mIBinder:Landroid/os/IBinder;

.field private final mIUwbRangingCallbacks:Landroid/uwb/IUwbRangingCallbacks;

.field private mLastSessionStatusNtfReasonCode:I

.field private mLinkLayerMode:I

.field private mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

.field private mMulticastListUpdateStatus:Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;

.field public mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

.field private mNeedsAppConfigUpdate:Z

.field private mNeedsQueryUwbsTimestamp:Z

.field private final mNonPrivilegedAppInAttributionSource:Landroid/content/AttributionSource;

.field private mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mOperationType:I

.field private mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

.field private mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

.field private final mProfileType:I

.field private final mProtocolName:Ljava/lang/String;

.field private mRangingErrorStreakTimeoutMs:J

.field private mRangingResultErrorStreakTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mRangingRoundUsage:I

.field private final mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

.field private mRfTestStartSessionParams:Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

.field private mScheduleMode:I

.field private final mSendDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mSessionHandle:Landroid/uwb/SessionHandle;

.field private final mSessionId:I

.field private mSessionPriorityOverride:Z

.field private mSessionState:I

.field private final mSessionType:B

.field private mStackSessionPriority:I

.field private final mWaitObj:Lcom/android/server/uwb/UwbSessionManager$WaitObj;

.field final synthetic this$0:Lcom/android/server/uwb/UwbSessionManager;


# direct methods
.method public static synthetic $r8$lambda$SCjWuFrcNytQRDTTNd4EP9UQlXQ(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->lambda$startNonPrivilegedBgAppTimerIfNotSet$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$fl0oO3CrfRnOrY-MAgNxlQqJAP4(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->lambda$startRangingResultErrorStreakTimerIfNotSet$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$yH91iNQt6VsmVkqjaE0YxOUwl_0(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->lambda$startRangingResultErrorStreakTimerIfNotSet$1(Landroid/uwb/UwbAddress;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmControlees(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmControleesPendingDisconnection(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControleesPendingDisconnection:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogicalLinksInfoMap(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProtocolName(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mProtocolName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingErrorStreakTimeoutMs(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionPriorityOverride(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionPriorityOverride:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbSessionManager;Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V
    .registers 14

    .line 3583
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 3497
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mAcquiredDefaultPose:Z

    .line 3504
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionPriorityOverride:Z

    .line 3505
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    .line 3506
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    .line 3523
    iput v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mOperationType:I

    .line 3525
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mHasNonPrivilegedFgAppOrService:Z

    const-wide/16 v1, 0x0

    .line 3526
    iput-wide v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    .line 3543
    iput v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLinkLayerMode:I

    const/4 v1, 0x1

    .line 3552
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataDeliveryPermissionCheckNeeded:Z

    const/4 v2, -0x1

    .line 3555
    iput v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLastSessionStatusNtfReasonCode:I

    const/4 v3, 0x0

    .line 3576
    iput-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRfTestStartSessionParams:Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    .line 3584
    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mAttributionSource:Landroid/content/AttributionSource;

    .line 3585
    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    .line 3586
    iput p4, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionId:I

    .line 3587
    iput-byte p5, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionType:B

    .line 3588
    iput-object p6, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mProtocolName:Ljava/lang/String;

    .line 3589
    iput-object p8, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mIUwbRangingCallbacks:Landroid/uwb/IUwbRangingCallbacks;

    .line 3590
    invoke-interface {p8}, Landroid/uwb/IUwbRangingCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object p3

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mIBinder:Landroid/os/IBinder;

    .line 3591
    iput v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionState:I

    .line 3592
    iput-object p7, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 3593
    new-instance p3, Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    invoke-direct {p3}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;-><init>()V

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mWaitObj:Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    .line 3594
    invoke-direct {p0, p6}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->convertProtolNameToProfileType(Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mProfileType:I

    .line 3595
    iput-object p9, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChipId:Ljava/lang/String;

    .line 3596
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p3

    .line 3597
    invoke-virtual {p3, p2}, Lcom/android/server/uwb/UwbInjector;->getAnyNonPrivilegedAppInAttributionSource(Landroid/content/AttributionSource;)Landroid/content/AttributionSource;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedAppInAttributionSource:Landroid/content/AttributionSource;

    .line 3598
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->calculateSessionPriority()I

    move-result p2

    iput p2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mStackSessionPriority:I

    .line 3599
    new-instance p2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    .line 3600
    invoke-static {}, Lcom/android/x/uwb/com/google/common/collect/Sets;->newConcurrentHashSet()Ljava/util/Set;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControleesPendingDisconnection:Ljava/util/Set;

    .line 3601
    new-instance p2, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object p3, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-direct {p2, p3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mApiState:Ljava/util/concurrent/atomic/AtomicReference;

    .line 3603
    instance-of p2, p7, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz p2, :cond_104

    .line 3604
    move-object p2, p7

    check-cast p2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 3606
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingRoundUsage()I

    move-result p3

    iput p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingRoundUsage:I

    .line 3609
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getFilterType()I

    move-result p3

    if-eq p3, v1, :cond_8b

    const/4 p4, 0x2

    if-eq p3, p4, :cond_83

    goto :goto_97

    .line 3615
    :cond_83
    new-instance p3, Lcom/android/uwb/fusion/pose/ApplicationPoseSource;

    invoke-direct {p3}, Lcom/android/uwb/fusion/pose/ApplicationPoseSource;-><init>()V

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    goto :goto_97

    .line 3611
    :cond_8b
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/server/uwb/UwbInjector;->acquirePoseSource()Lcom/android/uwb/fusion/pose/PoseSourceBase;

    move-result-object p3

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    .line 3612
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mAcquiredDefaultPose:Z

    .line 3619
    :goto_97
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object p3

    if-eqz p3, :cond_c4

    .line 3621
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_a5
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_c4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/uwb/UwbAddress;

    .line 3622
    iget-object p5, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    new-instance p6, Lcom/android/server/uwb/UwbControlee;

    .line 3623
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->createFilterEngine()Lcom/android/uwb/fusion/UwbFilterEngine;

    move-result-object p8

    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p9

    invoke-direct {p6, p4, p8, p9}, Lcom/android/server/uwb/UwbControlee;-><init>(Landroid/uwb/UwbAddress;Lcom/android/uwb/fusion/UwbFilterEngine;Lcom/android/server/uwb/UwbInjector;)V

    .line 3622
    invoke-interface {p5, p4, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a5

    .line 3627
    :cond_c4
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingErrorStreakTimeoutMs()J

    move-result-wide p3

    iput-wide p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    .line 3635
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionPriority()I

    move-result p1

    const/16 p3, 0x32

    if-eq p1, p3, :cond_db

    .line 3636
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionPriorityOverride:Z

    .line 3637
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionPriority()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mStackSessionPriority:I

    goto :goto_eb

    .line 3639
    :cond_db
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    iget p3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mStackSessionPriority:I

    invoke-virtual {p1, p3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 3640
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 3642
    :goto_eb
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDataRepetitionCount()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataRepetitionCount:I

    .line 3643
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDeviceType:I

    .line 3644
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getScheduledMode()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mScheduleMode:I

    .line 3645
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getLinkLayerMode()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLinkLayerMode:I

    goto :goto_10c

    .line 3647
    :cond_104
    iput v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingRoundUsage:I

    .line 3648
    iput v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataRepetitionCount:I

    .line 3649
    iput v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDeviceType:I

    .line 3650
    iput v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mScheduleMode:I

    .line 3653
    :goto_10c
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 3654
    iput-short v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataSndSequenceNumber:S

    .line 3655
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSendDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 3656
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

    .line 3657
    invoke-virtual {p0, p7}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChannelFromParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChannel:I

    .line 3658
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private clearReceivedDataInfo()V
    .registers 4

    .line 3772
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getRemoteMacAddressList()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 3773
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/SortedMap;

    .line 3774
    invoke-interface {v1}, Ljava/util/SortedMap;->clear()V

    goto :goto_8

    .line 3776
    :cond_23
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method private convertProtolNameToProfileType(Ljava/lang/String;)I
    .registers 2

    .line 4367
    const-string p0, "fira"

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 4369
    :cond_a
    const-string p0, "ccc"

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x2

    return p0

    .line 4371
    :cond_14
    const-string p0, "aliro"

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x4

    return p0

    :cond_1e
    const/4 p0, 0x3

    return p0
.end method

.method private getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J
    .registers 7

    .line 4029
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_e

    .line 4030
    move-object v0, p1

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getInitiationTime()J

    move-result-wide v3

    goto :goto_3f

    .line 4031
    :cond_e
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-eqz v0, :cond_1a

    .line 4032
    move-object v0, p1

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v3

    goto :goto_3f

    .line 4033
    :cond_1a
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    if-eqz v0, :cond_26

    .line 4034
    move-object v0, p1

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getInitiationTimeMs()J

    move-result-wide v3

    goto :goto_3f

    .line 4035
    :cond_26
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-eqz v0, :cond_32

    .line 4036
    move-object v0, p1

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v3

    goto :goto_3f

    .line 4037
    :cond_32
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    if-eqz v0, :cond_3e

    .line 4038
    move-object v0, p1

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getInitiationTimeMs()J

    move-result-wide v3

    goto :goto_3f

    :cond_3e
    move-wide v3, v1

    .line 4041
    :goto_3f
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    .line 4042
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChipId:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    if-eqz p0, :cond_7d

    .line 4044
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-nez v0, :cond_72

    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    if-eqz v0, :cond_5a

    goto :goto_72

    .line 4050
    :cond_5a
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-nez v0, :cond_62

    instance-of p1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    if-eqz p1, :cond_7d

    .line 4053
    :cond_62
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getAliroSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object p0

    if-eqz p0, :cond_7d

    cmp-long p1, v3, v1

    if-eqz p1, :cond_7d

    .line 4057
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->getMinUwbInitiationTimeMs()I

    move-result p0

    :goto_70
    int-to-long v1, p0

    goto :goto_7d

    .line 4046
    :cond_72
    :goto_72
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getCccSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object p0

    if-eqz p0, :cond_7d

    .line 4048
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->getMinUwbInitiationTimeMs()I

    move-result p0

    goto :goto_70

    :cond_7d
    :goto_7d
    cmp-long p0, v3, v1

    if-gez p0, :cond_99

    .line 4064
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 4063
    const-string p1, "Initiation time increased from %d to %d"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "UwbSessionManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-wide v1

    :cond_99
    return-wide v3
.end method

.method private synthetic lambda$startNonPrivilegedBgAppTimerIfNotSet$2()V
    .registers 4

    .line 4533
    const-string v0, "Non-privileged app in background for longer than timeout -  Stopping session"

    const-string v1, "UwbSessionManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4535
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_17

    .line 4536
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mstopRangingInternal(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;Z)V

    return-void

    .line 4538
    :cond_17
    const-string p0, "Session is not in an active state"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$startRangingResultErrorStreakTimerIfNotSet$0()V
    .registers 4

    .line 4414
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Continuous errors or no ranging results detected for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms. Stopping session"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbSessionManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4417
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2a

    .line 4418
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mstopRangingInternal(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;Z)V

    return-void

    .line 4420
    :cond_2a
    const-string p0, "Session is not in an active state"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$startRangingResultErrorStreakTimerIfNotSet$1(Landroid/uwb/UwbAddress;)V
    .registers 6

    .line 4461
    const-string v0, "UwbSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Continuous errors or no ranging results detected from controlee "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4465
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    monitor-enter v0

    .line 4466
    :try_start_25
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    .line 4467
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControleesPendingDisconnection:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x1

    if-ne v1, v2, :cond_37

    move v1, v2

    goto :goto_38

    :cond_37
    const/4 v1, 0x0

    .line 4468
    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_25 .. :try_end_39} :catchall_5d

    if-eqz v1, :cond_59

    .line 4470
    const-string p1, "UwbSessionManager"

    const-string v0, "Last controlee in session has disconnected, stopping session"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4471
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_51

    .line 4472
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-static {p1, p0, v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mstopRangingInternal(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;Z)V

    return-void

    .line 4474
    :cond_51
    const-string p0, "UwbSessionManager"

    const-string p1, "Session is not in an active state"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4477
    :cond_59
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeControleeDueToErrorStreakTimeout(Landroid/uwb/UwbAddress;)V

    return-void

    :catchall_5d
    move-exception p0

    .line 4468
    :try_start_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5d

    throw p0
.end method

.method private removeControleeDueToErrorStreakTimeout(Landroid/uwb/UwbAddress;)V
    .registers 6

    .line 4442
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    const/4 v2, 0x1

    .line 4444
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v1

    new-array v2, v2, [Landroid/uwb/UwbAddress;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 4445
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object p1

    filled-new-array {v3}, [I

    move-result-object v1

    .line 4446
    invoke-virtual {p1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionIdList([I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object p1

    .line 4447
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p1

    sget-object v1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->LOST_CONNECTION:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    .line 4442
    invoke-static {v0, p0, p1, v1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mreconfigureInternal(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I

    return-void
.end method

.method private startNonPrivilegedBgAppTimerIfNotSet()V
    .registers 9

    .line 4531
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-nez v0, :cond_2e

    .line 4532
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 4541
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmAlarmManager(Lcom/android/server/uwb/UwbSessionManager;)Landroid/app/AlarmManager;

    move-result-object v1

    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    .line 4542
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v2

    const-wide/32 v4, 0x1d4c0

    add-long v3, v2, v4

    iget-object v6, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmEventTask(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionManager$EventTask;

    move-result-object v7

    const/4 v2, 0x2

    .line 4541
    const-string v5, "UwbSessionNonPrivilegedBgAppError"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    :cond_2e
    return-void
.end method

.method private stopNonPrivilegedBgAppTimerIfSet()V
    .registers 3

    .line 4551
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-eqz v0, :cond_12

    .line 4552
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmAlarmManager(Lcom/android/server/uwb/UwbSessionManager;)Landroid/app/AlarmManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v0, 0x0

    .line 4553
    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedBgAppTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    :cond_12
    return-void
.end method


# virtual methods
.method public addControlee(Landroid/uwb/UwbAddress;)V
    .registers 6

    .line 3841
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    monitor-enter v0

    .line 3842
    :try_start_3
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 3843
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_25

    .line 3845
    :cond_f
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    new-instance v2, Lcom/android/server/uwb/UwbControlee;

    .line 3846
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->createFilterEngine()Lcom/android/uwb/fusion/UwbFilterEngine;

    move-result-object v3

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p0

    invoke-direct {v2, p1, v3, p0}, Lcom/android/server/uwb/UwbControlee;-><init>(Landroid/uwb/UwbAddress;Lcom/android/uwb/fusion/UwbFilterEngine;Lcom/android/server/uwb/UwbInjector;)V

    .line 3845
    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3847
    monitor-exit v0

    return-void

    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_d

    throw p0
.end method

.method public addLogicalLinkInfo(ILcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;)V
    .registers 3

    .line 3812
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addReceivedDataInfo(Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;)V
    .registers 7

    .line 3730
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    iget-wide v1, p1, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->address:J

    .line 3731
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 3730
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/SortedMap;

    if-nez v0, :cond_20

    .line 3733
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 3734
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    iget-wide v2, p1, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->address:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3740
    :cond_20
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p0

    .line 3741
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getRxDataMaxPacketsToStore()I

    move-result p0

    .line 3742
    invoke-interface {v0}, Ljava/util/SortedMap;->size()I

    move-result v1

    if-ge v1, p0, :cond_3e

    .line 3743
    iget-wide v1, p1, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->sequenceNum:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Ljava/util/SortedMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 3744
    :cond_3e
    invoke-interface {v0}, Ljava/util/SortedMap;->size()I

    move-result v1

    if-ne v1, p0, :cond_6a

    .line 3745
    invoke-interface {v0}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    .line 3746
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-wide v3, p1, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->sequenceNum:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_6a

    .line 3747
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/SortedMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6a

    .line 3748
    invoke-interface {v0, p0}, Ljava/util/SortedMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3749
    iget-wide v1, p1, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->sequenceNum:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Ljava/util/SortedMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6a
    return-void
.end method

.method public addSendDataInfo(JLcom/android/server/uwb/UwbSessionManager$SendDataInfo;)V
    .registers 4

    .line 3790
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSendDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public binderDied()V
    .registers 12

    .line 4656
    const-string v0, "binderDied : Fira/CCC/ALIRO Session counts currently are "

    const-string v1, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "binderDied : getSessionId is getSessionId() "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4658
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    monitor-enter v1

    .line 4659
    :try_start_1c
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/android/server/uwb/jni/NativeUwbManager;->deInitSession(ILjava/lang/String;)B

    move-result v2

    .line 4660
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v3

    invoke-virtual {v3, p0, v2}, Lcom/android/server/uwb/UwbMetrics;->logRangingCloseEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    if-nez v2, :cond_98

    .line 4662
    iget-object v4, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 4663
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v2

    int-to-long v6, v2

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v2, v2, Lcom/android/server/uwb/UwbSessionManager;->mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4664
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v5, p0

    .line 4662
    invoke-static/range {v4 .. v10}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$moemExtensionSessionStatusCb(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;JIII)V

    .line 4667
    iget-object p0, v5, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, v5}, Lcom/android/server/uwb/UwbSessionManager;->removeSession(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 4668
    const-string p0, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v5, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 4670
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager;->getFiraSessionCount()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v5, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 4671
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager;->getCccSessionCount()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v5, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 4672
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager;->getAliroSessionCount()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4668
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9f

    :catchall_95
    move-exception v0

    move-object p0, v0

    goto :goto_a1

    .line 4674
    :cond_98
    const-string p0, "UwbSessionManager"

    const-string v0, "binderDied : sessionDeinit Failure because of NativeSessionDeinit Error"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4678
    :goto_9f
    monitor-exit v1

    return-void

    :goto_a1
    monitor-exit v1
    :try_end_a2
    .catchall {:try_start_1c .. :try_end_a2} :catchall_95

    throw p0
.end method

.method public calculateSessionPriority()I
    .registers 4

    .line 3683
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mProtocolName:Ljava/lang/String;

    const-string v1, "aliro"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x50

    if-eqz v0, :cond_d

    return v1

    .line 3686
    :cond_d
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mProtocolName:Ljava/lang/String;

    const-string v2, "ccc"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    return v1

    .line 3689
    :cond_18
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedAppInAttributionSource:Landroid/content/AttributionSource;

    if-nez v0, :cond_1f

    const/16 p0, 0x46

    return p0

    .line 3692
    :cond_1f
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedAppInAttributionSource:Landroid/content/AttributionSource;

    .line 3693
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getUid()I

    move-result v1

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedAppInAttributionSource:Landroid/content/AttributionSource;

    .line 3694
    invoke-virtual {p0}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 3692
    invoke-virtual {v0, v1, p0}, Lcom/android/server/uwb/UwbInjector;->isForegroundAppOrService(ILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3a

    const/16 p0, 0x3c

    return p0

    :cond_3a
    const/16 p0, 0x28

    return p0
.end method

.method public close()V
    .registers 4

    .line 4685
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mAcquiredDefaultPose:Z

    if-eqz v0, :cond_40

    .line 4686
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    monitor-enter v0

    .line 4687
    :try_start_7
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbControlee;

    .line 4688
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbControlee;->close()V

    goto :goto_11

    :catchall_21
    move-exception p0

    goto :goto_3e

    .line 4690
    :cond_23
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopTimers()V

    .line 4691
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 4692
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControleesPendingDisconnection:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 4693
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_7 .. :try_end_31} :catchall_21

    const/4 v0, 0x0

    .line 4695
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mAcquiredDefaultPose:Z

    .line 4696
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->releasePoseSource()V

    goto :goto_40

    .line 4693
    :goto_3e
    :try_start_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_21

    throw p0

    .line 4699
    :cond_40
    :goto_40
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSendDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 4700
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 4701
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->clearReceivedDataInfo()V

    return-void
.end method

.method public computeAbsoluteInitiationTime(J)V
    .registers 9

    .line 4170
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    if-eqz v0, :cond_64

    .line 4171
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    const-wide/16 v2, 0x3e8

    if-eqz v1, :cond_26

    .line 4172
    move-object v1, v0

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 4173
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 4175
    invoke-direct {p0, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v4

    mul-long/2addr v4, v2

    add-long/2addr p1, v4

    .line 4174
    invoke-virtual {v0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAbsoluteInitiationTime(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 4176
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    goto :goto_61

    .line 4177
    :cond_26
    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-eqz v1, :cond_44

    .line 4178
    move-object v1, v0

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    .line 4179
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 4181
    invoke-direct {p0, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v4

    mul-long/2addr v4, v2

    add-long/2addr p1, v4

    .line 4180
    invoke-virtual {v0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object p1

    .line 4182
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    goto :goto_61

    .line 4183
    :cond_44
    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-eqz v1, :cond_61

    .line 4184
    move-object v1, v0

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    .line 4186
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 4188
    invoke-direct {p0, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v4

    mul-long/2addr v4, v2

    add-long/2addr p1, v4

    .line 4187
    invoke-virtual {v0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object p1

    .line 4189
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    :cond_61
    :goto_61
    const/4 p1, 0x1

    .line 4191
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    :cond_64
    return-void
.end method

.method public createFilterEngine()Lcom/android/uwb/fusion/UwbFilterEngine;
    .registers 3

    .line 4634
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz v1, :cond_10

    .line 4635
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 4636
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getFilterType()I

    move-result v0

    if-nez v0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 4641
    :cond_10
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbInjector;->createFilterEngine(Lcom/android/uwb/fusion/pose/PoseSourceBase;)Lcom/android/uwb/fusion/UwbFilterEngine;

    move-result-object p0

    return-object p0
.end method

.method public getAllReceivedDataInfo(J)Ljava/util/List;
    .registers 3

    .line 3760
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/SortedMap;

    if-nez p0, :cond_11

    .line 3763
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 3766
    :cond_11
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/SortedMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3767
    invoke-interface {p0}, Ljava/util/SortedMap;->clear()V

    return-object p1
.end method

.method public getAndIncrementDataSndSequenceNumber()S
    .registers 3

    .line 3783
    iget-short v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataSndSequenceNumber:S

    add-int/lit8 v1, v0, 0x1

    int-to-short v1, v1

    iput-short v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataSndSequenceNumber:S

    return v0
.end method

.method public getAnyNonPrivilegedAppInAttributionSource()Landroid/content/AttributionSource;
    .registers 1

    .line 3707
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedAppInAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method public getApiState()Ljava/util/concurrent/atomic/AtomicReference;
    .registers 1

    .line 4629
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mApiState:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method public getAttributionSource()Landroid/content/AttributionSource;
    .registers 1

    .line 3890
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method public getBinder()Landroid/os/IBinder;
    .registers 1

    .line 4390
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mIBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method public getChannelFromParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)I
    .registers 2

    .line 3662
    instance-of p0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz p0, :cond_b

    .line 3663
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getChannelNumber()I

    move-result p0

    return p0

    .line 3664
    :cond_b
    instance-of p0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-eqz p0, :cond_16

    .line 3665
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getChannel()I

    move-result p0

    return p0

    .line 3666
    :cond_16
    instance-of p0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-eqz p0, :cond_21

    .line 3667
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getChannel()I

    move-result p0

    return p0

    :cond_21
    const/16 p0, 0x9

    return p0
.end method

.method public getChipId()Ljava/lang/String;
    .registers 1

    .line 3906
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChipId:Ljava/lang/String;

    return-object p0
.end method

.method public getControlee(Landroid/uwb/UwbAddress;)Lcom/android/server/uwb/UwbControlee;
    .registers 6

    .line 3856
    const-string v0, "Failure to find controlee "

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    monitor-enter v1

    .line 3857
    :try_start_5
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 3858
    const-string p0, "UwbSessionManager"

    const-string p1, "Controlee list is null or empty"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 3859
    monitor-exit v1

    return-object p0

    :catchall_17
    move-exception p0

    goto :goto_36

    .line 3861
    :cond_19
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbControlee;

    if-nez p0, :cond_34

    .line 3863
    const-string v2, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3865
    :cond_34
    monitor-exit v1

    return-object p0

    .line 3866
    :goto_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_5 .. :try_end_37} :catchall_17

    throw p0
.end method

.method public getCurrentFiraRangingIntervalMs()I
    .registers 2

    .line 4295
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 4296
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingIntervalMs()I

    move-result v0

    .line 4297
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getBlockStrideLength()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    mul-int/2addr v0, p0

    return v0
.end method

.method public getDataRepetitionCount()I
    .registers 1

    .line 3918
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataRepetitionCount:I

    return p0
.end method

.method public getDeviceType()I
    .registers 1

    .line 3922
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDeviceType:I

    return p0
.end method

.method public getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;
    .registers 1

    .line 4305
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mIUwbRangingCallbacks:Landroid/uwb/IUwbRangingCallbacks;

    return-object p0
.end method

.method public getLastSessionStatusNtfReasonCode()I
    .registers 1

    .line 4616
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLastSessionStatusNtfReasonCode:I

    return p0
.end method

.method public getLinkLayerMode()I
    .registers 1

    .line 3930
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLinkLayerMode:I

    return p0
.end method

.method public getLogicalLinkInfo(I)Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;
    .registers 2

    .line 3832
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;

    return-object p0
.end method

.method public getMulticastListUpdateStatus()Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;
    .registers 1

    .line 4363
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastListUpdateStatus:Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;

    return-object p0
.end method

.method public getNeedsAppConfigUpdate()Z
    .registers 1

    .line 4333
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    return p0
.end method

.method public getOperationType()I
    .registers 1

    .line 4608
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mOperationType:I

    return p0
.end method

.method public getParallelSessionCount()I
    .registers 3

    .line 4383
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v0, v0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    .line 4386
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    if-eqz v0, :cond_15

    .line 4384
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionCount()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0

    .line 4386
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionCount()I

    move-result p0

    return p0
.end method

.method public getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;
    .registers 1

    .line 3914
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    return-object p0
.end method

.method public getProfileType()I
    .registers 1

    .line 4379
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mProfileType:I

    return p0
.end method

.method public getProtocolName()Ljava/lang/String;
    .registers 1

    .line 4301
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mProtocolName:Ljava/lang/String;

    return-object p0
.end method

.method public getRangingRoundUsage()I
    .registers 1

    .line 3902
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingRoundUsage:I

    return p0
.end method

.method public getRemoteMacAddressList()Ljava/util/Set;
    .registers 1

    .line 4346
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mReceivedDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getRfTestStartSessionParams()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;
    .registers 1

    .line 4317
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRfTestStartSessionParams:Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    return-object p0
.end method

.method public getScheduledMode()I
    .registers 1

    .line 3926
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mScheduleMode:I

    return p0
.end method

.method public getSendDataInfo(J)Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;
    .registers 3

    .line 3805
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSendDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;

    return-object p0
.end method

.method public getSessionHandle()Landroid/uwb/SessionHandle;
    .registers 1

    .line 3910
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    return-object p0
.end method

.method public getSessionId()I
    .registers 1

    .line 3894
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionId:I

    return p0
.end method

.method public getSessionState()I
    .registers 1

    .line 4309
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionState:I

    return p0
.end method

.method public getSessionType()B
    .registers 1

    .line 3898
    iget-byte p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionType:B

    return p0
.end method

.method public getStackSessionPriority()I
    .registers 1

    .line 4325
    iget p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mStackSessionPriority:I

    return p0
.end method

.method public getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;
    .registers 1

    .line 4394
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mWaitObj:Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    return-object p0
.end method

.method public hasNonPrivilegedApp()Z
    .registers 1

    .line 3715
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNonPrivilegedAppInAttributionSource:Landroid/content/AttributionSource;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public hasNonPrivilegedFgAppOrService()Z
    .registers 1

    .line 4398
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mHasNonPrivilegedFgAppOrService:Z

    return p0
.end method

.method public isDataDeliveryPermissionCheckNeeded()Z
    .registers 1

    .line 4350
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataDeliveryPermissionCheckNeeded:Z

    return p0
.end method

.method public reconfigureFiraSessionOnFgStateChange()V
    .registers 5

    .line 4570
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 4573
    iget-boolean v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mHasNonPrivilegedFgAppOrService:Z

    if-eqz v1, :cond_2a

    .line 4574
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 4575
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfConfig()I

    move-result v2

    .line 4576
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1a

    const/4 v3, 0x5

    if-ne v2, v3, :cond_2e

    .line 4580
    :cond_1a
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfProximityNear()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v2

    .line 4581
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfProximityFar()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto :goto_2e

    :cond_2a
    const/4 v1, 0x0

    .line 4584
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 4586
    :cond_2e
    :goto_2e
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object v0

    .line 4587
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    sget-object v3, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    invoke-static {v1, v2, v0, v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mreconfigureInternal(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I

    .line 4590
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isBackgroundRangingEnabled()Z

    move-result v0

    const-string v1, "UwbSessionManager"

    if-nez v0, :cond_5e

    .line 4591
    const-string v0, "reconfigureFiraSessionOnFgStateChange - System policy disallows for non fg 3p apps"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4596
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mHasNonPrivilegedFgAppOrService:Z

    if-nez v0, :cond_5a

    .line 4597
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->startNonPrivilegedBgAppTimerIfNotSet()V

    return-void

    .line 4599
    :cond_5a
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopNonPrivilegedBgAppTimerIfSet()V

    return-void

    .line 4602
    :cond_5e
    const-string p0, "reconfigureFiraSessionOnFgStateChange - System policy allows for non fg 3p apps"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeControlee(Landroid/uwb/UwbAddress;)V
    .registers 5

    .line 3875
    const-string v0, "Attempted to remove controlee with address "

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    monitor-enter v1

    .line 3876
    :try_start_5
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 3877
    const-string p0, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " that is not in the session."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3879
    monitor-exit v1

    return-void

    :catchall_25
    move-exception p0

    goto :goto_43

    .line 3881
    :cond_27
    const-string v0, "UwbSessionManager"

    const-string v2, "Removing controlee."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3882
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopRangingResultErrorStreakTimerIfSet(Landroid/uwb/UwbAddress;)V

    .line 3884
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbControlee;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbControlee;->close()V

    .line 3885
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControleesPendingDisconnection:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 3886
    monitor-exit v1

    return-void

    :goto_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_5 .. :try_end_44} :catchall_25

    throw p0
.end method

.method public removeLogicalLinkInfo(I)V
    .registers 4

    .line 3819
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "UwbSessionManager"

    if-eqz v0, :cond_29

    .line 3820
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLogicalLinksInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3821
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Removed LogicalLinkInfo for connectId: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3823
    :cond_29
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Attempted to remove non-existent connectId: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeSendDataInfo(J)V
    .registers 3

    .line 3797
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSendDataInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public resetAbsoluteInitiationTime()V
    .registers 5

    .line 4200
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    if-eqz v0, :cond_49

    .line 4201
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_1d

    .line 4204
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 4205
    invoke-virtual {v0, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAbsoluteInitiationTime(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 4206
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    goto :goto_46

    .line 4207
    :cond_1d
    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-eqz v1, :cond_32

    .line 4208
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 4209
    invoke-virtual {v0, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 4210
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    goto :goto_46

    .line 4211
    :cond_32
    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-eqz v1, :cond_46

    .line 4212
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 4213
    invoke-virtual {v0, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 4214
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    :cond_46
    :goto_46
    const/4 v0, 0x0

    .line 4216
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    :cond_49
    return-void
.end method

.method public resetNeedsAppConfigUpdate()V
    .registers 2

    const/4 v0, 0x0

    .line 4338
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    return-void
.end method

.method public setAbsoluteInitiationTimeIfNeeded()V
    .registers 3

    .line 4135
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    if-eqz v0, :cond_15

    .line 4139
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    .line 4140
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->queryUwbsTimestampMicros()J

    move-result-wide v0

    .line 4141
    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->computeAbsoluteInitiationTime(J)V

    :cond_15
    return-void
.end method

.method public setDataDeliveryPermissionCheckNeeded(Z)V
    .registers 2

    .line 4354
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataDeliveryPermissionCheckNeeded:Z

    return-void
.end method

.method public setHasNonPrivilegedFgAppOrService(Z)V
    .registers 2

    .line 4402
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mHasNonPrivilegedFgAppOrService:Z

    return-void
.end method

.method public setLastSessionStatusNtfReasonCode(I)V
    .registers 2

    .line 4620
    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mLastSessionStatusNtfReasonCode:I

    return-void
.end method

.method public setMulticastListUpdateStatus(Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;)V
    .registers 2

    .line 4359
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastListUpdateStatus:Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;

    return-void
.end method

.method public setNeedsQueryUwbsTimestamp(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V
    .registers 9

    .line 4079
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChipId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_ba

    .line 4080
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_2d

    .line 4081
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 4082
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-eqz p1, :cond_ba

    .line 4083
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getAbsoluteInitiationTime()J

    move-result-wide v0

    cmp-long p1, v0, v3

    if-nez p1, :cond_ba

    .line 4084
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    return-void

    .line 4086
    :cond_2d
    instance-of v0, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-eqz v0, :cond_73

    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    .line 4087
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    .line 4088
    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccAbsoluteUwbInitiationTimeEnabled()Z

    move-result v0

    if-eqz v0, :cond_73

    if-eqz p1, :cond_5c

    .line 4091
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    if-eqz v0, :cond_5c

    .line 4093
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    .line 4095
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_ba

    .line 4096
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v0

    cmp-long p1, v0, v3

    if-nez p1, :cond_ba

    .line 4097
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    return-void

    .line 4100
    :cond_5c
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    .line 4101
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_ba

    .line 4102
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v0

    cmp-long p1, v0, v3

    if-nez p1, :cond_ba

    .line 4103
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    return-void

    .line 4106
    :cond_73
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    instance-of v0, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    .line 4107
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    .line 4108
    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccAbsoluteUwbInitiationTimeEnabled()Z

    move-result v0

    if-eqz v0, :cond_ba

    if-eqz p1, :cond_a4

    .line 4111
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    if-eqz v0, :cond_a4

    .line 4113
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    .line 4115
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_ba

    .line 4116
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v0

    cmp-long p1, v0, v3

    if-nez p1, :cond_ba

    .line 4117
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    return-void

    .line 4120
    :cond_a4
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    .line 4122
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getEffectiveInitiationTimeMs(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)J

    move-result-wide v0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_ba

    .line 4123
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v0

    cmp-long p1, v0, v3

    if-nez p1, :cond_ba

    .line 4124
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    :cond_ba
    return-void
.end method

.method public setOperationType(I)V
    .registers 2

    .line 4612
    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mOperationType:I

    return-void
.end method

.method public setRfTestStartSessionParams(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;)V
    .registers 2

    .line 4321
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRfTestStartSessionParams:Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    return-void
.end method

.method public setSessionState(I)V
    .registers 2

    .line 4313
    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mSessionState:I

    return-void
.end method

.method public setStackSessionPriority(I)V
    .registers 2

    .line 4329
    iput p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mStackSessionPriority:I

    return-void
.end method

.method public startRangingResultErrorStreakTimerIfNotSet()V
    .registers 9

    .line 4412
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingResultErrorStreakTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-nez v0, :cond_47

    .line 4413
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingResultErrorStreakTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 4423
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Starting error timer for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbSessionManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4425
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmAlarmManager(Lcom/android/server/uwb/UwbSessionManager;)Landroid/app/AlarmManager;

    move-result-object v1

    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    .line 4426
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    add-long v3, v2, v4

    iget-object v6, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingResultErrorStreakTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmEventTask(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionManager$EventTask;

    move-result-object v7

    const/4 v2, 0x2

    .line 4425
    const-string v5, "UwbSessionRangingResultError"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    :cond_47
    return-void
.end method

.method public startRangingResultErrorStreakTimerIfNotSet(Landroid/uwb/UwbAddress;)V
    .registers 12

    .line 4460
    const-string v0, "Starting error timer for controlee "

    const-string v1, "Attempted to start error timer for controlee "

    new-instance v7, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V

    .line 4481
    iget-object v9, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    monitor-enter v9

    .line 4482
    :try_start_c
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 4483
    const-string p0, "UwbSessionManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " that is not in the session."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4485
    monitor-exit v9

    return-void

    :catchall_2c
    move-exception v0

    move-object p0, v0

    goto :goto_89

    .line 4487
    :cond_2f
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControleesPendingDisconnection:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_87

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

    .line 4488
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    goto :goto_87

    .line 4492
    :cond_40
    const-string v1, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4495
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

    invoke-interface {v0, p1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4496
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmAlarmManager(Lcom/android/server/uwb/UwbSessionManager;)Landroid/app/AlarmManager;

    move-result-object v2

    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p1

    .line 4497
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v3, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingErrorStreakTimeoutMs:J

    add-long v4, v0, v3

    const-string v6, "UwbSessionRangingResultError"

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmEventTask(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionManager$EventTask;

    move-result-object v8

    const/4 v3, 0x2

    .line 4496
    invoke-virtual/range {v2 .. v8}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    .line 4501
    monitor-exit v9

    return-void

    .line 4490
    :cond_87
    :goto_87
    monitor-exit v9

    return-void

    .line 4501
    :goto_89
    monitor-exit v9
    :try_end_8a
    .catchall {:try_start_c .. :try_end_8a} :catchall_2c

    throw p0
.end method

.method public stopRangingResultErrorStreakTimerIfSet()V
    .registers 3

    .line 4435
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingResultErrorStreakTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-eqz v0, :cond_12

    .line 4436
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmAlarmManager(Lcom/android/server/uwb/UwbSessionManager;)Landroid/app/AlarmManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingResultErrorStreakTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v0, 0x0

    .line 4437
    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mRangingResultErrorStreakTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    :cond_12
    return-void
.end method

.method public stopRangingResultErrorStreakTimerIfSet(Landroid/uwb/UwbAddress;)V
    .registers 5

    .line 4511
    const-string v0, "Attempted to stop error timer for controlee "

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    monitor-enter v1

    .line 4512
    :try_start_5
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mControlees:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 4513
    const-string p0, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "that is not in the session"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4515
    monitor-exit v1

    return-void

    :catchall_25
    move-exception p0

    goto :goto_49

    .line 4517
    :cond_27
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 4518
    monitor-exit v1

    return-void

    .line 4520
    :cond_31
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmAlarmManager(Lcom/android/server/uwb/UwbSessionManager;)Landroid/app/AlarmManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 4521
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4522
    monitor-exit v1

    return-void

    :goto_49
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_5 .. :try_end_4a} :catchall_25

    throw p0
.end method

.method public stopTimers()V
    .registers 3

    .line 4560
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopRangingResultErrorStreakTimerIfSet()V

    .line 4561
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mMulticastRangingErrorStreakTimerListeners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/uwb/UwbAddress;

    .line 4562
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopRangingResultErrorStreakTimerIfSet(Landroid/uwb/UwbAddress;)V

    goto :goto_d

    .line 4564
    :cond_1d
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopNonPrivilegedBgAppTimerIfSet()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 4715
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbSession: { Session Id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Handle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4716
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Protocol: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4717
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", State: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4718
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Data Send Sequence Number: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mDataSndSequenceNumber:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Params: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4720
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", AttributionSource: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4721
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateAliroParamsOnStart(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;)V
    .registers 9

    const/4 v0, 0x1

    if-eqz p1, :cond_5f

    .line 3935
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startRanging() - update RAN multiplier: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3936
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getRanMultiplier()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", stsIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3937
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getStsIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3935
    const-string v2, "UwbSessionManager"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3941
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    invoke-direct {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)V

    .line 3943
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getRanMultiplier()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v1

    .line 3944
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getStsIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v1

    .line 3946
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getInitiationTimeMs()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_4c

    .line 3948
    invoke-virtual {v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    .line 3950
    :cond_4c
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v2

    cmp-long p1, v2, v4

    if-eqz p1, :cond_57

    .line 3952
    invoke-virtual {v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    .line 3955
    :cond_57
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 3956
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    :cond_5f
    const/4 p1, 0x0

    .line 3959
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setNeedsQueryUwbsTimestamp(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    .line 3960
    iget-boolean p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    if-eqz p1, :cond_69

    .line 3961
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    :cond_69
    return-void
.end method

.method public updateCccParamsOnReconfigure(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;)V
    .registers 5

    .line 4262
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    invoke-direct {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)V

    .line 4264
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataNtfConfig()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_1a

    .line 4265
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataNtfConfig()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 4267
    :cond_1a
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataProximityNear()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 4269
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataProximityNear()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 4268
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 4271
    :cond_2b
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataProximityFar()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_3c

    .line 4273
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataProximityFar()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 4272
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 4275
    :cond_3c
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaAzimuthLower()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_4d

    .line 4277
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaAzimuthLower()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4276
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 4279
    :cond_4d
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaAzimuthUpper()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_5e

    .line 4281
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaAzimuthUpper()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4280
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 4283
    :cond_5e
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaElevationLower()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_6f

    .line 4285
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaElevationLower()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4284
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 4287
    :cond_6f
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaElevationUpper()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_80

    .line 4289
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaElevationUpper()Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4288
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 4291
    :cond_80
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    return-void
.end method

.method public updateCccParamsOnStart(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;)V
    .registers 9

    const/4 v0, 0x1

    if-eqz p1, :cond_5f

    .line 3967
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startRanging() - update RAN multiplier: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3968
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getRanMultiplier()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", stsIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3969
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getStsIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3967
    const-string v2, "UwbSessionManager"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3973
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    invoke-direct {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)V

    .line 3975
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getRanMultiplier()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v1

    .line 3976
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getStsIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v1

    .line 3978
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getInitiationTimeMs()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_4c

    .line 3980
    invoke-virtual {v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 3982
    :cond_4c
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v2

    cmp-long p1, v2, v4

    if-eqz p1, :cond_57

    .line 3984
    invoke-virtual {v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 3987
    :cond_57
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 3988
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    :cond_5f
    const/4 p1, 0x0

    .line 3991
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setNeedsQueryUwbsTimestamp(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    .line 3992
    iget-boolean p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    if-eqz p1, :cond_69

    .line 3993
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    :cond_69
    return-void
.end method

.method public updateFiraParamsForSessionTimeBase(I)V
    .registers 5

    .line 4150
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    instance-of v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz v1, :cond_33

    .line 4151
    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 4152
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_33

    .line 4154
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getReferenceTimeBase()I

    move-result v1

    invoke-static {v1, v2}, Lcom/android/server/uwb/util/UwbUtil;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 4156
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    .line 4157
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getReferenceTimeBase()I

    move-result v2

    .line 4158
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionOffsetInMicroSeconds()I

    move-result v0

    .line 4156
    invoke-virtual {v1, v2, p1, v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionTimeBase(III)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 4159
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    :cond_33
    return-void
.end method

.method public updateFiraParamsOnReconfigure(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;)V
    .registers 5

    .line 4223
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-direct {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V

    .line 4225
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getBlockStrideLength()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_1a

    .line 4226
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getBlockStrideLength()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setBlockStrideLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4228
    :cond_1a
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataNtfConfig()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 4229
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataNtfConfig()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4231
    :cond_2b
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataProximityNear()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_3c

    .line 4233
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataProximityNear()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 4232
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4235
    :cond_3c
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataProximityFar()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_4d

    .line 4237
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataProximityFar()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 4236
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4239
    :cond_4d
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaAzimuthLower()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_5e

    .line 4241
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaAzimuthLower()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4240
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4243
    :cond_5e
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaAzimuthUpper()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_6f

    .line 4245
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaAzimuthUpper()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4244
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4247
    :cond_6f
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaElevationLower()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_80

    .line 4249
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaElevationLower()Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4248
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4251
    :cond_80
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaElevationUpper()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_91

    .line 4253
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaElevationUpper()Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 4252
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 4255
    :cond_91
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    return-void
.end method

.method public updateFiraParamsOnStartIfChanged()V
    .registers 4

    .line 4003
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 4004
    iget v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mStackSessionPriority:I

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionPriority()I

    move-result v0

    const/4 v2, 0x1

    if-eq v1, v0, :cond_23

    .line 4005
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mStackSessionPriority:I

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 4006
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 4007
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    :cond_23
    const/4 v0, 0x0

    .line 4010
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setNeedsQueryUwbsTimestamp(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    .line 4011
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsQueryUwbsTimestamp:Z

    if-eqz v0, :cond_2d

    .line 4012
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mNeedsAppConfigUpdate:Z

    :cond_2d
    return-void
.end method

.method public updatePose(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;)V
    .registers 3

    .line 4646
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    instance-of v0, p0, Lcom/android/uwb/fusion/pose/ApplicationPoseSource;

    if-eqz v0, :cond_10

    .line 4647
    check-cast p0, Lcom/android/uwb/fusion/pose/ApplicationPoseSource;

    .line 4648
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;->getPoseInfo()[D

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/pose/ApplicationPoseSource;->applyPose([D)V

    return-void

    .line 4650
    :cond_10
    const-string p0, "Session not configured for application poses."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
