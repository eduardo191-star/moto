.class public Lcom/android/server/display/config/RefreshRateData;
.super Ljava/lang/Object;
.source "RefreshRateData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;
    }
.end annotation


# static fields
.field private static final DEFAULT_PEAK_REFRESH_RATE:I = 0x0

.field private static final DEFAULT_REFRESH_RATE:I = 0x3c

.field public static DEFAULT_REFRESH_RATE_DATA:Lcom/android/server/display/config/RefreshRateData;

.field private static final DEFAULT_REFRESH_RATE_IN_HBM:I


# instance fields
.field public final defaultPeakRefreshRate:I

.field public final defaultRefreshRate:I

.field public final defaultRefreshRateInHbmHdr:I

.field public final defaultRefreshRateInHbmSunlight:I

.field public final lowLightBlockingZoneSupportedModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/display/config/SupportedModeData;",
            ">;"
        }
    .end annotation
.end field

.field public final lowPowerSupportedModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/display/config/SupportedModeData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 33
    const/4 v0, 0x0

    invoke-static {v0, v0}, Lcom/android/server/display/config/RefreshRateData;->loadRefreshRateData(Lcom/android/server/display/config/DisplayConfiguration;Landroid/content/res/Resources;)Lcom/android/server/display/config/RefreshRateData;

    move-result-object v0

    sput-object v0, Lcom/android/server/display/config/RefreshRateData;->DEFAULT_REFRESH_RATE_DATA:Lcom/android/server/display/config/RefreshRateData;

    return-void
.end method

.method public constructor <init>(IIIILjava/util/List;Ljava/util/List;)V
    .registers 8
    .param p1, "defaultRefreshRate"    # I
    .param p2, "defaultPeakRefreshRate"    # I
    .param p3, "defaultRefreshRateInHbmHdr"    # I
    .param p4, "defaultRefreshRateInHbmSunlight"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/List<",
            "Lcom/android/server/display/config/SupportedModeData;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/server/display/config/SupportedModeData;",
            ">;)V"
        }
    .end annotation

    .line 74
    .local p5, "lowPowerSupportedModes":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/display/config/SupportedModeData;>;"
    .local p6, "lowLightBlockingZoneSupportedModes":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/display/config/SupportedModeData;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput p1, p0, Lcom/android/server/display/config/RefreshRateData;->defaultRefreshRate:I

    .line 76
    iput p2, p0, Lcom/android/server/display/config/RefreshRateData;->defaultPeakRefreshRate:I

    .line 77
    iput p3, p0, Lcom/android/server/display/config/RefreshRateData;->defaultRefreshRateInHbmHdr:I

    .line 78
    iput p4, p0, Lcom/android/server/display/config/RefreshRateData;->defaultRefreshRateInHbmSunlight:I

    .line 79
    invoke-static {p5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/config/RefreshRateData;->lowPowerSupportedModes:Ljava/util/List;

    .line 80
    nop

    .line 81
    invoke-static {p6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/config/RefreshRateData;->lowLightBlockingZoneSupportedModes:Ljava/util/List;

    .line 82
    return-void
.end method

.method private static loadDefaultPeakRefreshRate(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I
    .registers 3
    .param p0, "refreshRateConfigs"    # Lcom/android/server/display/config/RefreshRateConfigs;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "resources"    # Landroid/content/res/Resources;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 171
    if-eqz p0, :cond_11

    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultPeakRefreshRate()Ljava/math/BigInteger;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 172
    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultPeakRefreshRate()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    return v0

    .line 173
    :cond_11
    if-eqz p1, :cond_1e

    .line 180
    invoke-static {}, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->getDeviceConfig()Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    move-result-object v0

    iget v0, v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->configPeakResId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    return v0

    .line 182
    :cond_1e
    const/4 v0, 0x0

    return v0
.end method

.method private static loadDefaultRefreshRate(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I
    .registers 3
    .param p0, "refreshRateConfigs"    # Lcom/android/server/display/config/RefreshRateConfigs;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "resources"    # Landroid/content/res/Resources;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 155
    if-eqz p0, :cond_11

    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultRefreshRate()Ljava/math/BigInteger;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 156
    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultRefreshRate()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    return v0

    .line 157
    :cond_11
    if-eqz p1, :cond_1e

    .line 164
    invoke-static {}, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->getDeviceConfig()Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;

    move-result-object v0

    iget v0, v0, Lcom/android/server/display/config/RefreshRateData$RefreshRateConfig;->configResId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    return v0

    .line 166
    :cond_1e
    const/16 v0, 0x3c

    return v0
.end method

.method private static loadDefaultRefreshRateInHbm(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I
    .registers 3
    .param p0, "refreshRateConfigs"    # Lcom/android/server/display/config/RefreshRateConfigs;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "resources"    # Landroid/content/res/Resources;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 187
    if-eqz p0, :cond_11

    .line 188
    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultRefreshRateInHbmHdr()Ljava/math/BigInteger;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 189
    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultRefreshRateInHbmHdr()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    return v0

    .line 190
    :cond_11
    if-eqz p1, :cond_1b

    .line 191
    const v0, 0x10e005f

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    return v0

    .line 193
    :cond_1b
    const/4 v0, 0x0

    return v0
.end method

.method private static loadDefaultRefreshRateInHbmSunlight(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I
    .registers 3
    .param p0, "refreshRateConfigs"    # Lcom/android/server/display/config/RefreshRateConfigs;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "resources"    # Landroid/content/res/Resources;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 198
    if-eqz p0, :cond_11

    .line 199
    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultRefreshRateInHbmSunlight()Ljava/math/BigInteger;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 200
    invoke-virtual {p0}, Lcom/android/server/display/config/RefreshRateConfigs;->getDefaultRefreshRateInHbmSunlight()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    return v0

    .line 201
    :cond_11
    if-eqz p1, :cond_1b

    .line 202
    const v0, 0x10e0060

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    return v0

    .line 204
    :cond_1b
    const/4 v0, 0x0

    return v0
.end method

.method public static loadRefreshRateData(Lcom/android/server/display/config/DisplayConfiguration;Landroid/content/res/Resources;)Lcom/android/server/display/config/RefreshRateData;
    .registers 21
    .param p0, "config"    # Lcom/android/server/display/config/DisplayConfiguration;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "resources"    # Landroid/content/res/Resources;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 101
    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-nez p0, :cond_7

    move-object v2, v1

    goto :goto_b

    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/config/DisplayConfiguration;->getRefreshRate()Lcom/android/server/display/config/RefreshRateConfigs;

    move-result-object v2

    .line 103
    .local v2, "refreshRateConfigs":Lcom/android/server/display/config/RefreshRateConfigs;
    :goto_b
    invoke-static {v2, v0}, Lcom/android/server/display/config/RefreshRateData;->loadDefaultRefreshRate(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I

    move-result v10

    .line 104
    .local v10, "defaultRefreshRate":I
    invoke-static {v2, v0}, Lcom/android/server/display/config/RefreshRateData;->loadDefaultPeakRefreshRate(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I

    move-result v11

    .line 105
    .local v11, "defaultPeakRefreshRate":I
    invoke-static {v2, v0}, Lcom/android/server/display/config/RefreshRateData;->loadDefaultRefreshRateInHbm(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I

    move-result v12

    .line 106
    .local v12, "defaultRefreshRateInHbmHdr":I
    invoke-static {v2, v0}, Lcom/android/server/display/config/RefreshRateData;->loadDefaultRefreshRateInHbmSunlight(Lcom/android/server/display/config/RefreshRateConfigs;Landroid/content/res/Resources;)I

    move-result v13

    .line 110
    .local v13, "defaultRefreshRateInHbmSunlight":I
    if-nez v2, :cond_1f

    move-object v3, v1

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Lcom/android/server/display/config/RefreshRateConfigs;->getLowPowerSupportedModes()Lcom/android/server/display/config/NonNegativeFloatToFloatMap;

    move-result-object v3

    :goto_23
    move-object v14, v3

    .line 111
    .local v14, "lowPowerModes":Lcom/android/server/display/config/NonNegativeFloatToFloatMap;
    invoke-static {v14}, Lcom/android/server/display/config/SupportedModeData;->load(Lcom/android/server/display/config/NonNegativeFloatToFloatMap;)Ljava/util/List;

    move-result-object v15

    .line 113
    .local v15, "lowPowerSupportedModes":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/display/config/SupportedModeData;>;"
    if-nez v2, :cond_2c

    move-object v3, v1

    goto :goto_30

    .line 114
    :cond_2c
    invoke-virtual {v2}, Lcom/android/server/display/config/RefreshRateConfigs;->getLowerBlockingZoneConfigs()Lcom/android/server/display/config/BlockingZoneConfig;

    move-result-object v3

    :goto_30
    move-object/from16 v16, v3

    .line 116
    .local v16, "lowerZoneConfig":Lcom/android/server/display/config/BlockingZoneConfig;
    if-nez v16, :cond_35

    goto :goto_39

    :cond_35
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/display/config/BlockingZoneConfig;->getSupportedModes()Lcom/android/server/display/config/NonNegativeFloatToFloatMap;

    move-result-object v1

    .line 117
    .local v1, "lowerZoneModes":Lcom/android/server/display/config/NonNegativeFloatToFloatMap;
    :goto_39
    invoke-static {v1}, Lcom/android/server/display/config/SupportedModeData;->load(Lcom/android/server/display/config/NonNegativeFloatToFloatMap;)Ljava/util/List;

    move-result-object v17

    .line 119
    .local v17, "lowLightSupportedModes":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/display/config/SupportedModeData;>;"
    new-instance v18, Lcom/android/server/display/config/RefreshRateData;

    move-object/from16 v3, v18

    move v4, v10

    move v5, v11

    move v6, v12

    move v7, v13

    move-object v8, v15

    move-object/from16 v9, v17

    invoke-direct/range {v3 .. v9}, Lcom/android/server/display/config/RefreshRateData;-><init>(IIIILjava/util/List;Ljava/util/List;)V

    return-object v18
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RefreshRateData {defaultRefreshRate: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/config/RefreshRateData;->defaultRefreshRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", defaultPeakRefreshRate: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/config/RefreshRateData;->defaultPeakRefreshRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", defaultRefreshRateInHbmHdr: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/config/RefreshRateData;->defaultRefreshRateInHbmHdr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", defaultRefreshRateInHbmSunlight: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/config/RefreshRateData;->defaultRefreshRateInHbmSunlight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lowPowerSupportedModes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/config/RefreshRateData;->lowPowerSupportedModes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lowLightBlockingZoneSupportedModes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/config/RefreshRateData;->lowLightBlockingZoneSupportedModes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
