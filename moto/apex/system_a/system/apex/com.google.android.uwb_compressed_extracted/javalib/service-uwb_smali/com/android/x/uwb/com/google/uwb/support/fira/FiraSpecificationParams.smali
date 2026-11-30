.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraSpecificationParams.java"


# static fields
.field public static final DEFAULT_LOGICAL_LINK_VERSION:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;


# instance fields
.field private final mAoaCapabilities:Ljava/util/EnumSet;

.field private final mBprfParameterSetCapabilities:Ljava/util/EnumSet;

.field private final mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

.field private final mCountryCode:Ljava/lang/String;

.field private final mDeviceRoleCapabilities:Ljava/util/EnumSet;

.field private final mDeviceType:I

.field private final mDtTagMaxActiveRr:I

.field private final mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private final mHasBackgroundRangingSupport:Z

.field private final mHasBlockStridingSupport:Z

.field private final mHasDiagnosticsSupport:Z

.field private final mHasDtTagBlockSkippingSupport:Z

.field private final mHasExtendedMacAddressSupport:Z

.field private final mHasHoppingPreferenceSupport:Z

.field private final mHasInitiationTimeSupport:Z

.field private final mHasLogicalLinkAggregatedFrameSupport:Z

.field private final mHasLogicalLinkBypassModeSupport:Z

.field private final mHasLogicalLinkNonSecureEndpointSupport:Z

.field private final mHasLogicalLinkSecureEndpointSupport:Z

.field private final mHasLogicalLinkSupport:Z

.field private final mHasNonDeferredModeSupport:Z

.field private final mHasPsduLengthSupport:Z

.field private final mHasRssiReportingSupport:Z

.field private final mHprfParameterSetCapabilities:Ljava/util/EnumSet;

.field private final mMaxDataPacketPayloadSize:Ljava/lang/Integer;

.field private final mMaxLogicalLinkSupportPerSession:I

.field private final mMaxLogicalLinkSupported:I

.field private final mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private final mMaxMessageSize:Ljava/lang/Integer;

.field private final mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private final mMaxRangingSessionNumber:I

.field private final mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private final mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private final mMinRangingInterval:I

.field private final mMinSlotDurationUs:I

.field private final mMultiNodeCapabilities:Ljava/util/EnumSet;

.field private final mPrfCapabilities:Ljava/util/EnumSet;

.field private final mPsduDataRateCapabilities:Ljava/util/EnumSet;

.field private final mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

.field private final mRangingRoundCapabilities:Ljava/util/EnumSet;

.field private final mRangingTimeStructCapabilities:Ljava/util/EnumSet;

.field private final mRframeCapabilities:Ljava/util/EnumSet;

.field private final mSchedulingModeCapabilities:Ljava/util/EnumSet;

.field private final mSessionKeyLength:I

.field private final mStsCapabilities:Ljava/util/EnumSet;

.field private final mSupportedChannels:Ljava/util/List;

.field private final mSuspendRangingSupport:Z

.field private final mUciVersion:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 216
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->DEFAULT_LOGICAL_LINK_VERSION:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-void
.end method

.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/List;Ljava/util/EnumSet;Ljava/util/EnumSet;ZZZZZZZIIILjava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/EnumSet;IZIIZZZZZZZIIZLjava/lang/String;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)V
    .registers 49

    .line 261
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 262
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 263
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 264
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 265
    iput-object p4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 266
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSupportedChannels:Ljava/util/List;

    .line 267
    iput-object p6, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mAoaCapabilities:Ljava/util/EnumSet;

    .line 268
    iput-object p7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    .line 269
    iput-boolean p8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBlockStridingSupport:Z

    .line 270
    iput-boolean p9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasHoppingPreferenceSupport:Z

    .line 271
    iput-boolean p10, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasExtendedMacAddressSupport:Z

    .line 272
    iput-boolean p11, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasNonDeferredModeSupport:Z

    .line 273
    iput-boolean p12, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasInitiationTimeSupport:Z

    .line 274
    iput-boolean p13, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasRssiReportingSupport:Z

    .line 275
    iput-boolean p14, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDiagnosticsSupport:Z

    .line 276
    iput p15, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinRangingInterval:I

    move/from16 p1, p16

    .line 277
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinSlotDurationUs:I

    move/from16 p1, p17

    .line 278
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxRangingSessionNumber:I

    move-object/from16 p1, p18

    .line 279
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p19

    .line 280
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p20

    .line 281
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p21

    .line 282
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p22

    .line 283
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPrfCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p23

    .line 284
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p24

    .line 285
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRframeCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p25

    .line 286
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mStsCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p26

    .line 287
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p27

    .line 288
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p28

    .line 289
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    move-object/from16 p1, p29

    .line 290
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMessageSize:Ljava/lang/Integer;

    move-object/from16 p1, p30

    .line 291
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    move-object/from16 p1, p31

    .line 292
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    move/from16 p1, p32

    .line 293
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceType:I

    move/from16 p1, p33

    .line 294
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSuspendRangingSupport:Z

    move/from16 p1, p34

    .line 295
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSessionKeyLength:I

    move/from16 p1, p35

    .line 296
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDtTagMaxActiveRr:I

    move/from16 p1, p36

    .line 297
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBackgroundRangingSupport:Z

    move/from16 p1, p37

    .line 298
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDtTagBlockSkippingSupport:Z

    move/from16 p1, p38

    .line 299
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasPsduLengthSupport:Z

    move/from16 p1, p39

    .line 300
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSupport:Z

    move/from16 p1, p40

    .line 301
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkAggregatedFrameSupport:Z

    move/from16 p1, p41

    .line 302
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSecureEndpointSupport:Z

    move/from16 p1, p42

    .line 303
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkNonSecureEndpointSupport:Z

    move/from16 p1, p43

    .line 304
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupported:I

    move/from16 p1, p44

    .line 305
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupportPerSession:I

    move/from16 p1, p45

    .line 306
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkBypassModeSupport:Z

    move-object/from16 p1, p46

    .line 307
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCountryCode:Ljava/lang/String;

    move/from16 p1, p47

    .line 308
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mUciVersion:I

    move-object/from16 p1, p48

    .line 309
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/List;Ljava/util/EnumSet;Ljava/util/EnumSet;ZZZZZZZIIILjava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/EnumSet;IZIIZZZZZZZIIZLjava/lang/String;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$1;)V
    .registers 50

    .line 38
    invoke-direct/range {p0 .. p48}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/List;Ljava/util/EnumSet;Ljava/util/EnumSet;ZZZZZZZIIILjava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/util/EnumSet;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/EnumSet;IZIIZZZZZZZIIZLjava/lang/String;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasNonDeferredModeSupport:Z

    return p0
.end method

.method static synthetic access$1100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasInitiationTimeSupport:Z

    return p0
.end method

.method static synthetic access$1200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasRssiReportingSupport:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDiagnosticsSupport:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinRangingInterval:I

    return p0
.end method

.method static synthetic access$1500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinSlotDurationUs:I

    return p0
.end method

.method static synthetic access$1600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxRangingSessionNumber:I

    return p0
.end method

.method static synthetic access$1700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPrfCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRframeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mStsCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/lang/Integer;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMessageSize:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/lang/Integer;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$3100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceType:I

    return p0
.end method

.method static synthetic access$3200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSuspendRangingSupport:Z

    return p0
.end method

.method static synthetic access$3300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSessionKeyLength:I

    return p0
.end method

.method static synthetic access$3400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDtTagMaxActiveRr:I

    return p0
.end method

.method static synthetic access$3500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBackgroundRangingSupport:Z

    return p0
.end method

.method static synthetic access$3600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDtTagBlockSkippingSupport:Z

    return p0
.end method

.method static synthetic access$3700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasPsduLengthSupport:Z

    return p0
.end method

.method static synthetic access$3800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSupport:Z

    return p0
.end method

.method static synthetic access$3900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkAggregatedFrameSupport:Z

    return p0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/List;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSupportedChannels:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSecureEndpointSupport:Z

    return p0
.end method

.method static synthetic access$4100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkNonSecureEndpointSupport:Z

    return p0
.end method

.method static synthetic access$4200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupported:I

    return p0
.end method

.method static synthetic access$4300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupportPerSession:I

    return p0
.end method

.method static synthetic access$4400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkBypassModeSupport:Z

    return p0
.end method

.method static synthetic access$4500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mAoaCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Ljava/util/EnumSet;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBlockStridingSupport:Z

    return p0
.end method

.method static synthetic access$800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasHoppingPreferenceSupport:Z

    return p0
.end method

.method static synthetic access$900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasExtendedMacAddressSupport:Z

    return p0
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;
    .registers 3

    .line 584
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 588
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_20

    const/4 v1, 0x2

    if-ne v0, v1, :cond_19

    .line 592
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->parseVersion2(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object p0

    return-object p0

    .line 594
    :cond_19
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 590
    :cond_20
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object p0

    return-object p0

    .line 585
    :cond_29
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 6

    .line 635
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;-><init>()V

    .line 636
    const-string v1, "channels"

    .line 637
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v1, [I

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->toIntList([I)Ljava/util/List;

    move-result-object v1

    .line 638
    const-string v2, "min_phy_version"

    .line 639
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v2

    .line 638
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v2

    const-string v3, "max_phy_version"

    .line 641
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v3

    .line 640
    invoke-virtual {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v2

    const-string v3, "min_mac_version"

    .line 643
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v3

    .line 642
    invoke-virtual {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v2

    const-string v3, "max_mac_version"

    .line 645
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v3

    .line 644
    invoke-virtual {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v2

    .line 646
    invoke-virtual {v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSupportedChannels(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "aoa_capabilities"

    .line 649
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    move-result-object v3

    .line 648
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 647
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setAoaCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "device_role_capabilities"

    .line 652
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 653
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    move-result-object v3

    .line 651
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 650
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDeviceRoleCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "block_striding"

    .line 654
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasBlockStridingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "hopping_preference"

    .line 655
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasHoppingPreferenceSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "extended_mac_address"

    .line 656
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasExtendedMacAddressSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "non_deferred_mode"

    .line 657
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasNonDeferredModeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "initiation_time"

    .line 658
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasInitiationTimeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    .line 659
    const-string v2, "min_ranging_interval"

    const/4 v3, -0x1

    invoke-virtual {p0, v2, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinRangingIntervalSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "min_slot_duration"

    .line 660
    invoke-virtual {p0, v2, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinSlotDurationSupportedUs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "multi_node_capabilities"

    .line 663
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 664
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    move-result-object v3

    .line 662
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 661
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMultiNodeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "ranging_time_struct_capabilities"

    .line 667
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 668
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    move-result-object v3

    .line 666
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 665
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangingTimeStructCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "scheduling_mode_capabilities"

    .line 671
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 672
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    move-result-object v3

    .line 670
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 669
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSchedulingModeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "cc_constraint_length_capabilities"

    .line 675
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 676
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    move-result-object v3

    .line 674
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 673
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setCcConstraintLengthCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "prf_capabilities"

    .line 679
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    move-result-object v3

    .line 678
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 677
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPrfCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "ranging_round_capabilities"

    .line 682
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 683
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    move-result-object v3

    .line 681
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 680
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangingRoundCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "rframe_capabilities"

    .line 686
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 687
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    move-result-object v3

    .line 685
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 684
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRframeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "sts_capabilities"

    .line 690
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    move-result-object v3

    .line 689
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 688
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setStsCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "psdu_data_rate_capabilities"

    .line 693
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 694
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    move-result-object v3

    .line 692
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 691
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPsduDataRateCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "bprf_parameter_set_capabilities"

    .line 697
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 698
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;

    move-result-object v3

    .line 696
    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 695
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setBprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "max_message_size"

    .line 699
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxMessageSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "max_data_packet_payload_size"

    .line 700
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxDataPacketPayloadSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v1

    const-string v2, "hprf_parameter_set_capabilities"

    .line 703
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 704
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;

    move-result-object v4

    .line 702
    invoke-static {v2, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->longToEnumSet(J[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 701
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setHprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 706
    const-string v1, "range_data_ntf_config_capabilities"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b3

    .line 709
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 710
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    move-result-object v2

    .line 708
    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    .line 707
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangeDataNtfConfigCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 712
    :cond_1b3
    const-string v1, "rssi_reporting"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c2

    .line 713
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasRssiReportingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 715
    :cond_1c2
    const-string v1, "diagnostics"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d1

    .line 716
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasDiagnosticsSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 718
    :cond_1d1
    const-string v1, "max_ranging_session_number"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e0

    .line 720
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 719
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxRangingSessionNumberSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_1e0
    return-object v0
.end method

.method private static parseVersion2(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    .registers 4

    .line 607
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    move-result-object v0

    .line 608
    const-string v1, "device_type"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDeviceType(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 609
    const-string v1, "suspend_ranging_support"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSuspendRangingSupport(Ljava/lang/Boolean;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 610
    const-string v1, "session_key_length"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSessionKeyLength(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 611
    const-string v1, "dt_tag_max_active_rr"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDtTagMaxActiveRr(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 612
    const-string v1, "background_ranging_support"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setBackgroundRangingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 613
    const-string v1, "dt_tag_block_skipping"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDtTagBlockSkippingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 614
    const-string v1, "psdu_length_support"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPsduLengthSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 615
    const-string v1, "logical_link_support"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 616
    const-string v1, "logical_link_aggregated_frame_support"

    .line 617
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 616
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkAggregatedFrameSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 618
    const-string v1, "logical_link_secure_endpoint_support"

    .line 619
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 618
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkSecureEndpointSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 620
    const-string v1, "logical_link_non_secure_endpoint_support"

    .line 621
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 620
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkNonSecureEndpointSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 622
    const-string v1, "logical_link_max_supported"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxLogicalLinkSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 623
    const-string v1, "logical_link_max_supported_per_session"

    .line 624
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 623
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxLogicalLinkSupportPerSession(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 625
    const-string v1, "logical_link_bypass_mode_support"

    .line 626
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 625
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkBypassModeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 627
    const-string v1, "uci_version"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setUciVersionSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 628
    const-string v1, "country_code"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setCountryCode(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 629
    const-string v1, "fira_logical_link_version"

    .line 630
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object p0

    .line 629
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setFiraLogicalLinkVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    return-object v0
.end method

.method private static toIntArray(Ljava/util/List;)[I
    .registers 4

    .line 512
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 513
    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 514
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1c
    return-object v0
.end method

.method private static toIntList([I)Ljava/util/List;
    .registers 5

    .line 599
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 600
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    aget v3, p0, v2

    .line 601
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_15
    return-object v0
.end method


# virtual methods
.method public getAoaCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 338
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mAoaCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getBprfParameterSetCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 424
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public getDeviceRoleCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 342
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getHprfParameterSetCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 428
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getMaxMacVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 330
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public getMaxMessageSize()Ljava/lang/Integer;
    .registers 1

    .line 436
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMessageSize:Ljava/lang/Integer;

    return-object p0
.end method

.method public getMaxPhyVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 322
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public getMaxRangingSessionNumber()I
    .registers 1

    .line 384
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxRangingSessionNumber:I

    return p0
.end method

.method public getMinMacVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 326
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public getMinPhyVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 318
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method public getMultiNodeCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 388
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getPsduDataRateCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 420
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getRangingRoundCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 408
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getRframeCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 412
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRframeCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getStsCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 416
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mStsCapabilities:Ljava/util/EnumSet;

    return-object p0
.end method

.method public getSupportedChannels()Ljava/util/List;
    .registers 1

    .line 334
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSupportedChannels:Ljava/util/List;

    return-object p0
.end method

.method public hasBlockStridingSupport()Z
    .registers 1

    .line 346
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBlockStridingSupport:Z

    return p0
.end method

.method public hasDiagnosticsSupport()Z
    .registers 1

    .line 372
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDiagnosticsSupport:Z

    return p0
.end method

.method public hasInitiationTimeSupport()Z
    .registers 1

    .line 362
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasInitiationTimeSupport:Z

    return p0
.end method

.method public hasNonDeferredModeSupport()Z
    .registers 1

    .line 358
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasNonDeferredModeSupport:Z

    return p0
.end method

.method public hasRssiReportingSupport()Z
    .registers 1

    .line 367
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasRssiReportingSupport:Z

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 521
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 522
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "min_phy_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "max_phy_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "min_mac_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "max_mac_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSupportedChannels:Ljava/util/List;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "channels"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 527
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mAoaCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "aoa_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 528
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceRoleCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "device_role_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 529
    const-string v1, "block_striding"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBlockStridingSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 530
    const-string v1, "hopping_preference"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasHoppingPreferenceSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 531
    const-string v1, "extended_mac_address"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasExtendedMacAddressSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 532
    const-string v1, "non_deferred_mode"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasNonDeferredModeSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 533
    const-string v1, "initiation_time"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasInitiationTimeSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 534
    const-string v1, "rssi_reporting"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasRssiReportingSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 535
    const-string v1, "diagnostics"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDiagnosticsSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 536
    const-string v1, "min_ranging_interval"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinRangingInterval:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 537
    const-string v1, "min_slot_duration"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMinSlotDurationUs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 538
    const-string v1, "max_ranging_session_number"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxRangingSessionNumber:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 539
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMultiNodeCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "multi_node_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 540
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingTimeStructCapabilities:Ljava/util/EnumSet;

    .line 541
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    .line 540
    const-string v2, "ranging_time_struct_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 542
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSchedulingModeCapabilities:Ljava/util/EnumSet;

    .line 543
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    .line 542
    const-string v2, "scheduling_mode_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 544
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCcConstraintLengthCapabilities:Ljava/util/EnumSet;

    .line 545
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    .line 544
    const-string v2, "cc_constraint_length_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 546
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPrfCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "prf_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 547
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangingRoundCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "ranging_round_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 548
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRframeCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "rframe_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 549
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mStsCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "sts_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 550
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mPsduDataRateCapabilities:Ljava/util/EnumSet;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    const-string v2, "psdu_data_rate_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 551
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mBprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 552
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    .line 551
    const-string v2, "bprf_parameter_set_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 553
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHprfParameterSetCapabilities:Ljava/util/EnumSet;

    .line 554
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toLong(Ljava/util/Set;)J

    move-result-wide v1

    .line 553
    const-string v3, "hprf_parameter_set_capabilities"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 555
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxMessageSize:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "max_message_size"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 556
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxDataPacketPayloadSize:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "max_data_packet_payload_size"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 557
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mRangeDataNtfConfigCapabilities:Ljava/util/EnumSet;

    .line 558
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    .line 557
    const-string v2, "range_data_ntf_config_capabilities"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 559
    const-string v1, "device_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDeviceType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 560
    const-string v1, "suspend_ranging_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSuspendRangingSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 561
    const-string v1, "session_key_length"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mSessionKeyLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 562
    const-string v1, "dt_tag_max_active_rr"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mDtTagMaxActiveRr:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 563
    const-string v1, "background_ranging_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasBackgroundRangingSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 564
    const-string v1, "dt_tag_block_skipping"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasDtTagBlockSkippingSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 565
    const-string v1, "psdu_length_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasPsduLengthSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 566
    const-string v1, "logical_link_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 567
    const-string v1, "logical_link_aggregated_frame_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkAggregatedFrameSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 569
    const-string v1, "logical_link_secure_endpoint_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkSecureEndpointSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 571
    const-string v1, "logical_link_non_secure_endpoint_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkNonSecureEndpointSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 573
    const-string v1, "logical_link_max_supported"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupported:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 574
    const-string v1, "logical_link_max_supported_per_session"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mMaxLogicalLinkSupportPerSession:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 575
    const-string v1, "logical_link_bypass_mode_support"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mHasLogicalLinkBypassModeSupport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 576
    const-string v1, "country_code"

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    const-string v1, "uci_version"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mUciVersion:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 578
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->mFiraLogicalLinkVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 579
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object p0

    .line 578
    const-string v1, "fira_logical_link_version"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
