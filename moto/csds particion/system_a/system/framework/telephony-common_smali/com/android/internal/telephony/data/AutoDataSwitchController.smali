.class public Lcom/android/internal/telephony/data/AutoDataSwitchController;
.super Landroid/os/Handler;
.source "AutoDataSwitchController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;,
        Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;,
        Lcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra;,
        Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;
    }
.end annotation


# static fields
.field public static final blacklist EVALUATION_REASON_DATA_SETTINGS_CHANGED:I = 0x5

.field public static final blacklist EVALUATION_REASON_DEFAULT_NETWORK_CHANGED:I = 0x4

.field public static final blacklist EVALUATION_REASON_DISPLAY_INFO_CHANGED:I = 0x2

.field public static final blacklist EVALUATION_REASON_REGISTRATION_STATE_CHANGED:I = 0x1

.field public static final blacklist EVALUATION_REASON_RETRY_VALIDATION:I = 0x6

.field public static final blacklist EVALUATION_REASON_SIGNAL_STRENGTH_CHANGED:I = 0x3

.field public static final blacklist EVALUATION_REASON_SIM_LOADED:I = 0x7

.field public static final blacklist EVALUATION_REASON_VOICE_CALL_END:I = 0x8

.field private static final blacklist RETRY_LONG_DELAY_TIMER_THRESHOLD_MILLIS:J

.field private static blacklist sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private final blacklist mAlarmManager:Landroid/app/AlarmManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mAllowNddsRoaming:Z

.field private blacklist mAutoDataSwitchAvailabilityStabilityTimeThreshold:J

.field private blacklist mAutoDataSwitchPerformanceStabilityTimeThreshold:J

.field private blacklist mAutoDataSwitchValidationMaxRetry:I

.field private blacklist mAutoSwitchValidationFailedCount:I

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDefaultNetworkIsOnNonCellular:Z

.field private blacklist mDisplayedNotification:Z

.field private final blacklist mEventsToAlarmListener:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/app/AlarmManager$OnAlarmListener;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPhoneSwitcherCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mRequirePingTestBeforeSwitch:Z

.field private final blacklist mScheduledEventsToExtras:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mScoreTolerance:I

.field private blacklist mSelectedTargetPhoneId:I

.field private final blacklist mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$ZK7kHF8vUj4xB3UFIedEbuAMfuI(Lcom/android/internal/telephony/data/AutoDataSwitchController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->lambda$scheduleEventWithTimer$0(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsFeatureFlags()Lcom/android/internal/telephony/flags/FeatureFlags;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smisInService(I)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isInService(I)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 137
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    .line 138
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->RETRY_LONG_DELAY_TIMER_THRESHOLD_MILLIS:J

    .line 145
    new-instance v0, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)V
    .registers 8
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/PhoneSwitcher;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 349
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 140
    new-instance p2, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x80

    invoke-direct {p2, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    const/4 p2, 0x0

    .line 174
    iput-boolean p2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDefaultNetworkIsOnNonCellular:Z

    .line 176
    iput-boolean p2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDisplayedNotification:Z

    const-wide/16 v0, -0x1

    .line 182
    iput-wide v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchAvailabilityStabilityTimeThreshold:J

    .line 188
    iput-wide v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchPerformanceStabilityTimeThreshold:J

    const/4 v0, -0x1

    .line 194
    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScoreTolerance:I

    const/4 v1, 0x1

    .line 199
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    .line 205
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAllowNddsRoaming:Z

    .line 207
    iput p2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    .line 219
    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSelectedTargetPhoneId:I

    .line 350
    iput-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mContext:Landroid/content/Context;

    .line 351
    sput-object p4, Lcom/android/internal/telephony/data/AutoDataSwitchController;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 352
    iput-object p5, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcherCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    .line 353
    const-class p4, Landroid/app/AlarmManager;

    invoke-virtual {p1, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAlarmManager:Landroid/app/AlarmManager;

    .line 354
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    .line 355
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mEventsToAlarmListener:Ljava/util/Map;

    .line 356
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 357
    iput-object p3, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 358
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->readDeviceResourceConfig()V

    .line 359
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p1

    array-length p1, p1

    .line 360
    new-array p3, p1, [Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    iput-object p3, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    :goto_55
    if-ge p2, p1, :cond_5d

    .line 364
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->registerAllEventsForPhone(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_55

    :cond_5d
    return-void
.end method

.method private blacklist evaluateAnyCandidateToUse(ILjava/lang/StringBuilder;)Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;
    .registers 15
    .param p2    # Ljava/lang/StringBuilder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 829
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 831
    new-instance v1, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    iget-boolean v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, v3, v4, v2, v5}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;-><init>(IZZLcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra-IA;)V

    if-nez v0, :cond_16

    .line 835
    const-string p0, ", no candidate as no sim loaded"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v1

    .line 839
    :cond_16
    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->isUserDataEnabled()Z

    move-result v0

    if-nez v0, :cond_22

    .line 840
    const-string p0, ", no candidate as user disabled mobile data"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v1

    .line 844
    :cond_22
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDefaultNetworkIsOnNonCellular:Z

    if-eqz v0, :cond_31

    .line 845
    const-string p0, ", no candidate as default network is active"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " on non-cellular transport"

    .line 846
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v1

    .line 850
    :cond_31
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isNddsRoamingEnabled()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 852
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isRatSignalStrengthBasedSwitchEnabled()Z

    move-result v0

    if-nez v0, :cond_6b

    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v0, v0, p1

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v0

    .line 853
    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isHomeService(I)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 854
    const-string p0, ", no candidate as default phone is in HOME service"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v1

    .line 859
    :cond_51
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isRatSignalStrengthBasedSwitchEnabled()Z

    move-result v0

    if-nez v0, :cond_6b

    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v0, v0, p1

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v0

    .line 860
    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isInService(I)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 861
    const-string p0, ", no candidate as default phone is in service"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v1

    .line 866
    :cond_6b
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v0, v0, p1

    move v2, v4

    move v3, v2

    .line 867
    :goto_71
    iget-object v6, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    array-length v7, v6

    if-ge v2, v7, :cond_192

    if-ne v2, p1, :cond_7a

    goto/16 :goto_18e

    .line 871
    :cond_7a
    aget-object v6, v6, v2

    .line 872
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isNddsRoamingEnabled()Z

    move-result v7

    const-string v8, ", found phone "

    const/4 v9, 0x1

    if-eqz v7, :cond_f9

    .line 873
    iget-object v7, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v7, v7, p1

    .line 874
    invoke-static {v7}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetUsableState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;

    move-result-object v7

    .line 875
    iget-object v10, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v10, v10, v2

    .line 876
    invoke-static {v10}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetUsableState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;

    move-result-object v10

    .line 877
    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 878
    invoke-virtual {p2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", default is "

    .line 879
    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 880
    iget v8, v10, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->mScore:I

    iget v11, v7, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->mScore:I

    if-le v8, v11, :cond_b7

    .line 881
    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v6

    goto/16 :goto_161

    .line 882
    :cond_b7
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isRatSignalStrengthBasedSwitchEnabled()Z

    move-result v8

    if-eqz v8, :cond_160

    iget v7, v7, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->mScore:I

    iget v8, v10, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->mScore:I

    if-ne v7, v8, :cond_160

    .line 886
    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v7

    .line 887
    invoke-static {v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v6

    sub-int v8, v6, v7

    .line 888
    iget v10, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScoreTolerance:I

    if-le v8, v10, :cond_e8

    .line 889
    const-string v3, " with "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " versus candidate higher score "

    .line 890
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 891
    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v6

    :goto_e5
    move v3, v9

    goto/16 :goto_161

    .line 894
    :cond_e8
    const-string v8, ", candidate\'s score "

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " doesn\'t justify the switch given the current "

    .line 895
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 896
    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_160

    .line 899
    :cond_f9
    invoke-static {v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v6

    invoke-static {v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isHomeService(I)Z

    move-result v6

    if-eqz v6, :cond_160

    .line 901
    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " in HOME service"

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 903
    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v6

    invoke-static {v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isInService(I)Z

    move-result v6

    if-eqz v6, :cond_15b

    .line 906
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isRatSignalStrengthBasedSwitchEnabled()Z

    move-result v6

    if-eqz v6, :cond_160

    .line 907
    iget-object v6, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v6, v6, p1

    invoke-static {v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v6

    .line 908
    iget-object v7, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v7, v7, v2

    invoke-static {v7}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v7

    sub-int v8, v7, v6

    .line 909
    iget v10, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScoreTolerance:I

    if-le v8, v10, :cond_14a

    .line 910
    const-string v3, " with higher score "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " versus current "

    .line 911
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 912
    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    move-object v6, v3

    goto :goto_e5

    .line 915
    :cond_14a
    const-string v8, ", but its score "

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " doesn\'t meet the bar to switch given the current "

    .line 916
    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 917
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_160

    .line 922
    :cond_15b
    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v6

    goto :goto_161

    :cond_160
    :goto_160
    move-object v6, v5

    :goto_161
    if-eqz v6, :cond_18e

    .line 933
    invoke-virtual {p0, v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isUserDataSettingEnabledOnNonDDS(Lcom/android/internal/telephony/Phone;)Z

    move-result v7

    if-eqz v7, :cond_170

    .line 934
    invoke-virtual {p0, v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isAutoSwitchEnabledByUser(Lcom/android/internal/telephony/Phone;)Z

    move-result v7

    if-nez v7, :cond_170

    goto :goto_18e

    .line 938
    :cond_170
    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v6

    .line 939
    invoke-virtual {v6, v4}, Lcom/android/internal/telephony/data/DataNetworkController;->getInternetEvaluation(Z)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object v6

    .line 940
    invoke-virtual {v6}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v7

    if-nez v7, :cond_186

    .line 941
    new-instance p1, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    iget-boolean p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    invoke-direct {p1, v2, v3, p0, v5}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;-><init>(IZZLcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra-IA;)V

    return-object p1

    .line 944
    :cond_186
    const-string v7, ", but candidate\'s data is not allowed "

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 945
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_18e
    :goto_18e
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_71

    .line 949
    :cond_192
    const-string p0, ", found no qualified candidate."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v1
.end method

.method public static blacklist evaluationReasonToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    packed-switch p0, :pswitch_data_32

    .line 1047
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_31

    .line 1046
    :pswitch_1a
    const-string p0, "VOICE_CALL_END"

    goto :goto_31

    .line 1045
    :pswitch_1d
    const-string p0, "SIM_LOADED"

    goto :goto_31

    .line 1044
    :pswitch_20
    const-string p0, "RETRY_VALIDATION"

    goto :goto_31

    .line 1043
    :pswitch_23
    const-string p0, "DATA_SETTINGS_CHANGED"

    goto :goto_31

    .line 1042
    :pswitch_26
    const-string p0, "DEFAULT_NETWORK_CHANGED"

    goto :goto_31

    .line 1041
    :pswitch_29
    const-string p0, "SIGNAL_STRENGTH_CHANGED"

    goto :goto_31

    .line 1040
    :pswitch_2c
    const-string p0, "DISPLAY_INFO_CHANGED"

    goto :goto_31

    .line 1039
    :pswitch_2f
    const-string p0, "REGISTRATION_STATE_CHANGED"

    :goto_31
    return-object p0

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method private blacklist getHigherScoreCandidatePhoneId()I
    .registers 8

    .line 607
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPreferredDataPhoneId()I

    move-result v0

    .line 608
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 609
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v2

    .line 608
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v1

    .line 610
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 611
    iget-object v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v2, v2, v0

    invoke-static {v2}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v2

    const/4 v3, 0x0

    .line 612
    :goto_25
    iget-object v4, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    array-length v5, v4

    if-ge v3, v5, :cond_42

    if-ne v3, v0, :cond_2d

    goto :goto_3e

    .line 614
    :cond_2d
    aget-object v4, v4, v3

    invoke-static {v4}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v4

    sub-int v5, v4, v2

    .line 615
    iget v6, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScoreTolerance:I

    if-gt v5, v6, :cond_41

    if-lt v4, v2, :cond_3e

    if-ne v3, v1, :cond_3e

    goto :goto_41

    :cond_3e
    :goto_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    :cond_41
    :goto_41
    return v3

    :cond_42
    const/4 p0, -0x1

    return p0
.end method

.method private blacklist isActiveModemPhone(I)Z
    .registers 2

    if-ltz p1, :cond_9

    .line 1182
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    array-length p0, p0

    if-ge p1, p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method private blacklist isActiveSubId(I)Z
    .registers 2

    .line 1053
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1054
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_10

    .line 1055
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static blacklist isHomeService(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private static blacklist isInService(I)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v1, 0x5

    if-ne p0, v1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :cond_8
    :goto_8
    return v0
.end method

.method private blacklist isNddsRoamingEnabled()Z
    .registers 2

    .line 964
    sget-object v0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->autoDataSwitchAllowRoaming()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-boolean p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAllowNddsRoaming:Z

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private blacklist isRatSignalStrengthBasedSwitchEnabled()Z
    .registers 5

    .line 957
    iget v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScoreTolerance:I

    if-ltz v0, :cond_e

    iget-wide v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchPerformanceStabilityTimeThreshold:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-ltz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private synthetic blacklist lambda$scheduleEventWithTimer$0(I)V
    .registers 2

    .line 1010
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1190
    const-string p0, "ADSC"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1198
    const-string p0, "ADSC"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1206
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    .line 1207
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist onDisplayInfoChanged(I)V
    .registers 5

    .line 565
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_44

    .line 566
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v1

    if-eqz v1, :cond_44

    .line 567
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDisplayInfoController()Lcom/android/internal/telephony/DisplayInfoController;

    move-result-object v0

    .line 568
    invoke-virtual {v0}, Lcom/android/internal/telephony/DisplayInfoController;->getTelephonyDisplayInfo()Landroid/telephony/TelephonyDisplayInfo;

    move-result-object v0

    .line 569
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v1, v1, p1

    invoke-static {v1, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fputmDisplayInfo(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;Landroid/telephony/TelephonyDisplayInfo;)V

    .line 570
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->getHigherScoreCandidatePhoneId()I

    move-result v1

    iget v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSelectedTargetPhoneId:I

    if-eq v1, v2, :cond_5d

    .line 571
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDisplayInfoChanged: phone "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    const/4 p1, 0x2

    .line 572
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    goto :goto_5d

    .line 575
    :cond_44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected null phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " upon its display info changed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    :cond_5d
    :goto_5d
    return-void
.end method

.method private blacklist onEvaluateAutoDataSwitch(I)V
    .registers 15

    .line 648
    iget-wide v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchAvailabilityStabilityTimeThreshold:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_9

    return-void

    .line 649
    :cond_9
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v0

    .line 651
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdList(Z)[I

    move-result-object v1

    array-length v1, v1

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1b

    return-void

    .line 652
    :cond_1b
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v1

    .line 654
    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    if-nez v3, :cond_3c

    .line 656
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEvaluateAutoDataSwitch: cannot find the phone associated with default data subscription "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    return-void

    .line 661
    :cond_3c
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPreferredDataPhoneId()I

    move-result v0

    .line 662
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onEvaluateAutoDataSwitch:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 663
    const-string v5, " defaultPhoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " preferredPhoneId: "

    .line 664
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", reason: "

    .line 665
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluationReasonToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v0, v1, :cond_95

    .line 668
    invoke-direct {p0, v1, v4}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAnyCandidateToUse(ILjava/lang/StringBuilder;)Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    move-result-object p1

    .line 669
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    .line 670
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgettargetPhoneId(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_90

    .line 671
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgettargetPhoneId(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSelectedTargetPhoneId:I

    .line 672
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgettargetPhoneId(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)I

    move-result v0

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgetisForPerformance(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Z

    move-result v1

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgetneedValidation(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Z

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->startStabilityCheck(IZZ)V

    goto/16 :goto_22c

    .line 674
    :cond_90
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->cancelAnyPendingSwitch()V

    goto/16 :goto_22c

    .line 678
    :cond_95
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_23f

    .line 679
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v5

    if-nez v5, :cond_a3

    goto/16 :goto_23f

    .line 686
    :cond_a3
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->ignoreCheckingAutoSwitchBack()Z

    move-result v5

    if-eqz v5, :cond_aa

    return-void

    .line 690
    :cond_aa
    sget-object v5, Lcom/android/internal/telephony/data/AutoDataSwitchController;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v5}, Lcom/android/internal/telephony/flags/FeatureFlags;->autoDataSwitchUsesDataEnabled()Z

    move-result v5

    const/4 v6, 0x5

    const v7, 0x7fffffff

    const/4 v8, 0x0

    if-eqz v5, :cond_ff

    .line 691
    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->isUserDataEnabled()Z

    move-result v3

    if-eqz v3, :cond_ed

    .line 693
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isAutoSwitchEnabledByUser(Lcom/android/internal/telephony/Phone;)Z

    move-result v3

    if-nez v3, :cond_c4

    goto :goto_ed

    .line 700
    :cond_c4
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object p1

    .line 701
    invoke-virtual {p1, v8}, Lcom/android/internal/telephony/data/DataNetworkController;->getInternetEvaluation(Z)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object p1

    sget-object v3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    filled-new-array {v3}, [Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    move-result-object v3

    .line 702
    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->isSubsetOf([Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v3

    if-nez v3, :cond_10d

    .line 703
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcherCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    invoke-virtual {v0, v7, v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;->onRequireImmediatelySwitchToPhone(II)V

    .line 705
    const-string v0, ", immediately back to default because backup "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 707
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 705
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    return-void

    .line 695
    :cond_ed
    :goto_ed
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcherCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    invoke-virtual {p1, v7, v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;->onRequireImmediatelySwitchToPhone(II)V

    .line 697
    const-string p1, ", immediately back to default as user turns off default"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 697
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    return-void

    .line 711
    :cond_ff
    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->isUserDataEnabled()Z

    move-result v3

    if-eqz v3, :cond_22d

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isDataAllowed()Z

    move-result p1

    if-nez p1, :cond_10d

    goto/16 :goto_22d

    .line 724
    :cond_10d
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isNddsRoamingEnabled()Z

    move-result p1

    const-string v3, " versus current "

    const-string v5, " is active on nonCellular transport"

    const-string v6, ", back to default as default network"

    if-eqz p1, :cond_1b8

    .line 725
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDefaultNetworkIsOnNonCellular:Z

    if-eqz p1, :cond_126

    .line 726
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 727
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_123
    :goto_123
    move p1, v8

    goto/16 :goto_21a

    .line 731
    :cond_126
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object p1, p1, v1

    .line 732
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetUsableState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;

    move-result-object p1

    .line 733
    iget-object v5, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v5, v5, v0

    .line 734
    invoke-static {v5}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetUsableState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;

    move-result-object v5

    .line 736
    iget v6, v5, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->mScore:I

    sget-object v9, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->NOT_USABLE:Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;

    iget v9, v9, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->mScore:I

    if-le v6, v9, :cond_140

    move v9, v2

    goto :goto_141

    :cond_140
    move v9, v8

    .line 739
    :goto_141
    iget v10, p1, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus$UsableState;->mScore:I

    const-string v11, " , backup phone: "

    const-string v12, " : "

    if-ge v6, v10, :cond_166

    .line 740
    const-string v3, ", back to default phone "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 741
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 742
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_123

    .line 746
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    if-eqz p1, :cond_123

    move p1, v2

    goto/16 :goto_21a

    :cond_166
    if-ne v10, v6, :cond_218

    .line 748
    const-string v6, ", default phone "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 749
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 750
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_1b1

    .line 754
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isRatSignalStrengthBasedSwitchEnabled()Z

    move-result p1

    if-eqz p1, :cond_1a9

    .line 755
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object p1, p1, v1

    .line 756
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result p1

    .line 757
    iget-object v5, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v0, v5, v0

    .line 758
    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v0

    if-lt p1, v0, :cond_218

    .line 760
    const-string v5, ", back to default for higher or equal score "

    .line 761
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 762
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 763
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 766
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    :goto_1a6
    move v8, v2

    goto/16 :goto_21a

    .line 770
    :cond_1a9
    const-string p1, ", back to default as it\'s usable. "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 772
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    goto :goto_21a

    .line 775
    :cond_1b1
    const-string p1, ", back to default as both phones are unusable."

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_123

    .line 782
    :cond_1b8
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDefaultNetworkIsOnNonCellular:Z

    if-eqz p1, :cond_1c4

    .line 783
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 784
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_123

    .line 787
    :cond_1c4
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object p1, p1, v0

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result p1

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isHomeService(I)Z

    move-result p1

    if-nez p1, :cond_1d9

    .line 788
    const-string p1, ", back to default as backup phone lost HOME registration"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_123

    .line 791
    :cond_1d9
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isRatSignalStrengthBasedSwitchEnabled()Z

    move-result p1

    if-eqz p1, :cond_202

    .line 792
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object p1, p1, v1

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result p1

    .line 793
    iget-object v5, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v0, v5, v0

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$mgetRatSignalScore(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v0

    if-lt p1, v0, :cond_218

    .line 795
    const-string v5, ", back to default as default has higher or equal score "

    .line 796
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 797
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 801
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    goto :goto_1a6

    .line 803
    :cond_202
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object p1, p1, v1

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result p1

    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isInService(I)Z

    move-result p1

    if-eqz p1, :cond_218

    .line 804
    const-string p1, ", back to default as the default is back to service "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 806
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    goto :goto_21a

    :cond_218
    move p1, v2

    move v2, v8

    :goto_21a
    if-eqz v2, :cond_229

    .line 811
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    .line 812
    iput v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSelectedTargetPhoneId:I

    .line 813
    invoke-direct {p0, v7, v8, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->startStabilityCheck(IZZ)V

    goto :goto_22c

    .line 816
    :cond_229
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->cancelAnyPendingSwitch()V

    :goto_22c
    return-void

    .line 712
    :cond_22d
    :goto_22d
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcherCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    invoke-virtual {p1, v7, v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;->onRequireImmediatelySwitchToPhone(II)V

    .line 714
    const-string p1, ", immediately back to default as user turns off settings"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 714
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    return-void

    .line 680
    :cond_23f
    :goto_23f
    const-string p1, " Unexpected null phone "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " as the current active data phone"

    .line 681
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 680
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist onServiceStateChanged(I)V
    .registers 7

    .line 524
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_6f

    .line 525
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 526
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v1, v1, p1

    invoke-static {v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)I

    move-result v1

    .line 527
    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    .line 528
    invoke-virtual {v0, v2, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 531
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v0

    if-eq v0, v1, :cond_88

    .line 533
    iget-object v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v2, v2, p1

    invoke-static {v2, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fputmDataRegState(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;I)V

    .line 534
    invoke-static {v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isInService(I)Z

    move-result v2

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isInService(I)Z

    move-result v4

    if-ne v2, v4, :cond_3f

    .line 535
    invoke-static {v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isHomeService(I)Z

    move-result v2

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isHomeService(I)Z

    move-result v4

    if-eq v2, v4, :cond_88

    .line 536
    :cond_3f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onServiceStateChanged: phone "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    invoke-static {v1}, Landroid/telephony/NetworkRegistrationInfo;->registrationStateToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    invoke-static {v0}, Landroid/telephony/NetworkRegistrationInfo;->registrationStateToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 536
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    .line 540
    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    goto :goto_88

    .line 544
    :cond_6f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected null phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " upon its registration state changed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    :cond_88
    :goto_88
    return-void
.end method

.method private blacklist onSignalStrengthChanged(I)V
    .registers 6

    .line 584
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_62

    .line 585
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v1

    if-eqz v1, :cond_62

    .line 586
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v0

    .line 587
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v1, v1, p1

    invoke-static {v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmSignalStrength(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Landroid/telephony/SignalStrength;

    move-result-object v1

    .line 588
    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v2

    invoke-virtual {v0}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v3

    if-eq v2, v3, :cond_7b

    .line 589
    iget-object v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v2, v2, p1

    invoke-static {v2, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fputmSignalStrength(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;Landroid/telephony/SignalStrength;)V

    .line 590
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->getHigherScoreCandidatePhoneId()I

    move-result v2

    iget v3, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSelectedTargetPhoneId:I

    if-eq v2, v3, :cond_7b

    .line 591
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSignalStrengthChanged: phone "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 592
    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "->"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 591
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    const/4 p1, 0x3

    .line 593
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    goto :goto_7b

    .line 597
    :cond_62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected null phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " upon its signal strength changed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    :cond_7b
    :goto_7b
    return-void
.end method

.method private blacklist onSubscriptionsChanged()V
    .registers 6

    .line 397
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const/4 v1, 0x1

    .line 398
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdList(Z)[I

    move-result-object v0

    .line 397
    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 399
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/internal/telephony/data/AutoDataSwitchController$$ExternalSyntheticLambda1;

    invoke-direct {v3, v2}, Lcom/android/internal/telephony/data/AutoDataSwitchController$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    invoke-interface {v0, v3}, Ljava/util/stream/IntStream;->map(Ljava/util/function/IntUnaryOperator;)Ljava/util/stream/IntStream;

    move-result-object v0

    .line 400
    invoke-interface {v0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    .line 401
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 403
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_31

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    :cond_31
    const/4 v2, 0x0

    move v3, v2

    .line 405
    :goto_33
    iget-object v4, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    array-length v4, v4

    if-ge v2, v4, :cond_6c

    .line 406
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_51

    iget-object v4, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v4, v4, v2

    invoke-static {v4}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmListeningForEvents(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Z

    move-result v4

    if-nez v4, :cond_51

    .line 408
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->registerAllEventsForPhone(I)V

    :goto_4f
    move v3, v1

    goto :goto_69

    .line 410
    :cond_51
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_69

    iget-object v4, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v4, v4, v2

    invoke-static {v4}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmListeningForEvents(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 412
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->unregisterAllEventsForPhone(I)V

    goto :goto_4f

    :cond_69
    :goto_69
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :cond_6c
    if-eqz v3, :cond_88

    .line 416
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSubscriptionChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->logl(Ljava/lang/String;)V

    :cond_88
    return-void
.end method

.method private blacklist registerAllEventsForPhone(I)V
    .registers 6

    .line 424
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 425
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 426
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    new-instance v2, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus-IA;)V

    aput-object v2, v1, p1

    .line 427
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDisplayInfoController()Lcom/android/internal/telephony/DisplayInfoController;

    move-result-object v1

    .line 428
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    .line 427
    invoke-virtual {v1, p0, v3, v2}, Lcom/android/internal/telephony/DisplayInfoController;->registerForTelephonyDisplayInfoChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 429
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSignalStrengthController()Lcom/android/internal/telephony/SignalStrengthController;

    move-result-object v1

    .line 430
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    .line 429
    invoke-virtual {v1, p0, v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->registerForSignalStrengthChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 431
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    .line 432
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    .line 431
    invoke-virtual {v0, p0, v2, v1}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 433
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object p0, p0, p1

    invoke-static {p0, v2}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fputmListeningForEvents(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;Z)V

    goto :goto_5b

    .line 435
    :cond_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected null phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " when register all events"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    :goto_5b
    return-void
.end method

.method private blacklist scheduleEventWithTimer(ILjava/lang/Object;J)V
    .registers 13
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1010
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mEventsToAlarmListener:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/AutoDataSwitchController$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/AutoDataSwitchController;I)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1011
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mEventsToAlarmListener:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/app/AlarmManager$OnAlarmListener;

    .line 1014
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1015
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-virtual {v0, v6}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 1017
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1019
    sget-wide v0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->RETRY_LONG_DELAY_TIMER_THRESHOLD_MILLIS:J

    cmp-long p2, p3, v0

    if-gtz p2, :cond_36

    .line 1021
    invoke-virtual {p0, p1, p3, p4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_45

    .line 1028
    :cond_36
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAlarmManager:Landroid/app/AlarmManager;

    .line 1029
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    add-long v3, p1, p3

    const-string v5, "ADSC"

    const/4 v2, 0x3

    move-object v7, p0

    .line 1028
    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    :goto_45
    return-void
.end method

.method private blacklist startStabilityCheck(IZZ)V
    .registers 11

    .line 977
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    const/4 v1, 0x5

    .line 978
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v5, v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;-><init>(IZZLcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra-IA;)V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    .line 983
    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgettargetPhoneId(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)I

    move-result v2

    const-wide/16 v3, -0x1

    if-ne v2, p1, :cond_2c

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgetneedValidation(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Z

    move-result v2

    if-ne v2, p3, :cond_2c

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgetisForPerformance(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Z

    move-result v2

    if-eq v2, p2, :cond_2a

    goto :goto_2c

    :cond_2a
    move-wide p1, v3

    goto :goto_3b

    .line 986
    :cond_2c
    :goto_2c
    new-instance v0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    invoke-direct {v0, p1, p2, p3, v6}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;-><init>(IZZLcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra-IA;)V

    if-eqz p2, :cond_36

    .line 991
    iget-wide p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchPerformanceStabilityTimeThreshold:J

    goto :goto_38

    .line 992
    :cond_36
    iget-wide p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchAvailabilityStabilityTimeThreshold:J

    .line 993
    :goto_38
    invoke-direct {p0, v1, v0, p1, p2}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->scheduleEventWithTimer(ILjava/lang/Object;J)V

    .line 995
    :goto_3b
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startStabilityCheck: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long p1, p1, v3

    if-eqz p1, :cond_4c

    .line 996
    const-string p1, "scheduling "

    goto :goto_4e

    :cond_4c
    const-string p1, "already scheduled "

    :goto_4e
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 995
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist unregisterAllEventsForPhone(I)V
    .registers 4

    .line 444
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveModemPhone(I)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 445
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object v0, v0, p1

    invoke-static {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 446
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDisplayInfoController()Lcom/android/internal/telephony/DisplayInfoController;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/DisplayInfoController;->unregisterForTelephonyDisplayInfoChanged(Landroid/os/Handler;)V

    .line 447
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSignalStrengthController()Lcom/android/internal/telephony/SignalStrengthController;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/SignalStrengthController;->unregisterForSignalStrengthChanged(Landroid/os/Handler;)V

    .line 448
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForServiceStateChanged(Landroid/os/Handler;)V

    .line 449
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    aget-object p0, p0, p1

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;->-$$Nest$fputmListeningForEvents(Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;Z)V

    goto :goto_45

    .line 451
    :cond_2c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected out of bound phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " when unregister all events"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    :goto_45
    return-void
.end method


# virtual methods
.method protected blacklist cancelAnyPendingSwitch()V
    .registers 5

    const/4 v0, -0x1

    .line 1085
    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSelectedTargetPhoneId:I

    .line 1086
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->resetFailedCount()V

    .line 1087
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1088
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mEventsToAlarmListener:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1089
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v3, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mEventsToAlarmListener:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v3}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    goto :goto_2e

    .line 1091
    :cond_29
    const-string v0, "cancelAnyPendingSwitch: EVENT_STABILITY_CHECK_PASSED listener is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    .line 1093
    :goto_2e
    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1094
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    :cond_36
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcherCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;->onRequireCancelAnyPendingAutoSwitchValidation()V

    return-void
.end method

.method public blacklist displayAutoDataSwitchNotification(IZ)V
    .registers 9

    .line 1105
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_d

    return-void

    .line 1108
    :cond_d
    iget-boolean v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDisplayedNotification:Z

    const/4 v2, 0x1

    const-string v3, "auto_data_switch"

    if-eqz v1, :cond_18

    .line 1110
    invoke-virtual {v0, v3, v2}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    return-void

    :cond_18
    if-nez p2, :cond_1b

    return-void

    .line 1118
    :cond_1b
    iget-object p2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1119
    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object p2

    if-eqz p2, :cond_cc

    .line 1120
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result v1

    if-eqz v1, :cond_2f

    goto/16 :goto_cc

    .line 1125
    :cond_2f
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result p1

    .line 1126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "displayAutoDataSwitchNotification: display for subId="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->logl(Ljava/lang/String;)V

    .line 1128
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.settings.NETWORK_OPERATOR_SETTINGS"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1129
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 1131
    const-string v5, ":settings:fragment_args_key"

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1132
    const-string v5, "android.provider.extra.SUB_ID"

    invoke-virtual {v1, v5, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1133
    const-string v5, ":settings:show_fragment_args"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 1134
    iget-object v4, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mContext:Landroid/content/Context;

    const/high16 v5, 0x4000000

    invoke-static {v4, p1, v1, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 1137
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object p2

    .line 1138
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mContext:Landroid/content/Context;

    const v4, 0x104016a

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, v4, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 1140
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mContext:Landroid/content/Context;

    const v4, 0x1040169

    invoke-virtual {v1, v4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    .line 1143
    new-instance v4, Landroid/app/Notification$Builder;

    iget-object v5, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 1144
    invoke-virtual {v4, p2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 1145
    invoke-virtual {p2, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    const v4, 0x108008a

    .line 1146
    invoke-virtual {p2, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p2

    iget-object v4, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mContext:Landroid/content/Context;

    .line 1147
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x106001c

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {p2, v4}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p2

    const-string v4, "mobileDataAlertNew"

    .line 1149
    invoke-virtual {p2, v4}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 1150
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance p2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {p2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 1151
    invoke-virtual {p2, v1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 1152
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 1153
    invoke-virtual {v0, v3, v2, p1}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    .line 1155
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDisplayedNotification:Z

    return-void

    .line 1121
    :cond_cc
    :goto_cc
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "displayAutoDataSwitchNotification: phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " unexpected subInfo "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 1218
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1219
    const-string p2, "AutoDataSwitchController:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1220
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1221
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mScoreTolerance="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScoreTolerance:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1222
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mAutoDataSwitchValidationMaxRetry="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchValidationMaxRetry:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mAutoSwitchValidationFailedCount="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1224
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mRequirePingTestBeforeDataSwitch="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1225
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mAutoDataSwitchAvailabilityStabilityTimeThreshold="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchAvailabilityStabilityTimeThreshold:J

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1227
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mSelectedTargetPhoneId="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mSelectedTargetPhoneId:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1228
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1229
    iget-object p2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    array-length v1, p2

    const/4 v2, 0x0

    :goto_8e
    if-ge v2, v1, :cond_98

    aget-object v3, p2, v2

    .line 1230
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8e

    .line 1232
    :cond_98
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1233
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1234
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method public blacklist evaluateAutoDataSwitch(I)V
    .registers 7

    const/4 v0, 0x6

    if-ne p1, v0, :cond_9

    .line 632
    iget-wide v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchAvailabilityStabilityTimeThreshold:J

    iget v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    shl-long/2addr v0, v2

    goto :goto_b

    :cond_9
    const-wide/16 v0, 0x0

    .line 634
    :goto_b
    iget-object v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    .line 635
    new-instance v2, Lcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra;

    const/4 v4, 0x0

    invoke-direct {v2, p1, v4}, Lcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra;-><init>(ILcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra-IA;)V

    invoke-direct {p0, v3, v2, v0, v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->scheduleEventWithTimer(ILjava/lang/Object;J)V

    :cond_21
    return-void
.end method

.method public blacklist evaluateRetryOnValidationFailed()V
    .registers 3

    .line 1167
    iget v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    iget v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchValidationMaxRetry:I

    if-ge v0, v1, :cond_11

    const/4 v0, 0x6

    .line 1168
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    .line 1169
    iget v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    goto :goto_2a

    .line 1171
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "evaluateRetryOnValidationFailed: reached max auto switch retry count "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchValidationMaxRetry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->logl(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1173
    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    :goto_2a
    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 478
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_c0

    .line 516
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->loge(Ljava/lang/String;)V

    goto/16 :goto_be

    .line 513
    :pswitch_1d
    invoke-direct {p0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->onSubscriptionsChanged()V

    goto/16 :goto_be

    .line 502
    :pswitch_22
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 503
    instance-of v1, p1, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    if-eqz v1, :cond_be

    check-cast p1, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;

    .line 504
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgettargetPhoneId(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)I

    move-result v1

    .line 505
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->-$$Nest$fgetneedValidation(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Z

    move-result p1

    .line 506
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "require validation on phone "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_4d

    .line 507
    const-string v3, ""

    goto :goto_4f

    :cond_4d
    const-string v3, " no"

    :goto_4f
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " need to pass"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 506
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    .line 508
    iget-object v2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    iget-object p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcherCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    invoke-virtual {p0, v1, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;->onRequireValidation(IZ)V

    goto :goto_be

    .line 490
    :pswitch_6d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 491
    iget-object p1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 492
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->onSignalStrengthChanged(I)V

    goto :goto_be

    .line 495
    :pswitch_7d
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 496
    instance-of v1, p1, Lcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra;

    if-eqz v1, :cond_be

    check-cast p1, Lcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra;

    .line 497
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScheduledEventsToExtras:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    invoke-static {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra;->-$$Nest$fgetevaluateReason(Lcom/android/internal/telephony/data/AutoDataSwitchController$EvaluateEventExtra;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->onEvaluateAutoDataSwitch(I)V

    goto :goto_be

    .line 485
    :pswitch_9f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 486
    iget-object p1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 487
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->onDisplayInfoChanged(I)V

    goto :goto_be

    .line 480
    :pswitch_af
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 481
    iget-object p1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 482
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->onServiceStateChanged(I)V

    :cond_be
    :goto_be
    return-void

    nop

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_af
        :pswitch_9f
        :pswitch_7d
        :pswitch_6d
        :pswitch_22
        :pswitch_1d
    .end packed-switch
.end method

.method protected blacklist ignoreCheckingAutoSwitchBack()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist isAutoSwitchEnabledByUser(Lcom/android/internal/telephony/Phone;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist isUserDataSettingEnabledOnNonDDS(Lcom/android/internal/telephony/Phone;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist notifySubscriptionsMappingChanged()V
    .registers 2

    const/4 v0, 0x6

    .line 389
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public declared-synchronized blacklist onMultiSimConfigChanged(I)V
    .registers 4

    monitor-enter p0

    .line 373
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    array-length v0, v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_11

    if-ne v0, p1, :cond_8

    .line 374
    monitor-exit p0

    return-void

    :cond_8
    move v1, p1

    :goto_9
    if-ge v1, v0, :cond_13

    .line 377
    :try_start_b
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->unregisterAllEventsForPhone(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :catchall_11
    move-exception p1

    goto :goto_41

    .line 379
    :cond_13
    iget-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    iput-object v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    :goto_1d
    if-ge v0, p1, :cond_25

    .line 382
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->registerAllEventsForPhone(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 384
    :cond_25
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onMultiSimConfigChanged: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhonesSignalStatus:[Lcom/android/internal/telephony/data/AutoDataSwitchController$PhoneSignalStatus;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->logl(Ljava/lang/String;)V
    :try_end_3f
    .catchall {:try_start_b .. :try_end_3f} :catchall_11

    .line 385
    monitor-exit p0

    return-void

    :goto_41
    monitor-exit p0

    throw p1
.end method

.method public blacklist readDeviceResourceConfig()V
    .registers 4

    .line 460
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 461
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object v0

    .line 462
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchScoreTolerance()I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mScoreTolerance:I

    .line 463
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->isPingTestBeforeAutoDataSwitchRequired()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mRequirePingTestBeforeSwitch:Z

    .line 464
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->doesAutoDataSwitchAllowRoaming()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAllowNddsRoaming:Z

    .line 466
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchAvailabilityStabilityTimeThreshold()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchAvailabilityStabilityTimeThreshold:J

    .line 468
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchPerformanceStabilityTimeThreshold()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchPerformanceStabilityTimeThreshold:J

    .line 470
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAutoDataSwitchValidationMaxRetry()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoDataSwitchValidationMaxRetry:I

    return-void
.end method

.method public blacklist resetFailedCount()V
    .registers 2

    const/4 v0, 0x0

    .line 1160
    iput v0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mAutoSwitchValidationFailedCount:I

    return-void
.end method

.method public blacklist updateDefaultNetworkCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 4
    .param p1    # Landroid/net/NetworkCapabilities;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x4

    const/4 v1, 0x0

    if-eqz p1, :cond_23

    .line 1068
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDefaultNetworkIsOnNonCellular:Z

    if-eqz p1, :cond_2d

    .line 1069
    iget-object p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 1070
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getAutoSelectedDataSubId()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->isActiveSubId(I)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 1071
    const-string p1, "default network is active on non cellular, switch back to default"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    .line 1072
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    goto :goto_2d

    .line 1075
    :cond_23
    const-string p1, "default network is lost, try to find another active sub to switch to"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->log(Ljava/lang/String;)V

    .line 1076
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;->mDefaultNetworkIsOnNonCellular:Z

    .line 1077
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    :cond_2d
    :goto_2d
    return-void
.end method
