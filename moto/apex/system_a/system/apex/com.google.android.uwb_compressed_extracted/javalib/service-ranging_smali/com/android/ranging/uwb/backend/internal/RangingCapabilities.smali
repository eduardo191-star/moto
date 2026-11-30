.class public Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;
.super Ljava/lang/Object;
.source "RangingCapabilities.java"


# static fields
.field public static final DEFAULT_SUPPORTED_RANGING_UPDATE_RATE:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field public static final DEFAULT_SUPPORTED_SLOT_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field public static final FIRA_DEFAULT_SUPPORTED_CONFIG_IDS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;


# instance fields
.field private final mCountryCode:Ljava/lang/String;

.field private final mHasBackgroundRangingSupport:Z

.field private final mMinRangingInterval:I

.field private final mSupportedChannels:Ljava/util/List;

.field private final mSupportedConfigIds:Ljava/util/List;

.field private final mSupportedNtfConfigs:Ljava/util/List;

.field private final mSupportedPreambleIndexes:Ljava/util/List;

.field private final mSupportedRangingUpdateRates:Ljava/util/List;

.field private final mSupportedSlotDurations:Ljava/util/List;

.field private final mSupportsAzimuthalAngle:Z

.field private final mSupportsDistance:Z

.field private final mSupportsDlTdoa:Z

.field private final mSupportsElevationAngle:Z

.field private final mSupportsRangingIntervalReconfigure:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    .line 39
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    .line 40
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 38
    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v2

    sput-object v2, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->FIRA_DEFAULT_SUPPORTED_CONFIG_IDS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 45
    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v2

    sput-object v2, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->DEFAULT_SUPPORTED_SLOT_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 48
    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->DEFAULT_SUPPORTED_RANGING_UPDATE_RATE:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    return-void
.end method

.method public constructor <init>(ZZZZILjava/util/List;Ljava/util/List;Ljava/util/List;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;ZLjava/lang/String;Z)V
    .registers 15

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-boolean p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsDistance:Z

    .line 104
    iput-boolean p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsAzimuthalAngle:Z

    .line 105
    iput-boolean p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsElevationAngle:Z

    .line 106
    iput-boolean p4, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsRangingIntervalReconfigure:Z

    .line 107
    iput p5, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mMinRangingInterval:I

    .line 108
    iput-object p6, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedChannels:Ljava/util/List;

    .line 109
    iput-object p7, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedNtfConfigs:Ljava/util/List;

    .line 110
    iput-object p8, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedConfigIds:Ljava/util/List;

    .line 111
    iput-object p9, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedSlotDurations:Ljava/util/List;

    .line 112
    iput-object p10, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedRangingUpdateRates:Ljava/util/List;

    .line 113
    iput-object p11, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedPreambleIndexes:Ljava/util/List;

    .line 114
    iput-boolean p12, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mHasBackgroundRangingSupport:Z

    .line 115
    iput-object p13, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mCountryCode:Ljava/lang/String;

    .line 116
    iput-boolean p14, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsDlTdoa:Z

    return-void
.end method


# virtual methods
.method public getCountryCode()Ljava/lang/String;
    .registers 1

    .line 184
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public getMinRangingInterval()I
    .registers 1

    .line 142
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mMinRangingInterval:I

    return p0
.end method

.method public getSupportedChannels()Ljava/util/List;
    .registers 1

    .line 147
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedChannels:Ljava/util/List;

    return-object p0
.end method

.method public getSupportedConfigIds()Ljava/util/List;
    .registers 1

    .line 161
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedConfigIds:Ljava/util/List;

    return-object p0
.end method

.method public getSupportedNtfConfigs()Ljava/util/List;
    .registers 1

    .line 156
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedNtfConfigs:Ljava/util/List;

    return-object p0
.end method

.method public getSupportedPreambleIndexes()Ljava/util/List;
    .registers 1

    .line 174
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedPreambleIndexes:Ljava/util/List;

    return-object p0
.end method

.method public getSupportedRangingUpdateRates()Ljava/util/List;
    .registers 1

    .line 171
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedRangingUpdateRates:Ljava/util/List;

    return-object p0
.end method

.method public getSupportedSlotDurations()Ljava/util/List;
    .registers 1

    .line 166
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportedSlotDurations:Ljava/util/List;

    return-object p0
.end method

.method public hasBackgroundRangingSupport()Z
    .registers 1

    .line 179
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mHasBackgroundRangingSupport:Z

    return p0
.end method

.method public supportsAzimuthalAngle()Z
    .registers 1

    .line 126
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsAzimuthalAngle:Z

    return p0
.end method

.method public supportsDistance()Z
    .registers 1

    .line 121
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsDistance:Z

    return p0
.end method

.method public supportsDlTdoa()Z
    .registers 1

    .line 189
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsDlTdoa:Z

    return p0
.end method

.method public supportsElevationAngle()Z
    .registers 1

    .line 131
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsElevationAngle:Z

    return p0
.end method

.method public supportsRangingIntervalReconfigure()Z
    .registers 1

    .line 136
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->mSupportsRangingIntervalReconfigure:Z

    return p0
.end method
