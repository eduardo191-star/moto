.class public Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;
.super Ljava/lang/Object;
.source "BrightnessSettings.java"


# static fields
.field private static final DEBUG_LOG:Z

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final ADAPTIVE_DEFAULT_BRIGHTNESS:I

.field private final mContext:Landroid/content/Context;

.field mResolver:Landroid/content/ContentResolver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->DEBUG_LOG:Z

    .line 26
    const-class v0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    .line 23
    iput v0, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->ADAPTIVE_DEFAULT_BRIGHTNESS:I

    .line 32
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->mContext:Landroid/content/Context;

    .line 33
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->mResolver:Landroid/content/ContentResolver;

    return-void
.end method

.method private convertGammaToLinearFloat(IFFI)F
    .registers 11

    .line 101
    invoke-static {}, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/SurfaceControlReflector;->getMotoGammaRValue()F

    move-result p0

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-lez v1, :cond_a

    goto :goto_c

    :cond_a
    const/high16 p0, 0x3fc00000    # 1.5f

    :goto_c
    const v1, 0x477fff00    # 65535.0f

    int-to-float v2, p1

    .line 103
    invoke-static {v0, v1, v2}, Landroid/util/MathUtils;->norm(FFF)F

    move-result v1

    .line 106
    invoke-static {}, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/BrightnessInfoReflector;->getHighBrightnessPolicyLegacyValue()I

    move-result v2

    if-ne p4, v2, :cond_23

    .line 107
    invoke-static {v1, p0}, Landroid/util/MathUtils;->pow(FF)F

    move-result v0

    .line 108
    invoke-static {p2, p3, v0}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v2

    goto :goto_27

    .line 110
    :cond_23
    invoke-static {p2, p3, v1}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v2

    .line 113
    :goto_27
    sget-boolean v3, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->DEBUG_LOG:Z

    if-eqz v3, :cond_79

    .line 114
    sget-object v3, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "convertGammaToLinearFloat: r="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " val="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " min="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " max="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " normalizedVal="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " normalizedRet="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, " hbmPolicy="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " result="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_79
    return v2
.end method

.method private putIntWithPrivilege(Ljava/lang/String;I)V
    .registers 5

    .line 82
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 83
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->mResolver:Landroid/content/ContentResolver;

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 84
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private setBrightnessLevel(I)V
    .registers 9

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 59
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getDisplayId()I

    move-result v1

    const v2, 0xffff

    mul-int/2addr p1, v2

    int-to-double v2, p1

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    .line 60
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    .line 62
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 64
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Display;->getBrightnessInfo()Landroid/hardware/display/BrightnessInfo;

    move-result-object v4

    .line 65
    iget v5, v4, Landroid/hardware/display/BrightnessInfo;->brightnessMinimum:F

    .line 66
    iget v6, v4, Landroid/hardware/display/BrightnessInfo;->brightnessMaximum:F

    .line 67
    invoke-static {v4}, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/BrightnessInfoReflector;->getHighBrightnessPolicyValue(Landroid/hardware/display/BrightnessInfo;)I

    move-result v4

    .line 70
    invoke-direct {p0, p1, v5, v6, v4}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->convertGammaToLinearFloat(IFFI)F

    move-result p0

    .line 69
    invoke-static {p0, v6}, Landroid/util/MathUtils;->min(FF)F

    move-result p0

    .line 73
    invoke-virtual {v0, v1, p0}, Landroid/hardware/display/DisplayManager;->setBrightness(IF)V

    .line 74
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private setBrightnessMode(I)V
    .registers 3

    .line 78
    const-string v0, "screen_brightness_mode"

    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->putIntWithPrivilege(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public setBrightnessAutomatic(I)V
    .registers 3

    const/16 v0, 0xa

    .line 42
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessLevel(I)V

    .line 43
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessMode(I)V

    return-void
.end method

.method public setBrightnessManual(II)V
    .registers 3

    .line 37
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessLevel(I)V

    .line 38
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessMode(I)V

    return-void
.end method

.method public setBrightnessUserDefined(II)V
    .registers 3

    .line 47
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessLevel(I)V

    .line 48
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessMode(I)V

    return-void
.end method
