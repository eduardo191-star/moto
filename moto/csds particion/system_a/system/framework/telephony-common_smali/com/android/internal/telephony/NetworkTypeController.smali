.class public Lcom/android/internal/telephony/NetworkTypeController;
.super Lcom/android/internal/telephony/StateMachine;
.source "NetworkTypeController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/NetworkTypeController$LegacyState;,
        Lcom/android/internal/telephony/NetworkTypeController$IdleState;,
        Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;,
        Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;,
        Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;,
        Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;,
        Lcom/android/internal/telephony/NetworkTypeController$DefaultState;,
        Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;
    }
.end annotation


# static fields
.field private static final blacklist ALL_STATES:[Ljava/lang/String;

.field public static final blacklist EVENT_UPDATE:I

.field private static final blacklist sEvents:[Ljava/lang/String;


# instance fields
.field protected final blacklist mAdditionalNrAdvancedBands:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataNetworkControllerCallback:Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDisplayInfoController:Lcom/android/internal/telephony/DisplayInfoController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDoesPccListIndicateIdle:Z

.field private blacklist mEnableNrAdvancedWhileRoaming:Z

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mIdleState:Lcom/android/internal/telephony/NetworkTypeController$IdleState;

.field private blacklist mIncludeLteForNrAdvancedThresholdBandwidth:Z

.field private final blacklist mIntentReceiver:Landroid/content/BroadcastReceiver;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIsDeviceIdleMode:Z

.field private blacklist mIsNrAdvancedAllowedByPco:Z

.field private blacklist mIsPhysicalChannelConfig16Supported:Z

.field private blacklist mIsPhysicalChannelConfigOn:Z

.field private blacklist mIsPrimaryTimerActive:Z

.field private blacklist mIsSecondaryTimerActive:Z

.field private blacklist mIsTimerResetEnabledForLegacyStateRrcIdle:Z

.field private blacklist mIsTimerResetEnabledOnPlmnChanges:Z

.field private blacklist mIsTimerResetEnabledOnVoiceQos:Z

.field private blacklist mIsUsingUserDataForRrcDetection:Z

.field private blacklist mLastAnchorNrCellId:I

.field private blacklist mLastShownNrDueToAdvancedBand:Z

.field private final blacklist mLegacyState:Lcom/android/internal/telephony/NetworkTypeController$LegacyState;

.field private final blacklist mLteConnectedState:Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;

.field private blacklist mLteEnhancedPattern:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mLtePlusThresholdBandwidth:I

.field private blacklist mNrAdvancedBandsSecondaryTimer:I

.field private blacklist mNrAdvancedCapablePcoId:I

.field private blacklist mNrAdvancedThresholdBandwidth:I

.field private final blacklist mNrConnectedAdvancedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;

.field private final blacklist mNrConnectedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;

.field private final blacklist mNrIdleState:Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;

.field private blacklist mOverrideNetworkType:I

.field private blacklist mOverrideTimerRules:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mPhysicalChannelConfigs:Ljava/util/List;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/PhysicalChannelConfig;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPhysicalLinkStatus:I

.field private blacklist mPreviousState:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPrimaryCellChangedWhileIdle:Z

.field private blacklist mPrimaryTimerState:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mRatchetPccFieldsForSameAnchorNrCell:Z

.field private blacklist mRatchetedNrBands:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mRatchetedNrBandwidths:I

.field private blacklist mSecondaryTimerExpireTimestamp:J

.field private blacklist mSecondaryTimerState:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mServiceState:Landroid/telephony/ServiceState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmFeatureFlags(Lcom/android/internal/telephony/NetworkTypeController;)Lcom/android/internal/telephony/flags/FeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIdleState(Lcom/android/internal/telephony/NetworkTypeController;)Lcom/android/internal/telephony/NetworkTypeController$IdleState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIdleState:Lcom/android/internal/telephony/NetworkTypeController$IdleState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsDeviceIdleMode(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsDeviceIdleMode:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsPhysicalChannelConfigOn(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfigOn:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsPrimaryTimerActive(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSecondaryTimerActive(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsTimerResetEnabledForLegacyStateRrcIdle(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsTimerResetEnabledForLegacyStateRrcIdle:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsTimerResetEnabledOnVoiceQos(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsTimerResetEnabledOnVoiceQos:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLastShownNrDueToAdvancedBand(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastShownNrDueToAdvancedBand:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLegacyState(Lcom/android/internal/telephony/NetworkTypeController;)Lcom/android/internal/telephony/NetworkTypeController$LegacyState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLegacyState:Lcom/android/internal/telephony/NetworkTypeController$LegacyState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLteConnectedState(Lcom/android/internal/telephony/NetworkTypeController;)Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteConnectedState:Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNrAdvancedCapablePcoId(Lcom/android/internal/telephony/NetworkTypeController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedCapablePcoId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNrConnectedAdvancedState(Lcom/android/internal/telephony/NetworkTypeController;)Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrConnectedAdvancedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNrConnectedState(Lcom/android/internal/telephony/NetworkTypeController;)Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrConnectedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNrIdleState(Lcom/android/internal/telephony/NetworkTypeController;)Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrIdleState:Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmOverrideNetworkType(Lcom/android/internal/telephony/NetworkTypeController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideNetworkType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPrimaryTimerState(Lcom/android/internal/telephony/NetworkTypeController;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRatchetedNrBands(Lcom/android/internal/telephony/NetworkTypeController;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSecondaryTimerState(Lcom/android/internal/telephony/NetworkTypeController;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDoesPccListIndicateIdle(Lcom/android/internal/telephony/NetworkTypeController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDoesPccListIndicateIdle:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsDeviceIdleMode(Lcom/android/internal/telephony/NetworkTypeController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsDeviceIdleMode:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsNrAdvancedAllowedByPco(Lcom/android/internal/telephony/NetworkTypeController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsNrAdvancedAllowedByPco:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsPhysicalChannelConfigOn(Lcom/android/internal/telephony/NetworkTypeController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfigOn:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsSecondaryTimerActive(Lcom/android/internal/telephony/NetworkTypeController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLastAnchorNrCellId(Lcom/android/internal/telephony/NetworkTypeController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLastShownNrDueToAdvancedBand(Lcom/android/internal/telephony/NetworkTypeController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastShownNrDueToAdvancedBand:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmOverrideNetworkType(Lcom/android/internal/telephony/NetworkTypeController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideNetworkType:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPhysicalLinkStatus(Lcom/android/internal/telephony/NetworkTypeController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalLinkStatus:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPreviousState(Lcom/android/internal/telephony/NetworkTypeController;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRatchetedNrBandwidths(Lcom/android/internal/telephony/NetworkTypeController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSecondaryTimerExpireTimestamp(Lcom/android/internal/telephony/NetworkTypeController;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerExpireTimestamp:J

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSecondaryTimerState(Lcom/android/internal/telephony/NetworkTypeController;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetEventName(Lcom/android/internal/telephony/NetworkTypeController;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->getEventName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetPhysicalLinkStatusFromPhysicalChannelConfig(Lcom/android/internal/telephony/NetworkTypeController;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getPhysicalLinkStatusFromPhysicalChannelConfig()I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misLte(Lcom/android/internal/telephony/NetworkTypeController;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->isLte(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misNrConnected(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrConnected()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misNrNotRestricted(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrNotRestricted()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misNrRestricted(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrRestricted()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misPhysicalLinkActive(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isPhysicalLinkActive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misUsingPhysicalChannelConfigForRrcDetection(Lcom/android/internal/telephony/NetworkTypeController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isUsingPhysicalChannelConfigForRrcDetection()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$monServiceStateChanged(Lcom/android/internal/telephony/NetworkTypeController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->onServiceStateChanged()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mparseCarrierConfigs(Lcom/android/internal/telephony/NetworkTypeController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->parseCarrierConfigs()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mresetAllTimers(Lcom/android/internal/telephony/NetworkTypeController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->resetAllTimers()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mtransitionToCurrentState(Lcom/android/internal/telephony/NetworkTypeController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->transitionToCurrentState()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mtransitionWithSecondaryTimerTo(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/IState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->transitionWithSecondaryTimerTo(Lcom/android/internal/telephony/IState;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mtransitionWithTimerTo(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/IState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->transitionWithTimerTo(Lcom/android/internal/telephony/IState;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdatePhysicalChannelConfigs(Lcom/android/internal/telephony/NetworkTypeController;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->updatePhysicalChannelConfigs(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateTimers(Lcom/android/internal/telephony/NetworkTypeController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->updateTimers()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 7

    .line 89
    const-string v5, "restricted"

    const-string v6, "legacy"

    const-string v0, "connected_mmwave"

    const-string v1, "connected"

    const-string v2, "connected_rrc_idle"

    const-string v3, "not_restricted_rrc_idle"

    const-string v4, "not_restricted_rrc_con"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/NetworkTypeController;->ALL_STATES:[Ljava/lang/String;

    const/16 v0, 0xe

    .line 122
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/internal/telephony/NetworkTypeController;->sEvents:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 124
    const-string v2, "EVENT_UPDATE"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 125
    const-string v2, "EVENT_QUIT"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 126
    const-string v2, "EVENT_SERVICE_STATE_CHANGED"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 127
    const-string v2, "EVENT_PHYSICAL_LINK_STATUS_CHANGED"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 128
    const-string v2, "EVENT_PHYSICAL_CHANNEL_CONFIG_NOTIF_CHANGED"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 130
    const-string v2, "EVENT_CARRIER_CONFIG_CHANGED"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 131
    const-string v2, "EVENT_PRIMARY_TIMER_EXPIRED"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 132
    const-string v2, "EVENT_SECONDARY_TIMER_EXPIRED"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 133
    const-string v2, "EVENT_RADIO_OFF_OR_UNAVAILABLE"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 134
    const-string v2, "EVENT_PREFERRED_NETWORK_MODE_CHANGED"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 135
    const-string v2, "EVENT_INITIALIZE"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 136
    const-string v2, "EVENT_PHYSICAL_CHANNEL_CONFIGS_CHANGED"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 137
    const-string v2, "EVENT_DEVICE_IDLE_MODE_CHANGED"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 138
    const-string v2, "EVENT_QOS_SESSION_CHANGED"

    aput-object v2, v0, v1

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/DisplayInfoController;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 14

    .line 251
    const-string v0, "NetworkTypeController"

    invoke-direct {p0, v0, p2}, Lcom/android/internal/telephony/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Handler;)V

    .line 146
    new-instance v0, Lcom/android/internal/telephony/NetworkTypeController$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/NetworkTypeController$1;-><init>(Lcom/android/internal/telephony/NetworkTypeController;)V

    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 157
    new-instance v0, Lcom/android/internal/telephony/NetworkTypeController$2;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/NetworkTypeController$2;-><init>(Lcom/android/internal/telephony/NetworkTypeController;)V

    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    .line 170
    new-instance v0, Lcom/android/internal/telephony/NetworkTypeController$3;

    .line 171
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-direct {v0, p0, v2}, Lcom/android/internal/telephony/NetworkTypeController$3;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Ljava/util/concurrent/Executor;)V

    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDataNetworkControllerCallback:Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;

    .line 194
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    .line 195
    const-string v0, ""

    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteEnhancedPattern:Ljava/lang/String;

    .line 211
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    const/4 v1, 0x0

    .line 220
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsNrAdvancedAllowedByPco:Z

    .line 221
    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedCapablePcoId:I

    .line 222
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsUsingUserDataForRrcDetection:Z

    const/4 v2, 0x1

    .line 223
    iput-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mEnableNrAdvancedWhileRoaming:Z

    .line 224
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsDeviceIdleMode:Z

    .line 225
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryCellChangedWhileIdle:Z

    .line 235
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    .line 237
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastShownNrDueToAdvancedBand:Z

    .line 238
    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    const/4 v3, -0x1

    .line 239
    iput v3, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    .line 240
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDoesPccListIndicateIdle:Z

    .line 844
    new-instance v3, Lcom/android/internal/telephony/NetworkTypeController$LegacyState;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/internal/telephony/NetworkTypeController$LegacyState;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/NetworkTypeController$LegacyState-IA;)V

    iput-object v3, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLegacyState:Lcom/android/internal/telephony/NetworkTypeController$LegacyState;

    .line 928
    new-instance v5, Lcom/android/internal/telephony/NetworkTypeController$IdleState;

    invoke-direct {v5, p0, v4}, Lcom/android/internal/telephony/NetworkTypeController$IdleState;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/NetworkTypeController$IdleState-IA;)V

    iput-object v5, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIdleState:Lcom/android/internal/telephony/NetworkTypeController$IdleState;

    .line 1012
    new-instance v6, Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;

    invoke-direct {v6, p0, v4}, Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState-IA;)V

    iput-object v6, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteConnectedState:Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;

    .line 1094
    new-instance v7, Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;

    invoke-direct {v7, p0, v4}, Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/NetworkTypeController$NrIdleState-IA;)V

    iput-object v7, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrIdleState:Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;

    .line 1171
    new-instance v8, Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;

    invoke-direct {v8, p0, v4}, Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState-IA;)V

    iput-object v8, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrConnectedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;

    .line 1257
    new-instance v9, Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;

    invoke-direct {v9, p0, v4}, Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState-IA;)V

    iput-object v9, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrConnectedAdvancedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;

    .line 252
    iput-object p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 253
    iput-object p3, p0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 254
    iput-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDisplayInfoController:Lcom/android/internal/telephony/DisplayInfoController;

    .line 255
    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideNetworkType:I

    .line 256
    iput-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfigOn:Z

    .line 257
    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    .line 258
    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    .line 259
    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    .line 260
    new-instance p2, Lcom/android/internal/telephony/NetworkTypeController$DefaultState;

    invoke-direct {p2, p0, v4}, Lcom/android/internal/telephony/NetworkTypeController$DefaultState;-><init>(Lcom/android/internal/telephony/NetworkTypeController;Lcom/android/internal/telephony/NetworkTypeController$DefaultState-IA;)V

    .line 261
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    .line 262
    invoke-virtual {p0, v3, p2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 263
    invoke-virtual {p0, v5, p2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 264
    invoke-virtual {p0, v6, p2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 265
    invoke-virtual {p0, v7, p2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 266
    invoke-virtual {p0, v8, p2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 267
    invoke-virtual {p0, v9, p2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;Lcom/android/internal/telephony/State;)V

    .line 268
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/StateMachine;->setInitialState(Lcom/android/internal/telephony/State;)V

    .line 269
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->start()V

    .line 271
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    .line 272
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/ServiceStateTracker;->getPhysicalChannelConfigList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    const/4 p1, 0x2

    .line 274
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->sendMessage(I)V

    return-void
.end method

.method private blacklist createTimerRules(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 21

    move-object/from16 v0, p0

    .line 403
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 404
    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const-string v5, ","

    const-string v6, "connected_rrc_idle"

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v2, :cond_98

    .line 406
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v9, v2

    move v10, v8

    :goto_1f
    if-ge v10, v9, :cond_98

    aget-object v11, v2, v10

    .line 407
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const-string v13, ":"

    invoke-virtual {v12, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 408
    array-length v13, v12

    if-eq v13, v4, :cond_4b

    .line 409
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Invalid 5G icon configuration, config = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/internal/telephony/NetworkTypeController;->loge(Ljava/lang/String;)V

    goto :goto_95

    .line 412
    :cond_4b
    iget-object v11, v0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v11}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v11

    if-nez v11, :cond_5c

    aget-object v11, v12, v8

    invoke-virtual {v11, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5c

    goto :goto_95

    .line 416
    :cond_5c
    aget-object v11, v12, v7

    const-string v13, "5g"

    invoke-virtual {v11, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_68

    move v11, v3

    goto :goto_8b

    .line 418
    :cond_68
    aget-object v11, v12, v7

    const-string v13, "5g_plus"

    invoke-virtual {v11, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_74

    const/4 v11, 0x5

    goto :goto_8b

    .line 421
    :cond_74
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Invalid 5G icon = "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v13, v12, v7

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/internal/telephony/NetworkTypeController;->loge(Ljava/lang/String;)V

    move v11, v8

    .line 423
    :goto_8b
    aget-object v12, v12, v8

    new-instance v13, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    invoke-direct {v13, v12, v11}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_95
    add-int/lit8 v10, v10, 0x1

    goto :goto_1f

    .line 427
    :cond_98
    sget-object v2, Lcom/android/internal/telephony/NetworkTypeController;->ALL_STATES:[Ljava/lang/String;

    array-length v9, v2

    move v10, v8

    :goto_9c
    if-ge v10, v9, :cond_b1

    aget-object v11, v2, v10

    .line 428
    invoke-interface {v1, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_ae

    .line 429
    new-instance v12, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    invoke-direct {v12, v11, v8}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ae
    add-int/lit8 v10, v10, 0x1

    goto :goto_9c

    .line 434
    :cond_b1
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v9, "any"

    const-string v10, ";"

    if-nez v2, :cond_15a

    .line 436
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v11, v2

    move v12, v8

    :goto_c5
    if-ge v12, v11, :cond_15a

    aget-object v13, v2, v12

    .line 437
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    .line 438
    array-length v15, v14

    if-eq v15, v3, :cond_f1

    .line 439
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Invalid 5G icon timer configuration, config = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Lcom/android/internal/telephony/NetworkTypeController;->loge(Ljava/lang/String;)V

    :catch_ee
    :cond_ee
    :goto_ee
    move-object/from16 p1, v2

    goto :goto_150

    .line 442
    :cond_f1
    iget-object v13, v0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v13}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v13

    if-nez v13, :cond_102

    aget-object v13, v14, v8

    invoke-virtual {v13, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_102

    goto :goto_ee

    .line 447
    :cond_102
    :try_start_102
    aget-object v13, v14, v4

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13
    :try_end_108
    .catch Ljava/lang/NumberFormatException; {:try_start_102 .. :try_end_108} :catch_ee

    .line 451
    aget-object v15, v14, v8

    invoke-virtual {v15, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_13f

    .line 452
    sget-object v15, Lcom/android/internal/telephony/NetworkTypeController;->ALL_STATES:[Ljava/lang/String;

    array-length v4, v15

    move v3, v8

    :goto_114
    if-ge v3, v4, :cond_ee

    aget-object v8, v15, v3

    .line 453
    iget-object v7, v0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v7}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v7

    if-nez v7, :cond_12a

    .line 454
    invoke-virtual {v8, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12a

    move-object/from16 p1, v2

    const/4 v8, 0x1

    goto :goto_138

    .line 457
    :cond_12a
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    move-object/from16 p1, v2

    const/4 v8, 0x1

    .line 458
    aget-object v2, v14, v8

    invoke-virtual {v7, v2, v13}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->addTimer(Ljava/lang/String;I)V

    :goto_138
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, p1

    move v7, v8

    const/4 v8, 0x0

    goto :goto_114

    :cond_13f
    move-object/from16 p1, v2

    move v2, v8

    move v8, v7

    .line 461
    aget-object v3, v14, v2

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    .line 462
    aget-object v3, v14, v8

    invoke-virtual {v2, v3, v13}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->addTimer(Ljava/lang/String;I)V

    :goto_150
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v2, p1

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    goto/16 :goto_c5

    .line 467
    :cond_15a
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1f8

    .line 469
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_16a
    if-ge v4, v3, :cond_1f8

    aget-object v7, v2, v4

    .line 470
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 471
    array-length v10, v8

    const/4 v11, 0x3

    if-eq v10, v11, :cond_197

    .line 473
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Invalid 5G icon secondary timer configuration, config = "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/android/internal/telephony/NetworkTypeController;->loge(Ljava/lang/String;)V

    :catch_194
    :goto_194
    const/4 v7, 0x0

    const/4 v15, 0x1

    goto :goto_1f4

    :cond_197
    const/4 v7, 0x0

    .line 477
    aget-object v10, v8, v7

    invoke-virtual {v10, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1a9

    iget-object v7, v0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v7}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v7

    if-nez v7, :cond_1a9

    goto :goto_194

    :cond_1a9
    const/4 v7, 0x2

    .line 482
    :try_start_1aa
    aget-object v10, v8, v7

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10
    :try_end_1b0
    .catch Ljava/lang/NumberFormatException; {:try_start_1aa .. :try_end_1b0} :catch_194

    const/4 v12, 0x0

    .line 486
    aget-object v13, v8, v12

    invoke-virtual {v13, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1e5

    .line 487
    sget-object v12, Lcom/android/internal/telephony/NetworkTypeController;->ALL_STATES:[Ljava/lang/String;

    array-length v13, v12

    const/4 v14, 0x0

    :goto_1bd
    if-ge v14, v13, :cond_1e2

    aget-object v15, v12, v14

    .line 488
    invoke-virtual {v15, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1d1

    iget-object v7, v0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 489
    invoke-interface {v7}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v7

    if-nez v7, :cond_1d1

    const/4 v15, 0x1

    goto :goto_1dd

    .line 492
    :cond_1d1
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    const/4 v15, 0x1

    .line 493
    aget-object v11, v8, v15

    invoke-virtual {v7, v11, v10}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->addSecondaryTimer(Ljava/lang/String;I)V

    :goto_1dd
    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x2

    const/4 v11, 0x3

    goto :goto_1bd

    :cond_1e2
    const/4 v15, 0x1

    const/4 v7, 0x0

    goto :goto_1f4

    :cond_1e5
    const/4 v7, 0x0

    const/4 v15, 0x1

    .line 496
    aget-object v11, v8, v7

    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    .line 497
    aget-object v8, v8, v15

    invoke-virtual {v11, v8, v10}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->addSecondaryTimer(Ljava/lang/String;I)V

    :goto_1f4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_16a

    .line 504
    :cond_1f8
    iget-object v2, v0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v2}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v2

    if-eqz v2, :cond_278

    .line 505
    const-string v2, "connected"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    .line 506
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    invoke-virtual {v3}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->isDefined()Z

    move-result v3

    if-nez v3, :cond_278

    invoke-virtual {v2}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->isDefined()Z

    move-result v3

    if-eqz v3, :cond_278

    .line 507
    new-instance v3, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    iget v2, v2, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->mOverrideType:I

    invoke-direct {v3, v6, v2}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;-><init>(Ljava/lang/String;I)V

    .line 509
    iget-object v2, v3, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->mPrimaryTimers:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_22b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 510
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v5, v4}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->addTimer(Ljava/lang/String;I)V

    goto :goto_22b

    .line 512
    :cond_24b
    iget-object v2, v3, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->mSecondaryTimers:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_255
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_275

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 513
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v5, v4}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->addSecondaryTimer(Ljava/lang/String;I)V

    goto :goto_255

    .line 515
    :cond_275
    invoke-interface {v1, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    :cond_278
    iput-object v1, v0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    .line 520
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mOverrideTimerRules: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist getEventName(I)Ljava/lang/String;
    .registers 2

    .line 1702
    :try_start_0
    sget-object p0, Lcom/android/internal/telephony/NetworkTypeController;->sEvents:[Ljava/lang/String;

    aget-object p0, p0, p1
    :try_end_4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    .line 1704
    :catch_5
    const-string p0, "EVENT_NOT_DEFINED"

    return-object p0
.end method

.method private blacklist getLteDisplayType()I
    .registers 3

    .line 600
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getDataNetworkType()I

    move-result v0

    const/16 v1, 0x13

    if-eq v0, v1, :cond_10

    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    .line 601
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->isUsingCarrierAggregation()Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    .line 602
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getCellBandwidths()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/IntStream;->of([I)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->sum()I

    move-result v0

    iget v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLtePlusThresholdBandwidth:I

    if-le v0, v1, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    .line 606
    :goto_25
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isLteEnhancedAvailable()Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 v0, 0x2

    :cond_2c
    return v0
.end method

.method private blacklist getNrDisplayType(Z)I
    .registers 6

    .line 560
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCachedAllowedNetworkTypesBitmask()I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0x80000

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_13

    return v1

    .line 565
    :cond_13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 566
    const-string v2, "connected_mmwave"

    if-eqz p1, :cond_26

    .line 567
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrAdvanced()Z

    move-result p1

    if-eqz p1, :cond_59

    .line 568
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 571
    :cond_26
    iget-object p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getNrState()I

    move-result p1

    const/4 v3, 0x1

    if-eq p1, v3, :cond_54

    const/4 v3, 0x2

    if-eq p1, v3, :cond_45

    const/4 v3, 0x3

    if-eq p1, v3, :cond_36

    goto :goto_59

    .line 573
    :cond_36
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrAdvanced()Z

    move-result p1

    if-eqz p1, :cond_3f

    .line 574
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 576
    :cond_3f
    const-string p1, "connected"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 579
    :cond_45
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isPhysicalLinkActive()Z

    move-result p1

    if-eqz p1, :cond_4e

    const-string p1, "not_restricted_rrc_con"

    goto :goto_50

    .line 580
    :cond_4e
    const-string p1, "not_restricted_rrc_idle"

    .line 579
    :goto_50
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 583
    :cond_54
    const-string p1, "restricted"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 588
    :cond_59
    :goto_59
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 589
    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    if-eqz v0, :cond_5d

    .line 590
    iget v0, v0, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->mOverrideType:I

    if-eqz v0, :cond_5d

    return v0

    :cond_78
    return v1
.end method

.method private blacklist getPhysicalLinkStatusFromPhysicalChannelConfig()I
    .registers 2

    .line 1695
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    if-eqz v0, :cond_11

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDoesPccListIndicateIdle:Z

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x2

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x1

    :goto_12
    return p0
.end method

.method private blacklist isLte(I)Z
    .registers 2

    .line 0
    const/16 p0, 0xd

    if-eq p1, p0, :cond_b

    const/16 p0, 0x13

    if-ne p1, p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p0, 0x1

    :goto_c
    return p0
.end method

.method private blacklist isLteEnhancedAvailable()Z
    .registers 6

    .line 613
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteEnhancedPattern:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 616
    :cond_a
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteEnhancedPattern:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 617
    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getOperatorAlphaLongRaw()Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    .line 618
    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getOperatorAlphaShortRaw()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, p0}, [Ljava/lang/String;

    move-result-object p0

    move v2, v1

    :goto_21
    const/4 v3, 0x2

    if-ge v2, v3, :cond_3b

    .line 617
    aget-object v3, p0, v2

    .line 619
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_38

    .line 620
    invoke-virtual {v0, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 621
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_38

    const/4 p0, 0x1

    return p0

    :cond_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_3b
    return v1
.end method

.method private blacklist isNrAdvancedForPccFields(ILjava/util/Set;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1638
    iget v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedCapablePcoId:I

    const/4 v1, 0x0

    if-lez v0, :cond_20

    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsNrAdvancedAllowedByPco:Z

    if-nez v0, :cond_20

    .line 1639
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "isNrAdvanced: not allowed by PCO for PCO ID "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedCapablePcoId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    return v1

    .line 1645
    :cond_20
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mEnableNrAdvancedWhileRoaming:Z

    if-nez v0, :cond_32

    .line 1646
    const-string p1, "isNrAdvanced: false because NR advanced is unavailable while roaming."

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    return v1

    .line 1652
    :cond_32
    iget v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedThresholdBandwidth:I

    if-lez v0, :cond_57

    if-ge p1, v0, :cond_57

    .line 1654
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "isNrAdvanced: false because bandwidths="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not meet the threshold="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedThresholdBandwidth:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    return v1

    .line 1662
    :cond_57
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrMmwave()Z

    move-result p1

    if-nez p1, :cond_63

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/NetworkTypeController;->isAdditionalNrAdvancedBand(Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_64

    :cond_63
    const/4 v1, 0x1

    :cond_64
    return v1
.end method

.method private blacklist isNrConnected()Z
    .registers 2

    .line 1615
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getNrState()I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private blacklist isNrMmwave()Z
    .registers 2

    .line 1666
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getNrFrequencyRange()I

    move-result p0

    const/4 v0, 0x4

    if-ne p0, v0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private blacklist isNrNotRestricted()Z
    .registers 2

    .line 1619
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getNrState()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private blacklist isNrRestricted()Z
    .registers 2

    .line 1623
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getNrState()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private blacklist isPhysicalLinkActive()Z
    .registers 2

    .line 1691
    iget p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalLinkStatus:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_7

    const/4 p0, 0x1

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    return p0
.end method

.method private blacklist isUsingPhysicalChannelConfigForRrcDetection()Z
    .registers 2

    .line 1709
    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfig16Supported:Z

    if-eqz v0, :cond_a

    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsUsingUserDataForRrcDetection:Z

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private blacklist onServiceStateChanged()V
    .registers 4

    .line 1262
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    .line 1263
    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsTimerResetEnabledOnPlmnChanges:Z

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    .line 1264
    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 1265
    const-string v1, "Reset any timers due to nr_timers_reset_on_plmn_change_bool"

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1266
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->resetAllTimers()V

    .line 1268
    :cond_26
    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    .line 1269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServiceState updated: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist parseCarrierConfigs()V
    .registers 5

    .line 346
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 347
    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 348
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    if-eqz v1, :cond_21

    .line 350
    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    if-eqz v1, :cond_21

    move-object v0, v1

    .line 356
    :cond_21
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->onParseCarrierConfigs(Landroid/os/PersistableBundle;)V

    .line 358
    const-string v1, "show_carrier_data_icon_pattern_string"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteEnhancedPattern:Ljava/lang/String;

    .line 360
    const-string v1, "nr_timers_reset_if_non_endc_and_rrc_idle_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsTimerResetEnabledForLegacyStateRrcIdle:Z

    .line 362
    const-string v1, "nr_timers_reset_on_plmn_change_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsTimerResetEnabledOnPlmnChanges:Z

    .line 364
    const-string v1, "nr_timers_reset_on_voice_qos_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsTimerResetEnabledOnVoiceQos:Z

    .line 366
    const-string v1, "lte_plus_threshold_bandwidth_khz_int"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLtePlusThresholdBandwidth:I

    .line 368
    const-string v1, "nr_advanced_threshold_bandwidth_khz_int"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedThresholdBandwidth:I

    .line 370
    const-string v1, "include_lte_for_nr_advanced_threshold_bandwidth_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIncludeLteForNrAdvancedThresholdBandwidth:Z

    .line 372
    const-string v1, "ratchet_nr_advanced_bandwidth_if_rrc_idle_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetPccFieldsForSameAnchorNrCell:Z

    .line 374
    const-string v1, "enable_nr_advanced_for_roaming_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mEnableNrAdvancedWhileRoaming:Z

    .line 376
    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 377
    const-string v1, "additional_nr_advanced_bands_int_array"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    if-eqz v1, :cond_8a

    .line 380
    invoke-static {v1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda1;

    invoke-direct {v3, v2}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-interface {v1, v3}, Ljava/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    .line 382
    :cond_8a
    const-string v1, "nr_advanced_capable_pco_id_int"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedCapablePcoId:I

    .line 384
    const-string v1, "lte_endc_using_user_data_for_rrc_detection_bool"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsUsingUserDataForRrcDetection:Z

    .line 386
    const-string v1, "nr_advanced_bands_secondary_timer_seconds_int"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedBandsSecondaryTimer:I

    .line 388
    const-string v1, "5g_icon_configuration_string"

    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 390
    const-string v2, "5g_icon_display_grace_period_string"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 392
    const-string v3, "5g_icon_display_secondary_grace_period_string"

    invoke-virtual {v0, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 394
    invoke-direct {p0, v1, v2, v0}, Lcom/android/internal/telephony/NetworkTypeController;->createTimerRules(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 396
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->getPhysicalChannelConfigList()Ljava/util/List;

    move-result-object v0

    .line 395
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->updatePhysicalChannelConfigs(Ljava/util/List;)V

    .line 397
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isUsingPhysicalChannelConfigForRrcDetection()Z

    move-result v0

    if-eqz v0, :cond_d0

    .line 398
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getPhysicalLinkStatusFromPhysicalChannelConfig()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalLinkStatus:I

    :cond_d0
    return-void
.end method

.method private blacklist reduceSecondaryTimerIfNeeded()V
    .registers 7

    .line 1361
    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    if-eqz v0, :cond_5f

    iget v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedBandsSecondaryTimer:I

    if-gtz v0, :cond_9

    goto :goto_5f

    .line 1363
    :cond_9
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    if-eqz v0, :cond_49

    .line 1365
    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->getSecondaryTimer(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    .line 1367
    iget-wide v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerExpireTimestamp:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    cmp-long v2, v2, v0

    if-lez v2, :cond_5f

    .line 1368
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Due to PCI change, reduce the secondary timer to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    const/16 v2, 0x8

    .line 1369
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V

    .line 1370
    iget-object v3, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/android/internal/telephony/StateMachine;->sendMessageDelayed(ILjava/lang/Object;J)V

    goto :goto_5f

    .line 1374
    :cond_49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "!! Secondary timer is active, but found no rule for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->loge(Ljava/lang/String;)V

    :cond_5f
    :goto_5f
    return-void
.end method

.method private blacklist resetAllTimers()V
    .registers 4

    const/4 v0, 0x7

    .line 1511
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V

    const/16 v0, 0x8

    .line 1512
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V

    const/4 v0, 0x0

    .line 1513
    iput-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    .line 1514
    iput-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    const-wide/16 v1, 0x0

    .line 1515
    iput-wide v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerExpireTimestamp:J

    .line 1516
    const-string v1, ""

    iput-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    .line 1517
    iput-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    .line 1519
    iput-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastShownNrDueToAdvancedBand:Z

    return-void
.end method

.method private blacklist transitionToCurrentState()V
    .registers 3

    .line 1426
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getDataNetworkType()I

    move-result v0

    const/16 v1, 0x14

    if-eq v0, v1, :cond_30

    .line 1428
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->isLte(I)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrConnected()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_30

    .line 1436
    :cond_15
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->isLte(I)Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrNotRestricted()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1437
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isPhysicalLinkActive()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1438
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteConnectedState:Lcom/android/internal/telephony/NetworkTypeController$LteConnectedState;

    goto :goto_4c

    .line 1440
    :cond_2a
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIdleState:Lcom/android/internal/telephony/NetworkTypeController$IdleState;

    goto :goto_4c

    .line 1443
    :cond_2d
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLegacyState:Lcom/android/internal/telephony/NetworkTypeController$LegacyState;

    goto :goto_4c

    .line 1429
    :cond_30
    :goto_30
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isPhysicalLinkActive()Z

    move-result v0

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 1430
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrIdleState:Lcom/android/internal/telephony/NetworkTypeController$NrIdleState;

    goto :goto_4c

    .line 1431
    :cond_41
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrAdvanced()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 1432
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrConnectedAdvancedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedAdvancedState;

    goto :goto_4c

    .line 1434
    :cond_4a
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrConnectedState:Lcom/android/internal/telephony/NetworkTypeController$NrConnectedState;

    .line 1445
    :goto_4c
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    .line 1446
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    .line 1447
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    goto :goto_67

    .line 1449
    :cond_64
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->updateOverrideNetworkType()V

    :goto_67
    return-void
.end method

.method private blacklist transitionWithSecondaryTimerTo(Lcom/android/internal/telephony/IState;)V
    .registers 6

    .line 1401
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1402
    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    .line 1404
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Transition with secondary timer from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1405
    invoke-interface {p1}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1404
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1407
    iget-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsDeviceIdleMode:Z

    if-nez v2, :cond_7e

    if-eqz v1, :cond_7e

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->getSecondaryTimer(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_7e

    .line 1408
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->getSecondaryTimer(Ljava/lang/String;)I

    move-result v1

    .line 1409
    iget-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastShownNrDueToAdvancedBand:Z

    if-eqz v2, :cond_50

    iget v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedBandsSecondaryTimer:I

    if-lez v2, :cond_50

    .line 1411
    const-string v1, "timer adjusted by nr_advanced_bands_secondary_timer_seconds_int"

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    move v1, v2

    .line 1413
    :cond_50
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "s secondary timer started for state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1414
    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    .line 1415
    iput-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    const/4 v0, 0x1

    .line 1416
    iput-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    int-to-long v0, v1

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    .line 1418
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerExpireTimestamp:J

    const/16 v2, 0x8

    .line 1419
    invoke-virtual {p0, v2, p1, v0, v1}, Lcom/android/internal/telephony/StateMachine;->sendMessageDelayed(ILjava/lang/Object;J)V

    :cond_7e
    const/4 p1, 0x0

    .line 1421
    iput-boolean p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    .line 1422
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    return-void
.end method

.method private blacklist transitionWithTimerTo(Lcom/android/internal/telephony/IState;)V
    .registers 6

    .line 1379
    invoke-interface {p1}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1380
    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    const-string v2, " to "

    if-eqz v1, :cond_3c

    .line 1381
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Transition without timer from "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " due to existing "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " primary timer."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    goto :goto_a4

    .line 1385
    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Transition with primary timer from "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1387
    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;

    .line 1388
    iget-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsDeviceIdleMode:Z

    if-nez v2, :cond_a4

    if-eqz v1, :cond_a4

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->getTimer(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_a4

    .line 1389
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/NetworkTypeController$OverrideTimerRule;->getTimer(Ljava/lang/String;)I

    move-result v0

    .line 1390
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "s primary timer started for state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1391
    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    .line 1392
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    const/4 v1, 0x1

    .line 1393
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    const/4 v2, 0x7

    .line 1394
    invoke-virtual {p0, v2, p1, v0, v1}, Lcom/android/internal/telephony/StateMachine;->sendMessageDelayed(ILjava/lang/Object;J)V

    .line 1397
    :cond_a4
    :goto_a4
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    return-void
.end method

.method private blacklist updatePhysicalChannelConfigs(Ljava/util/List;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/PhysicalChannelConfig;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_d

    .line 1273
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_d

    :cond_b
    move v2, v1

    goto :goto_e

    :cond_d
    :goto_d
    move v2, v0

    :goto_e
    if-eqz v2, :cond_22

    .line 1274
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isUsingPhysicalChannelConfigForRrcDetection()Z

    move-result v3

    if-eqz v3, :cond_22

    .line 1277
    const-string v2, "Physical channel configs updated: not updating PCC fields for empty PCC list indicating RRC idle."

    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1279
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryCellChangedWhileIdle:Z

    .line 1280
    iput-object p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    .line 1281
    iput-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDoesPccListIndicateIdle:Z

    return-void

    .line 1288
    :cond_22
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v4, -0x1

    if-eqz p1, :cond_80

    .line 1290
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v8, v1

    move v6, v4

    move v7, v6

    :cond_31
    :goto_31
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_83

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/telephony/PhysicalChannelConfig;

    .line 1291
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getNetworkType()I

    move-result v10

    const/16 v11, 0x14

    if-ne v10, v11, :cond_62

    .line 1292
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getConnectionStatus()I

    move-result v10

    if-ne v10, v0, :cond_51

    if-ne v6, v4, :cond_51

    .line 1294
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getPhysicalCellId()I

    move-result v6

    .line 1296
    :cond_51
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getCellBandwidthDownlinkKhz()I

    move-result v10

    add-int/2addr v8, v10

    .line 1297
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getBand()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_31

    .line 1298
    :cond_62
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getNetworkType()I

    move-result v10

    const/16 v11, 0xd

    if-ne v10, v11, :cond_31

    .line 1299
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getConnectionStatus()I

    move-result v10

    if-ne v10, v0, :cond_76

    if-ne v7, v4, :cond_76

    .line 1301
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getPhysicalCellId()I

    move-result v7

    .line 1303
    :cond_76
    iget-boolean v10, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIncludeLteForNrAdvancedThresholdBandwidth:Z

    if-eqz v10, :cond_31

    .line 1304
    invoke-virtual {v9}, Landroid/telephony/PhysicalChannelConfig;->getCellBandwidthDownlinkKhz()I

    move-result v9

    add-int/2addr v8, v9

    goto :goto_31

    :cond_80
    move v8, v1

    move v6, v4

    move v7, v6

    :cond_83
    if-ne v6, v4, :cond_88

    if-eq v7, v4, :cond_88

    move v6, v7

    :cond_88
    if-ne v6, v4, :cond_9a

    if-nez v2, :cond_91

    .line 1318
    const-string v0, "Ignoring physical channel config fields without an anchor NR cell, either due to LTE-only configs or an unspecified cell ID."

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1321
    :cond_91
    iput v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    .line 1322
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    goto/16 :goto_11b

    .line 1323
    :cond_9a
    iget v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    if-ne v6, v2, :cond_b5

    iget-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetPccFieldsForSameAnchorNrCell:Z

    if-eqz v2, :cond_b5

    .line 1324
    const-string v0, "Ratchet physical channel config fields since anchor NR cell is the same."

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1325
    iget v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    invoke-static {v0, v8}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    .line 1326
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_11b

    .line 1328
    :cond_b5
    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v2}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result v2

    const-string v4, " -> "

    if-eqz v2, :cond_f7

    iget-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDoesPccListIndicateIdle:Z

    if-eqz v2, :cond_f7

    .line 1329
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isUsingPhysicalChannelConfigForRrcDetection()Z

    move-result v2

    if-eqz v2, :cond_f7

    iget-boolean v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryCellChangedWhileIdle:Z

    if-nez v2, :cond_f7

    .line 1331
    invoke-direct {p0, v8, v3}, Lcom/android/internal/telephony/NetworkTypeController;->isNrAdvancedForPccFields(ILjava/util/Set;)Z

    move-result v2

    if-nez v2, :cond_f7

    .line 1332
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Allow primary cell change once during RRC idle without changing state: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1334
    iput-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryCellChangedWhileIdle:Z

    .line 1335
    iput v6, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    .line 1336
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->reduceSecondaryTimerIfNeeded()V

    return-void

    .line 1339
    :cond_f7
    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetPccFieldsForSameAnchorNrCell:Z

    if-eqz v0, :cond_117

    .line 1340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not ratcheting physical channel config fields since anchor NR cell changed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1343
    :cond_117
    iput v8, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    .line 1344
    iput-object v3, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    .line 1347
    :goto_11b
    iput v6, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    .line 1348
    iput-object p1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    .line 1349
    iput-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDoesPccListIndicateIdle:Z

    .line 1351
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Physical channel configs updated: anchorNrCell="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", nrBandwidths="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", nrBands="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", configs="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist updateTimers()V
    .registers 8

    .line 1454
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCachedAllowedNetworkTypesBitmask()I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0x80000

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    .line 1456
    const-string v0, "Reset timers since NR is not allowed."

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1457
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->resetAllTimers()V

    return-void

    .line 1461
    :cond_1a
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1463
    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    const-string v4, ""

    const/4 v5, 0x0

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 1466
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Remove primary timer since primary timer state ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") was reestablished."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    const/4 v0, 0x7

    .line 1469
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V

    .line 1470
    iput-boolean v5, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    .line 1471
    iput-object v4, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    .line 1472
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->transitionToCurrentState()V

    return-void

    .line 1476
    :cond_58
    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    if-eqz v1, :cond_96

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_96

    .line 1479
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Remove secondary timer since current state ("

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") is no longer secondary timer state ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    const/16 v0, 0x8

    .line 1482
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V

    .line 1483
    iput-boolean v5, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    .line 1484
    iput-wide v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerExpireTimestamp:J

    .line 1485
    iput-object v4, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    .line 1486
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->transitionToCurrentState()V

    return-void

    .line 1490
    :cond_96
    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    if-nez v1, :cond_9e

    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    if-eqz v1, :cond_ee

    .line 1491
    :cond_9e
    const-string v1, "connected_mmwave"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_af

    .line 1492
    const-string v0, "Reset timers since state is NR_ADVANCED."

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1493
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->resetAllTimers()V

    goto :goto_ee

    .line 1494
    :cond_af
    const-string v2, "connected"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_bf

    const-string v2, "connected_rrc_idle"

    .line 1495
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d8

    :cond_bf
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    .line 1496
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d8

    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    .line 1497
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d8

    .line 1498
    const-string v0, "Reset non-NR advanced timers since state is NR connected/idle"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1499
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->resetAllTimers()V

    goto :goto_ee

    .line 1501
    :cond_d8
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getDataNetworkType()I

    move-result v0

    .line 1502
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->isLte(I)Z

    move-result v1

    if-nez v1, :cond_ee

    const/16 v1, 0x14

    if-eq v0, v1, :cond_ee

    .line 1503
    const-string v0, "Reset timers since 2G and 3G don\'t need NR timers."

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    .line 1504
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->resetAllTimers()V

    :cond_ee
    :goto_ee
    return-void
.end method


# virtual methods
.method public blacklist areAnyTimersActive()Z
    .registers 2

    .line 301
    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    if-nez v0, :cond_b

    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p0, 0x1

    :goto_c
    return p0
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1735
    new-instance v0, Lcom/android/internal/telephony/IndentingPrintWriter;

    const-string v1, " "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1736
    const-string p2, "NetworkTypeController: "

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1737
    invoke-super {p0, p1, v0, p3}, Lcom/android/internal/telephony/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1738
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 1739
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 1740
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mSubId="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1741
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "supportNrSaRrcIdle="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportNrSaRrcIdle()Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1742
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mOverrideTimerRules="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1743
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mLteEnhancedPattern="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteEnhancedPattern:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1744
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsPhysicalChannelConfigOn="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfigOn:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1745
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsPrimaryTimerActive="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1746
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsSecondaryTimerActive="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1747
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsTimerResetEnabledForLegacyStateRrcIdle="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsTimerResetEnabledForLegacyStateRrcIdle:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1749
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mLtePlusThresholdBandwidth="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLtePlusThresholdBandwidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1750
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mNrAdvancedThresholdBandwidth="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedThresholdBandwidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1751
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIncludeLteForNrAdvancedThresholdBandwidth="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIncludeLteForNrAdvancedThresholdBandwidth:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1753
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mRatchetPccFieldsForSameAnchorNrCell="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetPccFieldsForSameAnchorNrCell:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1754
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mRatchetedNrBandwidths="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1755
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mAdditionalNrAdvancedBandsList="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1756
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mRatchetedNrBands="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1757
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mLastAnchorNrCellId="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLastAnchorNrCellId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1758
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mDoesPccListIndicateIdle="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDoesPccListIndicateIdle:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1759
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mPrimaryTimerState="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1760
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mSecondaryTimerState="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1761
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mPreviousState="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1762
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mPhysicalLinkStatus="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhysicalLinkStatus:I

    invoke-static {p2}, Lcom/android/internal/telephony/data/DataUtils;->linkStatusToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1763
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsPhysicalChannelConfig16Supported="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfig16Supported:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1764
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsNrAdvancedAllowedByPco="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsNrAdvancedAllowedByPco:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1765
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mNrAdvancedCapablePcoId="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mNrAdvancedCapablePcoId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1766
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsUsingUserDataForRrcDetection="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsUsingUserDataForRrcDetection:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1767
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mPrimaryCellChangedWhileIdle="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryCellChangedWhileIdle:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1768
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mEnableNrAdvancedWhileRoaming="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mEnableNrAdvancedWhileRoaming:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1769
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mIsDeviceIdleMode="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsDeviceIdleMode:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1770
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 1771
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method protected blacklist getCurrentOverrideNetworkType()I
    .registers 6

    .line 538
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getDataNetworkType()I

    move-result v0

    .line 539
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->isLte(I)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    .line 540
    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getNrState()I

    move-result v1

    if-eqz v1, :cond_16

    move v1, v2

    goto :goto_17

    :cond_16
    move v1, v3

    :goto_17
    const/16 v4, 0x14

    if-ne v0, v4, :cond_1c

    goto :goto_1d

    :cond_1c
    move v2, v3

    .line 544
    :goto_1d
    iget-boolean v4, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfigOn:Z

    if-eqz v4, :cond_32

    if-nez v1, :cond_25

    if-eqz v2, :cond_32

    .line 546
    :cond_25
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/NetworkTypeController;->getNrDisplayType(Z)I

    move-result v3

    if-nez v3, :cond_3c

    if-nez v2, :cond_3c

    .line 549
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getLteDisplayType()I

    move-result v3

    goto :goto_3c

    .line 551
    :cond_32
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->isLte(I)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 553
    invoke-direct {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getLteDisplayType()I

    move-result v3

    :cond_3c
    :goto_3c
    return v3
.end method

.method public blacklist getDataNetworkType()I
    .registers 3

    .line 290
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object p0

    if-nez p0, :cond_c

    const/4 p0, 0x0

    goto :goto_10

    .line 293
    :cond_c
    invoke-virtual {p0}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result p0

    :goto_10
    return p0
.end method

.method public blacklist getOverrideNetworkType()I
    .registers 1

    .line 282
    iget p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideNetworkType:I

    return p0
.end method

.method protected blacklist isAdditionalNrAdvancedBand(Ljava/util/Set;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1672
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_20

    .line 1680
    :cond_f
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1681
    invoke-interface {v0, p1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1682
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 1673
    :cond_20
    :goto_20
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_46

    .line 1675
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isAdditionalNrAdvancedBand: false because bands are empty; configs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", bands="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    :cond_46
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist isNrAdvanced()Z
    .registers 3

    .line 1632
    iget v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBandwidths:I

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mRatchetedNrBands:Ljava/util/Set;

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/NetworkTypeController;->isNrAdvancedForPccFields(ILjava/util/Set;)Z

    move-result p0

    return p0
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 4

    .line 1713
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetworkTypeController"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4

    .line 1717
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetworkTypeController"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist onParseCarrierConfigs(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected blacklist registerForAllEvents()V
    .registers 6

    .line 307
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForRadioOffOrNotAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 309
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForPreferredNetworkTypeChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 311
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForPhysicalChannelConfig(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 313
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 315
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    const-string v1, "CAPABILITY_PHYSICAL_CHANNEL_CONFIG_1_6_SUPPORTED"

    .line 316
    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->isRadioInterfaceCapabilitySupported(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfig16Supported:Z

    .line 318
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDeviceStateMonitor()Lcom/android/internal/telephony/DeviceStateMonitor;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/DeviceStateMonitor;->registerForPhysicalChannelConfigNotifChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 320
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDataNetworkControllerCallback:Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->registerDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 322
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 323
    const-string v1, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 324
    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    iget-object v4, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 325
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 326
    new-instance v1, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/internal/telephony/DisplayInfoController$$ExternalSyntheticLambda0;-><init>()V

    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    invoke-virtual {v0, v1, p0}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 1722
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mOverrideTimerRules="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideTimerRules:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mLteEnhancedPattern="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mLteEnhancedPattern:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsPhysicalChannelConfigOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPhysicalChannelConfigOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsPrimaryTimerActive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsSecondaryTimerActive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mPrimaryTimerState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPrimaryTimerState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSecondaryTimerState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mSecondaryTimerState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPreviousState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPreviousState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsNrAdvanced="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1730
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrAdvanced()Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected blacklist unRegisterForAllEvents()V
    .registers 3

    .line 332
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForRadioOffOrNotAvailable(Landroid/os/Handler;)V

    .line 333
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->unregisterForPreferredNetworkTypeChanged(Landroid/os/Handler;)V

    .line 334
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForServiceStateChanged(Landroid/os/Handler;)V

    .line 335
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDeviceStateMonitor()Lcom/android/internal/telephony/DeviceStateMonitor;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/DeviceStateMonitor;->unregisterForPhysicalChannelConfigNotifChanged(Landroid/os/Handler;)V

    .line 336
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDataNetworkControllerCallback:Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->unregisterDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 338
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 339
    iget-object v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 340
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    if-eqz p0, :cond_57

    .line 341
    invoke-virtual {v0, p0}, Landroid/telephony/CarrierConfigManager;->unregisterCarrierConfigChangeListener(Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    :cond_57
    return-void
.end method

.method protected blacklist updateOverrideNetworkType()V
    .registers 2

    .line 526
    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsPrimaryTimerActive:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mIsSecondaryTimerActive:Z

    if-eqz v0, :cond_9

    goto :goto_15

    .line 530
    :cond_9
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getCurrentOverrideNetworkType()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mOverrideNetworkType:I

    .line 531
    iget-object p0, p0, Lcom/android/internal/telephony/NetworkTypeController;->mDisplayInfoController:Lcom/android/internal/telephony/DisplayInfoController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/DisplayInfoController;->updateTelephonyDisplayInfo()V

    return-void

    .line 527
    :cond_15
    :goto_15
    const-string v0, "Skip updating override network type since timer is active."

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkTypeController;->log(Ljava/lang/String;)V

    return-void
.end method
