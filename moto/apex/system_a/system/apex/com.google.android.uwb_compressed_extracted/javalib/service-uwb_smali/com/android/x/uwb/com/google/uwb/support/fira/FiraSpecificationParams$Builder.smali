.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
.super Ljava/lang/Object;
.source "FiraSpecificationParams.java"


# instance fields
.field private mAoaCapabilities:Ljava/util/EnumSet;

.field private mBprfParameterSetCapabilities:Ljava/util/EnumSet;

.field private mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

.field private mCountryCode:Ljava/lang/String;

.field private mDeviceRoleCapabilities:Ljava/util/EnumSet;

.field private mDeviceType:I

.field private mDtTagMaxActiveRr:I

.field private mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mHasBackgroundRangingSupport:Z

.field private mHasBlockStridingSupport:Z

.field private mHasDiagnosticsSupport:Z

.field private mHasDtTagBlockSkippingSupport:Z

.field private mHasExtendedMacAddressSupport:Z

.field private mHasHoppingPreferenceSupport:Z

.field private mHasInitiationTimeSupport:Z

.field private mHasLogicalLinkAggregatedFrameSupport:Z

.field private mHasLogicalLinkBypassModeSupport:Z

.field private mHasLogicalLinkNonSecureEndpointSupport:Z

.field private mHasLogicalLinkSecureEndpointSupport:Z

.field private mHasLogicalLinkSupport:Z

.field private mHasNonDeferredModeSupport:Z

.field private mHasPsduLengthSupport:Z

.field private mHasRssiReportingSupport:Z

.field private mHprfParameterSetCapabilities:Ljava/util/EnumSet;

.field private mMaxDataPacketPayloadSize:Ljava/lang/Integer;

.field private mMaxLogicalLinkSupportPerSession:I

.field private mMaxLogicalLinkSupported:I

.field private mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMaxMessageSize:Ljava/lang/Integer;

.field private mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMaxRangingSessionNumber:I

.field private mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMinRangingInterval:I

.field private mMinSlotDurationUs:I

.field private mMultiNodeCapabilities:Ljava/util/EnumSet;

.field private mPrfCapabilities:Ljava/util/EnumSet;

.field private mPsduDataRateCapabilities:Ljava/util/EnumSet;

.field private mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

.field private mRangingRoundCapabilities:Ljava/util/EnumSet;

.field private mRangingTimeStructCapabilities:Ljava/util/EnumSet;

.field private mRframeCapabilities:Ljava/util/EnumSet;

.field private mSchedulingModeCapabilities:Ljava/util/EnumSet;

.field private mSessionKeyLength:I

.field private mStsCapabilities:Ljava/util/EnumSet;

.field private mSupportedChannels:Ljava/util/List;

.field private mSuspendRangingSupport:Z

.field private mUciVersion:I


# direct methods
.method public constructor <init>()V
    .registers 6

    .line 1141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 728
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 729
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 730
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 731
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 733
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSupportedChannels:Ljava/util/List;

    .line 735
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 736
    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mAoaCapabilities:Ljava/util/EnumSet;

    .line 739
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 740
    invoke-static {v0, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    .line 745
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 746
    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    const/4 v0, 0x0

    .line 820
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 748
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBlockStridingSupport:Z

    .line 750
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasHoppingPreferenceSupport:Z

    .line 752
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasExtendedMacAddressSupport:Z

    .line 754
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasNonDeferredModeSupport:Z

    .line 756
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasInitiationTimeSupport:Z

    .line 758
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasRssiReportingSupport:Z

    .line 760
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDiagnosticsSupport:Z

    const/4 v3, -0x1

    .line 762
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinRangingInterval:I

    .line 764
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinSlotDurationUs:I

    const/4 v3, 0x5

    .line 766
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    const/4 v3, 0x0

    .line 768
    iput-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCountryCode:Ljava/lang/String;

    .line 770
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mUciVersion:I

    .line 772
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->DEFAULT_LOGICAL_LINK_VERSION:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 775
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_UNICAST_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    .line 776
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    .line 778
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_INTERVAL_BASED_SCHEDULING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_BLOCK_BASED_SCHEDULING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    .line 779
    invoke-static {v1, v3}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    .line 783
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_CONTENTION_BASED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_TIME_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_HYBRID_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    .line 784
    invoke-static {v1, v3, v4}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    .line 789
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_3_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_7_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    .line 790
    invoke-static {v1, v3}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    .line 795
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->HAS_BPRF_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    .line 796
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPrfCapabilities:Ljava/util/EnumSet;

    .line 799
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 800
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    .line 803
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    .line 804
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRframeCapabilities:Ljava/util/EnumSet;

    .line 807
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    .line 808
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mStsCapabilities:Ljava/util/EnumSet;

    .line 811
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_6M81_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 812
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    .line 814
    const-class v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;

    .line 815
    invoke-static {v1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 817
    const-class v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;

    .line 818
    invoke-static {v1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 820
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMessageSize:Ljava/lang/Integer;

    .line 822
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    .line 825
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceType:I

    .line 828
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSuspendRangingSupport:Z

    .line 831
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSessionKeyLength:I

    .line 834
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDtTagMaxActiveRr:I

    .line 837
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBackgroundRangingSupport:Z

    .line 840
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDtTagBlockSkippingSupport:Z

    .line 843
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasPsduLengthSupport:Z

    .line 846
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSupport:Z

    .line 848
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkAggregatedFrameSupport:Z

    .line 850
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSecureEndpointSupport:Z

    .line 852
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkNonSecureEndpointSupport:Z

    .line 854
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupported:I

    .line 856
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupportPerSession:I

    .line 859
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkBypassModeSupport:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)V
    .registers 7

    .line 1143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 728
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 729
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 730
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 731
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 733
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSupportedChannels:Ljava/util/List;

    .line 735
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 736
    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mAoaCapabilities:Ljava/util/EnumSet;

    .line 739
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    .line 740
    invoke-static {v0, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    .line 745
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 746
    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    const/4 v0, 0x0

    .line 820
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 748
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBlockStridingSupport:Z

    .line 750
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasHoppingPreferenceSupport:Z

    .line 752
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasExtendedMacAddressSupport:Z

    .line 754
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasNonDeferredModeSupport:Z

    .line 756
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasInitiationTimeSupport:Z

    .line 758
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasRssiReportingSupport:Z

    .line 760
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDiagnosticsSupport:Z

    const/4 v3, -0x1

    .line 762
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinRangingInterval:I

    .line 764
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinSlotDurationUs:I

    const/4 v3, 0x5

    .line 766
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    const/4 v3, 0x0

    .line 768
    iput-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCountryCode:Ljava/lang/String;

    .line 770
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mUciVersion:I

    .line 772
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->DEFAULT_LOGICAL_LINK_VERSION:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 775
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_UNICAST_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    .line 776
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    .line 778
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_INTERVAL_BASED_SCHEDULING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_BLOCK_BASED_SCHEDULING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    .line 779
    invoke-static {v1, v3}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    .line 783
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_CONTENTION_BASED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_TIME_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_HYBRID_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    .line 784
    invoke-static {v1, v3, v4}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    .line 789
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_3_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_7_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    .line 790
    invoke-static {v1, v3}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    .line 795
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->HAS_BPRF_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    .line 796
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPrfCapabilities:Ljava/util/EnumSet;

    .line 799
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 800
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    .line 803
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    .line 804
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRframeCapabilities:Ljava/util/EnumSet;

    .line 807
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    .line 808
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mStsCapabilities:Ljava/util/EnumSet;

    .line 811
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_6M81_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 812
    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    .line 814
    const-class v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;

    .line 815
    invoke-static {v1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 817
    const-class v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;

    .line 818
    invoke-static {v1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 820
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMessageSize:Ljava/lang/Integer;

    .line 822
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    .line 825
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceType:I

    .line 828
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSuspendRangingSupport:Z

    .line 831
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSessionKeyLength:I

    .line 834
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDtTagMaxActiveRr:I

    .line 837
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBackgroundRangingSupport:Z

    .line 840
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDtTagBlockSkippingSupport:Z

    .line 843
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasPsduLengthSupport:Z

    .line 846
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSupport:Z

    .line 848
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkAggregatedFrameSupport:Z

    .line 850
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSecureEndpointSupport:Z

    .line 852
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkNonSecureEndpointSupport:Z

    .line 854
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupported:I

    .line 856
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupportPerSession:I

    .line 859
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkBypassModeSupport:Z

    .line 1144
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 1145
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 1146
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 1147
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 1148
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSupportedChannels:Ljava/util/List;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSupportedChannels:Ljava/util/List;

    .line 1149
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mAoaCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mAoaCapabilities:Ljava/util/EnumSet;

    .line 1150
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceRoleCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    .line 1151
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBlockStridingSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBlockStridingSupport:Z

    .line 1152
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasHoppingPreferenceSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasHoppingPreferenceSupport:Z

    .line 1153
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasExtendedMacAddressSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasExtendedMacAddressSupport:Z

    .line 1154
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasNonDeferredModeSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasNonDeferredModeSupport:Z

    .line 1155
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasInitiationTimeSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasInitiationTimeSupport:Z

    .line 1156
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasRssiReportingSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasRssiReportingSupport:Z

    .line 1157
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDiagnosticsSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDiagnosticsSupport:Z

    .line 1158
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinRangingInterval:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinRangingInterval:I

    .line 1159
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinSlotDurationUs:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinSlotDurationUs:I

    .line 1160
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxRangingSessionNumber:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    .line 1161
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMultiNodeCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    .line 1162
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    .line 1163
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSchedulingModeCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$1900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    .line 1164
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    .line 1165
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPrfCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPrfCapabilities:Ljava/util/EnumSet;

    .line 1166
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingRoundCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    .line 1167
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRframeCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRframeCapabilities:Ljava/util/EnumSet;

    .line 1168
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mStsCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mStsCapabilities:Ljava/util/EnumSet;

    .line 1169
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPsduDataRateCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    .line 1170
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 1171
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 1172
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMessageSize:Ljava/lang/Integer;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMessageSize:Ljava/lang/Integer;

    .line 1173
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$2900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    .line 1174
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    .line 1175
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceType:I

    .line 1176
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSuspendRangingSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSuspendRangingSupport:Z

    .line 1177
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSessionKeyLength:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSessionKeyLength:I

    .line 1178
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDtTagMaxActiveRr:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDtTagMaxActiveRr:I

    .line 1179
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBackgroundRangingSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBackgroundRangingSupport:Z

    .line 1180
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDtTagBlockSkippingSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDtTagBlockSkippingSupport:Z

    .line 1181
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasPsduLengthSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasPsduLengthSupport:Z

    .line 1182
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSupport:Z

    .line 1183
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkAggregatedFrameSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$3900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkAggregatedFrameSupport:Z

    .line 1184
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSecureEndpointSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$4000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSecureEndpointSupport:Z

    .line 1186
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkNonSecureEndpointSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$4100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkNonSecureEndpointSupport:Z

    .line 1187
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupported:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$4200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupported:I

    .line 1188
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupportPerSession:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$4300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupportPerSession:I

    .line 1189
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkBypassModeSupport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$4400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkBypassModeSupport:Z

    .line 1190
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCountryCode:Ljava/lang/String;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$4500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCountryCode:Ljava/lang/String;

    .line 1191
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->access$4600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;
    .registers 52

    move-object/from16 v0, p0

    .line 1195
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-object v2, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v3, v2

    iget-object v2, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v4, v3

    iget-object v3, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v5, v4

    iget-object v4, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v6, v5

    iget-object v5, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSupportedChannels:Ljava/util/List;

    move-object v7, v6

    iget-object v6, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mAoaCapabilities:Ljava/util/EnumSet;

    move-object v8, v7

    iget-object v7, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    move-object v9, v8

    iget-boolean v8, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBlockStridingSupport:Z

    move-object v10, v9

    iget-boolean v9, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasHoppingPreferenceSupport:Z

    move-object v11, v10

    iget-boolean v10, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasExtendedMacAddressSupport:Z

    move-object v12, v11

    iget-boolean v11, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasNonDeferredModeSupport:Z

    move-object v13, v12

    iget-boolean v12, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasInitiationTimeSupport:Z

    move-object v14, v13

    iget-boolean v13, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasRssiReportingSupport:Z

    move-object v15, v14

    iget-boolean v14, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDiagnosticsSupport:Z

    move-object/from16 v16, v15

    iget v15, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinRangingInterval:I

    move-object/from16 v17, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinSlotDurationUs:I

    move/from16 v18, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    move/from16 v19, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    move-object/from16 v20, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    move-object/from16 v21, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    move-object/from16 v22, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    move-object/from16 v23, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPrfCapabilities:Ljava/util/EnumSet;

    move-object/from16 v24, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    move-object/from16 v25, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRframeCapabilities:Ljava/util/EnumSet;

    move-object/from16 v26, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mStsCapabilities:Ljava/util/EnumSet;

    move-object/from16 v27, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    move-object/from16 v28, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMessageSize:Ljava/lang/Integer;

    move-object/from16 v31, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    move-object/from16 v32, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    move-object/from16 v33, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceType:I

    move/from16 v34, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSuspendRangingSupport:Z

    move/from16 v35, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSessionKeyLength:I

    move/from16 v36, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDtTagMaxActiveRr:I

    move/from16 v37, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBackgroundRangingSupport:Z

    move/from16 v38, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDtTagBlockSkippingSupport:Z

    move/from16 v39, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasPsduLengthSupport:Z

    move/from16 v40, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSupport:Z

    move/from16 v41, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkAggregatedFrameSupport:Z

    move/from16 v42, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSecureEndpointSupport:Z

    move/from16 v43, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkNonSecureEndpointSupport:Z

    move/from16 v44, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupported:I

    move/from16 v45, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupportPerSession:I

    move/from16 v46, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkBypassModeSupport:Z

    move/from16 v47, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCountryCode:Ljava/lang/String;

    move-object/from16 v48, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mUciVersion:I

    iget-object v0, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/16 v49, 0x0

    move-object/from16 v50, v48

    move-object/from16 v48, v0

    move-object/from16 v0, v16

    move/from16 v16, v18

    move-object/from16 v18, v20

    move-object/from16 v20, v22

    move-object/from16 v22, v24

    move-object/from16 v24, v26

    move-object/from16 v26, v28

    move-object/from16 v28, v30

    move-object/from16 v30, v32

    move/from16 v32, v34

    move/from16 v34, v36

    move/from16 v36, v38

    move/from16 v38, v40

    move/from16 v40, v42

    move/from16 v42, v44

    move/from16 v44, v46

    move-object/from16 v46, v50

    move/from16 v50, v47

    move/from16 v47, v1

    move-object/from16 v1, v17

    move/from16 v17, v19

    move-object/from16 v19, v21

    move-object/from16 v21, v23

    move-object/from16 v23, v25

    move-object/from16 v25, v27

    move-object/from16 v27, v29

    move-object/from16 v29, v31

    move-object/from16 v31, v33

    move/from16 v33, v35

    move/from16 v35, v37

    move/from16 v37, v39

    move/from16 v39, v41

    move/from16 v41, v43

    move/from16 v43, v45

    move/from16 v45, v50

    invoke-direct/range {v0 .. v49}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/List;Ljava/util/EnumSet;Ljava/util/EnumSet;ZZZZZZZIIILjava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/EnumSet;IZIIZZZZZZZIIZLjava/lang/String;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$1;)V

    return-object v0
.end method

.method public hasBlockStridingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 904
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBlockStridingSupport:Z

    return-object p0
.end method

.method public hasDiagnosticsSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 936
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDiagnosticsSupport:Z

    return-object p0
.end method

.method public hasExtendedMacAddressSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 914
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasExtendedMacAddressSupport:Z

    return-object p0
.end method

.method public hasHoppingPreferenceSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 909
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasHoppingPreferenceSupport:Z

    return-object p0
.end method

.method public hasInitiationTimeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 924
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasInitiationTimeSupport:Z

    return-object p0
.end method

.method public hasNonDeferredModeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 919
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasNonDeferredModeSupport:Z

    return-object p0
.end method

.method public hasRssiReportingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 930
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasRssiReportingSupport:Z

    return-object p0
.end method

.method public setAoaCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 893
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mAoaCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setBackgroundRangingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1074
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasBackgroundRangingSupport:Z

    return-object p0
.end method

.method public setBprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1026
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setCcConstraintLengthCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 990
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setCountryCode(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1131
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public setDeviceRoleCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 899
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setDeviceType(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1053
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDeviceType:I

    return-object p0
.end method

.method public setDtTagBlockSkippingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1079
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasDtTagBlockSkippingSupport:Z

    return-object p0
.end method

.method public setDtTagMaxActiveRr(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1069
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mDtTagMaxActiveRr:I

    return-object p0
.end method

.method public setFiraLogicalLinkVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1126
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public setHprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1032
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setLogicalLinkAggregatedFrameSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1094
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkAggregatedFrameSupport:Z

    return-object p0
.end method

.method public setLogicalLinkBypassModeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1120
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkBypassModeSupport:Z

    return-object p0
.end method

.method public setLogicalLinkNonSecureEndpointSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1105
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkNonSecureEndpointSupport:Z

    return-object p0
.end method

.method public setLogicalLinkSecureEndpointSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1099
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSecureEndpointSupport:Z

    return-object p0
.end method

.method public setLogicalLinkSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1089
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasLogicalLinkSupport:Z

    return-object p0
.end method

.method public setMaxDataPacketPayloadSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1048
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    return-object p0
.end method

.method public setMaxLogicalLinkSupportPerSession(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1115
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupportPerSession:I

    return-object p0
.end method

.method public setMaxLogicalLinkSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1110
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxLogicalLinkSupported:I

    return-object p0
.end method

.method public setMaxMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 881
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public setMaxMessageSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1043
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxMessageSize:Ljava/lang/Integer;

    return-object p0
.end method

.method public setMaxPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 869
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public setMaxRangingSessionNumberSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 966
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    return-object p0
.end method

.method public setMinMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 875
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public setMinPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 863
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public setMinRangingIntervalSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 946
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinRangingInterval:I

    return-object p0
.end method

.method public setMinSlotDurationSupportedUs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 956
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMinSlotDurationUs:I

    return-object p0
.end method

.method public setMultiNodeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 972
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setPrfCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 996
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPrfCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setPsduDataRateCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1020
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setPsduLengthSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1084
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mHasPsduLengthSupport:Z

    return-object p0
.end method

.method public setRangeDataNtfConfigCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1038
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setRangingRoundCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1002
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setRangingTimeStructCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 978
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setRframeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1008
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mRframeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setSchedulingModeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 984
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setSessionKeyLength(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1064
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSessionKeyLength:I

    return-object p0
.end method

.method public setStsCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1014
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mStsCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setSupportedChannels(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 887
    invoke-static {p1}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSupportedChannels:Ljava/util/List;

    return-object p0
.end method

.method public setSuspendRangingSupport(Ljava/lang/Boolean;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1059
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mSuspendRangingSupport:Z

    return-object p0
.end method

.method public setUciVersionSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 2

    .line 1137
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->mUciVersion:I

    return-object p0
.end method
