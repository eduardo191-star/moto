.class public abstract Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/BrightnessInfoReflector;
.super Ljava/lang/Object;
.source "BrightnessInfoReflector.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "com.motorola.server.enterprise.customization.brightness.gateway.reflection.BrightnessInfoReflector"

.field private static final mClass:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 15
    const-class v0, Landroid/hardware/display/BrightnessInfo;

    sput-object v0, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/BrightnessInfoReflector;->mClass:Ljava/lang/Class;

    return-void
.end method

.method public static getHighBrightnessPolicyLegacyValue()I
    .registers 4

    .line 20
    const-string v0, "HIGH_BRIGHTNESS_POLICY_LEGACY"

    .line 22
    :try_start_2
    sget-object v1, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/BrightnessInfoReflector;->mClass:Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_14

    return v0

    .line 24
    :catch_14
    sget-object v1, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/BrightnessInfoReflector;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Field "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " not found"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    return v0
.end method

.method public static getHighBrightnessPolicyValue(Landroid/hardware/display/BrightnessInfo;)I
    .registers 4

    .line 30
    const-string v0, "highBrightnessPolicy"

    .line 32
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 33
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_14} :catch_15

    return p0

    .line 35
    :catch_15
    sget-object p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/BrightnessInfoReflector;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Field "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " not found"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method
