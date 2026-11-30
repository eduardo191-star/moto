.class public abstract Lcom/android/ranging/uwb/backend/internal/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;

.field public static final SUPPORTED_BPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field public static final SUPPORTED_CHANNELS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field public static final SUPPORTED_HPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field public static final SUPPORTED_NTF_CONFIG:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field public static channelForTesting:I

.field public static preambleIndexForTesting:I


# direct methods
.method static constructor <clinit>()V
    .registers 17

    .line 99
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;

    const/4 v0, 0x0

    .line 160
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v0, v2, v4, v6}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_NTF_CONFIG:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 216
    new-instance v6, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/16 v7, 0xf0

    const/16 v8, 0x78

    const/16 v9, 0x258

    const/4 v10, 0x6

    const/16 v11, 0x960

    invoke-direct/range {v6 .. v13}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;-><init>(IIIIIIZ)V

    invoke-static {v1, v6}, Lcom/android/ranging/uwb/backend/internal/Utils;->setRangingTimingParams(ILcom/android/ranging/uwb/backend/internal/RangingTimingParams;)V

    .line 227
    new-instance v7, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v8, 0xc8

    const/16 v9, 0x78

    const/16 v10, 0x258

    const/16 v11, 0x14

    const/16 v12, 0x960

    invoke-direct/range {v7 .. v14}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;-><init>(IIIIIIZ)V

    invoke-static {v3, v7}, Lcom/android/ranging/uwb/backend/internal/Utils;->setRangingTimingParams(ILcom/android/ranging/uwb/backend/internal/RangingTimingParams;)V

    .line 238
    new-instance v8, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v9, 0xf0

    const/16 v10, 0x78

    const/16 v11, 0x258

    const/4 v12, 0x6

    const/16 v13, 0x960

    invoke-direct/range {v8 .. v15}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;-><init>(IIIIIIZ)V

    invoke-static {v5, v8}, Lcom/android/ranging/uwb/backend/internal/Utils;->setRangingTimingParams(ILcom/android/ranging/uwb/backend/internal/RangingTimingParams;)V

    .line 249
    new-instance v9, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v10, 0xc8

    const/16 v11, 0x78

    const/16 v12, 0x258

    const/16 v13, 0x14

    const/16 v14, 0x960

    invoke-direct/range {v9 .. v16}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;-><init>(IIIIIIZ)V

    const/4 v0, 0x4

    invoke-static {v0, v9}, Lcom/android/ranging/uwb/backend/internal/Utils;->setRangingTimingParams(ILcom/android/ranging/uwb/backend/internal/RangingTimingParams;)V

    .line 260
    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/16 v2, 0xc8

    const/16 v3, 0x78

    const/16 v4, 0x258

    const/16 v5, 0x14

    const/16 v6, 0x960

    invoke-direct/range {v1 .. v8}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;-><init>(IIIIIIZ)V

    const/4 v0, 0x5

    invoke-static {v0, v1}, Lcom/android/ranging/uwb/backend/internal/Utils;->setRangingTimingParams(ILcom/android/ranging/uwb/backend/internal/RangingTimingParams;)V

    .line 271
    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/16 v3, 0xf0

    const/16 v4, 0x60

    const/16 v5, 0x258

    const/4 v6, 0x6

    const/16 v7, 0x960

    invoke-direct/range {v2 .. v9}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;-><init>(IIIIIIZ)V

    const/4 v1, 0x6

    invoke-static {v1, v2}, Lcom/android/ranging/uwb/backend/internal/Utils;->setRangingTimingParams(ILcom/android/ranging/uwb/backend/internal/RangingTimingParams;)V

    const/16 v2, 0x9

    .line 289
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 284
    sput v2, Lcom/android/ranging/uwb/backend/internal/Utils;->channelForTesting:I

    const/16 v2, 0xb

    .line 285
    sput v2, Lcom/android/ranging/uwb/backend/internal/Utils;->preambleIndexForTesting:I

    .line 289
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v0, 0xd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {v3 .. v10}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_CHANNELS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 294
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v7, v0, v8}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_BPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    const/16 v0, 0x19

    .line 299
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v0, 0x1a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v0, 0x1b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v0, 0x1c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v0, 0x1d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0x1e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v0, 0x1f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v0, 0x20

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static/range {v1 .. v8}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_HPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    return-void
.end method

.method public static convertFromFiraNtfConfig(I)I
    .registers 2

    .line 0
    if-eqz p0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 v0, 0x5

    if-eq p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x3

    return p0

    :cond_c
    return v0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method public static convertMsToRstu(I)I
    .registers 5

    .line 0
    int-to-double v0, p0

    const-wide v2, 0x407f333333333333L    # 499.2

    mul-double/2addr v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x407a000000000000L    # 416.0

    div-double/2addr v0, v2

    double-to-int p0, v0

    return p0
.end method

.method public static convertToFiraNtfConfig(I)I
    .registers 2

    .line 0
    if-eqz p0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x5

    return p0

    :cond_c
    return v0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method public static getRangingTimingParams(I)Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;
    .registers 2

    .line 110
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    return-object p0
.end method

.method public static setRangingTimingParams(ILcom/android/ranging/uwb/backend/internal/RangingTimingParams;)V
    .registers 3

    .line 105
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
