.class abstract Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;
.super Ljava/lang/Object;
.source "FilteringFusionEngine.java"


# static fields
.field private static final BACK_AZIMUTH_RADS_PER_SEC:F

.field private static final FRONT_AZIMUTH_RADS_PER_SEC:F

.field private static final MIRROR_SCORE_STD_RADS:F

.field private static final PRIMER_FOV_RADS:F


# direct methods
.method static bridge synthetic -$$Nest$sfgetBACK_AZIMUTH_RADS_PER_SEC()F
    .registers 1

    .line 0
    sget v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->BACK_AZIMUTH_RADS_PER_SEC:F

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetFRONT_AZIMUTH_RADS_PER_SEC()F
    .registers 1

    .line 0
    sget v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->FRONT_AZIMUTH_RADS_PER_SEC:F

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetMIRROR_SCORE_STD_RADS()F
    .registers 1

    .line 0
    sget v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->MIRROR_SCORE_STD_RADS:F

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetPRIMER_FOV_RADS()F
    .registers 1

    .line 0
    sget v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->PRIMER_FOV_RADS:F

    return v0
.end method

.method static constructor <clinit>()V
    .registers 2

    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    .line 59
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->PRIMER_FOV_RADS:F

    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    .line 63
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->FRONT_AZIMUTH_RADS_PER_SEC:F

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    .line 64
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->BACK_AZIMUTH_RADS_PER_SEC:F

    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    .line 67
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->MIRROR_SCORE_STD_RADS:F

    return-void
.end method
