.class public Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
.super Ljava/lang/Object;
.source "TelephonyNetworkRequest.java"


# static fields
.field public static final blacklist CAPABILITY_ATTRIBUTE_APN_SETTING:I = 0x1

.field private static final blacklist CAPABILITY_ATTRIBUTE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist CAPABILITY_ATTRIBUTE_NONE:I = 0x0

.field public static final blacklist CAPABILITY_ATTRIBUTE_TRAFFIC_DESCRIPTOR_DNN:I = 0x2

.field public static final blacklist CAPABILITY_ATTRIBUTE_TRAFFIC_DESCRIPTOR_OS_APP_ID:I = 0x4

.field public static final blacklist REQUEST_STATE_SATISFIED:I = 0x1

.field public static final blacklist REQUEST_STATE_UNSATISFIED:I


# instance fields
.field private blacklist mAttachedDataNetwork:Lcom/android/internal/telephony/data/DataNetwork;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mCapabilitiesAttributes:I

.field private final blacklist mCreatedTimeMillis:J

.field private final blacklist mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mEvaluation:Lcom/android/internal/telephony/data/DataEvaluation;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mNativeNetworkRequest:Landroid/net/NetworkRequest;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPriority:I

.field private blacklist mState:I


# direct methods
.method public static synthetic blacklist $r8$lambda$SWD9CxyvFlKyyeBrD4W1RoA5q30(Ljava/lang/Integer;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->lambda$getOsAppId$2(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$caix5lRLRYWuoTi_4dC08O3KLYM(Ljava/lang/Integer;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->lambda$canBeSatisfiedBy$0(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$gvbj80K7GI2-fNG00ddPha34NN8(Ljava/lang/Integer;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->lambda$getApnTypeNetworkCapability$1(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 10

    const/16 v0, 0x10

    .line 103
    new-array v0, v0, [Ljava/util/Map$Entry;

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/4 v2, 0x0

    .line 104
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    .line 105
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v1, v3, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/4 v2, 0x1

    .line 106
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 107
    invoke-direct {v1, v3, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/4 v2, 0x2

    .line 108
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 109
    invoke-direct {v1, v3, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 111
    invoke-direct {v1, v5, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/4 v2, 0x4

    .line 112
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 113
    invoke-direct {v1, v3, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/4 v2, 0x5

    .line 114
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x7

    .line 115
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v1, v4, v7}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v2, 0x9

    .line 117
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 118
    invoke-direct {v1, v4, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x6

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v4, 0xa

    .line 119
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 120
    invoke-direct {v1, v8, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v6, 0xc

    .line 121
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 122
    invoke-direct {v1, v8, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v8, 0x8

    aput-object v1, v0, v8

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v9, 0x17

    .line 123
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 124
    invoke-direct {v1, v9, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v2, 0x1d

    .line 125
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 126
    invoke-direct {v1, v2, v7}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v2, 0x1e

    .line 128
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 129
    invoke-direct {v1, v2, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v2, 0x1f

    .line 130
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 131
    invoke-direct {v1, v2, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v2, 0x22

    .line 132
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 133
    invoke-direct {v1, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    const/16 v2, 0x23

    .line 134
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 135
    invoke-direct {v1, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 136
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 137
    invoke-direct {v1, v2, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 103
    invoke-static {v0}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->CAPABILITY_ATTRIBUTE_MAP:Ljava/util/Map;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 10
    .param p1    # Landroid/net/NetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 208
    iput-object p2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 209
    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    .line 210
    iput-object p3, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 213
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getCapabilities()[I

    move-result-object p1

    array-length p3, p1

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_11
    if-ge v1, p3, :cond_2d

    aget v3, p1, v1

    .line 214
    sget-object v4, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->CAPABILITY_ATTRIBUTE_MAP:Ljava/util/Map;

    .line 215
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 214
    invoke-interface {v4, v3, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 217
    :cond_2d
    iput v2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mCapabilitiesAttributes:I

    .line 219
    iput v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mPriority:I

    const/4 p1, 0x0

    .line 220
    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mAttachedDataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    .line 223
    iput v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mState:I

    .line 224
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mCreatedTimeMillis:J

    .line 225
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 226
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->updatePriority()V

    return-void
.end method

.method private static synthetic blacklist lambda$canBeSatisfiedBy$0(Ljava/lang/Integer;)Z
    .registers 1

    .line 342
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static synthetic blacklist lambda$getApnTypeNetworkCapability$1(Ljava/lang/Integer;)Z
    .registers 1

    .line 391
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToApnType(I)I

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private static synthetic blacklist lambda$getOsAppId$2(Ljava/lang/Integer;)Z
    .registers 4

    .line 485
    sget-object v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->CAPABILITY_ATTRIBUTE_MAP:Ljava/util/Map;

    const/4 v1, 0x0

    .line 486
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 485
    invoke-interface {v0, p0, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_16

    const/4 v1, 0x1

    :cond_16
    return v1
.end method

.method private static blacklist requestStateToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_1f

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1c

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_21

    .line 514
    :cond_1c
    const-string p0, "SATISFIED"

    goto :goto_21

    .line 513
    :cond_1f
    const-string p0, "UNSATISFIED"

    :goto_21
    return-object p0
.end method


# virtual methods
.method public blacklist canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z
    .registers 2
    .param p1    # Landroid/net/NetworkCapabilities;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 274
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0, p1}, Landroid/net/NetworkRequest;->canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z

    move-result p0

    return p0
.end method

.method public blacklist canBeSatisfiedBy(Landroid/telephony/data/DataProfile;)Z
    .registers 7
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x4

    .line 299
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2b

    .line 300
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getOsAppId()Landroid/telephony/data/TrafficDescriptor$OsAppId;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 303
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v0

    if-eqz v0, :cond_2b

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getOsAppId()Landroid/telephony/data/TrafficDescriptor$OsAppId;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/data/TrafficDescriptor$OsAppId;->getBytes()[B

    move-result-object v0

    .line 304
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/data/TrafficDescriptor;->getOsAppId()[B

    move-result-object v2

    .line 303
    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_2b

    return v1

    .line 311
    :cond_2b
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v0, :cond_39

    .line 312
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result v0

    if-eqz v0, :cond_ed

    .line 313
    :cond_39
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-eqz v0, :cond_ed

    .line 314
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->satelliteInternet()Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 315
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0, v3}, Landroid/net/NetworkRequest;->hasTransport(I)Z

    move-result v0

    const/16 v4, 0xa

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    .line 316
    invoke-virtual {v0, v4}, Landroid/net/NetworkRequest;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_80

    .line 318
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 319
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataConfigManager;->getForcedCellularTransportCapabilities()Ljava/util/Set;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda50;

    invoke-direct {v4, v2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda50;-><init>(Ljava/util/Set;)V

    .line 318
    invoke-interface {v0, v4}, Ljava/util/stream/IntStream;->noneMatch(Ljava/util/function/IntPredicate;)Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 322
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting;->isForInfrastructure(I)Z

    move-result v0

    if-nez v0, :cond_9b

    return v3

    .line 327
    :cond_80
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0, v4}, Landroid/net/NetworkRequest;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_9b

    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    .line 329
    invoke-virtual {v0, v3}, Landroid/net/NetworkRequest;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_9b

    .line 333
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/telephony/data/ApnSetting;->isForInfrastructure(I)Z

    move-result v0

    if-nez v0, :cond_9b

    return v3

    .line 340
    :cond_9b
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda1;-><init>()V

    .line 341
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda2;-><init>()V

    .line 342
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 343
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/16 v0, 0x4000

    .line 352
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d8

    const/16 v0, 0x11

    .line 353
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 356
    :cond_d8
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda3;-><init>(Landroid/telephony/data/ApnSetting;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0

    :cond_ed
    return v3
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    if-eqz p1, :cond_1c

    .line 532
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_11

    goto :goto_1c

    .line 533
    :cond_11
    check-cast p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 535
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    iget-object p1, p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1c
    :goto_1c
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist getApnTypeNetworkCapability()I
    .registers 4

    const/4 v0, 0x1

    .line 389
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_9

    return v1

    .line 390
    :cond_9
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda0;-><init>()V

    .line 391
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 392
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetwork$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetwork$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataConfigManager;)V

    invoke-static {v2}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p0

    .line 393
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public blacklist getAttachedNetwork()Lcom/android/internal/telephony/data/DataNetwork;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 418
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mAttachedDataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    return-object p0
.end method

.method public blacklist getCapabilities()[I
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 243
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getCapabilities()[I

    move-result-object p0

    return-object p0
.end method

.method public blacklist getCapabilityDifferentiator()I
    .registers 3

    const/16 v0, 0x1d

    .line 455
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 456
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getEnterpriseIds()[I

    move-result-object p0

    .line 458
    array-length v0, p0

    if-lez v0, :cond_15

    aget p0, p0, v1

    return p0

    :cond_15
    return v1
.end method

.method public blacklist getNativeNetworkRequest()Landroid/net/NetworkRequest;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 400
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    return-object p0
.end method

.method public blacklist getNetworkSpecifier()Landroid/net/NetworkSpecifier;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 234
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getOsAppId()Landroid/telephony/data/TrafficDescriptor$OsAppId;
    .registers 5
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    const/4 v0, 0x4

    .line 479
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasAttribute(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_9

    return-object v1

    .line 484
    :cond_9
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda4;-><init>()V

    .line 485
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 488
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    const/4 v2, -0x1

    .line 489
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_34

    return-object v1

    .line 493
    :cond_34
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilityDifferentiator()I

    move-result p0

    if-lez p0, :cond_46

    .line 495
    new-instance v1, Landroid/telephony/data/TrafficDescriptor$OsAppId;

    sget-object v2, Landroid/telephony/data/TrafficDescriptor$OsAppId;->ANDROID_OS_ID:Ljava/util/UUID;

    .line 496
    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0, p0}, Landroid/telephony/data/TrafficDescriptor$OsAppId;-><init>(Ljava/util/UUID;Ljava/lang/String;I)V

    return-object v1

    .line 498
    :cond_46
    new-instance p0, Landroid/telephony/data/TrafficDescriptor$OsAppId;

    sget-object v1, Landroid/telephony/data/TrafficDescriptor$OsAppId;->ANDROID_OS_ID:Ljava/util/UUID;

    .line 499
    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Landroid/telephony/data/TrafficDescriptor$OsAppId;-><init>(Ljava/util/UUID;Ljava/lang/String;)V

    return-object p0
.end method

.method public blacklist getPriority()I
    .registers 1

    .line 367
    iget p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mPriority:I

    return p0
.end method

.method public blacklist getState()I
    .registers 1

    .line 435
    iget p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mState:I

    return p0
.end method

.method public blacklist getTransportTypes()[I
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 259
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getTransportTypes()[I

    move-result-object p0

    return-object p0
.end method

.method public blacklist hasAttribute(I)Z
    .registers 2

    .line 287
    iget p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mCapabilitiesAttributes:I

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_7

    const/4 p0, 0x1

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    return p0
.end method

.method public blacklist hasCapability(I)Z
    .registers 2

    .line 250
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0, p1}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method public blacklist hasTransport(I)Z
    .registers 2

    .line 267
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0, p1}, Landroid/net/NetworkRequest;->hasTransport(I)Z

    move-result p0

    return p0
.end method

.method public whitelist test-api hashCode()I
    .registers 1

    .line 541
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public blacklist isMeteredRequest()Z
    .registers 3

    .line 467
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 468
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v1

    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result p0

    .line 467
    invoke-virtual {v0, v1, p0}, Lcom/android/internal/telephony/data/DataConfigManager;->isAnyMeteredCapability([IZ)Z

    move-result p0

    return p0
.end method

.method public blacklist setAttachedNetwork(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 409
    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mAttachedDataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    return-void
.end method

.method public blacklist setEvaluation(Lcom/android/internal/telephony/data/DataEvaluation;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/DataEvaluation;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 444
    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mEvaluation:Lcom/android/internal/telephony/data/DataEvaluation;

    return-void
.end method

.method public blacklist setState(I)V
    .registers 2

    .line 427
    iput p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mState:I

    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPriority="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mPriority:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mState:I

    .line 522
    invoke-static {v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->requestStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAttachedDataNetwork="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 523
    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mAttachedDataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    if-eqz v1, :cond_35

    .line 524
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->name()Ljava/lang/String;

    move-result-object v1

    goto :goto_36

    :cond_35
    const/4 v1, 0x0

    :goto_36
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isMetered="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->isMeteredRequest()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", created time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mCreatedTimeMillis:J

    .line 525
    invoke-static {v1, v2}, Lcom/android/internal/telephony/data/DataUtils;->elapsedTimeToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", evaluation result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mEvaluation:Lcom/android/internal/telephony/data/DataEvaluation;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist updatePriority()V
    .registers 4

    .line 374
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mNativeNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0}, Landroid/net/NetworkRequest;->getCapabilities()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 375
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/data/DataConfigManager;)V

    invoke-interface {v0, v2}, Ljava/util/stream/IntStream;->map(Ljava/util/function/IntUnaryOperator;)Ljava/util/stream/IntStream;

    move-result-object v0

    .line 376
    invoke-interface {v0}, Ljava/util/stream/IntStream;->max()Ljava/util/OptionalInt;

    move-result-object v0

    const/4 v1, 0x0

    .line 377
    invoke-virtual {v0, v1}, Ljava/util/OptionalInt;->orElse(I)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->mPriority:I

    return-void
.end method
