.class public final Landroid/ranging/uwb/UwbConstants;
.super Ljava/lang/Object;
.source "UwbConstants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/uwb/UwbConstants$RangingUpdateRate;,
        Landroid/ranging/uwb/UwbConstants$UwbConfigId;
    }
.end annotation


# static fields
.field public static final blacklist CONFIG_MULTICAST_DS_TWR:I = 0x2

.field public static final blacklist CONFIG_PROVISIONED_INDIVIDUAL_MULTICAST_DS_TWR:I = 0x5

.field public static final blacklist CONFIG_PROVISIONED_MULTICAST_DS_TWR:I = 0x4

.field public static final blacklist CONFIG_PROVISIONED_UNICAST_DS_TWR:I = 0x3

.field public static final blacklist CONFIG_PROVISIONED_UNICAST_DS_TWR_VERY_FAST:I = 0x6

.field private static final blacklist CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final blacklist CONFIG_UNICAST_DS_TWR:I = 0x1

.field public static final blacklist DEFAULT_DLTDOA_CHANNEL_9:I = 0x9

.field public static final blacklist DEFAULT_DLTDOA_PREAMBLE_INDEX_10:I = 0xa

.field public static final blacklist DEFAULT_DLTDOA_RANGING_INTERVAL_200_MS:I = 0xc8

.field public static final blacklist DEFAULT_DLTDOA_RANGING_ROUND_INDEXES:[B

.field public static final blacklist DEFAULT_DLTDOA_SESSION_KEY_INFO:[B

.field public static final blacklist DEFAULT_DLTDOA_SLOTS_PER_RANGING_ROUND_25:I = 0x19

.field public static final blacklist DEFAULT_DLTDOA_SLOT_DURATION_2_MS:I = 0x2

.field public static final blacklist FAST:I = 0x3

.field public static final blacklist INFREQUENT:I = 0x2

.field public static final blacklist NORMAL:I = 0x1


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 12

    .line 57
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Landroid/ranging/uwb/UwbConstants;->CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;

    .line 61
    nop

    .line 62
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xf0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x78

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0x258

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static/range {v1 .. v6}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v9

    .line 61
    move-object v10, v2

    invoke-static {v0, v9}, Landroid/ranging/uwb/UwbConstants;->setRangingTimingParams(ILjava/util/Map;)V

    .line 64
    nop

    .line 65
    const/16 v2, 0xc8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v1 .. v6}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v9

    .line 64
    move-object v11, v2

    invoke-static {v8, v9}, Landroid/ranging/uwb/UwbConstants;->setRangingTimingParams(ILjava/util/Map;)V

    .line 67
    nop

    .line 68
    move-object v2, v10

    invoke-static/range {v1 .. v6}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    .line 67
    invoke-static {v7, v8}, Landroid/ranging/uwb/UwbConstants;->setRangingTimingParams(ILjava/util/Map;)V

    .line 70
    nop

    .line 71
    move-object v2, v11

    invoke-static/range {v1 .. v6}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    .line 70
    const/4 v8, 0x4

    invoke-static {v8, v7}, Landroid/ranging/uwb/UwbConstants;->setRangingTimingParams(ILjava/util/Map;)V

    .line 73
    nop

    .line 74
    invoke-static/range {v1 .. v6}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    .line 73
    const/4 v4, 0x5

    invoke-static {v4, v2}, Landroid/ranging/uwb/UwbConstants;->setRangingTimingParams(ILjava/util/Map;)V

    .line 76
    nop

    .line 77
    const/16 v2, 0x60

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v2, v10

    invoke-static/range {v1 .. v6}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 76
    const/4 v2, 0x6

    invoke-static {v2, v1}, Landroid/ranging/uwb/UwbConstants;->setRangingTimingParams(ILjava/util/Map;)V

    .line 111
    const/16 v1, 0x8

    new-array v1, v1, [B

    fill-array-data v1, :array_7e

    sput-object v1, Landroid/ranging/uwb/UwbConstants;->DEFAULT_DLTDOA_SESSION_KEY_INFO:[B

    .line 118
    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte v1, v0, v1

    sput-object v0, Landroid/ranging/uwb/UwbConstants;->DEFAULT_DLTDOA_RANGING_ROUND_INDEXES:[B

    return-void

    nop

    :array_7e
    .array-data 1
        0x7t
        0x8t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
    .end array-data
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getIntervalMs(II)I
    .registers 4
    .param p0, "configId"    # I
    .param p1, "updateRate"    # I

    .line 87
    sget-object v0, Landroid/ranging/uwb/UwbConstants;->CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private static blacklist setRangingTimingParams(ILjava/util/Map;)V
    .registers 4
    .param p0, "configId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 82
    .local p1, "updateRateIntervalMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    sget-object v0, Landroid/ranging/uwb/UwbConstants;->CONFIG_RANGING_INTERVAL_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    return-void
.end method
