.class public Lcom/android/server/uwb/UwbSessionManager;
.super Ljava/lang/Object;
.source "UwbSessionManager.java"

# interfaces
.implements Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;
.implements Landroid/app/ActivityManager$OnUidImportanceListener;


# static fields
.field private static final DEFAULT_LOGICAL_LINK_VERSION:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public static final SESSION_CLOSE_LOGICAL_LINK:I = 0xf

.field public static final SESSION_CREATE_LOGICAL_LINK:I = 0xe

.field public static final SESSION_DATA_TRANSFER_PHASE_CONFIG:I = 0xb

.field public static final SESSION_DEINIT:I = 0x5

.field public static final SESSION_ON_DEINIT:I = 0x6

.field public static final SESSION_OPEN_RANGING:I = 0x1

.field public static final SESSION_RECONFIG_RANGING:I = 0x4

.field public static final SESSION_RF_TEST_CMD:I = 0xc

.field public static final SESSION_SEND_DATA:I = 0x7

.field public static final SESSION_SET_HUS_CONTROLEE_CONFIG:I = 0xa

.field public static final SESSION_SET_HUS_CONTROLLER_CONFIG:I = 0x9

.field public static final SESSION_START_RANGING:I = 0x2

.field public static final SESSION_STOP_RANGING:I = 0x3

.field public static final SESSION_STOP_RF_TEST_SESSION:I = 0xd

.field public static final SESSION_UPDATE_DT_TAG_RANGING_ROUNDS:I = 0x8


# instance fields
.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mAdvertiseManager:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

.field final mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

.field private final mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

.field private final mLooper:Landroid/os/Looper;

.field private final mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

.field final mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

.field final mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

.field final mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private final mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;


# direct methods
.method public static synthetic $r8$lambda$-EQ3nC8mu3jGKtSJ5JFvd_mi0Ss(Ljava/lang/String;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 2

    .line 1471
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmProtocolName(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$5ngg_Y-1jL-geBRmvCehsFtvsn0(ILcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 2

    .line 1268
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$68q7pCdIbWReMh64Fy7cNYvsB54(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->lambda$handleRangingRoundsUpdateDtTag$11(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GKbRIDdxvPIdvmadUv3sIJ4fhFs(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;IILjava/util/List;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/lang/Integer;
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/uwb/UwbSessionManager;->lambda$handleSetDataTransferPhaseConfig$14(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;IILjava/util/List;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$HpJvgwVr3rvCz26Cko_FsjyKpxk(Lcom/android/server/uwb/UwbSessionManager;ILcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->lambda$handleCloseLogicalLink$16(ILcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OTZwe4z3tX8LCv0eEhA4A4fdjLo(Ljava/util/Map$Entry;)Ljava/util/List;
    .registers 2

    .line 4758
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 4759
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda17;-><init>()V

    .line 4760
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 4761
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static synthetic $r8$lambda$QpPyCxmS1fmEpYe6Y-MHclysPeI(ILcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 2

    .line 1301
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmLogicalLinksInfoMap(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$YoyKovdC9fBF9tBenPnd-3FHiWc(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/UwbSessionManager;->lambda$processRangeData$7(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_8K9ml9TeBtaDbZkt8usuVKMquY(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->lambda$handleRfTestCommand$1(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$a5cbyr0yfx0CZzSvn16WOnRe2aQ(Ljava/lang/String;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 2

    .line 1522
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmProtocolName(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$any3Ey6eIgsrcimnq5TwklzPuII(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;II[B)Ljava/lang/Integer;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/UwbSessionManager;->lambda$handleSetHybridSessionControllerConfiguration$12(Lcom/android/server/uwb/UwbSessionManager$UwbSession;II[B)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gGj1HVxw5kZ8tkL2JKmG-Q44-04(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;IILjava/nio/ByteBuffer;)Ljava/lang/Integer;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/UwbSessionManager;->lambda$handleSetHybridSessionControleeConfiguration$13(Lcom/android/server/uwb/UwbSessionManager$UwbSession;IILjava/nio/ByteBuffer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kG1Bi2cXIdpQipQvhrCKBYcoqZs(Landroid/content/AttributionSource;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 2

    .line 1253
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$lJUTJqneUa6wVinbQac8iP-E1oI(Ljava/lang/Integer;)Ljava/util/List;
    .registers 1

    .line 2238
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$vhvD5byTByTgUZ2_KZGvgqLvsnw(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->lambda$handleStopRfTest$2(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vme56yg4_Y108RYUv_FI-YejClI(Lcom/android/server/uwb/UwbSessionManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->lambda$onUidImportance$0(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAlarmManager(Lcom/android/server/uwb/UwbSessionManager;)Landroid/app/AlarmManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mAlarmManager:Landroid/app/AlarmManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventTask(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionManager$EventTask;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUwbSession(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleCloseLogicalLink(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleCloseLogicalLink(Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleCreateLogicalLink(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleCreateLogicalLink(Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRangingRoundsUpdateDtTag(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleRangingRoundsUpdateDtTag(Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRfTestCommand(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleRfTestCommand(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSetDataTransferPhaseConfig(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleSetDataTransferPhaseConfig(Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSetHybridSessionControleeConfiguration(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleSetHybridSessionControleeConfiguration(Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSetHybridSessionControllerConfiguration(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleSetHybridSessionControllerConfiguration(Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleStopRfTest(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleStopRfTest(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misValidSendDataInfo(Lcom/android/server/uwb/UwbSessionManager;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/String;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/UwbSessionManager;->isValidSendDataInfo(ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misValidUwbSessionForApplicationDataTransfer(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isValidUwbSessionForApplicationDataTransfer(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$moemExtensionSessionStatusCb(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;JIII)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/uwb/UwbSessionManager;->oemExtensionSessionStatusCb(Lcom/android/server/uwb/UwbSessionManager$UwbSession;JIII)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreconfigureInternal(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/UwbSessionManager;->reconfigureInternal(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremoveAdvertiserData(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->removeAdvertiserData(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAppConfigurations(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->setAppConfigurations(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstopRangingInternal(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->stopRangingInternal(Landroid/uwb/SessionHandle;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetComputedMacAddress(Landroid/uwb/UwbAddress;)[B
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->getComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 181
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager;->DEFAULT_LOGICAL_LINK_VERSION:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/UwbConfigurationManager;Lcom/android/server/uwb/jni/NativeUwbManager;Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;Lcom/android/server/uwb/UwbSessionNotificationManager;Lcom/android/server/uwb/UwbInjector;Landroid/app/AlarmManager;Landroid/app/ActivityManager;Landroid/os/Looper;)V
    .registers 12

    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 219
    new-instance v0, Lcom/android/server/uwb/util/LruList;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/android/server/uwb/util/LruList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

    .line 220
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 222
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 241
    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 242
    invoke-virtual {p2, p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->setSessionListener(Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;)V

    .line 243
    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    .line 244
    iput-object p4, p0, Lcom/android/server/uwb/UwbSessionManager;->mAdvertiseManager:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    .line 245
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

    .line 246
    iput-object p5, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    .line 247
    iput-object p6, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 248
    iput-object p7, p0, Lcom/android/server/uwb/UwbSessionManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 249
    iput-object p8, p0, Lcom/android/server/uwb/UwbSessionManager;->mActivityManager:Landroid/app/ActivityManager;

    .line 250
    iput-object p9, p0, Lcom/android/server/uwb/UwbSessionManager;->mLooper:Landroid/os/Looper;

    .line 251
    new-instance p1, Lcom/android/server/uwb/UwbSessionManager$EventTask;

    invoke-direct {p1, p0, p9}, Lcom/android/server/uwb/UwbSessionManager$EventTask;-><init>(Lcom/android/server/uwb/UwbSessionManager;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    .line 252
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager;->registerUidImportanceTransitions()V

    return-void
.end method

.method private declared-synchronized deInitDueToLowPriority(Landroid/uwb/SessionHandle;)Z
    .registers 6

    const-string v0, "deInitDueToLowPriority() - sessionId: "

    const-string v1, "Session "

    monitor-enter p0

    .line 1021
    :try_start_5
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1022
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v3

    if-nez v3, :cond_2e

    .line 1023
    const-string p1, "UwbSessionManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " expected to exist but not found. Failed to de-initialize low priority session."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_2c

    .line 1025
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_2c
    move-exception p1

    goto :goto_52

    .line 1028
    :cond_2e
    :try_start_2e
    const-string v1, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionHandle: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/4 v1, 0x5

    const/16 v2, 0x14

    invoke-virtual {v0, v1, p1, v2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;I)V
    :try_end_4f
    .catchall {:try_start_2e .. :try_end_4f} :catchall_2c

    .line 1032
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :goto_52
    :try_start_52
    monitor-exit p0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_2c

    throw p1
.end method

.method private deInitRadarSessions()V
    .registers 5

    .line 965
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/uwb/SessionHandle;

    .line 966
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmProtocolName(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "radar"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 967
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbSessionManager;->deInitSession(Landroid/uwb/SessionHandle;)V

    goto :goto_a

    :cond_2e
    return-void
.end method

.method private decodeLogicalLinkGetParams(Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;)Landroid/uwb/LogicalLinkConnectionParams;
    .registers 7

    .line 3279
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->getControlField()I

    move-result v0

    .line 3280
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->getLogicalLinkCreationParams()[B

    move-result-object v1

    .line 3282
    new-instance v2, Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 3283
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->getStatus()I

    move-result p1

    invoke-direct {v2, p1, v0}, Landroid/uwb/LogicalLinkConnectionParams$Builder;-><init>(II)V

    .line 3285
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v1, 0x1

    const/4 v3, 0x2

    .line 3287
    invoke-direct {p0, v0, v1, p1, v3}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 3288
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    invoke-static {v4}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setMaxLinkLayerSduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 3291
    :cond_2e
    invoke-direct {p0, v0, v3, p1, v3}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 3292
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    invoke-static {v3}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setMaxLinkLayerPduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    :cond_3f
    const/4 v3, 0x4

    .line 3295
    invoke-direct {p0, v0, v3, p1, v1}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_51

    .line 3296
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-static {v3}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setTransmitWindowSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    :cond_51
    const/16 v3, 0x8

    .line 3299
    invoke-direct {p0, v0, v3, p1, v1}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_64

    .line 3300
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-static {v3}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setReceiveWindowSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    :cond_64
    const/16 v3, 0x10

    .line 3303
    invoke-direct {p0, v0, v3, p1, v1}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_77

    .line 3304
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-static {v3}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setRepeatCountMax(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    :cond_77
    const/16 v3, 0x20

    .line 3307
    invoke-direct {p0, v0, v3, p1, v1}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_8a

    .line 3308
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-static {v3}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setLinkTimeout(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    :cond_8a
    const/16 v3, 0x40

    .line 3311
    invoke-direct {p0, v0, v3, p1, v1}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_a2

    .line 3312
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit8 v4, v3, 0x7

    .line 3313
    invoke-virtual {v2, v4}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setDestinationPort(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    shr-int/lit8 v3, v3, 0x3

    and-int/lit8 v3, v3, 0x7

    .line 3314
    invoke-virtual {v2, v3}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setSourcePort(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    :cond_a2
    const/16 v3, 0x80

    .line 3317
    invoke-direct {p0, v0, v3, p1, v1}, Lcom/android/server/uwb/UwbSessionManager;->hasField(IILjava/nio/ByteBuffer;I)Z

    move-result p0

    if-eqz p0, :cond_b5

    .line 3318
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setMaxTransceiveSduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 3321
    :cond_b5
    invoke-virtual {v2}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->build()Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object p0

    return-object p0
.end method

.method private static getComputedMacAddress(Landroid/uwb/UwbAddress;)[B
    .registers 2

    .line 4769
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_f

    .line 4770
    invoke-virtual {p0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object p0

    return-object p0

    .line 4772
    :cond_f
    invoke-virtual {p0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method private getDeletedControleesNotPendingRemoval(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/List;
    .registers 8

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return-object p0

    .line 1600
    :cond_4
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getAction()Ljava/lang/Integer;

    move-result-object v0

    .line 1601
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getAddressList()[Landroid/uwb/UwbAddress;

    move-result-object p1

    if-eqz v0, :cond_68

    if-nez p1, :cond_11

    goto :goto_68

    .line 1605
    :cond_11
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_68

    .line 1606
    new-instance p0, Ljava/util/ArrayList;

    array-length v0, p1

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 1607
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmControlees(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    .line 1609
    :goto_24
    :try_start_24
    array-length v2, p1

    if-ge v1, v2, :cond_64

    .line 1610
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmControleesPendingDisconnection(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/Set;

    move-result-object v2

    aget-object v3, p1, v1

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_53

    .line 1611
    const-string v2, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Ignoring multicast list delete for peer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p1, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " that is already pending removal"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_61

    :catchall_51
    move-exception p0

    goto :goto_66

    .line 1614
    :cond_53
    aget-object v2, p1, v1

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1615
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmControleesPendingDisconnection(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/Set;

    move-result-object v2

    aget-object v3, p1, v1

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_61
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 1618
    :cond_64
    monitor-exit v0

    return-object p0

    :goto_66
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_24 .. :try_end_67} :catchall_51

    throw p0

    :cond_68
    :goto_68
    return-object p0
.end method

.method private getMaxMessageSize(Ljava/lang/String;)I
    .registers 2

    .line 3401
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 3402
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 3404
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 3405
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMaxMessageSize()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method private getProtocolSessionCount(Ljava/lang/String;)J
    .registers 3

    .line 1470
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1471
    invoke-interface {p0}, Ljava/util/stream/Stream;->count()J

    move-result-wide p0

    return-wide p0
.end method

.method private getUwbSession(Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;
    .registers 2

    .line 1279
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    return-object p0
.end method

.method private getValidMacAddressFromOwrAoaMeasurement(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)[B
    .registers 4

    .line 1379
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getMacAddress()[B

    move-result-object p0

    .line 1380
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getMacAddressMode()I

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_11

    .line 1381
    array-length p1, p0

    const/4 p2, 0x2

    if-ne p1, p2, :cond_10

    return-object p0

    :cond_10
    return-object v0

    .line 1382
    :cond_11
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getMacAddressMode()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1e

    .line 1383
    array-length p1, p0

    const/16 p2, 0x8

    if-ne p1, p2, :cond_1e

    return-object p0

    :cond_1e
    return-object v0
.end method

.method private handleCloseLogicalLink(Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;)V
    .registers 8

    .line 3233
    const-string v0, "UWB#handleCloseLogicalLink"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 3236
    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;->sessionHandle:Landroid/uwb/SessionHandle;

    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    .line 3237
    const-string v1, "UwbSessionManager"

    if-nez v0, :cond_23

    .line 3238
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Uwb session not found for session handle: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;->sessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3242
    :cond_23
    iget p1, p1, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;->connectId:I

    .line 3243
    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmLogicalLinksInfoMap(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_4b

    .line 3244
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "No logical link found with connectId: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3245
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, p1, v3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkClosureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;II)V

    return-void

    .line 3249
    :cond_4b
    new-instance v2, Ljava/util/concurrent/FutureTask;

    new-instance v4, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/uwb/UwbSessionManager;ILcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    invoke-direct {v2, v4}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 3254
    :try_start_55
    iget-object v4, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 v5, 0xbb8

    invoke-virtual {v4, v2, v5}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v2
    :try_end_5d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_55 .. :try_end_5d} :catch_60
    .catch Ljava/lang/InterruptedException; {:try_start_55 .. :try_end_5d} :catch_5e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_55 .. :try_end_5d} :catch_5e

    goto :goto_87

    :catch_5e
    move-exception v2

    goto :goto_62

    :catch_60
    move-exception v2

    goto :goto_75

    .line 3260
    :goto_62
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Exception while closing logical link for connectId: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_73
    move v2, v3

    goto :goto_87

    .line 3257
    :goto_75
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Closing logical link timed out for connectId: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_73

    :goto_87
    if-nez v2, :cond_9b

    .line 3265
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "handleCloseLogicalLink: Successfully initiated logical link close, connectId = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b9

    .line 3268
    :cond_9b
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to close logical link for connectId: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " with UCI status: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3270
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, p1, v3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkClosureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;II)V

    :goto_b9
    return-void
.end method

.method private handleCreateLogicalLink(Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;)V
    .registers 14

    .line 3175
    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 3176
    iget-object v1, p1, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->params:Landroid/uwb/LogicalLinkCreationParams;

    .line 3179
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    if-eqz v0, :cond_ab

    .line 3184
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getDeviceType()I

    move-result v2

    const-string v3, "UwbSessionManager"

    const/4 v4, 0x1

    if-eq v4, v2, :cond_1e

    .line 3185
    const-string p1, "Logical link creation rejected: UWBS is not in Controller role."

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3186
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, v1, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkCreationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void

    .line 3190
    :cond_1e
    invoke-virtual {v1}, Landroid/uwb/LogicalLinkCreationParams;->getLinkLayerModeSelector()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v7, v2

    .line 3191
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionType()B

    move-result v2

    if-eq v2, v4, :cond_2e

    const/4 v5, 0x5

    if-ne v2, v5, :cond_4c

    :cond_2e
    if-eqz v7, :cond_4c

    if-eq v7, v4, :cond_4c

    const/4 v5, 0x4

    if-eq v7, v5, :cond_4c

    .line 3198
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v5, "Invalid Link Layer Mode Selector for session type: "

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3199
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, v1, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkCreationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void

    .line 3203
    :cond_4c
    iget-object v5, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 3204
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v6

    .line 3206
    invoke-virtual {v1}, Landroid/uwb/LogicalLinkCreationParams;->getDestinationAddress()[B

    move-result-object v8

    .line 3207
    invoke-virtual {v1}, Landroid/uwb/LogicalLinkCreationParams;->getLogicalLinkClassLength()I

    move-result v2

    int-to-byte v9, v2

    .line 3208
    invoke-virtual {v1}, Landroid/uwb/LogicalLinkCreationParams;->getMaxSduSizeValue()I

    move-result v2

    int-to-byte v10, v2

    .line 3209
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v11

    .line 3203
    invoke-virtual/range {v5 .. v11}, Lcom/android/server/uwb/jni/NativeUwbManager;->createLogicalLink(IB[BBBLjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;

    move-result-object v2

    if-nez v2, :cond_75

    .line 3212
    const-string p1, "Logical link creation returned null response"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3213
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, v1, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkCreationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void

    .line 3217
    :cond_75
    invoke-virtual {v2}, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->getStatus()I

    move-result v5

    .line 3218
    invoke-virtual {v2}, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->getLogicalLinkConnectId()I

    move-result v2

    if-eqz v5, :cond_96

    .line 3221
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Logical link creation failed with UCI status: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3222
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, v1, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkCreationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void

    .line 3227
    :cond_96
    invoke-virtual {v0, v2, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->addLogicalLinkInfo(ILcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;)V

    .line 3228
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "handleCreateLogicalLink: Successfully initiated logical link creation, connectId = "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3181
    :cond_ab
    const-string p0, "UwbSession not found"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private handlePerControleeErrorStreakTimers(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 6

    .line 328
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getNoOfRangingMeasures()I

    move-result p0

    if-nez p0, :cond_a

    .line 330
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->startRangingResultErrorStreakTimerIfNotSet()V

    return-void

    .line 332
    :cond_a
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingTwoWayMeasures()[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

    move-result-object p0

    array-length p1, p0

    const/4 v0, 0x0

    :goto_10
    if-ge v0, p1, :cond_2f

    aget-object v1, p0, v0

    .line 333
    invoke-virtual {v1}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getMacAddress()[B

    move-result-object v2

    invoke-static {v2}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v2

    .line 334
    invoke-virtual {v1}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->isStatusCodeOk()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 335
    invoke-virtual {p2, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopRangingResultErrorStreakTimerIfSet(Landroid/uwb/UwbAddress;)V

    .line 336
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopRangingResultErrorStreakTimerIfSet()V

    goto :goto_2c

    .line 338
    :cond_29
    invoke-virtual {p2, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->startRangingResultErrorStreakTimerIfNotSet(Landroid/uwb/UwbAddress;)V

    :goto_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_2f
    return-void
.end method

.method private handlePerSessionErrorStreakTimer(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 3

    .line 346
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->hasAllRangingResultError(Lcom/android/server/uwb/data/UwbRangingData;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 347
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->startRangingResultErrorStreakTimerIfNotSet()V

    return-void

    .line 349
    :cond_a
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopRangingResultErrorStreakTimerIfSet()V

    return-void
.end method

.method private handleRangingResultErrorStreakTimers(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 7

    .line 355
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isRangingErrorStreakTimerEnabled()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmRangingErrorStreakTimeoutMs(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_17

    goto :goto_2b

    .line 361
    :cond_17
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_28

    .line 363
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getDeviceType()I

    move-result v0

    if-ne v0, v1, :cond_28

    .line 365
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->handlePerControleeErrorStreakTimers(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    .line 367
    :cond_28
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager;->handlePerSessionErrorStreakTimer(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    :cond_2b
    :goto_2b
    return-void
.end method

.method private handleRangingRoundsUpdateDtTag(Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;)V
    .registers 9

    .line 1856
    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1857
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v1

    .line 1858
    const-string v2, "UwbSessionManager"

    if-nez v1, :cond_10

    .line 1859
    const-string p0, "UwbSessionId not found"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1862
    :cond_10
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v1

    if-nez v1, :cond_20

    .line 1864
    const-string p0, "UwbSession not found"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1867
    :cond_20
    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;->params:Landroid/os/PersistableBundle;

    .line 1868
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object p1

    .line 1870
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->getSessionId()J

    move-result-wide v3

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v5, v0

    cmp-long v0, v3, v5

    if-nez v0, :cond_98

    .line 1874
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v3, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, v1, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V

    invoke-direct {v0, v3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 1887
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    .line 1888
    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 1890
    :try_start_48
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xbb8

    invoke-virtual {v0, v4, v5, v3}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;
    :try_end_52
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_48 .. :try_end_52} :catch_58
    .catch Ljava/lang/InterruptedException; {:try_start_48 .. :try_end_52} :catch_53
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_48 .. :try_end_52} :catch_53

    goto :goto_61

    :catch_53
    move-exception p1

    .line 1896
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_60

    .line 1893
    :catch_58
    const-string v0, "Failed to update ranging rounds for Dt tag - status : TIMEOUT"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1894
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :goto_60
    const/4 v0, 0x0

    :goto_61
    if-nez v0, :cond_6d

    .line 1900
    new-instance v0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;

    const/16 p1, 0x28

    const/4 v2, 0x0

    new-array v3, v2, [B

    invoke-direct {v0, p1, v2, v3}, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;-><init>(II[B)V

    .line 1905
    :cond_6d
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;

    invoke-direct {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;-><init>()V

    .line 1906
    invoke-virtual {v0}, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->getStatus()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;

    move-result-object p1

    .line 1907
    invoke-virtual {v0}, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->getNoOfRangingRounds()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->setNoOfRangingRounds(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;

    move-result-object p1

    .line 1908
    invoke-virtual {v0}, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->getRangingRoundIndexes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->setRangingRoundIndexes([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;

    move-result-object p1

    .line 1909
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;

    move-result-object p1

    .line 1910
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdateStatus;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    .line 1911
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v1, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingRoundsUpdateStatus(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/os/PersistableBundle;)V

    return-void

    .line 1871
    :cond_98
    const-string p0, "Wrong session ID"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private handleRfTestCommand(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 5

    .line 1081
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getRfTestStartSessionParams()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    move-result-object v0

    .line 1083
    new-instance v1, Ljava/util/concurrent/FutureTask;

    new-instance v2, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    invoke-direct {v1, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 1136
    :try_start_e
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I
    :try_end_15
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_e .. :try_end_15} :catch_1b
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_15} :catch_16
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 1142
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_28

    .line 1139
    :catch_1b
    const-string v0, "UwbSessionManager"

    const-string v1, "Failed to send RF command: TIMEOUT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1140
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :goto_28
    return-void
.end method

.method private handleSetDataTransferPhaseConfig(Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;)V
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 2097
    iget-object v2, v0, Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 2098
    invoke-virtual {v1, v2}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 2099
    invoke-direct {v1, v2}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v2

    .line 2101
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionType()B

    move-result v4

    .line 2102
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getDeviceType()I

    move-result v5

    .line 2103
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v6

    .line 2105
    const-string v10, "UwbSessionManager"

    const/4 v7, 0x1

    if-ne v7, v5, :cond_100

    const/4 v11, 0x2

    if-eq v4, v11, :cond_29

    const/4 v8, 0x4

    if-ne v4, v8, :cond_100

    :cond_29
    const/4 v8, 0x3

    if-eq v6, v8, :cond_30

    if-eq v6, v11, :cond_30

    goto/16 :goto_100

    .line 2118
    :cond_30
    iget-object v0, v0, Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;->params:Landroid/os/PersistableBundle;

    .line 2119
    invoke-static {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;

    move-result-object v4

    .line 2122
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->getDataTransferPhaseManagementList()Ljava/util/List;

    move-result-object v0

    .line 2123
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    .line 2125
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->getDataTransferControl()B

    move-result v5

    and-int/lit8 v8, v5, 0xf

    shr-int/2addr v8, v7

    int-to-byte v8, v8

    const/4 v9, 0x7

    const/4 v12, 0x0

    if-ne v8, v9, :cond_4c

    move v9, v7

    goto :goto_4d

    :cond_4c
    move v9, v12

    :goto_4d
    if-eqz v9, :cond_50

    goto :goto_52

    :cond_50
    shl-int v12, v7, v8

    .line 2130
    :goto_52
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    mul-int/2addr v12, v6

    .line 2131
    invoke-static {v12}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    sget-object v13, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 2132
    invoke-virtual {v8, v13}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v8

    move v13, v9

    .line 2133
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    and-int/lit8 v14, v5, 0x1

    if-nez v14, :cond_6d

    move v14, v11

    goto :goto_6f

    :cond_6d
    const/16 v14, 0x8

    .line 2138
    :goto_6f
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_73
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_aa

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;

    .line 2139
    invoke-virtual {v15}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->getUwbAddress()Landroid/uwb/UwbAddress;

    move-result-object v16

    if-nez v16, :cond_91

    .line 2141
    invoke-virtual/range {v16 .. v16}, Landroid/uwb/UwbAddress;->size()I

    move-result v11

    if-eq v11, v14, :cond_91

    .line 2142
    const-string v0, "handleSetDataTransferPhaseConfig: invalid mac address"

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2146
    :cond_91
    invoke-static/range {v16 .. v16}, Lcom/android/server/uwb/UwbSessionManager;->getComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v13, :cond_a1

    .line 2149
    invoke-virtual {v15}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->getSlotBitMap()[B

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2151
    :cond_a1
    invoke-virtual {v15}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->getStopDataTransfer()B

    move-result v11

    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v11, 0x2

    goto :goto_73

    :cond_aa
    if-nez v13, :cond_b9

    .line 2155
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    array-length v0, v0

    if-eq v0, v12, :cond_b9

    .line 2157
    const-string v0, "handleSetDataTransferPhaseConfig: slot bitmap buffer size mismatch"

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2161
    :cond_b9
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-eq v0, v6, :cond_c5

    .line 2162
    const-string v0, "handleSetDataTransferPhaseConfig: address list size mismatch"

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2167
    :cond_c5
    new-instance v11, Ljava/util/concurrent/FutureTask;

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;

    invoke-direct/range {v0 .. v9}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;IILjava/util/List;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    invoke-direct {v11, v0}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 2187
    :try_start_cf
    iget-object v0, v1, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 v3, 0xbb8

    invoke-virtual {v0, v11, v3}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v11
    :try_end_d7
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_cf .. :try_end_d7} :catch_ec
    .catch Ljava/lang/InterruptedException; {:try_start_cf .. :try_end_d7} :catch_d8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_cf .. :try_end_d7} :catch_d8

    goto :goto_f8

    :catch_d8
    move-exception v0

    .line 2193
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Exception while executing task "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x2

    goto :goto_f7

    .line 2190
    :catch_ec
    const-string v0, "Failed to set session data transfer phase config : TIMEOUT"

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2191
    iget-object v0, v1, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataTransferPhaseConfigFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :goto_f7
    move v11, v3

    :goto_f8
    if-eqz v11, :cond_ff

    .line 2197
    iget-object v0, v1, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {v0, v2, v11}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataTransferPhaseConfigFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :cond_ff
    return-void

    .line 2110
    :cond_100
    :goto_100
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "SetDataTransferPhaseConfig failed: session type:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " device type:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " sessionState:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2113
    iget-object v0, v1, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {v0, v2, v7}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataTransferPhaseConfigFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void
.end method

.method private handleSetHybridSessionControleeConfiguration(Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V
    .registers 12

    .line 2016
    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 2017
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v1

    const-string v2, "UwbSessionManager"

    if-nez v1, :cond_10

    .line 2018
    const-string p0, "handleSetHybridSessionControlleeConfiguration() - cannot find session"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2022
    :cond_10
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 2023
    invoke-virtual {p0, v6}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v5

    .line 2026
    invoke-virtual {v5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getDeviceType()I

    move-result v1

    .line 2027
    invoke-virtual {v5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getScheduledMode()I

    move-result v3

    .line 2028
    invoke-virtual {v5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionType()B

    move-result v4

    const/4 v9, 0x2

    if-nez v1, :cond_e0

    if-ne v9, v3, :cond_e0

    const/16 v7, -0x61

    if-eq v7, v4, :cond_33

    goto/16 :goto_e0

    .line 2040
    :cond_33
    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->params:Landroid/os/PersistableBundle;

    .line 2041
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;

    move-result-object p1

    .line 2042
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->getNumberOfPhases()I

    move-result v7

    .line 2044
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "handleSetHybridSessionControleeConfiguration() - sessionId: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", sessionHandle: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", numberOfPhases: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    mul-int/lit8 v0, v7, 0x4

    .line 2048
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 2050
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 2053
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->getPhaseList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_71
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;

    .line 2054
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;->getSessionHandle()I

    move-result v0

    .line 2055
    invoke-virtual {v5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v3

    .line 2054
    invoke-virtual {v1, v0, v3}, Lcom/android/server/uwb/jni/NativeUwbManager;->getSessionToken(ILjava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_71

    .line 2059
    :cond_8f
    new-instance p1, Ljava/util/concurrent/FutureTask;

    new-instance v3, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda15;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;IILjava/nio/ByteBuffer;)V

    invoke-direct {p1, v3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 2075
    :try_start_9a
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 v1, 0xbb8

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v9
    :try_end_a2
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_9a .. :try_end_a2} :catch_b7
    .catch Ljava/lang/InterruptedException; {:try_start_9a .. :try_end_a2} :catch_a3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_9a .. :try_end_a2} :catch_a3

    goto :goto_c1

    :catch_a3
    move-exception v0

    move-object p1, v0

    .line 2083
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception while executing task "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c1

    .line 2079
    :catch_b7
    const-string p1, "Failed to set session hybrid controlee config : TIMEOUT"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2080
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p1, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControleeConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :goto_c1
    if-nez v9, :cond_c9

    .line 2087
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControleeConfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    goto :goto_df

    .line 2090
    :cond_c9
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to configure controlee hybrid session - status : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2091
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControleeConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :goto_df
    return-void

    .line 2032
    :cond_e0
    :goto_e0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "handleSetHybridSessionControleeConfiguration() failed: device type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " schedule mode: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " sessionType: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2035
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControleeConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void
.end method

.method private handleSetHybridSessionControllerConfiguration(Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V
    .registers 12

    .line 1915
    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1916
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v1

    const-string v2, "UwbSessionManager"

    if-nez v1, :cond_10

    .line 1917
    const-string p0, "handleSetHybridSessionControllerConfiguration() - cannot find session"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1921
    :cond_10
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1922
    invoke-virtual {p0, v6}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v5

    .line 1925
    invoke-virtual {v5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getDeviceType()I

    move-result v1

    .line 1926
    invoke-virtual {v5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getScheduledMode()I

    move-result v3

    .line 1927
    invoke-virtual {v5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionType()B

    move-result v4

    const/4 v7, 0x1

    const/4 v9, 0x2

    if-ne v7, v1, :cond_120

    if-ne v9, v3, :cond_120

    const/16 v8, -0x61

    if-eq v8, v4, :cond_34

    goto/16 :goto_120

    .line 1939
    :cond_34
    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->params:Landroid/os/PersistableBundle;

    .line 1940
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;

    move-result-object p1

    move v1, v7

    .line 1941
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->getNumberOfPhases()I

    move-result v7

    .line 1943
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "handleSetHybridSessionControllerConfiguration() - sessionId: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", sessionHandle: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", numberOfPhases: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    mul-int/lit8 v0, v7, 0x11

    .line 1947
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1949
    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 1952
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->getPhaseList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_73
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;

    .line 1953
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getSessionId()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1954
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getStartSlotIndex()S

    move-result v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1955
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getEndSlotIndex()S

    move-result v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1957
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getMessageControl()B

    move-result v4

    .line 1958
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    and-int/2addr v4, v1

    int-to-byte v4, v4

    if-nez v4, :cond_a1

    move v4, v9

    goto :goto_a3

    :cond_a1
    const/16 v4, 0x8

    .line 1966
    :goto_a3
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getMacAddress()Landroid/uwb/UwbAddress;

    move-result-object v3

    if-eqz v3, :cond_b8

    .line 1967
    invoke-virtual {v3}, Landroid/uwb/UwbAddress;->size()I

    move-result v8

    if-eq v8, v4, :cond_b0

    goto :goto_b8

    .line 1974
    :cond_b0
    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->getComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_73

    .line 1968
    :cond_b8
    :goto_b8
    const-string p1, "handleSetHybridSessionControllerConfiguration() invalid UWB address"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1969
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControllerConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void

    .line 1977
    :cond_c3
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v8

    .line 1979
    new-instance p1, Ljava/util/concurrent/FutureTask;

    new-instance v3, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;II[B)V

    invoke-direct {p1, v3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 1994
    :try_start_da
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 v1, 0xbb8

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v9
    :try_end_e2
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_da .. :try_end_e2} :catch_f7
    .catch Ljava/lang/InterruptedException; {:try_start_da .. :try_end_e2} :catch_e3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_da .. :try_end_e2} :catch_e3

    goto :goto_101

    :catch_e3
    move-exception v0

    move-object p1, v0

    .line 2002
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception while executing task "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_101

    .line 1998
    :catch_f7
    const-string p1, "Failed to set session hybrid controller config : TIMEOUT"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1999
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p1, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControllerConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :goto_101
    if-nez v9, :cond_109

    .line 2006
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControllerConfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    goto :goto_11f

    .line 2009
    :cond_109
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to configure controller hybrid session - status : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2010
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControllerConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :goto_11f
    return-void

    .line 1931
    :cond_120
    :goto_120
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "SetHybridSessionControllerConfiguration() failed: device type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " schedule mode: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " sessionType: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1934
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v5, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onHybridSessionControllerConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void
.end method

.method private handleStopRfTest(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 5

    .line 1147
    const-string v0, "UWB#handleStopRfTest"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 1148
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 1175
    :try_start_f
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 v2, 0xbb8

    invoke-virtual {v1, v0, v2}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I
    :try_end_16
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_f .. :try_end_16} :catch_1c
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_16} :catch_17
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f .. :try_end_16} :catch_17

    goto :goto_29

    :catch_17
    move-exception p0

    .line 1182
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_29

    .line 1178
    :catch_1c
    const-string v0, "UwbSessionManager"

    const-string v1, "Failed to Stop RF test - status : TIMEOUT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1179
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1184
    :goto_29
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method private static hasAllRangingResultError(Lcom/android/server/uwb/data/UwbRangingData;)Z
    .registers 6

    .line 300
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1c

    .line 302
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingTwoWayMeasures()[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

    move-result-object p0

    array-length v0, p0

    move v3, v1

    :goto_e
    if-ge v3, v0, :cond_49

    aget-object v4, p0, v3

    .line 303
    invoke-virtual {v4}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->isStatusCodeOk()Z

    move-result v4

    if-eqz v4, :cond_19

    return v1

    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 307
    :cond_1c
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_2e

    .line 309
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingOwrAoaMeasure()Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

    move-result-object p0

    .line 310
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getRangingStatus()I

    move-result p0

    if-nez p0, :cond_49

    return v1

    .line 313
    :cond_2e
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_49

    .line 315
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbRangingData;->getUwbDlTDoAMeasurements()[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;

    move-result-object p0

    array-length v0, p0

    move v3, v1

    :goto_3b
    if-ge v3, v0, :cond_49

    aget-object v4, p0, v3

    .line 316
    invoke-virtual {v4}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getStatus()I

    move-result v4

    if-nez v4, :cond_46

    return v1

    :cond_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    :cond_49
    return v2
.end method

.method private hasField(IILjava/nio/ByteBuffer;I)Z
    .registers 5

    and-int p0, p1, p2

    if-eqz p0, :cond_c

    .line 3325
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    if-lt p0, p4, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private isValidSendDataInfo(ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/String;)Z
    .registers 9

    const/4 v0, 0x0

    if-eqz p2, :cond_5d

    .line 3413
    iget-object v1, p2, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->data:[B

    if-eqz v1, :cond_5d

    iget-object v1, p2, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    if-nez v1, :cond_c

    goto :goto_5d

    .line 3418
    :cond_c
    const-string v2, "UwbSessionManager"

    const/4 v3, 0x1

    const/16 v4, 0x8

    if-nez p1, :cond_1d

    .line 3419
    invoke-virtual {v1}, Landroid/uwb/UwbAddress;->size()I

    move-result p1

    if-le p1, v4, :cond_1a

    return v0

    :cond_1a
    const/16 v4, 0x10

    goto :goto_1f

    :cond_1d
    if-ne v3, p1, :cond_4c

    .line 3437
    :goto_1f
    iget-object p1, p2, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->data:[B

    array-length p1, p1

    add-int/2addr v4, p1

    .line 3438
    invoke-direct {p0, p3}, Lcom/android/server/uwb/UwbSessionManager;->getMaxMessageSize(Ljava/lang/String;)I

    move-result p0

    if-le v4, p0, :cond_4b

    .line 3441
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "SendDataInfo length:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " exceeds max supported message size:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " for chipId: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_4b
    return v3

    .line 3433
    :cond_4c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Unknown link layer mode: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5d
    :goto_5d
    return v0
.end method

.method private isValidUwbSessionForApplicationDataTransfer(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 2

    if-eqz p1, :cond_b

    .line 3396
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private isValidUwbSessionForOwrAoaRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 5

    .line 3375
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p0

    .line 3376
    instance-of p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    const/4 v0, 0x0

    if-eqz p1, :cond_48

    .line 3377
    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 3378
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingRoundUsage()I

    move-result p1

    const-string v1, "UwbSessionManager"

    const/4 v2, 0x6

    if-eq p1, v2, :cond_2a

    .line 3379
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "OwR Aoa UwbSession: Invalid ranging round usage value = "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3380
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingRoundUsage()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3379
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 3383
    :cond_2a
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result p1

    if-eq p1, v2, :cond_46

    .line 3384
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "OwR Aoa UwbSession: Invalid device role value = "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3385
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3384
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_46
    const/4 p0, 0x1

    return p0

    :cond_48
    return v0
.end method

.method private synthetic lambda$handleCloseLogicalLink$16(ILcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 3

    .line 3250
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->closeLogicalLink(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$handleRangingRoundsUpdateDtTag$11(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;
    .registers 6

    .line 1876
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0

    .line 1877
    :try_start_5
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 1878
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->getSessionId()J

    move-result-wide v1

    long-to-int v1, v1

    .line 1879
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->getNoOfRangingRounds()I

    move-result v2

    .line 1880
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->getRangingRoundIndexes()[B

    move-result-object p2

    .line 1881
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    .line 1877
    invoke-virtual {p0, v1, v2, p2, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->sessionUpdateDtTagRangingRounds(II[BLjava/lang/String;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_1e
    move-exception p0

    .line 1882
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_1e

    throw p0
.end method

.method private synthetic lambda$handleRfTestCommand$1(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 8

    .line 1084
    const-string v0, "Unknown RF command: "

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->getRfTestOperationType()I

    move-result v1

    .line 1087
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v2

    monitor-enter v2

    if-eqz v1, :cond_70

    const/4 v3, 0x1

    if-eq v1, v3, :cond_61

    const/4 v3, 0x2

    if-eq v1, v3, :cond_56

    const/4 v4, 0x3

    if-eq v1, v4, :cond_47

    const/4 p1, 0x4

    if-eq v1, p1, :cond_3c

    const/4 p1, 0x5

    if-eq v1, p1, :cond_31

    .line 1114
    :try_start_1c
    const-string p1, "UwbSessionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7e

    :catchall_2e
    move-exception p0

    goto/16 :goto_a9

    .line 1106
    :cond_31
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/uwb/jni/NativeUwbManager;->testSrRx(Ljava/lang/String;)B

    move-result v3

    goto :goto_7e

    .line 1110
    :cond_3c
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/uwb/jni/NativeUwbManager;->testSsTwr(Ljava/lang/String;)B

    move-result v3

    goto :goto_7e

    .line 1098
    :cond_47
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->getPsduData()[B

    move-result-object p1

    .line 1099
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v3

    .line 1098
    invoke-virtual {v0, p1, v3}, Lcom/android/server/uwb/jni/NativeUwbManager;->testLoopback([BLjava/lang/String;)B

    move-result v3

    goto :goto_7e

    .line 1102
    :cond_56
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/uwb/jni/NativeUwbManager;->testRx(Ljava/lang/String;)B

    move-result v3

    goto :goto_7e

    .line 1094
    :cond_61
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->getPsduData()[B

    move-result-object p1

    .line 1095
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v3

    .line 1094
    invoke-virtual {v0, p1, v3}, Lcom/android/server/uwb/jni/NativeUwbManager;->testPerRx([BLjava/lang/String;)B

    move-result v3

    goto :goto_7e

    .line 1090
    :cond_70
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->getPsduData()[B

    move-result-object p1

    .line 1091
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v3

    .line 1090
    invoke-virtual {v0, p1, v3}, Lcom/android/server/uwb/jni/NativeUwbManager;->testPeriodicTx([BLjava/lang/String;)B

    move-result v3

    :goto_7e
    if-eqz v3, :cond_86

    .line 1118
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p2, v3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    goto :goto_a3

    .line 1120
    :cond_86
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 1122
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;

    invoke-direct {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;-><init>()V

    .line 1123
    invoke-virtual {p1, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->setRfTestOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;

    move-result-object p1

    .line 1124
    invoke-virtual {p1, v3}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;

    move-result-object p1

    .line 1125
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p2, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStarted(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    .line 1128
    :goto_a3
    monitor-exit v2
    :try_end_a4
    .catchall {:try_start_1c .. :try_end_a4} :catchall_2e

    .line 1129
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 1128
    :goto_a9
    :try_start_a9
    monitor-exit v2
    :try_end_aa
    .catchall {:try_start_a9 .. :try_end_aa} :catchall_2e

    throw p0
.end method

.method private synthetic lambda$handleSetDataTransferPhaseConfig$14(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;IILjava/util/List;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/lang/Integer;
    .registers 12

    .line 2170
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v1

    monitor-enter v1

    .line 2171
    :try_start_5
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 2172
    invoke-virtual {p3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->getDtpcmRepetition()B

    move-result p3

    int-to-byte p4, p4

    int-to-byte p5, p5

    .line 2175
    invoke-static {p6}, Lcom/android/server/uwb/util/ArrayUtils;->toPrimitive(Ljava/util/List;)[B

    move-result-object p6

    .line 2176
    invoke-virtual {p7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p7

    .line 2177
    invoke-virtual {p8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p8

    .line 2178
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    move-object v2, p8

    move-object p8, p1

    move p1, p2

    move p2, p3

    move p3, p4

    move p4, p5

    move-object p5, p6

    move-object p6, p7

    move-object p7, v2

    .line 2171
    invoke-virtual/range {p0 .. p8}, Lcom/android/server/uwb/jni/NativeUwbManager;->setDataTransferPhaseConfig(IBBB[B[B[BLjava/lang/String;)B

    move-result p0

    .line 2179
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_30

    .line 2180
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :catchall_30
    move-exception v0

    move-object p0, v0

    .line 2179
    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_30

    throw p0
.end method

.method private synthetic lambda$handleSetHybridSessionControleeConfiguration$13(Lcom/android/server/uwb/UwbSessionManager$UwbSession;IILjava/nio/ByteBuffer;)Ljava/lang/Integer;
    .registers 6

    .line 2062
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0

    .line 2063
    :try_start_5
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 2065
    invoke-virtual {p4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p4

    .line 2066
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    .line 2063
    invoke-virtual {p0, p2, p3, p4, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->setHybridSessionControleeConfiguration(II[BLjava/lang/String;)B

    move-result p0

    .line 2067
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_19

    .line 2068
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :catchall_19
    move-exception p0

    .line 2067
    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p0
.end method

.method private synthetic lambda$handleSetHybridSessionControllerConfiguration$12(Lcom/android/server/uwb/UwbSessionManager$UwbSession;II[B)Ljava/lang/Integer;
    .registers 6

    .line 1982
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0

    .line 1983
    :try_start_5
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 1985
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    .line 1983
    invoke-virtual {p0, p2, p3, p4, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->setHybridSessionControllerConfiguration(II[BLjava/lang/String;)B

    move-result p0

    .line 1986
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_15

    .line 1987
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :catchall_15
    move-exception p0

    .line 1986
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p0
.end method

.method private synthetic lambda$handleStopRfTest$2(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 6

    .line 1151
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0

    .line 1152
    :try_start_5
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->stopRfTest(Ljava/lang/String;)B

    move-result v1

    if-eqz v1, :cond_1e

    .line 1154
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p1, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1156
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_1c
    move-exception p0

    goto :goto_3c

    .line 1159
    :cond_1e
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 1161
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v2
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_1c

    .line 1167
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    const/4 v3, 0x3

    if-ne v2, v3, :cond_32

    .line 1163
    :try_start_2e
    invoke-virtual {p0, p1, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopped(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    goto :goto_36

    :cond_32
    const/4 v1, 0x2

    .line 1167
    invoke-virtual {p0, p1, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1170
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_1c

    .line 1171
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 1170
    :goto_3c
    :try_start_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_1c

    throw p0
.end method

.method private synthetic lambda$onUidImportance$0(II)V
    .registers 9

    .line 259
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v0

    .line 260
    :try_start_3
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez p0, :cond_16

    .line 262
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    goto/16 :goto_a3

    .line 264
    :cond_16
    invoke-static {p2}, Lcom/android/server/uwb/UwbInjector;->isForegroundAppOrServiceImportance(I)Z

    move-result p1

    .line 265
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1e
    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 268
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->hasNonPrivilegedFgAppOrService()Z

    move-result v1

    if-ne p1, v1, :cond_31

    goto :goto_1e

    .line 271
    :cond_31
    invoke-virtual {p2, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setHasNonPrivilegedFgAppOrService(Z)V

    .line 273
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v1

    .line 274
    const-string v2, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "App state change for session "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ". IsFg: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    const-string v2, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Session "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " reconfiguring ntf control due to app state change"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->reconfigureFiraSessionOnFgStateChange()V

    .line 281
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmSessionPriorityOverride(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 282
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->calculateSessionPriority()I

    move-result v2

    .line 283
    const-string v3, "UwbSessionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Session "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " recalculating session priority, new priority: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    invoke-virtual {p2, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setStackSessionPriority(I)V

    goto/16 :goto_1e

    .line 289
    :cond_a1
    monitor-exit v0

    return-void

    :goto_a3
    monitor-exit v0
    :try_end_a4
    .catchall {:try_start_3 .. :try_end_a4} :catchall_13

    throw p0
.end method

.method private synthetic lambda$processRangeData$7(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;)V
    .registers 5

    .line 1369
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    iget-object p3, p3, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->payload:[B

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataReceived(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    return-void
.end method

.method private oemExtensionSessionStatusCb(Lcom/android/server/uwb/UwbSessionManager$UwbSession;JIII)V
    .registers 9

    .line 712
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->isOemExtensionCbRegistered()Z

    move-result v0

    if-eqz v0, :cond_62

    .line 713
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAnyNonPrivilegedAppInAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 714
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAnyNonPrivilegedAppInAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_23

    .line 715
    :cond_1b
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 716
    :goto_23
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;-><init>()V

    .line 717
    invoke-virtual {v1, p2, p3}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;

    move-result-object p2

    .line 718
    invoke-virtual {p2, p5}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->setState(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;

    move-result-object p2

    .line 719
    invoke-virtual {p2, p6}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->setReasonCode(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;

    move-result-object p2

    .line 720
    invoke-virtual {p2, v0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->setAppPackageName(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;

    move-result-object p2

    .line 721
    invoke-virtual {p2, p4}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->setSessiontoken(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;

    move-result-object p2

    .line 722
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->setProtocolName(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;

    move-result-object p1

    .line 723
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;

    move-result-object p1

    .line 724
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    .line 726
    :try_start_4c
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getOemExtensionCallback()Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object p0

    .line 727
    invoke-interface {p0, p1}, Landroid/uwb/IUwbOemExtensionCallback;->onSessionStatusNotificationReceived(Landroid/os/PersistableBundle;)V
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_59} :catch_5a

    return-void

    :catch_5a
    move-exception p0

    .line 729
    const-string p1, "UwbSessionManager"

    const-string p2, "Failed to send vendor notification"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_62
    return-void
.end method

.method private processRangeData(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 8

    .line 1316
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_9

    goto/16 :goto_a6

    .line 1321
    :cond_9
    invoke-direct {p0, p2}, Lcom/android/server/uwb/UwbSessionManager;->isValidUwbSessionForOwrAoaRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_a6

    .line 1326
    :cond_11
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingOwrAoaMeasure()Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

    move-result-object v0

    .line 1327
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mAdvertiseManager:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-virtual {v1, v0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->updateAdvertiseTarget(Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V

    .line 1329
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager;->getValidMacAddressFromOwrAoaMeasurement(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)[B

    move-result-object p1

    .line 1331
    const-string v0, "UwbSessionManager"

    if-nez p1, :cond_28

    .line 1332
    const-string p0, "OwR Aoa UwbSession: Invalid MacAddress for remote device"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1336
    :cond_28
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mAdvertiseManager:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-virtual {v1, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->isPointedTarget([B)Z

    move-result v1

    .line 1337
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbServiceCore;->isOemExtensionCbRegistered()Z

    move-result v2

    if-eqz v2, :cond_62

    .line 1339
    :try_start_3a
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;

    invoke-direct {v2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;-><init>()V

    .line 1340
    invoke-virtual {v2, p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->setMacAddress([B)Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;

    move-result-object v2

    .line 1341
    invoke-virtual {v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->setAdvertisePointingResult(Z)Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;

    move-result-object v2

    .line 1342
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;

    move-result-object v2

    .line 1343
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/AdvertisePointedTarget;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v2

    .line 1345
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 1346
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v3

    .line 1347
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbServiceCore;->getOemExtensionCallback()Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object v3

    .line 1348
    invoke-interface {v3, v2}, Landroid/uwb/IUwbOemExtensionCallback;->onCheckPointedTarget(Landroid/os/PersistableBundle;)Z

    move-result v1
    :try_end_5d
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_5d} :catch_5e

    goto :goto_62

    :catch_5e
    move-exception v2

    .line 1350
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_62
    :goto_62
    if-eqz v1, :cond_a6

    .line 1357
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->macAddressByteArrayToLong([B)J

    move-result-wide v1

    .line 1358
    invoke-static {p1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p1

    .line 1360
    invoke-virtual {p2, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAllReceivedDataInfo(J)Ljava/util/List;

    move-result-object v3

    .line 1362
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8c

    .line 1363
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "OwR Aoa UwbSession: Application Payload data not found for MacAddress = "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1364
    invoke-static {v1, v2}, Lcom/android/server/uwb/util/UwbUtil;->toHexString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1363
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1368
    :cond_8c
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, p2, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V

    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1371
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Lcom/android/server/uwb/UwbMetrics;->logDataToUpperLayer(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1372
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mAdvertiseManager:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-virtual {p0, v1, v2}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->removeAdvertiseTarget(J)V

    :cond_a6
    :goto_a6
    return-void
.end method

.method private declared-synchronized reconfigureInternal(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I
    .registers 10

    const-string v0, "reconfigure() - update reconfigure params: "

    const-string v1, "reconfigure() - Session ID : "

    monitor-enter p0

    .line 1626
    :try_start_5
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v2

    if-nez v2, :cond_19

    .line 1627
    const-string p1, "UwbSessionManager"

    const-string p2, "Not initialized session ID"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_16

    .line 1628
    monitor-exit p0

    const/16 p0, 0x11

    return p0

    :catchall_16
    move-exception p1

    goto/16 :goto_cd

    .line 1630
    :cond_19
    :try_start_19
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1632
    const-string v2, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1633
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    .line 1634
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fira"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-eqz v1, :cond_a6

    instance-of v1, p2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    if-eqz v1, :cond_a6

    .line 1636
    move-object v1, p2

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    .line 1638
    const-string v4, "UwbSessionManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1640
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getSuspendRangingRounds()Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x1

    if-eqz v0, :cond_6b

    .line 1641
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->suspendRangingPreconditionCheck(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z

    move-result v0
    :try_end_67
    .catchall {:try_start_19 .. :try_end_67} :catchall_16

    if-nez v0, :cond_6b

    .line 1642
    monitor-exit p0

    return v4

    .line 1644
    :cond_6b
    :try_start_6b
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getAddressList()[Landroid/uwb/UwbAddress;

    move-result-object v0

    if-eqz v0, :cond_8a

    .line 1646
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getAction()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1647
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getSubSessionKeyList()[B

    move-result-object v5

    .line 1645
    invoke-direct {p0, p1, v0, v5}, Lcom/android/server/uwb/UwbSessionManager;->sessionUpdateMulticastListCmdPreconditioncheck(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I[B)Z

    move-result v0

    if-nez v0, :cond_8a

    .line 1648
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p2, p1, v3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingReconfigureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    :try_end_88
    .catchall {:try_start_6b .. :try_end_88} :catchall_16

    .line 1650
    monitor-exit p0

    return v4

    .line 1653
    :cond_8a
    :try_start_8a
    sget-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    if-eq p3, v0, :cond_91

    .line 1654
    invoke-virtual {p1, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->updateFiraParamsOnReconfigure(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;)V

    .line 1657
    :cond_91
    invoke-direct {p0, v1, p1}, Lcom/android/server/uwb/UwbSessionManager;->getDeletedControleesNotPendingRemoval(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_c1

    .line 1659
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c1

    .line 1660
    const-string p1, "UwbSessionManager"

    const-string p2, "Skipping reconfigure: all provided peers are already pending removal"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a4
    .catchall {:try_start_8a .. :try_end_a4} :catchall_16

    .line 1661
    monitor-exit p0

    return v2

    .line 1663
    :cond_a6
    :try_start_a6
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ccc"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    instance-of v0, p2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    if-eqz v0, :cond_c0

    .line 1665
    move-object v0, p2

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    .line 1668
    sget-object v1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    if-eq p3, v1, :cond_c0

    .line 1669
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->updateCccParamsOnReconfigure(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;)V

    :cond_c0
    const/4 v0, 0x0

    .line 1672
    :cond_c1
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    new-instance v4, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;

    invoke-direct {v4, p1, p2, v0, p3}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;-><init>(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)V

    invoke-virtual {v1, v3, v4}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V
    :try_end_cb
    .catchall {:try_start_a6 .. :try_end_cb} :catchall_16

    .line 1674
    monitor-exit p0

    return v2

    :goto_cd
    :try_start_cd
    monitor-exit p0
    :try_end_ce
    .catchall {:try_start_cd .. :try_end_ce} :catchall_16

    throw p1
.end method

.method private registerUidImportanceTransitions()V
    .registers 3

    .line 295
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mActivityManager:Landroid/app/ActivityManager;

    const/16 v1, 0x7d

    invoke-virtual {v0, p0, v1}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    return-void
.end method

.method private removeAdvertiserData(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 5

    .line 2222
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getRemoteMacAddressList()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 2223
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager;->mAdvertiseManager:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-virtual {v2, v0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->removeAdvertiseTarget(J)V

    goto :goto_8

    :cond_1e
    return-void
.end method

.method private sessionUpdateMulticastListCmdPreconditioncheck(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I[B)Z
    .registers 7

    .line 1552
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p0

    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 1553
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result p1

    .line 1554
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result v0

    .line 1555
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionKey()[B

    move-result-object p0

    .line 1556
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sessionUpdateMulticastListCmdPreconditioncheck  - deviceType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " stsConfig: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UwbSessionManager"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_55

    if-eqz p2, :cond_51

    if-eq p2, v2, :cond_51

    const/4 p1, 0x2

    if-eq p2, p1, :cond_44

    const/4 p1, 0x3

    if-eq p2, p1, :cond_44

    goto :goto_54

    :cond_44
    const/4 p1, 0x4

    if-eq v0, p1, :cond_48

    return v1

    :cond_48
    if-nez p0, :cond_4c

    if-nez p3, :cond_50

    :cond_4c
    if-eqz p0, :cond_54

    if-nez p3, :cond_54

    :cond_50
    return v1

    :cond_51
    if-eqz p3, :cond_54

    return v1

    :cond_54
    :goto_54
    return v2

    :cond_55
    return v1
.end method

.method private setAppConfigurations(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)I
    .registers 7

    .line 821
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fira"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 822
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v0

    instance-of v0, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz v0, :cond_41

    .line 823
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v0

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 824
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getReferenceSessionHandle()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 825
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 826
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getReferenceSessionHandle()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 825
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->updateFiraParamsForSessionTimeBase(I)V

    .line 830
    :cond_41
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v1

    .line 831
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v3

    .line 832
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/server/uwb/UwbSessionManager;->getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v4

    .line 830
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/uwb/UwbConfigurationManager;->setAppConfigurations(ILcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)I

    move-result v0

    if-nez v0, :cond_7b

    .line 835
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "rftest"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7b

    .line 836
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mConfigurationManager:Lcom/android/server/uwb/UwbConfigurationManager;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v1

    .line 837
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v3

    .line 836
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/uwb/UwbConfigurationManager;->setRfTestAppConfigurations(ILcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/lang/String;)I

    move-result v0

    :cond_7b
    if-nez v0, :cond_df

    .line 840
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 841
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbServiceCore;->isOemExtensionCbRegistered()Z

    move-result v1

    if-eqz v1, :cond_df

    .line 843
    :try_start_89
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;-><init>()V

    .line 844
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 846
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 845
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->setSessiontoken(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;

    move-result-object v1

    .line 847
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->setOpenSessionParamsBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;

    move-result-object p1

    .line 848
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;

    move-result-object p1

    .line 849
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getOemExtensionCallback()Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object p0

    .line 850
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionConfigParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/uwb/IUwbOemExtensionCallback;->onSessionConfigurationReceived(Landroid/os/PersistableBundle;)I

    move-result p0
    :try_end_d6
    .catch Landroid/os/RemoteException; {:try_start_89 .. :try_end_d6} :catch_d7

    return p0

    :catch_d7
    move-exception p0

    .line 852
    const-string p1, "UwbSessionManager"

    const-string v1, "Failed to send vendor notification"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_df
    return v0
.end method

.method private declared-synchronized stopRangingInternal(Landroid/uwb/SessionHandle;Z)V
    .registers 9

    const-string v0, "stopRanging() - sessionId: "

    const-string v1, "Ignored stopRanging() - sessionHandle: "

    monitor-enter p0

    .line 1189
    :try_start_5
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 1190
    const-string p1, "UwbSessionManager"

    const-string p2, "Not initialized session ID"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_14

    .line 1191
    monitor-exit p0

    return-void

    :catchall_14
    move-exception p1

    goto/16 :goto_e1

    .line 1194
    :cond_17
    :try_start_17
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1195
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v3

    .line 1197
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v4

    sget-object v5, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    .line 1198
    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v5, :cond_47

    .line 1199
    const-string p2, "UwbSessionManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", already stopping"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catchall {:try_start_17 .. :try_end_45} :catchall_14

    .line 1201
    monitor-exit p0

    return-void

    .line 1203
    :cond_47
    :try_start_47
    const-string v1, "UwbSessionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionHandle: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1206
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/UwbSessionManager;->getCurrentSessionState(I)I

    move-result p1

    .line 1209
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "rftest"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_a3

    if-eqz v2, :cond_82

    .line 1211
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p2, v3, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopped(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1213
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p2

    sget-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    :cond_82
    if-ne p1, v1, :cond_8c

    .line 1217
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 p2, 0xd

    invoke-virtual {p1, p2, v3}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V

    goto :goto_a1

    .line 1219
    :cond_8c
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p1, v3, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopped(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1221
    const-string p1, "UwbSessionManager"

    const-string p2, "RF session is not in ACTIVE state"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1222
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p1

    sget-object p2, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_a1
    .catchall {:try_start_47 .. :try_end_a1} :catchall_14

    .line 1224
    :goto_a1
    monitor-exit p0

    return-void

    :cond_a3
    const/4 v0, 0x3

    if-ne p1, v1, :cond_ac

    .line 1228
    :try_start_a6
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    invoke-virtual {p1, v0, v3, p2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;I)V

    goto :goto_df

    :cond_ac
    if-ne p1, v0, :cond_ca

    .line 1230
    const-string p1, "UwbSessionManager"

    const-string p2, "session is already idle state"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1231
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    const/4 p2, 0x0

    invoke-virtual {p1, v3, p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopped(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1233
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p1

    sget-object p2, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1234
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {p1, v3}, Lcom/android/server/uwb/UwbMetrics;->longRangingStopEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    goto :goto_df

    .line 1236
    :cond_ca
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p1, v3, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1238
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p1

    sget-object p2, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1239
    const-string p1, "UwbSessionManager"

    const-string p2, "Not active session ID"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_df
    .catchall {:try_start_a6 .. :try_end_df} :catchall_14

    .line 1241
    :goto_df
    monitor-exit p0

    return-void

    :goto_e1
    :try_start_e1
    monitor-exit p0
    :try_end_e2
    .catchall {:try_start_e1 .. :try_end_e2} :catchall_14

    throw p1
.end method

.method private suspendRangingPreconditionCheck(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z
    .registers 5

    .line 1535
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p0

    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 1536
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result v0

    .line 1537
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getScheduledMode()I

    move-result p0

    .line 1538
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1c

    if-ne p0, v1, :cond_1c

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1b

    goto :goto_1c

    :cond_1b
    return v1

    .line 1542
    :cond_1c
    :goto_1c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "suspendRangingPreconditionCheck failed - deviceType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " scheduleMode: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " sessionState: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UwbSessionManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private tryMakeSpaceForFiraSession(I)Z
    .registers 5

    .line 973
    const-string v0, "fira"

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionWithLowestPriorityByProtocol(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 975
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 976
    const-string p0, "UwbSessionManager"

    const-string p1, "New session blocked by max sessions exceeded, but list of sessions is empty"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 981
    :cond_15
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getStackSessionPriority()I

    move-result v1

    if-ge v1, p1, :cond_30

    .line 982
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->deInitDueToLowPriority(Landroid/uwb/SessionHandle;)Z

    move-result p0

    return p0

    :cond_30
    return v2
.end method


# virtual methods
.method addToNonPrivilegedUidToFiraSessionTableIfNecessary(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 7

    .line 2228
    const-string v0, "Detected start of non privileged FIRA session from "

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionType()B

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 2231
    :cond_9
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v1

    .line 2233
    :try_start_c
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAnyNonPrivilegedAppInAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    if-eqz v2, :cond_3e

    .line 2235
    const-string v3, "UwbSessionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2237
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2238
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda7;-><init>()V

    .line 2237
    invoke-virtual {p0, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 2239
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    :catchall_3c
    move-exception p0

    goto :goto_40

    .line 2241
    :cond_3e
    :goto_3e
    monitor-exit v1

    return-void

    :goto_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_c .. :try_end_41} :catchall_3c

    throw p0
.end method

.method public declared-synchronized clearSessions(Landroid/content/AttributionSource;)V
    .registers 4

    monitor-enter p0

    .line 1251
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    .line 1252
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda8;-><init>(Landroid/content/AttributionSource;)V

    .line 1253
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 1254
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 1255
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 1256
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->deInitSession(Landroid/uwb/SessionHandle;)V
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_36

    goto :goto_22

    :catchall_36
    move-exception p1

    goto :goto_3a

    .line 1258
    :cond_38
    monitor-exit p0

    return-void

    :goto_3a
    :try_start_3a
    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_36

    throw p1
.end method

.method public declared-synchronized closeLogicalLink(Landroid/uwb/SessionHandle;I)V
    .registers 5

    monitor-enter p0

    .line 1766
    :try_start_1
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 1767
    iput-object p1, v0, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1768
    iput p2, v0, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;->connectId:I

    .line 1769
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 p2, 0xf

    invoke-virtual {p1, p2, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 1770
    monitor-exit p0

    return-void

    :catchall_14
    move-exception p1

    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public declared-synchronized createLogicalLink(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;)V
    .registers 5

    monitor-enter p0

    .line 1757
    :try_start_1
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 1758
    iput-object p1, v0, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1759
    iput-object p2, v0, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->params:Landroid/uwb/LogicalLinkCreationParams;

    const/4 p1, 0x0

    .line 1760
    iput-short p1, v0, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->sequenceNumber:S

    .line 1762
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 p2, 0xe

    invoke-virtual {p1, p2, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 1763
    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method createUwbSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;
    .registers 19

    .line 992
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;-><init>(Lcom/android/server/uwb/UwbSessionManager;Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    return-object v0
.end method

.method public declared-synchronized deInitAllSession()V
    .registers 3

    monitor-enter p0

    .line 1413
    :try_start_1
    const-string v0, "UwbSessionManager"

    const-string v1, "deinitAllSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1414
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 1415
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbSessionManager;->handleOnDeInit(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    :try_end_21
    .catchall {:try_start_1 .. :try_end_21} :catchall_22

    goto :goto_12

    :catchall_22
    move-exception v0

    goto :goto_26

    .line 1420
    :cond_24
    monitor-exit p0

    return-void

    :goto_26
    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_22

    throw v0
.end method

.method public declared-synchronized deInitSession(Landroid/uwb/SessionHandle;)V
    .registers 7

    const-string v0, "deinitSession() - sessionId: "

    const-string v1, "Ignored deinitSession() - sessionHandle: "

    monitor-enter p0

    .line 997
    :try_start_5
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v2

    if-nez v2, :cond_16

    .line 998
    const-string p1, "UwbSessionManager"

    const-string v0, "Not initialized session ID"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_14

    .line 999
    monitor-exit p0

    return-void

    :catchall_14
    move-exception p1

    goto :goto_64

    .line 1002
    :cond_16
    :try_start_16
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v2

    .line 1004
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v3

    sget-object v4, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->CLOSING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    .line 1005
    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v4, :cond_3e

    .line 1006
    const-string v0, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", already closing"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catchall {:try_start_16 .. :try_end_3c} :catchall_14

    .line 1008
    monitor-exit p0

    return-void

    .line 1010
    :cond_3e
    :try_start_3e
    const-string v1, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionHandle: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1012
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;I)V
    :try_end_62
    .catchall {:try_start_3e .. :try_end_62} :catchall_14

    .line 1013
    monitor-exit p0

    return-void

    :goto_64
    :try_start_64
    monitor-exit p0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_14

    throw p1
.end method

.method public declared-synchronized dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 4746
    :try_start_1
    const-string p1, "---- Dump of UwbSessionManager ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4747
    const-string p1, "Active sessions: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4748
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_27

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 4749
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_15

    :catchall_25
    move-exception p1

    goto :goto_87

    .line 4751
    :cond_27
    const-string p1, "Recently closed sessions: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4752
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

    invoke-virtual {p1}, Lcom/android/server/uwb/util/LruList;->getEntries()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_36
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 4753
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_36

    .line 4755
    :cond_46
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4756
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    .line 4757
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda1;-><init>()V

    .line 4758
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda1;-><init>()V

    .line 4762
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 4763
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 4764
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Non Privileged Fira Session Ids: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4765
    const-string p1, "---- Dump of UwbSessionManager ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_85
    .catchall {:try_start_1 .. :try_end_85} :catchall_25

    .line 4766
    monitor-exit p0

    return-void

    :goto_87
    :try_start_87
    monitor-exit p0
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_25

    throw p1
.end method

.method public getAliroSessionCount()J
    .registers 3

    .line 1458
    const-string v0, "aliro"

    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getProtocolSessionCount(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCccSessionCount()J
    .registers 3

    .line 1462
    const-string v0, "ccc"

    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getProtocolSessionCount(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentSessionState(I)I
    .registers 2

    .line 1446
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 1448
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result p0

    return p0

    :cond_b
    const/16 p0, 0xff

    return p0
.end method

.method public getFiraSessionCount()J
    .registers 3

    .line 1466
    const-string v0, "fira"

    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getProtocolSessionCount(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLogicalLinkCreationParams(Landroid/uwb/SessionHandle;I)Landroid/uwb/LogicalLinkConnectionParams;
    .registers 6

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 3334
    const-string v2, "UwbSessionManager"

    if-eq p2, v0, :cond_34

    .line 3335
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Using ConnectId: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3337
    invoke-virtual {p0, p2}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSessionByConnectionIdentifier(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    if-nez p1, :cond_2f

    .line 3340
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No session found with connectId: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 3345
    :cond_2f
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    goto :goto_5d

    .line 3347
    :cond_34
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Using SessionHandle: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3349
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result p2

    if-eqz p2, :cond_84

    .line 3352
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 3353
    invoke-virtual {p0, p2}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    if-eqz p1, :cond_70

    .line 3360
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    .line 3363
    :goto_5d
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 3364
    invoke-virtual {v0, p2, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->getLogicalLinkCreationParams(ILjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;

    move-result-object p1

    if-nez p1, :cond_6b

    .line 3367
    const-string p0, "Logical Link Params retrieval failed: null result"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 3371
    :cond_6b
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->decodeLogicalLinkGetParams(Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;)Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object p0

    return-object p0

    .line 3356
    :cond_70
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "UwbSession not found for sessionId: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3350
    :cond_84
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "SessionHandle not initialized: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getMaxAliroSessionsNumber(Ljava/lang/String;)J
    .registers 2

    .line 1476
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 1477
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 1478
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getAliroSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 1479
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getAliroSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->getMaxRangingSessionNumber()I

    move-result p0

    int-to-long p0, p0

    return-wide p0

    :cond_1c
    const-wide/16 p0, 0x1

    return-wide p0
.end method

.method public getMaxCccSessionsNumber(Ljava/lang/String;)J
    .registers 2

    .line 1488
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 1489
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 1490
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getCccSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 1491
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getCccSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->getMaxRangingSessionNumber()I

    move-result p0

    int-to-long p0, p0

    return-wide p0

    :cond_1c
    const-wide/16 p0, 0x1

    return-wide p0
.end method

.method public getMaxFiraSessionsNumber(Ljava/lang/String;)J
    .registers 2

    .line 1500
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 1501
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 1502
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 1503
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMaxRangingSessionNumber()I

    move-result p0

    int-to-long p0, p0

    return-wide p0

    :cond_1c
    const-wide/16 p0, 0x5

    return-wide p0
.end method

.method public getMaxSupportedSessionCount(Ljava/lang/String;)J
    .registers 4

    .line 1512
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 1513
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 1515
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getMaxSupportedSessionCount()I

    move-result p0

    int-to-long p0, p0

    return-wide p0

    .line 1516
    :cond_12
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getMaxFiraSessionsNumber(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getMaxCccSessionsNumber(Ljava/lang/String;)J

    move-result-wide p0

    add-long/2addr v0, p0

    return-wide v0
.end method

.method public getSessionCount()I
    .registers 1

    .line 1454
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result p0

    return p0
.end method

.method public getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;
    .registers 2

    .line 1288
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 1290
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getSessionWithLowestPriorityByProtocol(Ljava/lang/String;)Ljava/util/Optional;
    .registers 3

    .line 1521
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda6;

    invoke-direct {p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda6;-><init>()V

    .line 1523
    invoke-static {p1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p1

    .line 1522
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->min(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;
    .registers 3

    .line 1266
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    .line 1267
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1268
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1269
    invoke-interface {p0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    .line 1270
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    return-object p0
.end method

.method public getUwbSessionByConnectionIdentifier(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;
    .registers 3

    .line 1299
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    .line 1300
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda4;-><init>(I)V

    .line 1301
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1302
    invoke-interface {p0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    .line 1303
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    return-object p0
.end method

.method protected getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 2

    .line 3451
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 3452
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedDeviceInfoResponse(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbDeviceInfoResponse;

    move-result-object p0

    if-eqz p0, :cond_14

    .line 3454
    iget p0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    int-to-short p0, p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromLEShort(S)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object p0

    return-object p0

    .line 3459
    :cond_14
    sget-object p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public declared-synchronized handleOnDeInit(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 5

    const-string v0, "onDeinit: "

    const-string v1, "onDeinit - Ignoring already deleted session "

    monitor-enter p0

    .line 1423
    :try_start_5
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 1424
    const-string v0, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1425
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1424
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_26

    .line 1426
    monitor-exit p0

    return-void

    :catchall_26
    move-exception p1

    goto :goto_51

    .line 1428
    :cond_28
    :try_start_28
    const-string v1, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1429
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingClosedWithApiReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1431
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/UwbMetrics;->logRangingCloseEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1434
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopTimers()V

    .line 1435
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->removeSession(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    :try_end_4f
    .catchall {:try_start_28 .. :try_end_4f} :catchall_26

    .line 1436
    monitor-exit p0

    return-void

    :goto_51
    :try_start_51
    monitor-exit p0
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_26

    throw p1
.end method

.method public declared-synchronized initSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V
    .registers 15

    const-string v0, "Duplicated session. SessionHandle: "

    const-string v1, "linkToDeath fail - sessionID : "

    const-string v2, "Found a 3p app/service in the attribution source of request: "

    const-string v3, "initSession() - sessionId: "

    monitor-enter p0

    .line 862
    :try_start_9
    const-string v4, "UwbSessionManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", sessionHandle: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", sessionType: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    invoke-virtual/range {p0 .. p8}, Lcom/android/server/uwb/UwbSessionManager;->createUwbSession(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;IBLjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    .line 869
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAnyNonPrivilegedAppInAttributionSource()Landroid/content/AttributionSource;

    move-result-object p4

    if-eqz p4, :cond_81

    .line 871
    const-string p6, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    iget-object p6, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 875
    invoke-virtual {p4}, Landroid/content/AttributionSource;->getUid()I

    move-result v2

    .line 876
    invoke-virtual {p4}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p4

    .line 874
    invoke-virtual {p6, v2, p4}, Lcom/android/server/uwb/UwbInjector;->isForegroundAppOrService(ILjava/lang/String;)Z

    move-result p4

    .line 877
    invoke-virtual {p1, p4}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setHasNonPrivilegedFgAppOrService(Z)V

    if-nez p4, :cond_81

    .line 879
    iget-object p4, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p4}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p4

    invoke-virtual {p4}, Lcom/android/server/uwb/DeviceConfigFacade;->isBackgroundRangingEnabled()Z

    move-result p4

    if-nez p4, :cond_7a

    .line 880
    const-string p1, "UwbSessionManager"

    const-string p3, "openRanging - System policy disallows for non fg 3p apps"

    invoke-static {p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    new-instance p1, Landroid/os/PersistableBundle;

    invoke-direct {p1}, Landroid/os/PersistableBundle;-><init>()V

    const/4 p3, 0x3

    invoke-interface {p7, p2, p3, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V
    :try_end_74
    .catchall {:try_start_9 .. :try_end_74} :catchall_76

    .line 883
    monitor-exit p0

    return-void

    :catchall_76
    move-exception v0

    move-object p1, v0

    goto/16 :goto_1a4

    .line 885
    :cond_7a
    :try_start_7a
    const-string p4, "UwbSessionManager"

    const-string p6, "openRanging - System policy allows for non fg 3p apps"

    invoke-static {p4, p6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    :cond_81
    invoke-virtual {p0, p2}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result p4

    if-nez p4, :cond_17a

    invoke-virtual {p0, p3}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(I)Z

    move-result p4

    if-eqz p4, :cond_8f

    goto/16 :goto_17a

    .line 902
    :cond_8f
    const-string p3, "aliro"

    invoke-virtual {p5, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 p4, 0x0

    const/4 p6, 0x1

    if-eqz p3, :cond_ae

    .line 903
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager;->getAliroSessionCount()J

    move-result-wide v2

    invoke-virtual {p0, p8}, Lcom/android/server/uwb/UwbSessionManager;->getMaxAliroSessionsNumber(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long p3, v2, v4

    if-ltz p3, :cond_ae

    .line 904
    const-string p3, "UwbSessionManager"

    const-string v0, "Max ALIRO Sessions Exceeded"

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_ac
    move p3, p6

    goto :goto_106

    .line 908
    :cond_ae
    const-string p3, "ccc"

    invoke-virtual {p5, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_ca

    .line 909
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager;->getCccSessionCount()J

    move-result-wide v2

    invoke-virtual {p0, p8}, Lcom/android/server/uwb/UwbSessionManager;->getMaxCccSessionsNumber(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long p3, v2, v4

    if-ltz p3, :cond_ca

    .line 910
    const-string p3, "UwbSessionManager"

    const-string v0, "Max CCC Sessions Exceeded"

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ac

    .line 914
    :cond_ca
    const-string p3, "fira"

    invoke-virtual {p5, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_ef

    .line 915
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager;->getFiraSessionCount()J

    move-result-wide v2

    invoke-virtual {p0, p8}, Lcom/android/server/uwb/UwbSessionManager;->getMaxFiraSessionsNumber(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long p3, v2, v4

    if-ltz p3, :cond_ef

    .line 916
    const-string p3, "UwbSessionManager"

    const-string v0, "Max Fira Sessions Exceeded"

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getStackSessionPriority()I

    move-result p3

    .line 917
    invoke-direct {p0, p3}, Lcom/android/server/uwb/UwbSessionManager;->tryMakeSpaceForFiraSession(I)Z

    move-result p3

    xor-int/2addr p3, p6

    goto :goto_106

    .line 919
    :cond_ef
    const-string p3, "radar"

    invoke-virtual {p5, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_105

    .line 920
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionCount()I

    move-result p3

    if-eqz p3, :cond_105

    .line 921
    const-string p3, "UwbSessionManager"

    const-string v0, "Radar session is not allow when other sessions are in progress"

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ac

    :cond_105
    move p3, p4

    :goto_106
    if-nez p3, :cond_11d

    .line 925
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionCount()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {p0, p8}, Lcom/android/server/uwb/UwbSessionManager;->getMaxSupportedSessionCount(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long p8, v2, v4

    if-ltz p8, :cond_11d

    .line 927
    const-string p3, "UwbSessionManager"

    const-string p8, "Session count exceeds max supported Session count"

    invoke-static {p3, p8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move p3, p6

    :cond_11d
    const/4 p8, 0x2

    if-eqz p3, :cond_130

    const/16 p3, 0x14

    .line 933
    invoke-static {p5, p3}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p4

    .line 931
    invoke-interface {p7, p2, p8, p4}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 935
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {p2, p1, p3}, Lcom/android/server/uwb/UwbMetrics;->logRangingInitEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    :try_end_12e
    .catchall {:try_start_7a .. :try_end_12e} :catchall_76

    .line 937
    monitor-exit p0

    return-void

    .line 941
    :cond_130
    :try_start_130
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getBinder()Landroid/os/IBinder;

    move-result-object p3

    invoke-interface {p3, p1, p4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_137
    .catch Landroid/os/RemoteException; {:try_start_130 .. :try_end_137} :catch_151
    .catchall {:try_start_130 .. :try_end_137} :catchall_76

    .line 954
    :try_start_137
    const-string p3, "radar"

    invoke-virtual {p5, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_142

    .line 955
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager;->deInitRadarSessions()V

    .line 958
    :cond_142
    iget-object p3, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p3, p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 959
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->addToNonPrivilegedUidToFiraSessionTableIfNecessary(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 960
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    invoke-virtual {p2, p6, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V
    :try_end_14f
    .catchall {:try_start_137 .. :try_end_14f} :catchall_76

    .line 961
    monitor-exit p0

    return-void

    .line 943
    :catch_151
    :try_start_151
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->binderDied()V

    .line 944
    const-string p3, "UwbSessionManager"

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v0

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-static {p3, p6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 946
    invoke-static {p5, p8}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p3

    .line 945
    invoke-interface {p7, p2, p4, p3}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 948
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {p2, p1, p8}, Lcom/android/server/uwb/UwbMetrics;->logRangingInitEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 950
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->removeSession(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    :try_end_178
    .catchall {:try_start_151 .. :try_end_178} :catchall_76

    .line 951
    monitor-exit p0

    return-void

    .line 890
    :cond_17a
    :goto_17a
    :try_start_17a
    const-string p4, "UwbSessionManager"

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p8, ", SessionId: "

    invoke-virtual {p6, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p4, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p3, 0x12

    .line 893
    invoke-static {p5, p3}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p4

    const/4 p5, 0x6

    .line 892
    invoke-interface {p7, p2, p5, p4}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 895
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {p2, p1, p3}, Lcom/android/server/uwb/UwbMetrics;->logRangingInitEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    :try_end_1a2
    .catchall {:try_start_17a .. :try_end_1a2} :catchall_76

    .line 897
    monitor-exit p0

    return-void

    :goto_1a4
    :try_start_1a4
    monitor-exit p0
    :try_end_1a5
    .catchall {:try_start_1a4 .. :try_end_1a5} :catchall_76

    throw p1
.end method

.method public isExistedSession(I)Z
    .registers 2

    .line 1393
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isExistedSession(Landroid/uwb/SessionHandle;)Z
    .registers 2

    .line 1389
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public onControleeRoleChanged(JI)V
    .registers 4

    long-to-int p1, p1

    .line 527
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    if-eqz p1, :cond_13

    .line 529
    invoke-virtual {p0, p1, p3}, Lcom/android/server/uwb/UwbSessionManager;->updateDeviceRole(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)Z

    move-result p2

    if-eqz p2, :cond_12

    .line 530
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p1, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeRoleChanged(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :cond_12
    return-void

    .line 533
    :cond_13
    const-string p0, "UwbSessionManager"

    const-string p1, "Session is not initialized or Null"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDataReceived(JIIJ[B[B)V
    .registers 28

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    .line 391
    invoke-static {v7}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->macAddressByteArrayToLong([B)J

    move-result-wide v9

    .line 394
    new-instance v11, Landroid/os/PersistableBundle;

    invoke-direct {v11}, Landroid/os/PersistableBundle;-><init>()V

    .line 396
    const-string v12, ", sequenceNum: "

    const-string v13, ", status: "

    const-string v14, ", Data: "

    const-string v15, "UwbSessionManager"

    if-nez v3, :cond_a5

    move-object/from16 v16, v11

    .line 397
    new-instance v11, Ljava/lang/StringBuilder;

    move-wide/from16 v17, v9

    const-string v9, "onDataReceived(): Received bypass mode data packet -  LinkLayerMode: "

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", Address: "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    invoke-static {v7}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    invoke-static {v8}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", sessionId: "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 397
    invoke-static {v15, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    long-to-int v9, v1

    .line 405
    invoke-virtual {v0, v9}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v9

    if-nez v9, :cond_79

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onDataReceived(): Received data for unknown sessionId = "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 414
    :cond_79
    array-length v10, v7

    const/16 v11, 0x8

    if-eq v10, v11, :cond_99

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onDataReceived(): Received data for sessionId = "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", with unexpected MacAddress length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 420
    :cond_99
    invoke-static {v7}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v7

    .line 421
    iget-object v10, v0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {v10, v9, v4}, Lcom/android/server/uwb/UwbMetrics;->logDataRx(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    move-object/from16 v11, v16

    goto :goto_104

    :cond_a5
    move-wide/from16 v17, v9

    const/4 v9, 0x1

    if-ne v9, v3, :cond_128

    .line 423
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "onDataReceived(): Received logical link mode data packet -  LinkLayerMode: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    invoke-static {v8}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", connectId: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 423
    invoke-static {v15, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    long-to-int v9, v1

    .line 430
    invoke-virtual {v0, v9}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSessionByConnectionIdentifier(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v10

    if-nez v10, :cond_f2

    .line 432
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onDataReceived(): Received data for unknown connectId = "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 436
    :cond_f2
    invoke-static {v7}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v7

    .line 437
    new-instance v11, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;

    invoke-direct {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;-><init>(I)V

    invoke-virtual {v11}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v11

    move-object v9, v10

    .line 446
    :goto_104
    invoke-virtual {v9}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getRangingRoundUsage()I

    move-result v10

    const/4 v12, 0x6

    if-eq v10, v12, :cond_111

    .line 447
    iget-object v0, v0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {v0, v9, v7, v11, v8}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataReceived(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    return-void

    .line 451
    :cond_111
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;-><init>()V

    .line 452
    iput-wide v1, v0, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->connectId:J

    .line 453
    iput v3, v0, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->linkLayerMode:I

    .line 454
    iput v4, v0, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->status:I

    .line 455
    iput-wide v5, v0, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->sequenceNum:J

    move-wide/from16 v1, v17

    .line 456
    iput-wide v1, v0, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->address:J

    .line 457
    iput-object v8, v0, Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;->payload:[B

    .line 459
    invoke-virtual {v9, v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->addReceivedDataInfo(Lcom/android/server/uwb/UwbSessionManager$ReceivedDataInfo;)V

    return-void

    .line 439
    :cond_128
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown link layer mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDataSendStatus(JIJI)V
    .registers 10

    .line 466
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDataSendStatus(): Received data send status - connectId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sequenceNum: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", txCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbSessionManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    long-to-int v0, p1

    .line 472
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v2

    if-eqz v2, :cond_37

    .line 473
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    goto :goto_3b

    .line 474
    :cond_37
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSessionByConnectionIdentifier(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    :goto_3b
    if-nez v0, :cond_4f

    .line 477
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "onDataSendStatus(): Received data send status for unknown connectId = "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 482
    :cond_4f
    invoke-virtual {v0, p4, p5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSendDataInfo(J)Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;

    move-result-object v2

    if-nez v2, :cond_74

    .line 484
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "onDataSendStatus(): No SendDataInfo found for data packet (connectId = "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", sequenceNum = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_74
    const/4 p1, 0x1

    if-eqz p3, :cond_87

    if-ne p3, p1, :cond_7a

    goto :goto_87

    .line 496
    :cond_7a
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    iget-object p2, v2, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    iget-object v1, v2, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v0, p2, p3, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataSendFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    .line 499
    invoke-virtual {v0, p4, p5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeSendDataInfo(J)V

    goto :goto_90

    .line 493
    :cond_87
    :goto_87
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    iget-object p2, v2, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    iget-object v1, v2, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v0, p2, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataSent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V

    .line 503
    :goto_90
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getDataRepetitionCount()I

    move-result p0

    add-int/2addr p0, p1

    if-lt p6, p0, :cond_9c

    if-ne p3, p1, :cond_9c

    .line 505
    invoke-virtual {v0, p4, p5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeSendDataInfo(J)V

    :cond_9c
    return-void
.end method

.method public onDataTransferPhaseConfigNotificationReceived(JI)V
    .registers 6

    .line 553
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDataTransferPhaseConfigNotificationReceived:, sessionId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbSessionManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    long-to-int v0, p1

    .line 557
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    if-nez v0, :cond_34

    .line 559
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "onDataTransferPhaseConfigNotificationReceived: Received data transferconfig notification for unknown sessionId = "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 569
    :cond_34
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    if-nez p3, :cond_3c

    .line 566
    invoke-virtual {p0, v0, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataTransferPhaseConfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void

    .line 569
    :cond_3c
    invoke-virtual {p0, v0, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataTransferPhaseConfigFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void
.end method

.method public onLogicalLinkClosed(JI)V
    .registers 5

    long-to-int p1, p1

    .line 772
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onLogicalLinkClosed(): connectId= "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", reason= "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UwbSessionManager"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSessionByConnectionIdentifier(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p2

    if-nez p2, :cond_34

    .line 777
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onLogicalLinkClosed(): received for unknown connectId: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 781
    :cond_34
    invoke-virtual {p2, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeLogicalLinkInfo(I)V

    .line 782
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p2, p1, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkClosed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;II)V

    return-void
.end method

.method public onLogicalLinkCreateNotification(JIII)V
    .registers 10

    long-to-int p1, p1

    .line 738
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSessionByConnectionIdentifier(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p2

    if-eqz p2, :cond_c

    .line 740
    invoke-virtual {p2, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getLogicalLinkInfo(I)Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;

    move-result-object v0

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 743
    :goto_d
    const-string v1, "UwbSessionManager"

    if-eqz p2, :cond_66

    if-nez v0, :cond_14

    goto :goto_66

    .line 749
    :cond_14
    new-instance v2, Landroid/uwb/LogicalLinkCreationParams$Builder;

    iget-object v3, v0, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->params:Landroid/uwb/LogicalLinkCreationParams;

    .line 750
    invoke-virtual {v3}, Landroid/uwb/LogicalLinkCreationParams;->getLinkLayerModeSelector()I

    move-result v3

    iget-object v0, v0, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->params:Landroid/uwb/LogicalLinkCreationParams;

    .line 751
    invoke-virtual {v0}, Landroid/uwb/LogicalLinkCreationParams;->getDestinationAddress()[B

    move-result-object v0

    invoke-static {v0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/uwb/LogicalLinkCreationParams$Builder;-><init>(ILandroid/uwb/UwbAddress;)V

    .line 752
    invoke-virtual {v2, p4}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setLogicalLinkClassLength(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object p4

    and-int/lit8 v0, p5, 0xf

    .line 753
    invoke-virtual {p4, v0}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setMaxSduTransmitSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object p4

    shr-int/lit8 p5, p5, 0x4

    and-int/lit8 p5, p5, 0xf

    .line 754
    invoke-virtual {p4, p5}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setMaxSduReceiveSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object p4

    .line 755
    invoke-virtual {p4}, Landroid/uwb/LogicalLinkCreationParams$Builder;->build()Landroid/uwb/LogicalLinkCreationParams;

    move-result-object p4

    const/4 p5, 0x3

    const/4 v0, 0x1

    if-eq p3, p5, :cond_4c

    if-ne p3, v0, :cond_46

    goto :goto_4c

    .line 765
    :cond_46
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p2, p4, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkCreated(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void

    .line 759
    :cond_4c
    :goto_4c
    new-instance p5, Ljava/lang/StringBuilder;

    const-string v2, "onLogicalLinkCreateNotification: Logical link creation failed with status: "

    invoke-direct {p5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    invoke-virtual {p2, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeLogicalLinkInfo(I)V

    .line 762
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p2, p4, v0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onLogicalLinkCreationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void

    .line 744
    :cond_66
    :goto_66
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onLogicalLinkCreateNotification: Missing UwbSession or LogicalLinkInfo for connectId: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onMulticastListUpdateNotificationReceived(Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;)V
    .registers 7

    .line 600
    const-string v0, "UwbSessionManager"

    const-string v1, "onMulticastListUpdateNotificationReceived"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getSessionId()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 603
    const-string p0, "UwbSessionManager"

    const-string p1, "onMulticastListUpdateNotificationReceived - invalid session"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 607
    :cond_1a
    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setMulticastListUpdateStatus(Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;)V

    const/4 v1, 0x0

    move v2, v1

    .line 610
    :goto_1f
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getNumOfControlee()I

    move-result v3

    if-ge v1, v3, :cond_53

    .line 611
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getStatus()[I

    move-result-object v2

    aget v2, v2, v1

    if-nez v2, :cond_45

    .line 614
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getOperationType()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_50

    .line 615
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v3

    monitor-enter v3

    .line 616
    :try_start_39
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingNotify()V

    .line 617
    monitor-exit v3

    goto :goto_53

    :catchall_42
    move-exception p0

    monitor-exit v3
    :try_end_44
    .catchall {:try_start_39 .. :try_end_44} :catchall_42

    throw p0

    .line 622
    :cond_45
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    .line 623
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getControleeUwbAddresses()[Landroid/uwb/UwbAddress;

    move-result-object v4

    aget-object v4, v4, v1

    .line 622
    invoke-virtual {v3, v0, v4, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeAddFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V

    :cond_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_53
    :goto_53
    if-eqz v2, :cond_5a

    .line 629
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingReconfigureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :cond_5a
    return-void
.end method

.method public onRadarDataMessageReceived(Lcom/android/server/uwb/data/UwbRadarData;)V
    .registers 4

    .line 539
    const-string v0, "UWB#onRadarDataMessageReceived"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 540
    iget-wide v0, p1, Lcom/android/server/uwb/data/UwbRadarData;->sessionId:J

    long-to-int v0, v0

    .line 541
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 543
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRadarDataMessageReceived(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbRadarData;)V

    goto :goto_1b

    .line 545
    :cond_14
    const-string p0, "UwbSessionManager"

    const-string p1, "Session is not initialized or Radar Data is Null"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    :goto_1b
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method public onRangeDataNotificationReceived(Lcom/android/server/uwb/data/UwbRangingData;)V
    .registers 4

    .line 373
    const-string v0, "UWB#onRangeDataNotificationReceived"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 374
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbRangingData;->getSessionId()J

    move-result-wide v0

    long-to-int v0, v0

    .line 375
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 378
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingResult(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbRangingData;)V

    .line 379
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager;->processRangeData(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 380
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager;->handleRangingResultErrorStreakTimers(Lcom/android/server/uwb/data/UwbRangingData;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    goto :goto_23

    .line 382
    :cond_1c
    const-string p0, "UwbSessionManager"

    const-string p1, "Session is not initialized or Ranging Data is Null"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    :goto_23
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method public onRemoteLogicalLinkRequested(JJI[BII)V
    .registers 10

    long-to-int p3, p3

    long-to-int p4, p1

    .line 790
    invoke-virtual {p0, p4}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p4

    if-nez p4, :cond_1c

    .line 792
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "onRemoteLogicalLinkRequested(): Unknown sessionId: "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UwbSessionManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 796
    :cond_1c
    invoke-static {p6}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p1

    .line 798
    new-instance p2, Landroid/uwb/LogicalLinkCreationParams$Builder;

    invoke-direct {p2, p5, p1}, Landroid/uwb/LogicalLinkCreationParams$Builder;-><init>(ILandroid/uwb/UwbAddress;)V

    .line 800
    invoke-virtual {p2, p7}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setLogicalLinkClassLength(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object p2

    and-int/lit8 p6, p8, 0xf

    .line 801
    invoke-virtual {p2, p6}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setMaxSduTransmitSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object p2

    shr-int/lit8 p6, p8, 0x4

    and-int/lit8 p6, p6, 0xf

    .line 802
    invoke-virtual {p2, p6}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setMaxSduReceiveSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object p2

    .line 803
    invoke-virtual {p2}, Landroid/uwb/LogicalLinkCreationParams$Builder;->build()Landroid/uwb/LogicalLinkCreationParams;

    move-result-object p2

    .line 805
    new-instance p6, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;

    const/4 v0, 0x0

    invoke-direct {p6, v0}, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 806
    invoke-virtual {p4}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    iput-object v0, p6, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 807
    iput-object p2, p6, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->params:Landroid/uwb/LogicalLinkCreationParams;

    .line 809
    invoke-virtual {p4, p3, p6}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->addLogicalLinkInfo(ILcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;)V

    .line 811
    new-instance p2, Landroid/uwb/LogicalLinkConnectionRequest$Builder;

    invoke-direct {p2, p3, p5, p1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;-><init>(IILandroid/uwb/UwbAddress;)V

    .line 813
    invoke-virtual {p2, p7}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->setMaxSduSizeLength(I)Landroid/uwb/LogicalLinkConnectionRequest$Builder;

    move-result-object p1

    .line 814
    invoke-virtual {p1, p8}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->setMaxSduSizeValue(I)Landroid/uwb/LogicalLinkConnectionRequest$Builder;

    move-result-object p1

    .line 815
    invoke-virtual {p1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->build()Landroid/uwb/LogicalLinkConnectionRequest;

    move-result-object p1

    .line 817
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, p4, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRemoteLogicalLinkRequested(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkConnectionRequest;)V

    return-void
.end method

.method public onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V
    .registers 3

    const/4 v0, 0x0

    .line 636
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    if-nez v0, :cond_f

    .line 638
    const-string p0, "UwbSessionManager"

    const-string p1, "UwbSession doesn\'t exist for SESSION_ID_RFTEST"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 642
    :cond_f
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRfTestNotificationReceived(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/rftest/RfNotificationEvent;)V

    return-void
.end method

.method public onSessionStatusNotificationReceived(JIII)V
    .registers 14

    .line 648
    const-string v0, "UwbSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSessionStatusNotificationReceived - Session ID : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", sessionToken: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", state : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 650
    invoke-static {p4}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->getSessionStateString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", reasonCode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 648
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    long-to-int v0, p1

    .line 652
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v2

    if-nez v2, :cond_3e

    .line 655
    const-string p0, "UwbSessionManager"

    const-string p1, "onSessionStatusNotificationReceived - invalid session"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 659
    :cond_3e
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v1

    .line 660
    invoke-virtual {p0, v0, p4}, Lcom/android/server/uwb/UwbSessionManager;->setCurrentSessionState(II)V

    .line 662
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getOperationType()I

    move-result v0

    const/4 v3, 0x6

    const/4 v4, 0x3

    if-ne v0, v3, :cond_4f

    if-eq p4, v4, :cond_59

    .line 664
    :cond_4f
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getOperationType()I

    move-result v0

    if-ne v0, v4, :cond_60

    if-ne p4, v4, :cond_60

    if-eqz p5, :cond_60

    .line 667
    :cond_59
    const-string v0, "UwbSessionManager"

    const-string v5, "Session status NTF is received due to in-band session state change"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    :cond_60
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v5

    monitor-enter v5

    .line 672
    :try_start_65
    invoke-virtual {v2, p5}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setLastSessionStatusNtfReasonCode(I)V

    .line 673
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingNotify()V

    .line 674
    monitor-exit v5
    :try_end_70
    .catchall {:try_start_65 .. :try_end_70} :catchall_b6

    const/4 v0, 0x1

    const/4 v5, 0x2

    if-eq p4, v0, :cond_9f

    if-eq p4, v4, :cond_7c

    :cond_76
    :goto_76
    move-object v1, p0

    move-wide v3, p1

    move v5, p3

    move v6, p4

    move v7, p5

    goto :goto_b2

    :cond_7c
    if-ne v1, v5, :cond_76

    .line 682
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    iget v1, v2, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChannel:I

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->updateChannelUsageOnRangingStopped(I)V

    if-eqz p5, :cond_95

    .line 685
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {v0, v2, p5}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStoppedWithUciReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 687
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {v0, v2}, Lcom/android/server/uwb/UwbMetrics;->longRangingStopEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 689
    :cond_95
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    sget-object v1, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_76

    :cond_9f
    if-ne v1, v5, :cond_ac

    .line 699
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    iget v1, v2, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChannel:I

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->updateChannelUsageOnRangingStopped(I)V

    .line 702
    :cond_ac
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    invoke-virtual {v0, v3, v2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V

    goto :goto_76

    .line 707
    :goto_b2
    invoke-direct/range {v1 .. v7}, Lcom/android/server/uwb/UwbSessionManager;->oemExtensionSessionStatusCb(Lcom/android/server/uwb/UwbSessionManager$UwbSession;JIII)V

    return-void

    :catchall_b6
    move-exception v0

    move-object p0, v0

    .line 674
    :try_start_b8
    monitor-exit v5
    :try_end_b9
    .catchall {:try_start_b8 .. :try_end_b9} :catchall_b6

    throw p0
.end method

.method public onUidImportance(II)V
    .registers 5

    .line 257
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 258
    new-instance v1, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/UwbSessionManager;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public declared-synchronized queryLogicalLinkMaxDataSizeBytes(Landroid/uwb/SessionHandle;I)I
    .registers 7

    const-string v0, "No UWB session found for connectId: "

    const-string v1, "Session does not exist for SessionHandle: "

    monitor-enter p0

    .line 1838
    :try_start_5
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_21

    .line 1839
    const-string p2, "UwbSessionManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1f

    .line 1840
    monitor-exit p0

    return v3

    :catchall_1f
    move-exception p1

    goto :goto_4f

    .line 1843
    :cond_21
    :try_start_21
    invoke-virtual {p0, p2}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSessionByConnectionIdentifier(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    if-nez p1, :cond_3a

    .line 1845
    const-string p1, "UwbSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catchall {:try_start_21 .. :try_end_38} :catchall_1f

    .line 1846
    monitor-exit p0

    return v3

    .line 1849
    :cond_3a
    :try_start_3a
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0
    :try_end_3f
    .catchall {:try_start_3a .. :try_end_3f} :catchall_1f

    .line 1850
    :try_start_3f
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p2, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->queryMaxDataSizeBytes(ILjava/lang/String;)I

    move-result p1

    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_3f .. :try_end_4a} :catchall_4c

    monitor-exit p0

    return p1

    :catchall_4c
    move-exception p1

    .line 1851
    :try_start_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    :try_start_4e
    throw p1

    :goto_4f
    monitor-exit p0
    :try_end_50
    .catchall {:try_start_4e .. :try_end_50} :catchall_1f

    throw p1
.end method

.method public declared-synchronized queryMaxDataSizeBytes(Landroid/uwb/SessionHandle;)I
    .registers 5

    monitor-enter p0

    .line 1817
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 1821
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1822
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    if-eqz p1, :cond_30

    .line 1827
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_2e

    .line 1828
    :try_start_1a
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v2

    .line 1829
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object p1

    .line 1828
    invoke-virtual {v1, v2, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->queryMaxDataSizeBytes(ILjava/lang/String;)I

    move-result p1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_1a .. :try_end_29} :catchall_2b

    monitor-exit p0

    return p1

    :catchall_2b
    move-exception p1

    .line 1830
    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    :try_start_2d
    throw p1

    :catchall_2e
    move-exception p1

    goto :goto_40

    .line 1824
    :cond_30
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "UwbSession not found"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1818
    :cond_38
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Not initialized session ID"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1830
    :goto_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_2d .. :try_end_41} :catchall_2e

    throw p1
.end method

.method public rangingRoundsUpdateDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 1808
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 1809
    iput-object p1, v0, Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1810
    iput-object p2, v0, Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;->params:Landroid/os/PersistableBundle;

    .line 1812
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 p1, 0x8

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized reconfigure(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)I
    .registers 4

    monitor-enter p0

    .line 1678
    :try_start_1
    sget-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->REQUESTED_BY_API:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/uwb/UwbSessionManager;->reconfigureInternal(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I

    move-result p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return p1

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method removeFromNonPrivilegedUidToFiraSessionTableIfNecessary(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 7

    .line 2245
    const-string v0, "No sessions found for uid: "

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionType()B

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_f

    .line 2249
    :cond_9
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAnyNonPrivilegedAppInAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    if-nez v1, :cond_10

    :goto_f
    return-void

    .line 2253
    :cond_10
    const-string v2, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Detected end of non privileged FIRA session from "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2255
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v2

    .line 2256
    :try_start_26
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2257
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getUid()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 2256
    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_51

    .line 2259
    const-string p0, "UwbSessionManager"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2260
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2259
    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2261
    monitor-exit v2

    return-void

    :catchall_4f
    move-exception p0

    goto :goto_69

    .line 2263
    :cond_51
    invoke-interface {v3, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 2264
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_67

    .line 2265
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mNonPrivilegedUidToFiraSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2266
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getUid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 2265
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2268
    :cond_67
    monitor-exit v2

    return-void

    :goto_69
    monitor-exit v2
    :try_end_6a
    .catchall {:try_start_26 .. :try_end_6a} :catchall_4f

    throw p0
.end method

.method removeSession(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 4

    if-eqz p1, :cond_55

    .line 2204
    :try_start_2
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_a
    .catch Ljava/util/NoSuchElementException; {:try_start_2 .. :try_end_a} :catch_b

    goto :goto_22

    .line 2206
    :catch_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unlinkToDeath fail - sessionID : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbSessionManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2208
    :goto_22
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->removeAdvertiserData(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 2209
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->close()V

    .line 2210
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->removeFromNonPrivilegedUidToFiraSessionTableIfNecessary(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 2211
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->isDataDeliveryPermissionCheckNeeded()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 2212
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 2213
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 2212
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbInjector;->finishUwbRangingPermissionForDataDelivery(Landroid/content/AttributionSource;)V

    .line 2215
    :cond_3a
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2216
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2217
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/util/LruList;->add(Ljava/lang/Object;)V

    :cond_55
    return-void
.end method

.method public declared-synchronized sendData(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 7

    monitor-enter p0

    .line 1684
    :try_start_1
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 1685
    iput-object p1, v0, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1686
    iput-object p2, v0, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    .line 1687
    iput-object p3, v0, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    .line 1688
    iput-object p4, v0, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->data:[B

    .line 1690
    iget-object p1, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/4 p2, 0x7

    invoke-virtual {p1, p2, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 1691
    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public setCurrentSessionState(II)V
    .registers 3

    .line 1439
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 1441
    invoke-virtual {p0, p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setSessionState(I)V

    :cond_9
    return-void
.end method

.method public setDataTransferPhaseConfig(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 1743
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1748
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 1749
    iput-object p1, v0, Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1750
    iput-object p2, v0, Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;->params:Landroid/os/PersistableBundle;

    .line 1752
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 p1, 0xb

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V

    return-void

    .line 1744
    :cond_18
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 1745
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p0

    .line 1744
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Not initialized session ID: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1745
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setHybridSessionControleeConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 1724
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1729
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 1730
    iput-object p1, v0, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1731
    iput-object p2, v0, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->params:Landroid/os/PersistableBundle;

    .line 1733
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 p1, 0xa

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V

    return-void

    .line 1725
    :cond_18
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 1726
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p0

    .line 1725
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Not initialized session ID: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1726
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setHybridSessionControllerConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 1703
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1708
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;-><init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V

    .line 1709
    iput-object p1, v0, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1710
    iput-object p2, v0, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;->params:Landroid/os/PersistableBundle;

    .line 1712
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 p1, 0x9

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V

    return-void

    .line 1704
    :cond_18
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 1705
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p0

    .line 1704
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Not initialized session ID: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1705
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public declared-synchronized startRanging(Landroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V
    .registers 7

    const-string v0, "startRanging() - sessionId: "

    monitor-enter p0

    .line 1036
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->isExistedSession(Landroid/uwb/SessionHandle;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 1037
    const-string p1, "UwbSessionManager"

    const-string p2, "Not initialized session ID"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    .line 1038
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    goto/16 :goto_c9

    .line 1041
    :cond_15
    :try_start_15
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1042
    const-string v2, "UwbSessionManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionHandle: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1045
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p1

    .line 1047
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbSessionManager;->getCurrentSessionState(I)I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-ne v0, v1, :cond_a6

    .line 1049
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "aliro"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    if-eqz p2, :cond_54

    instance-of v0, p2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    if-eqz v0, :cond_5a

    .line 1051
    :cond_54
    check-cast p2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    .line 1052
    invoke-virtual {p1, p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->updateAliroParamsOnStart(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;)V

    goto :goto_a0

    .line 1053
    :cond_5a
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ccc"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    if-eqz p2, :cond_6c

    instance-of v0, p2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    if-eqz v0, :cond_72

    .line 1055
    :cond_6c
    check-cast p2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    .line 1056
    invoke-virtual {p1, p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->updateCccParamsOnStart(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;)V

    goto :goto_a0

    .line 1057
    :cond_72
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fira"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82

    .line 1059
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->updateFiraParamsOnStartIfChanged()V

    goto :goto_a0

    .line 1060
    :cond_82
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "rftest"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 1061
    instance-of v0, p2, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    if-eqz v0, :cond_9e

    .line 1062
    check-cast p2, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    invoke-virtual {p1, p2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setRfTestStartSessionParams(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;)V

    .line 1063
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    const/16 v0, 0xc

    invoke-virtual {p2, v0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V
    :try_end_9e
    .catchall {:try_start_15 .. :try_end_9e} :catchall_12

    .line 1065
    :cond_9e
    monitor-exit p0

    return-void

    .line 1067
    :cond_a0
    :goto_a0
    :try_start_a0
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mEventTask:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    invoke-virtual {p2, v2, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->execute(ILjava/lang/Object;)V

    goto :goto_c7

    :cond_a6
    if-ne v0, v2, :cond_b6

    .line 1069
    const-string p2, "UwbSessionManager"

    const-string v0, "session is already ranging"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    goto :goto_c7

    .line 1073
    :cond_b6
    const-string p2, "UwbSessionManager"

    const-string v0, "session can\'t start ranging"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mSessionNotificationManager:Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-virtual {p2, p1, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 1076
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    invoke-virtual {p2, p1, v2}, Lcom/android/server/uwb/UwbMetrics;->longRangingStartEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    :try_end_c7
    .catchall {:try_start_a0 .. :try_end_c7} :catchall_12

    .line 1078
    :goto_c7
    monitor-exit p0

    return-void

    :goto_c9
    :try_start_c9
    monitor-exit p0
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_12

    throw p1
.end method

.method public declared-synchronized stopRanging(Landroid/uwb/SessionHandle;)V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 1244
    :try_start_2
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionManager;->stopRangingInternal(Landroid/uwb/SessionHandle;Z)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_7

    .line 1245
    monitor-exit p0

    return-void

    :catchall_7
    move-exception p1

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw p1
.end method

.method updateDeviceRole(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)Z
    .registers 4

    .line 510
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p0

    instance-of p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz p0, :cond_2c

    .line 511
    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fgetmParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p0

    check-cast p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 513
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result v0

    if-nez v0, :cond_25

    .line 514
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBuilder()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 515
    invoke-virtual {p0, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 516
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->-$$Nest$fputmParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    const/4 p0, 0x1

    return p0

    .line 519
    :cond_25
    const-string p0, "UwbSessionManager"

    const-string p1, "Device role update received for controller device type"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2c
    const/4 p0, 0x0

    return p0
.end method

.method public updatePose(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 576
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 577
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object p0

    if-nez p0, :cond_f

    return-void

    .line 584
    :cond_f
    invoke-static {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->updatePose(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;)V

    return-void
.end method
