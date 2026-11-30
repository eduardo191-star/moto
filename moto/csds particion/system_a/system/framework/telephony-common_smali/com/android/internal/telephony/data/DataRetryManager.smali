.class public Lcom/android/internal/telephony/data/DataRetryManager;
.super Landroid/os/Handler;
.source "DataRetryManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;,
        Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;,
        Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;,
        Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;,
        Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;,
        Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;,
        Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;,
        Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;
    }
.end annotation


# static fields
.field protected static final blacklist EVENT_DATA_HANDOVER_RETRY:I = 0x4

.field protected static final blacklist EVENT_DATA_SETUP_RETRY:I = 0x3

.field public static final blacklist RESET_REASON_MODEM_RESTART:I = 0x3

.field private static final blacklist RETRY_LONG_DELAY_TIMER_THRESHOLD_MILLIS:J


# instance fields
.field private final blacklist mAlarmManager:Landroid/app/AlarmManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDataHandoverRetryRuleList:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataRetryEntries:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDataRetryManagerCallbacks:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDataServiceManagers:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/telephony/data/DataServiceManager;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mDataSetupRetryRuleList:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mDataThrottlingEntries:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mLogTag:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mRil:Lcom/android/internal/telephony/CommandsInterface;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$-rbfxZG7yG1rz-1FDi7sHRQyuFE(JLjava/lang/String;ILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onDataProfileUnthrottled$17(JLjava/lang/String;ILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$2ZfjGYjcdagJJ0HBYTKQR6waXUI(Lcom/android/internal/telephony/data/DataRetryManager;IIZJLjava/lang/Integer;)Landroid/telephony/data/ThrottleStatus;
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$notifyThrottleStatus$25(IIZJLjava/lang/Integer;)Landroid/telephony/data/ThrottleStatus;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$2vdc98aHBwVF1rpZYR9_k2id3Eo(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onReset$9(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9LyEsX_1ykR2sFrLsvpELfpu3K4(Ljava/util/List;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$notifyThrottleStatus$27(Ljava/util/List;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9PKAZ5Nsl1ZBDqzWOOSlKxbLVjw(Lcom/android/internal/telephony/data/DataRetryManager;Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$throttleDataProfile$12(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$DHzg-icQBJZR6yLsWu3csRvrlW8(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$notifyThrottleStatus$26(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$LAk0755WFBHo6Pr7J9g7jVaeTKE(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onCancelPendingHandoverRetry$22(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$RCiDpDPuCMwZfE5txSNSnzuoLbs(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$handleMessage$2(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$RRkrEdaCQoZ9Q8R5vBZaZA1xkxE(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onCancelPendingHandoverRetry$21(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Riz2CVeZjColYAJbZ5MpZU0YxMs(Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onDataProfileUnthrottled$14(Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$SUzh3cjg4p6V2NnAli9plZQJEIw(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onDataProfileUnthrottled$15(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$UUIvSgaAON5yBXmuT5FhIDkhT9c(Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$handleMessage$3(Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$UwHzxSO00TZ4wbgZU7r72R8TAbE(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$handleMessage$0(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ZVq4DTdy0u4Sy48rpxV6tosIhAw(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onEvaluateDataHandoverRetry$6(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$b9yHI4KKiKVH8AbSzldYqImAClU(Lcom/android/internal/telephony/data/DataNetwork;JLcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onCancelPendingHandoverRetry$23(Lcom/android/internal/telephony/data/DataNetwork;JLcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$bbEEk4RfzXl3KPbHq98dOFwettc(Lcom/android/internal/telephony/data/DataRetryManager;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$schedule$10(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$cSvEBxwQN_CNpUcZwAn5UkAVs2A(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$cancelRetriesForDataProfile$18(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$ePYXJN30e_Fmw-1VX5D6efmyULE(Lcom/android/internal/telephony/data/DataRetryManager;JILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onDataProfileUnthrottled$13(JILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$fJtMTiH2N6l0Sp51IEiZ2yd6eac(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$isAnyHandoverRetryScheduled$28(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$iiUA7zgEk8NT_nHkeCYjam5Za1M(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onEvaluateDataHandoverRetry$7(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$kK-nx8aJm4pHHO62DAEn-Z-_YuA(Lcom/android/internal/telephony/data/DataRetryManager;Lcom/android/internal/telephony/data/DataNetwork;IJ)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$evaluateDataHandoverRetry$5(Lcom/android/internal/telephony/data/DataNetwork;IJ)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$krlQxpUP30gXH2NW73P3oO-AEXQ(Lcom/android/internal/telephony/data/DataRetryManager;Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$evaluateDataSetupRetry$4(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$m1cIcYqporvBDIzvqoAWhNCB0gk(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onDataProfileUnthrottled$16(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$mUfRy3mX3HoaSQZ6Q8aOwpJ5T6o(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onCancelPendingHandoverRetry$24(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$piQqWOajDhGOjB6l3HG7ojRJFgE(ILcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onAlarmIntentRetry$11(ILcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$rQvP_nv0cOpkepOqh3PytsliJYU(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$cancelRetriesForDataProfile$19(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$sFrftEt7V4UEsc2poOcYnV4U4c8(Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$handleMessage$1(Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$slM8ajPNRoBoKO_Qors9g58BiKQ(Landroid/telephony/data/DataProfile;JILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$isDataProfileThrottled$20(Landroid/telephony/data/DataProfile;JILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$tGG2lOZKLOrOa2aQt2vPKQBRbCM(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataRetryManager;->lambda$onReset$8(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$monAlarmIntentRetry(Lcom/android/internal/telephony/data/DataRetryManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->onAlarmIntentRetry(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monCarrierConfigUpdated(Lcom/android/internal/telephony/data/DataRetryManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataRetryManager;->onCarrierConfigUpdated()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 117
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    .line 118
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/data/DataRetryManager;->RETRY_LONG_DELAY_TIMER_THRESHOLD_MILLIS:J

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Landroid/util/SparseArray;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 8
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Lcom/android/internal/telephony/data/DataNetworkController;",
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/telephony/data/DataServiceManager;",
            ">;",
            "Landroid/os/Looper;",
            "Lcom/android/internal/telephony/flags/FeatureFlags;",
            "Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;",
            ")V"
        }
    .end annotation

    .line 1024
    invoke-direct {p0, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 168
    new-instance p4, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x80

    invoke-direct {p4, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 179
    new-instance p4, Landroid/util/ArraySet;

    invoke-direct {p4}, Landroid/util/ArraySet;-><init>()V

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryManagerCallbacks:Ljava/util/Set;

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataSetupRetryRuleList:Ljava/util/List;

    .line 199
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataHandoverRetryRuleList:Ljava/util/List;

    .line 203
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    .line 211
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    .line 1025
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1026
    iget-object v0, p1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mRil:Lcom/android/internal/telephony/CommandsInterface;

    .line 1027
    iput-object p5, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 1028
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DRM-"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    iput-object p5, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mLogTag:Ljava/lang/String;

    .line 1029
    invoke-interface {p4, p6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1031
    iput-object p3, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataServiceManagers:Landroid/util/SparseArray;

    .line 1032
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object p3

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1033
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataProfileManager()Lcom/android/internal/telephony/data/DataProfileManager;

    move-result-object p4

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    .line 1034
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p4

    const-class p5, Landroid/app/AlarmManager;

    invoke-virtual {p4, p5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/app/AlarmManager;

    iput-object p4, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 1036
    new-instance p4, Lcom/android/internal/telephony/data/DataRetryManager$1;

    new-instance p5, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda10;

    invoke-direct {p5, p0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;)V

    invoke-direct {p4, p0, p5}, Lcom/android/internal/telephony/data/DataRetryManager$1;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {p3, p4}, Lcom/android/internal/telephony/data/DataConfigManager;->registerCallback(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    .line 1043
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getAccessNetworksManager()Lcom/android/internal/telephony/data/AccessNetworksManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getAvailableTransports()[I

    move-result-object p1

    array-length p3, p1

    const/4 p4, 0x0

    :goto_84
    if-ge p4, p3, :cond_97

    aget p5, p1, p4

    .line 1044
    iget-object p6, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataServiceManagers:Landroid/util/SparseArray;

    invoke-virtual {p6, p5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/android/internal/telephony/data/DataServiceManager;

    const/4 p6, 0x6

    .line 1045
    invoke-virtual {p5, p0, p6}, Lcom/android/internal/telephony/data/DataServiceManager;->registerForApnUnthrottled(Landroid/os/Handler;I)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_84

    .line 1047
    :cond_97
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    new-instance p3, Lcom/android/internal/telephony/data/DataRetryManager$2;

    new-instance p4, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda10;

    invoke-direct {p4, p0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;)V

    invoke-direct {p3, p0, p4}, Lcom/android/internal/telephony/data/DataRetryManager$2;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {p1, p3}, Lcom/android/internal/telephony/data/DataProfileManager;->registerCallback(Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V

    .line 1053
    new-instance p1, Lcom/android/internal/telephony/data/DataRetryManager$3;

    new-instance p3, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda10;

    invoke-direct {p3, p0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;)V

    invoke-direct {p1, p0, p3}, Lcom/android/internal/telephony/data/DataRetryManager$3;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->registerDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 1077
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mRil:Lcom/android/internal/telephony/CommandsInterface;

    const/16 p2, 0x8

    const/4 p3, 0x0

    invoke-interface {p1, p0, p2, p3}, Lcom/android/internal/telephony/CommandsInterface;->registerForOn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1078
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mRil:Lcom/android/internal/telephony/CommandsInterface;

    const/16 p2, 0x9

    invoke-interface {p1, p0, p2, p3}, Lcom/android/internal/telephony/CommandsInterface;->registerForModemReset(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1080
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->useAlarmCallback()Z

    move-result p1

    if-nez p1, :cond_e2

    .line 1082
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 1083
    const-string p2, "com.android.internal.telephony.data.ACTION_RETRY"

    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1084
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance p4, Lcom/android/internal/telephony/data/DataRetryManager$4;

    invoke-direct {p4, p0}, Lcom/android/internal/telephony/data/DataRetryManager$4;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;)V

    invoke-virtual {p2, p4, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1096
    :cond_e2
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldResetDataThrottlingWhenTacChanges()Z

    move-result p1

    if-eqz p1, :cond_f5

    .line 1097
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p1

    const/16 p2, 0xa

    invoke-virtual {p1, p0, p2, p3}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForAreaCodeChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    :cond_f5
    return-void
.end method

.method private blacklist cancelRetriesForDataProfile(Landroid/telephony/data/DataProfile;I)V
    .registers 5
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1737
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cancelRetriesForDataProfile: Canceling pending retries for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1738
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda21;

    invoke-direct {v0, p1, p2}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda21;-><init>(Landroid/telephony/data/DataProfile;I)V

    .line 1739
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda22;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda22;-><init>()V

    .line 1752
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private blacklist getRetryFailedCount(ILcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;I)I
    .registers 10
    .param p2    # Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1478
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    move v2, v1

    :goto_a
    if-ltz v0, :cond_8e

    .line 1479
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz v3, :cond_8a

    .line 1480
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    .line 1482
    iget-object v4, v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_8a

    .line 1486
    :cond_27
    iget v4, v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->setupRetryType:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_8a

    iget v4, v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->transport:I

    if-ne v4, p3, :cond_8a

    .line 1488
    iget-object v4, v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_63

    .line 1490
    const-string v3, "Invalid data retry entry detected"

    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1491
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mDataRetryEntries="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/data/DataRetryManager;->loge(Ljava/lang/String;)V

    .line 1492
    const-string v4, "afeab78c-c0b0-49fc-a51f-f766814d7aa6"

    .line 1493
    invoke-static {v4}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1495
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v5

    .line 1492
    invoke-static {v4, v3, v5}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;I)V

    goto :goto_8a

    .line 1498
    :cond_63
    iget-object v4, v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v4, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {v4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v4

    if-ne v4, p1, :cond_8a

    iget-object v4, v3, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->appliedDataRetryRule:Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;

    .line 1500
    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8a

    .line 1501
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v4

    const/4 v5, 0x3

    if-eq v4, v5, :cond_8e

    .line 1502
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_88

    goto :goto_8e

    :cond_88
    add-int/lit8 v2, v2, 0x1

    :cond_8a
    :goto_8a
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_a

    :cond_8e
    :goto_8e
    return v2
.end method

.method private blacklist getRetryFailedCount(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;)I
    .registers 8
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1450
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_9
    if-ltz v0, :cond_3d

    .line 1451
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    if-eqz v2, :cond_3a

    .line 1452
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    .line 1453
    iget-object v3, v2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    if-ne v3, p1, :cond_3a

    iget-object v3, v2, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->appliedDataRetryRule:Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;

    .line 1454
    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 1455
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_3d

    .line 1456
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_38

    goto :goto_3d

    :cond_38
    add-int/lit8 v1, v1, 0x1

    :cond_3a
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    :cond_3d
    :goto_3d
    return v1
.end method

.method private blacklist isRetryCancelled(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 5
    .param p1    # Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x1

    if-eqz p1, :cond_b

    .line 1155
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v1

    if-ne v1, v0, :cond_b

    const/4 p0, 0x0

    return p0

    .line 1158
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Retry was removed earlier. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    return v0
.end method

.method private static synthetic blacklist lambda$cancelRetriesForDataProfile$18(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 6

    .line 1740
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2d

    .line 1741
    instance-of v0, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz v0, :cond_1c

    .line 1742
    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    .line 1743
    iget-object v0, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1b

    iget p0, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->transport:I

    if-ne p1, p0, :cond_1b

    move v1, v2

    :cond_1b
    return v1

    .line 1745
    :cond_1c
    instance-of p1, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    if-eqz p1, :cond_2d

    .line 1746
    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    .line 1747
    iget-object p1, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_2d
    return v1
.end method

.method private static synthetic blacklist lambda$cancelRetriesForDataProfile$19(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 2

    const/4 v0, 0x4

    .line 1752
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    return-void
.end method

.method private synthetic blacklist lambda$evaluateDataHandoverRetry$5(Lcom/android/internal/telephony/data/DataNetwork;IJ)V
    .registers 5

    .line 1340
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->onEvaluateDataHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;IJ)V

    return-void
.end method

.method private synthetic blacklist lambda$evaluateDataSetupRetry$4(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .registers 7

    .line 1204
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/telephony/data/DataRetryManager;->onEvaluateDataSetupRetry(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$0(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V
    .registers 2

    .line 1110
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;->onDataNetworkSetupRetry(Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$1(Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 3

    .line 1109
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda20;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda20;-><init>(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$2(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V
    .registers 2

    .line 1117
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;->onDataNetworkHandoverRetry(Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$3(Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 3

    .line 1116
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda24;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda24;-><init>(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$isAnyHandoverRetryScheduled$28(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)Z
    .registers 4

    .line 1901
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    if-ne p1, p0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method private static synthetic blacklist lambda$isDataProfileThrottled$20(Landroid/telephony/data/DataProfile;JILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 7

    .line 1811
    iget-object v0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0, p0}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    iget-wide v0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->expirationTimeMillis:J

    cmp-long p0, v0, p1

    if-lez p0, :cond_14

    iget p0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->transport:I

    if-ne p0, p3, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private synthetic blacklist lambda$notifyThrottleStatus$25(IIZJLjava/lang/Integer;)Landroid/telephony/data/ThrottleStatus;
    .registers 8

    .line 1874
    new-instance v0, Landroid/telephony/data/ThrottleStatus$Builder;

    invoke-direct {v0}, Landroid/telephony/data/ThrottleStatus$Builder;-><init>()V

    .line 1875
    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result p6

    invoke-virtual {v0, p6}, Landroid/telephony/data/ThrottleStatus$Builder;->setApnType(I)Landroid/telephony/data/ThrottleStatus$Builder;

    move-result-object p6

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1876
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {p6, p0}, Landroid/telephony/data/ThrottleStatus$Builder;->setSlotIndex(I)Landroid/telephony/data/ThrottleStatus$Builder;

    move-result-object p0

    .line 1877
    invoke-virtual {p0, p1}, Landroid/telephony/data/ThrottleStatus$Builder;->setRetryType(I)Landroid/telephony/data/ThrottleStatus$Builder;

    move-result-object p0

    .line 1878
    invoke-virtual {p0, p2}, Landroid/telephony/data/ThrottleStatus$Builder;->setTransportType(I)Landroid/telephony/data/ThrottleStatus$Builder;

    move-result-object p0

    if-eqz p3, :cond_25

    .line 1880
    invoke-virtual {p0}, Landroid/telephony/data/ThrottleStatus$Builder;->setNoThrottle()Landroid/telephony/data/ThrottleStatus$Builder;

    goto :goto_28

    .line 1882
    :cond_25
    invoke-virtual {p0, p4, p5}, Landroid/telephony/data/ThrottleStatus$Builder;->setThrottleExpiryTimeMillis(J)Landroid/telephony/data/ThrottleStatus$Builder;

    .line 1884
    :goto_28
    invoke-virtual {p0}, Landroid/telephony/data/ThrottleStatus$Builder;->build()Landroid/telephony/data/ThrottleStatus;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$notifyThrottleStatus$26(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Ljava/util/List;)V
    .registers 2

    .line 1887
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;->onThrottleStatusChanged(Ljava/util/List;)V

    return-void
.end method

.method private static synthetic blacklist lambda$notifyThrottleStatus$27(Ljava/util/List;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 3

    .line 1886
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda30;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda30;-><init>(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Ljava/util/List;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onAlarmIntentRetry$11(ILcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 2

    .line 1570
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static synthetic blacklist lambda$onCancelPendingHandoverRetry$21(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 3

    .line 1831
    instance-of v0, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    iget-object v0, v0, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    if-ne v0, p0, :cond_13

    .line 1833
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_13

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    return p1
.end method

.method private static synthetic blacklist lambda$onCancelPendingHandoverRetry$22(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 2

    const/4 v0, 0x4

    .line 1834
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$onCancelPendingHandoverRetry$23(Lcom/android/internal/telephony/data/DataNetwork;JLcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 6

    .line 1838
    iget-object v0, p3, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    if-ne p0, v0, :cond_c

    iget-wide v0, p3, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->expirationTimeMillis:J

    cmp-long p0, v0, p1

    if-lez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private static synthetic blacklist lambda$onCancelPendingHandoverRetry$24(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 2

    .line 1850
    iget-object p1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    if-ne p0, p1, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method private synthetic blacklist lambda$onDataProfileUnthrottled$13(JILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 7

    .line 1654
    iget-wide v0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->expirationTimeMillis:J

    cmp-long p1, v0, p1

    if-lez p1, :cond_14

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 1655
    invoke-interface {p0}, Lcom/android/internal/telephony/flags/FeatureFlags;->unthrottleCheckTransport()Z

    move-result p0

    if-eqz p0, :cond_12

    iget p0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->transport:I

    if-ne p0, p3, :cond_14

    :cond_12
    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static synthetic blacklist lambda$onDataProfileUnthrottled$14(Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 1

    .line 1658
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static synthetic blacklist lambda$onDataProfileUnthrottled$15(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 2

    .line 1659
    iget-object p1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object p1

    .line 1660
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$onDataProfileUnthrottled$16(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 2

    .line 1662
    iget-object p1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object p1

    .line 1663
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object p0

    .line 1662
    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$onDataProfileUnthrottled$17(JLjava/lang/String;ILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 7

    .line 1669
    iget-wide v0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->expirationTimeMillis:J

    cmp-long p0, v0, p0

    if-lez p0, :cond_24

    iget-object p0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    .line 1670
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    if-eqz p0, :cond_24

    iget-object p0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    .line 1671
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    iget p0, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->transport:I

    if-ne p0, p3, :cond_24

    const/4 p0, 0x1

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    :goto_25
    return p0
.end method

.method private static synthetic blacklist lambda$onEvaluateDataHandoverRetry$6(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 1382
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;->onDataNetworkHandoverRetryStopped(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onEvaluateDataHandoverRetry$7(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 3

    .line 1381
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda31;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda31;-><init>(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onReset$8(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z
    .registers 2

    .line 1426
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static synthetic blacklist lambda$onReset$9(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 2

    const/4 v0, 0x4

    .line 1427
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    return-void
.end method

.method private synthetic blacklist lambda$schedule$10(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 4

    .line 1544
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAlarm retry "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1545
    instance-of v0, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz v0, :cond_1a

    const/4 v0, 0x3

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x4

    :goto_1b
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private synthetic blacklist lambda$throttleDataProfile$12(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;)Z
    .registers 5

    .line 1604
    iget-object v0, p3, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1, v0}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 1605
    invoke-interface {p0}, Lcom/android/internal/telephony/flags/FeatureFlags;->unthrottleCheckTransport()Z

    move-result p0

    if-eqz p0, :cond_14

    iget p0, p3, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->transport:I

    if-ne p0, p2, :cond_16

    :cond_14
    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private blacklist notifyThrottleStatus(Landroid/telephony/data/DataProfile;JII)V
    .registers 15
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1865
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_47

    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    move v6, v0

    goto :goto_11

    :cond_10
    move v6, v1

    :goto_11
    if-eqz v6, :cond_1a

    .line 1869
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting;->setPermanentFailed(Z)V

    .line 1871
    :cond_1a
    new-instance v0, Ljava/util/ArrayList;

    .line 1872
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnTypes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda26;

    move-object v2, v1

    move-object v3, p0

    move v4, p4

    move v5, p5

    move-wide v7, p2

    invoke-direct/range {v2 .. v8}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda26;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;IIZJ)V

    .line 1873
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 1885
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1886
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryManagerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda27;

    invoke-direct {p1, v0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda27;-><init>(Ljava/util/List;)V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_47
    return-void
.end method

.method private blacklist onAlarmIntentRetry(I)V
    .registers 5

    .line 1569
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda28;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda28;-><init>(I)V

    .line 1570
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1571
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    .line 1572
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;

    .line 1573
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAlarmIntentRetry: found "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " with hashcode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    if-eqz v0, :cond_46

    .line 1575
    instance-of p1, v0, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz p1, :cond_3e

    const/4 p1, 0x3

    goto :goto_3f

    :cond_3e
    const/4 p1, 0x4

    :goto_3f
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_46
    return-void
.end method

.method private blacklist onCancelPendingHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 10
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1830
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda16;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda16;-><init>(Lcom/android/internal/telephony/data/DataNetwork;)V

    .line 1831
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda17;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda17;-><init>()V

    .line 1834
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1836
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1837
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda18;

    invoke-direct {v3, p1, v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda18;-><init>(Lcom/android/internal/telephony/data/DataNetwork;J)V

    .line 1838
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1839
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    if-nez v0, :cond_38

    return-void

    .line 1843
    :cond_38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCancelPendingHandoverRetry removed throttling entry:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    .line 1844
    iget-object v1, v0, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    .line 1845
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v3

    .line 1846
    iget v7, v0, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->transport:I

    const-wide/16 v4, -0x1

    const/4 v6, 0x3

    move-object v2, p0

    .line 1848
    invoke-direct/range {v2 .. v7}, Lcom/android/internal/telephony/data/DataRetryManager;->notifyThrottleStatus(Landroid/telephony/data/DataProfile;JII)V

    .line 1850
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda19;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda19;-><init>(Lcom/android/internal/telephony/data/DataNetwork;)V

    invoke-interface {p0, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method private blacklist onCarrierConfigUpdated()V
    .registers 3

    const/4 v0, 0x5

    .line 1166
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->onReset(I)V

    .line 1167
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataSetupRetryRules()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataSetupRetryRuleList:Ljava/util/List;

    .line 1168
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataHandoverRetryRules()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataHandoverRetryRuleList:Ljava/util/List;

    .line 1169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataConfigUpdated: mDataSetupRetryRuleList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataSetupRetryRuleList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDataHandoverRetryRuleList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataHandoverRetryRuleList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist onDataProfileUnthrottled(Landroid/telephony/data/DataProfile;Ljava/lang/String;IZZ)V
    .registers 16
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1641
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataProfileUnthrottled: dataProfile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", apn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", transport="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1642
    invoke-static {p3}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", remove="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1641
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    .line 1645
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1646
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_77

    .line 1653
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    .line 1654
    new-instance v2, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, v1, p3}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;JI)V

    invoke-interface {p2, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 1656
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_62

    .line 1657
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda5;-><init>()V

    .line 1658
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda6;-><init>(Landroid/telephony/data/DataProfile;)V

    .line 1659
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 1662
    :cond_62
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda7;-><init>(Landroid/telephony/data/DataProfile;)V

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 1665
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Ljava/util/List;

    goto :goto_93

    :cond_77
    if-eqz p2, :cond_93

    .line 1668
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v2, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0, v1, p2, p3}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda8;-><init>(JLjava/lang/String;I)V

    .line 1669
    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 1673
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Ljava/util/List;

    .line 1676
    :cond_93
    :goto_93
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9f

    .line 1677
    const-string p1, "onDataProfileUnthrottled: Nothing to unthrottle."

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    return-void

    .line 1682
    :cond_9f
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 p1, 0x0

    .line 1685
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    iget p2, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->retryType:I

    const/4 v0, 0x1

    const/4 v1, 0x3

    const/4 v3, 0x2

    if-ne p2, v3, :cond_bc

    .line 1686
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    move v8, v3

    goto :goto_d6

    .line 1688
    :cond_bc
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    iget p2, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->retryType:I

    if-ne p2, v1, :cond_d4

    .line 1689
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object p1

    move v8, v1

    goto :goto_d6

    :cond_d4
    const/4 p1, 0x0

    move v8, v0

    :goto_d6
    if-eqz p1, :cond_e3

    const-wide/16 v6, -0x1

    move-object v4, p0

    move-object v5, p1

    move v9, p3

    .line 1697
    invoke-direct/range {v4 .. v9}, Lcom/android/internal/telephony/data/DataRetryManager;->notifyThrottleStatus(Landroid/telephony/data/DataProfile;JII)V

    .line 1700
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/data/DataRetryManager;->cancelRetriesForDataProfile(Landroid/telephony/data/DataProfile;I)V

    .line 1703
    :cond_e3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onDataProfileUnthrottled: Removing the following throttling entries. "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    if-eqz p5, :cond_153

    .line 1706
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_fd
    :goto_fd
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_153

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    .line 1708
    iget p3, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->retryType:I

    const-wide/16 v4, 0x0

    if-ne p3, v3, :cond_138

    .line 1709
    new-instance p3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    invoke-direct {p3}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;-><init>()V

    iget-object p5, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    .line 1710
    invoke-virtual {p3, p5}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setDataProfile(Landroid/telephony/data/DataProfile;)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p3

    iget p5, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->transport:I

    .line 1711
    invoke-virtual {p3, p5}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setTransport(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p3

    .line 1712
    invoke-virtual {p3, v0}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setSetupRetryType(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p3

    iget-object p2, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 1713
    invoke-virtual {p3, p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p2

    .line 1714
    invoke-virtual {p2, v4, v5}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setRetryDelay(J)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    .line 1715
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->build()Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    move-result-object p2

    .line 1709
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    goto :goto_fd

    :cond_138
    if-ne p3, v1, :cond_fd

    .line 1717
    new-instance p3, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    invoke-direct {p3}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;-><init>()V

    iget-object p2, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    .line 1718
    invoke-virtual {p3, p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;->setDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    move-result-object p2

    .line 1719
    invoke-virtual {p2, v4, v5}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setRetryDelay(J)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    .line 1720
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;->build()Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    move-result-object p2

    .line 1717
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    goto :goto_fd

    :cond_153
    if-eqz p4, :cond_15a

    .line 1725
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {p0, v2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_15a
    return-void
.end method

.method private blacklist onEvaluateDataHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;IJ)V
    .registers 14
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1345
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEvaluateDataHandoverRetry: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", cause="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1346
    invoke-static {p2}, Landroid/telephony/DataFailCause;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", retryDelayMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1345
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1347
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->getTargetTransport(I)I

    move-result v6

    const-wide v0, 0x7fffffffffffffffL

    cmp-long v0, p3, v0

    if-eqz v0, :cond_123

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p3, v0

    if-nez v0, :cond_47

    goto/16 :goto_123

    :cond_47
    const-wide/16 v0, -0x1

    cmp-long v0, p3, v0

    if-eqz v0, :cond_75

    .line 1359
    new-instance p2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    invoke-direct {p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;-><init>()V

    .line 1360
    invoke-virtual {p2, p3, p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setRetryDelay(J)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    .line 1361
    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;->setDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    move-result-object p2

    .line 1362
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;->build()Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    move-result-object p2

    .line 1364
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v2

    .line 1365
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v3

    iget-wide v7, p2, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryElapsedTime:J

    const/4 v5, 0x3

    move-object v1, p0

    move-object v4, p1

    .line 1364
    invoke-direct/range {v1 .. v8}, Lcom/android/internal/telephony/data/DataRetryManager;->throttleDataProfile(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetwork;IIJ)V

    .line 1368
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    goto/16 :goto_14a

    .line 1373
    :cond_75
    iget-object p3, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataHandoverRetryRuleList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_7b
    :goto_7b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_14a

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;

    .line 1374
    invoke-virtual {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getFailCauses()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9f

    .line 1375
    invoke-virtual {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getFailCauses()Ljava/util/Set;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 1376
    :cond_9f
    invoke-direct {p0, p1, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->getRetryFailedCount(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;)I

    move-result v0

    .line 1377
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Found matching rule "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", failed count="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    .line 1378
    invoke-virtual {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getMaxRetries()I

    move-result v1

    if-ne v0, v1, :cond_e9

    .line 1379
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Data handover retry failed for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " times. Stopped handover retry."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    .line 1381
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryManagerCallbacks:Ljava/util/Set;

    new-instance p2, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda23;

    invoke-direct {p2, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda23;-><init>(Lcom/android/internal/telephony/data/DataNetwork;)V

    invoke-interface {p0, p2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void

    .line 1386
    :cond_e9
    invoke-virtual {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getRetryIntervalsMillis()Ljava/util/List;

    move-result-object v1

    .line 1388
    invoke-virtual {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getRetryIntervalsMillis()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 1387
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1386
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 1389
    new-instance v2, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;-><init>()V

    .line 1390
    invoke-virtual {v2, v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setRetryDelay(J)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    .line 1391
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;->setDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    move-result-object v0

    .line 1392
    invoke-virtual {v0, p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setAppliedRetryRule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object p4

    check-cast p4, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;

    .line 1393
    invoke-virtual {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry$Builder;->build()Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    move-result-object p4

    .line 1389
    invoke-direct {p0, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    goto/16 :goto_7b

    .line 1349
    :cond_123
    :goto_123
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Network suggested never retry handover for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1354
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v2

    .line 1355
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v3

    const/4 v5, 0x3

    const-wide v7, 0x7fffffffffffffffL

    move-object v1, p0

    move-object v4, p1

    .line 1354
    invoke-direct/range {v1 .. v8}, Lcom/android/internal/telephony/data/DataRetryManager;->throttleDataProfile(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetwork;IIJ)V

    :cond_14a
    :goto_14a
    return-void
.end method

.method private blacklist onEvaluateDataSetupRetry(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .registers 16
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEvaluateDataSetupRetry: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", transport="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1212
    invoke-static {p2}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cause="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1213
    invoke-static {p4}, Landroid/telephony/DataFailCause;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", retryDelayMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1211
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    const-wide v0, 0x7fffffffffffffffL

    cmp-long v0, p5, v0

    if-eqz v0, :cond_222

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p5, v0

    if-nez v0, :cond_4e

    goto/16 :goto_222

    :cond_4e
    const-wide/16 v0, -0x1

    cmp-long v0, p5, v0

    const/4 v1, 0x1

    if-eqz v0, :cond_83

    .line 1229
    new-instance p4, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    invoke-direct {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;-><init>()V

    .line 1230
    invoke-virtual {p4, p5, p6}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setRetryDelay(J)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object p4

    check-cast p4, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    .line 1231
    invoke-virtual {p4, v1}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setSetupRetryType(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p4

    .line 1232
    invoke-virtual {p4, p3}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p4

    .line 1233
    invoke-virtual {p4, p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setDataProfile(Landroid/telephony/data/DataProfile;)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p4

    .line 1234
    invoke-virtual {p4, p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setTransport(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p4

    .line 1235
    invoke-virtual {p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->build()Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    move-result-object p4

    .line 1236
    iget-wide v6, p4, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryElapsedTime:J

    const/4 v3, 0x0

    const/4 v4, 0x2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move v5, p2

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/data/DataRetryManager;->throttleDataProfile(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetwork;IIJ)V

    .line 1239
    invoke-direct {p0, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    return-void

    .line 1244
    :cond_83
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "mDataSetupRetryRuleList="

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p6, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataSetupRetryRuleList:Ljava/util/List;

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p0, p5}, Lcom/android/internal/telephony/data/DataRetryManager;->logv(Ljava/lang/String;)V

    .line 1247
    iget-object p5, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 1248
    invoke-static {p3, p5}, Lcom/android/internal/telephony/data/DataUtils;->getGroupedNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/flags/FeatureFlags;)Ljava/util/List;

    move-result-object p5

    .line 1249
    iget-object p6, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataSetupRetryRuleList:Ljava/util/List;

    invoke-interface {p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p6

    const/4 v0, 0x0

    move v2, v0

    :cond_a7
    :goto_a7
    invoke-interface {p6}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21a

    invoke-interface {p6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;

    .line 1250
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;->isPermanentFailCauseRule()Z

    move-result v4

    const/4 v5, 0x2

    if-eqz v4, :cond_12f

    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getFailCauses()Ljava/util/Set;

    move-result-object v4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12f

    .line 1251
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p4

    if-eqz p4, :cond_129

    .line 1252
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p4

    invoke-virtual {p4, v1}, Landroid/telephony/data/ApnSetting;->setPermanentFailed(Z)V

    .line 1257
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Marked "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " permanently failed, but still schedule retry to see if another data profile can be used for setup data."

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    .line 1263
    new-instance p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;-><init>()V

    .line 1264
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getRetryIntervalsMillis()Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Long;

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide p4

    invoke-virtual {p1, p4, p5}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setRetryDelay(J)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    .line 1265
    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setAppliedRetryRule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    .line 1266
    invoke-virtual {p1, v5}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setSetupRetryType(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p1

    .line 1267
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setTransport(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p1

    .line 1268
    invoke-virtual {p1, p3}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object p1

    .line 1269
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->build()Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    move-result-object p1

    .line 1263
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    goto :goto_12e

    .line 1273
    :cond_129
    const-string p1, "Stopped timer-based retry for TD-based data profile. Will retry only when environment changes."

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    :goto_12e
    return-void

    .line 1278
    :cond_12f
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_133
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 1279
    invoke-virtual {v6, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {v7}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v7

    .line 1280
    invoke-virtual {v3, v7, p4}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;->canBeMatched(II)Z

    move-result v8

    if-eqz v8, :cond_133

    .line 1283
    invoke-virtual {v6, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 1282
    invoke-virtual {p0, v2, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->isSimilarNetworkRequestRetryScheduled(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result v2

    if-eqz v2, :cond_174

    .line 1284
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " already had similar retry scheduled."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    return-void

    .line 1289
    :cond_174
    invoke-direct {p0, v7, v3, p2}, Lcom/android/internal/telephony/data/DataRetryManager;->getRetryFailedCount(ILcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryRule;I)I

    move-result v2

    .line 1290
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "For capability "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", found matching rule "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", failed count="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    .line 1293
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getMaxRetries()I

    move-result v4

    if-ne v2, v4, :cond_1d8

    .line 1294
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Data retry failed for "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " times on "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1295
    invoke-static {p2}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Stopped timer-based data retry for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1297
    invoke-static {v7}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Condition-based retry will still happen when condition changes."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1294
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    return-void

    .line 1303
    :cond_1d8
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getRetryIntervalsMillis()Ljava/util/List;

    move-result-object v4

    .line 1305
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getRetryIntervalsMillis()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v1

    .line 1304
    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1303
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 1308
    new-instance v2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;-><init>()V

    .line 1309
    invoke-virtual {v2, v7, v8}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setRetryDelay(J)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    .line 1310
    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;->setAppliedRetryRule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;)Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry$Builder;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    .line 1311
    invoke-virtual {v2, v5}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setSetupRetryType(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object v2

    .line 1312
    invoke-virtual {v2, p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setTransport(I)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object v2

    .line 1313
    invoke-virtual {v2, v6}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->setNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;

    move-result-object v2

    .line 1314
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry$Builder;->build()Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    move-result-object v2

    .line 1308
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataRetryManager;->schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    move v2, v1

    goto/16 :goto_a7

    :cond_21a
    if-nez v2, :cond_221

    .line 1322
    const-string p1, "onEvaluateDataSetupRetry: Did not match any retry rule. Stop timer-based retry."

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    :cond_221
    return-void

    .line 1219
    :cond_222
    :goto_222
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Network suggested never retry for "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    const/4 v4, 0x2

    const-wide v6, 0x7fffffffffffffffL

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move v5, p2

    .line 1224
    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/data/DataRetryManager;->throttleDataProfile(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetwork;IIJ)V

    return-void
.end method

.method private static blacklist resetReasonToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    packed-switch p0, :pswitch_data_2c

    .line 1938
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2b

    .line 1937
    :pswitch_1a
    const-string p0, "TAC_CHANGED"

    goto :goto_2b

    .line 1936
    :pswitch_1d
    const-string p0, "DATA_CONFIG_CHANGED"

    goto :goto_2b

    .line 1935
    :pswitch_20
    const-string p0, "DATA_SERVICE_BOUND"

    goto :goto_2b

    .line 1934
    :pswitch_23
    const-string p0, "MODEM_RESTART"

    goto :goto_2b

    .line 1933
    :pswitch_26
    const-string p0, "RADIO_ON"

    goto :goto_2b

    .line 1932
    :pswitch_29
    const-string p0, "DATA_PROFILES_CHANGED"

    :goto_2b
    return-object p0

    :pswitch_data_2c
    .packed-switch 0x1
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method private blacklist schedule(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V
    .registers 12
    .param p1    # Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1519
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Scheduled data retry "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " hashcode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1520
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1521
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_35

    .line 1523
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1530
    :cond_35
    iget-wide v0, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryDelayMillis:J

    sget-wide v2, Lcom/android/internal/telephony/data/DataRetryManager;->RETRY_LONG_DELAY_TIMER_THRESHOLD_MILLIS:J

    cmp-long v0, v0, v2

    const/4 v1, 0x3

    if-gtz v0, :cond_4e

    .line 1531
    instance-of v0, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz v0, :cond_43

    goto :goto_44

    :cond_43
    const/4 v1, 0x4

    :goto_44
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iget-wide v1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryDelayMillis:J

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_a6

    .line 1535
    :cond_4e
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->useAlarmCallback()Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 1538
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-wide v4, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryElapsedTime:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dataRetryHash-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1540
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;-><init>()V

    new-instance v9, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda25;

    invoke-direct {v9, p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda25;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)V

    const/4 v3, 0x3

    const/4 v8, 0x0

    .line 1538
    invoke-virtual/range {v2 .. v9}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLjava/lang/String;Ljava/util/concurrent/Executor;Landroid/os/WorkSource;Landroid/app/AlarmManager$OnAlarmListener;)V

    goto :goto_a6

    .line 1550
    :cond_7f
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.android.internal.telephony.data.ACTION_RETRY"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1551
    const-string v2, "extra_retry_hashcode"

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1554
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-wide v3, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryElapsedTime:J

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1556
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 1557
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    const/high16 v5, 0x4000000

    .line 1556
    invoke-static {p0, p1, v0, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 1554
    invoke-virtual {v2, v1, v3, v4, p0}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    :goto_a6
    return-void
.end method

.method private blacklist throttleDataProfile(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetwork;IIJ)V
    .registers 18
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    move-object v0, p0

    .line 1598
    new-instance v9, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    move-object v1, v9

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p5

    move v6, p4

    move-wide/from16 v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;-><init>(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/data/DataNetwork;IIJ)V

    .line 1603
    iget-object v1, v0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    new-instance v2, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda29;

    move-object v3, p1

    invoke-direct {v2, p0, p1, p5}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda29;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;Landroid/telephony/data/DataProfile;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 1608
    iget-object v1, v0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x64

    if-lt v1, v2, :cond_3a

    .line 1611
    const-string v1, "24fd4d46-1d0f-4b13-b7d6-7bad70b8289b"

    .line 1612
    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    iget-object v2, v0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1614
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v2

    .line 1611
    const-string v4, "DataRetryManager throttling more than 100 data profiles"

    invoke-static {v1, v4, v2}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;I)V

    .line 1615
    iget-object v1, v0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1617
    :cond_3a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Add throttling entry "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1618
    iget-object v1, v0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide v1, 0x7fffffffffffffffL

    cmp-long v1, p6, v1

    if-nez v1, :cond_5f

    const/4 v1, 0x1

    move v4, v1

    goto :goto_60

    :cond_5f
    move v4, p4

    :goto_60
    move-object v0, p0

    move-object v1, p1

    move-wide/from16 v2, p6

    move v5, p5

    .line 1625
    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/data/DataRetryManager;->notifyThrottleStatus(Landroid/telephony/data/DataProfile;JII)V

    return-void
.end method


# virtual methods
.method public blacklist cancelPendingHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x7

    .line 1821
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1983
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1984
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1985
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1986
    const-string p2, "Data Setup Retry rules:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1987
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1988
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataSetupRetryRuleList:Ljava/util/List;

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1989
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1990
    const-string p2, "Data Handover Retry rules:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1991
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1992
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataHandoverRetryRuleList:Ljava/util/List;

    new-instance v1, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1993
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1995
    const-string p2, "Retry entries:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1996
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1997
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_6a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;

    .line 1998
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_6a

    .line 2000
    :cond_7a
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2002
    const-string p2, "Throttling entries:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2003
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2004
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_8b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    .line 2005
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_8b

    .line 2007
    :cond_9b
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2009
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2010
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2011
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2012
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2013
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method public blacklist evaluateDataHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;IJ)V
    .registers 12
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1340
    new-instance v6, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda9;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;Lcom/android/internal/telephony/data/DataNetwork;IJ)V

    invoke-virtual {p0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public blacklist evaluateDataSetupRetry(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .registers 16
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1204
    new-instance v8, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda1;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-wide v6, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataRetryManager;Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V

    invoke-virtual {p0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 9

    .line 1105
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_8a

    .line 1146
    :pswitch_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected message "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->loge(Ljava/lang/String;)V

    goto/16 :goto_89

    :pswitch_1d
    const/4 p1, 0x6

    .line 1127
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->onReset(I)V

    goto/16 :goto_89

    :pswitch_23
    const/4 p1, 0x3

    .line 1124
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->onReset(I)V

    goto/16 :goto_89

    :pswitch_29
    const/4 p1, 0x2

    .line 1121
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->onReset(I)V

    goto :goto_89

    .line 1143
    :pswitch_2e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/DataNetwork;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->onCancelPendingHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;)V

    goto :goto_89

    .line 1130
    :pswitch_36
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1131
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1135
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    instance-of v0, p1, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_4e

    .line 1136
    check-cast p1, Ljava/lang/String;

    move-object v3, p1

    move-object v2, v1

    goto :goto_59

    .line 1137
    :cond_4e
    instance-of v0, p1, Landroid/telephony/data/DataProfile;

    if-eqz v0, :cond_57

    .line 1138
    check-cast p1, Landroid/telephony/data/DataProfile;

    move-object v2, p1

    move-object v3, v1

    goto :goto_59

    :cond_57
    move-object v2, v1

    move-object v3, v2

    :goto_59
    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v1, p0

    .line 1140
    invoke-direct/range {v1 .. v6}, Lcom/android/internal/telephony/data/DataRetryManager;->onDataProfileUnthrottled(Landroid/telephony/data/DataProfile;Ljava/lang/String;IZZ)V

    goto :goto_89

    .line 1114
    :pswitch_60
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    .line 1115
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->isRetryCancelled(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z

    move-result v0

    if-nez v0, :cond_89

    .line 1116
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryManagerCallbacks:Ljava/util/Set;

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V

    invoke-interface {p0, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_89

    .line 1107
    :pswitch_75
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    .line 1108
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->isRetryCancelled(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;)Z

    move-result v0

    if-nez v0, :cond_89

    .line 1109
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryManagerCallbacks:Ljava/util/Set;

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V

    invoke-interface {p0, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_89
    :goto_89
    return-void

    :pswitch_data_8a
    .packed-switch 0x3
        :pswitch_75
        :pswitch_60
        :pswitch_5
        :pswitch_36
        :pswitch_2e
        :pswitch_29
        :pswitch_23
        :pswitch_1d
    .end packed-switch
.end method

.method public blacklist isAnyHandoverRetryScheduled(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1898
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 1899
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda13;

    const-class v1, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda13;-><init>(Ljava/lang/Class;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1900
    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda14;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda14;-><init>(Ljava/lang/Class;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda15;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda15;-><init>(Lcom/android/internal/telephony/data/DataNetwork;)V

    .line 1901
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public blacklist isDataNetworkHandoverRetryStopped(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 5
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1406
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataHandoverRetryRuleList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;

    .line 1407
    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->getRetryFailedCount(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryRule;)I

    move-result v2

    .line 1408
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryRule;->getMaxRetries()I

    move-result v1

    if-ne v2, v1, :cond_6

    .line 1409
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Data handover retry failed for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " times. Stopped handover retry."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_37
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist isDataProfileThrottled(Landroid/telephony/data/DataProfile;I)Z
    .registers 6
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1809
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1810
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v2, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0, v1, p2}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda0;-><init>(Landroid/telephony/data/DataProfile;JI)V

    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public blacklist isSimilarNetworkRequestRetryScheduled(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z
    .registers 11
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1767
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1768
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_c
    const/4 v4, 0x0

    if-ltz v2, :cond_88

    .line 1769
    iget-object v5, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    if-eqz v5, :cond_85

    .line 1770
    iget-object v5, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;

    .line 1772
    iget-object v6, v5, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v6}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2a

    goto :goto_85

    .line 1775
    :cond_2a
    invoke-virtual {v5}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->getState()I

    move-result v6

    if-ne v6, v3, :cond_85

    iget v6, v5, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->setupRetryType:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_85

    iget-wide v6, v5, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->retryElapsedTime:J

    cmp-long v6, v6, v0

    if-lez v6, :cond_85

    .line 1779
    iget-object v6, v5, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v6}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6e

    .line 1781
    const-string v4, "Invalid data retry entry detected"

    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    .line 1782
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mDataRetryEntries="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/data/DataRetryManager;->loge(Ljava/lang/String;)V

    .line 1783
    const-string v5, "781af571-f55d-476d-b510-7a5381f633dc"

    .line 1784
    invoke-static {v5}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v5

    iget-object v6, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1786
    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v6

    .line 1783
    invoke-static {v5, v4, v6}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;I)V

    goto :goto_85

    .line 1789
    :cond_6e
    iget-object v6, v5, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v6, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {v4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v4

    .line 1790
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v6

    if-ne v4, v6, :cond_85

    iget v4, v5, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->transport:I

    if-ne v4, p2, :cond_85

    return v3

    :cond_85
    :goto_85
    add-int/lit8 v2, v2, -0x1

    goto :goto_c

    :cond_88
    return v4
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1947
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1955
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1971
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->log(Ljava/lang/String;)V

    .line 1972
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method public blacklist onDataNetworkConnected(ILandroid/telephony/data/DataProfile;)V
    .registers 11
    .param p2    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1181
    invoke-virtual {p2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 1182
    invoke-virtual {p2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting;->setPermanentFailed(Z)V

    :cond_e
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    move-object v3, p2

    move v5, p1

    .line 1185
    invoke-direct/range {v2 .. v7}, Lcom/android/internal/telephony/data/DataRetryManager;->onDataProfileUnthrottled(Landroid/telephony/data/DataProfile;Ljava/lang/String;IZZ)V

    return-void
.end method

.method public blacklist onReset(I)V
    .registers 9

    .line 1419
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Remove all retry and throttling entries, reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataRetryManager;->resetReasonToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->logl(Ljava/lang/String;)V

    const/4 p1, 0x3

    .line 1420
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 p1, 0x4

    .line 1421
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1423
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataProfileManager;->clearAllDataProfilePermanentFailures()V

    .line 1425
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda11;-><init>()V

    .line 1426
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataRetryManager$$ExternalSyntheticLambda12;-><init>()V

    .line 1427
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1429
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_42
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;

    .line 1430
    iget-object v2, v0, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    .line 1431
    invoke-virtual {v2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    if-eqz v1, :cond_60

    .line 1432
    invoke-virtual {v2}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object v1

    :goto_5e
    move-object v3, v1

    goto :goto_62

    :cond_60
    const/4 v1, 0x0

    goto :goto_5e

    .line 1433
    :goto_62
    iget v4, v0, Lcom/android/internal/telephony/data/DataRetryManager$DataThrottlingEntry;->transport:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/telephony/data/DataRetryManager;->onDataProfileUnthrottled(Landroid/telephony/data/DataProfile;Ljava/lang/String;IZZ)V

    goto :goto_42

    .line 1436
    :cond_6b
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataThrottlingEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public blacklist registerCallback(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1911
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist unregisterCallback(Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1920
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager;->mDataRetryManagerCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
