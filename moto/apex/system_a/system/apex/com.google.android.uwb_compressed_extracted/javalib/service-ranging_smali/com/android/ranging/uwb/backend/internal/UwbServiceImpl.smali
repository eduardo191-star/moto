.class public Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;
.super Ljava/lang/Object;
.source "UwbServiceImpl.java"


# static fields
.field public static final FEATURE_FLAGS:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

.field private static final TAG:Ljava/lang/String; = "UwbServiceImpl"


# instance fields
.field private mAdapterState:I

.field private final mAdapterStateCallback:Landroid/uwb/UwbManager$AdapterStateCallback;

.field private final mHasUwbFeature:Z

.field private mLastStateChangeReason:I

.field private final mSerialExecutor:Ljava/util/concurrent/ExecutorService;

.field private final mUwbAvailabilityCallback:Lcom/android/ranging/uwb/backend/internal/UwbAvailabilityCallback;

.field private final mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

.field private final mUwbManager:Landroid/uwb/UwbManager;


# direct methods
.method public static synthetic $r8$lambda$Ja2K35Tur-uc9v-VUsFdf4gQsCI(Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$owbT8zHeJPtgkXWvGbW3gxejFqc(Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->lambda$new$1(II)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 76
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;

    invoke-direct {v0}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->build()Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->FEATURE_FLAGS:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;Lcom/android/ranging/uwb/backend/internal/UwbAvailabilityCallback;)V
    .registers 7

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mAdapterState:I

    .line 79
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mSerialExecutor:Ljava/util/concurrent/ExecutorService;

    .line 83
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mLastStateChangeReason:I

    .line 88
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.uwb"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mHasUwbFeature:Z

    .line 89
    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    .line 90
    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbAvailabilityCallback:Lcom/android/ranging/uwb/backend/internal/UwbAvailabilityCallback;

    .line 91
    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;)V

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mAdapterStateCallback:Landroid/uwb/UwbManager$AdapterStateCallback;

    if-eqz v0, :cond_3e

    .line 100
    const-class p3, Landroid/uwb/UwbManager;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/uwb/UwbManager;

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbManager:Landroid/uwb/UwbManager;

    .line 101
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    invoke-virtual {p1}, Landroid/uwb/UwbManager;->getAdapterState()I

    move-result p3

    iput p3, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mAdapterState:I

    .line 106
    invoke-virtual {p1, v1, p2}, Landroid/uwb/UwbManager;->registerAdapterStateCallback(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdapterStateCallback;)V

    return-void

    :cond_3e
    const/4 p1, 0x0

    .line 108
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbManager:Landroid/uwb/UwbManager;

    return-void
.end method

.method public static getControlee(Landroid/content/Context;Ljava/util/concurrent/ExecutorService;)Lcom/android/ranging/uwb/backend/internal/RangingControlee;
    .registers 5

    .line 121
    const-class v0, Landroid/uwb/UwbManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/uwb/UwbManager;

    .line 122
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingControlee;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-direct {v1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;-><init>()V

    sget-object v2, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->FEATURE_FLAGS:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/android/ranging/uwb/backend/internal/RangingControlee;-><init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V

    return-object v0
.end method

.method public static getController(Landroid/content/Context;Ljava/util/concurrent/ExecutorService;)Lcom/android/ranging/uwb/backend/internal/RangingController;
    .registers 5

    .line 114
    const-class v0, Landroid/uwb/UwbManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/uwb/UwbManager;

    .line 115
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingController;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-direct {v1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;-><init>()V

    sget-object v2, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->FEATURE_FLAGS:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/android/ranging/uwb/backend/internal/RangingController;-><init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V

    return-object v0
.end method

.method public static getRangingTag(Landroid/content/Context;Ljava/util/concurrent/ExecutorService;)Lcom/android/ranging/uwb/backend/internal/RangingTag;
    .registers 5

    .line 128
    const-class v0, Landroid/uwb/UwbManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/uwb/UwbManager;

    .line 129
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingTag;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-direct {v1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;-><init>()V

    sget-object v2, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->FEATURE_FLAGS:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/android/ranging/uwb/backend/internal/RangingTag;-><init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V

    return-object v0
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbAvailabilityCallback:Lcom/android/ranging/uwb/backend/internal/UwbAvailabilityCallback;

    .line 97
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->isAvailable()Z

    move-result v1

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mLastStateChangeReason:I

    .line 96
    invoke-interface {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/UwbAvailabilityCallback;->onUwbAvailabilityChanged(ZI)V

    return-void
.end method

.method private synthetic lambda$new$1(II)V
    .registers 3

    .line 93
    invoke-static {p2}, Lcom/android/ranging/uwb/backend/internal/Conversions;->convertAdapterStateReason(I)I

    move-result p2

    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mLastStateChangeReason:I

    .line 94
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mAdapterState:I

    .line 95
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mSerialExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public getRangingCapabilities()Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;
    .registers 23

    move-object/from16 v0, p0

    const/4 v1, 0x3

    .line 214
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    .line 190
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x9

    .line 189
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 172
    iget-object v4, v0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbManager:Landroid/uwb/UwbManager;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    iget-object v4, v0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    new-instance v4, Landroid/os/PersistableBundle;

    invoke-direct {v4}, Landroid/os/PersistableBundle;-><init>()V

    .line 176
    iget-object v4, v0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    invoke-virtual {v4}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->skipRangingCapabilitiesCheck()Z

    .line 178
    iget-object v4, v0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbManager:Landroid/uwb/UwbManager;

    invoke-virtual {v4}, Landroid/uwb/UwbManager;->getSpecificationInfo()Landroid/os/PersistableBundle;

    move-result-object v4

    .line 180
    invoke-virtual {v4}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_65

    .line 181
    sget-object v1, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->TAG:Ljava/lang/String;

    const-string v4, "Received empty bundle from uwb framework get specification info. Setting capabilities to default that may be incomplete/incorrect"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    new-instance v5, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;

    iget-object v1, v0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    .line 185
    invoke-virtual {v1}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->hasAzimuthSupport()Z

    move-result v7

    iget-object v0, v0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    .line 186
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->hasElevationSupport()Z

    move-result v8

    .line 189
    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .line 190
    invoke-static {v2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    sget-object v13, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->FIRA_DEFAULT_SUPPORTED_CONFIG_IDS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    sget-object v14, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->DEFAULT_SUPPORTED_SLOT_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    sget-object v15, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->DEFAULT_SUPPORTED_RANGING_UPDATE_RATE:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    sget-object v16, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_BPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    const-string v18, "00"

    const/16 v19, 0x0

    const/4 v6, 0x1

    const/4 v9, 0x0

    const/16 v10, 0xc8

    const/16 v17, 0x0

    invoke-direct/range {v5 .. v19}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;-><init>(ZZZZILjava/util/List;Ljava/util/List;Ljava/util/List;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;ZLjava/lang/String;Z)V

    return-object v5

    .line 200
    :cond_65
    invoke-virtual {v4}, Landroid/os/PersistableBundle;->keySet()Ljava/util/Set;

    move-result-object v0

    const-string v5, "fira"

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    .line 201
    invoke-virtual {v4, v5}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    :cond_78
    invoke-static {v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v0

    .line 204
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getMinRangingInterval()I

    move-result v4

    .line 206
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getAoaCapabilities()Ljava/util/EnumSet;

    move-result-object v5

    .line 207
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getSupportedChannels()Ljava/util/List;

    move-result-object v6

    if-gtz v4, :cond_8c

    const/16 v4, 0xc8

    :cond_8c
    move v12, v4

    .line 211
    new-instance v4, Ljava/util/ArrayList;

    sget-object v7, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->DEFAULT_SUPPORTED_RANGING_UPDATE_RATE:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/16 v7, 0x78

    if-gt v12, v7, :cond_9b

    .line 214
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9b
    if-eqz v6, :cond_a3

    .line 217
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a7

    .line 218
    :cond_a3
    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 221
    :cond_a7
    new-instance v3, Ljava/util/TreeSet;

    invoke-direct {v3}, Ljava/util/TreeSet;-><init>()V

    .line 223
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getRangeDataNtfConfigCapabilities()Ljava/util/EnumSet;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/EnumSet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_b4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 224
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    invoke-static {v8}, Lcom/android/ranging/uwb/backend/internal/Utils;->convertFromFiraNtfConfig(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b4

    .line 226
    :cond_d0
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 228
    new-instance v3, Ljava/util/ArrayList;

    sget-object v8, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->FIRA_DEFAULT_SUPPORTED_CONFIG_IDS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-direct {v3, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 230
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getStsCapabilities()Ljava/util/EnumSet;

    move-result-object v8

    .line 231
    sget-object v9, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v8, v9}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f3

    .line 232
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x4

    .line 233
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 235
    :cond_f3
    sget-object v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v8, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_103

    const/4 v1, 0x5

    .line 237
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_103
    const/16 v1, 0x60

    if-gt v12, v1, :cond_10f

    const/4 v1, 0x6

    .line 240
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    :cond_10f
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getRangingRoundCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    .line 244
    sget-object v8, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_DL_TDOA_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v1, v8}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v21

    .line 247
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getPrfCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    .line 249
    new-instance v8, Ljava/util/ArrayList;

    sget-object v9, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_BPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 250
    sget-object v9, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->HAS_HPRF_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    invoke-virtual {v1, v9}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_131

    .line 251
    sget-object v1, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_HPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-interface {v8, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 253
    :cond_131
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getMinSlotDurationUs()I

    move-result v1

    .line 254
    new-instance v9, Ljava/util/ArrayList;

    const/4 v10, 0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/16 v10, 0x3e8

    if-gt v1, v10, :cond_14e

    .line 256
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14e
    move-object v1, v7

    .line 259
    new-instance v7, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;

    sget-object v2, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 261
    invoke-virtual {v5, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    sget-object v10, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 262
    invoke-virtual {v5, v10}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    .line 263
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->hasBlockStridingSupport()Z

    move-result v11

    .line 265
    invoke-static {v6}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v13

    .line 266
    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v14

    .line 267
    invoke-static {v3}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v15

    .line 268
    invoke-static {v9}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v16

    .line 269
    invoke-static {v4}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v17

    .line 270
    invoke-static {v8}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v18

    .line 271
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->hasBackgroundRangingSupport()Z

    move-result v19

    .line 272
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraSpecificationParams;->getCountryCode()Ljava/lang/String;

    move-result-object v20

    const/4 v8, 0x1

    move v9, v2

    invoke-direct/range {v7 .. v21}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;-><init>(ZZZZILjava/util/List;Ljava/util/List;Ljava/util/List;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;Lcom/android/x/ranging/com/google/common/collect/ImmutableList;ZLjava/lang/String;Z)V

    return-object v7
.end method

.method public isAvailable()Z
    .registers 2

    .line 161
    iget-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mHasUwbFeature:Z

    if-eqz v0, :cond_a

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->mAdapterState:I

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method
