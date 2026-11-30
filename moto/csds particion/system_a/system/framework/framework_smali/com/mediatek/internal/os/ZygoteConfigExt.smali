.class public Lcom/mediatek/internal/os/ZygoteConfigExt;
.super Ljava/lang/Object;
.source "ZygoteConfigExt.java"


# static fields
.field public static blacklist DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy; = null

.field public static blacklist DYNAMIC_POLICY:I = 0x0

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "app32_boost"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 21
    invoke-static {}, Lcom/mediatek/internal/os/PolicySelector;->get()Lcom/mediatek/internal/os/AppDispatchPolicy;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    .line 26
    invoke-static {}, Lcom/mediatek/internal/os/PolicySelector;->getDyn()I

    move-result v0

    sput v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DYNAMIC_POLICY:I

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist checkPolicy(Ljava/lang/String;)Z
    .registers 4
    .param p0, "packageName"    # Ljava/lang/String;

    .line 78
    const/4 v0, 0x0

    .line 80
    .local v0, "enableBoost":Z
    if-eqz p0, :cond_24

    .line 81
    sget-object v1, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    invoke-interface {v1, p0}, Lcom/mediatek/internal/os/AppDispatchPolicy;->checkPackageName(Ljava/lang/String;)Z

    move-result v0

    .line 83
    if-eqz v0, :cond_29

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "run "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "app32_boost"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 86
    :cond_24
    sget-boolean v1, Lcom/mediatek/internal/os/PolicySelector;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    if-eqz v1, :cond_29

    .line 87
    const/4 v0, 0x1

    .line 89
    :cond_29
    :goto_29
    return v0
.end method

.method public static blacklist isApp32BoostEnabled()Z
    .registers 1

    .line 34
    sget-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public static blacklist shouldAttemptApp32Boost(II)Z
    .registers 5
    .param p0, "zygotePolicyFlags"    # I
    .param p1, "runtimeFlags"    # I

    .line 45
    invoke-static {}, Lcom/mediatek/internal/os/ZygoteConfigExt;->isApp32BoostEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 46
    sget-boolean v0, Lcom/mediatek/internal/os/PolicySelector;->MTK_HBT_ON_64BIT_ONLY_CHIP:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_d

    .line 47
    return v2

    .line 49
    :cond_d
    sget-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    invoke-interface {v0, p0}, Lcom/mediatek/internal/os/AppDispatchPolicy;->checkZygotePolicy(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/mediatek/internal/os/ZygoteConfigExt;->DISPATCH_POLICY:Lcom/mediatek/internal/os/AppDispatchPolicy;

    .line 50
    invoke-interface {v0, p1}, Lcom/mediatek/internal/os/AppDispatchPolicy;->checkruntimeFlags(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    move v1, v2

    goto :goto_20

    :cond_1f
    nop

    .line 49
    :goto_20
    return v1

    .line 52
    :cond_21
    return v1
.end method

.method public static blacklist updateZygotePolicyFlags(Landroid/content/ContentResolver;I)I
    .registers 4
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "zygotePolicyFlags"    # I

    .line 63
    invoke-static {}, Lcom/mediatek/internal/os/ZygoteConfigExt;->isApp32BoostEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 64
    const-string v0, "app32_boost"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_12

    .line 65
    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    .line 68
    :cond_12
    return p1
.end method
