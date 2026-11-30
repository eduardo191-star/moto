.class public abstract Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/SurfaceControlReflector;
.super Ljava/lang/Object;
.source "SurfaceControlReflector.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "com.motorola.server.enterprise.customization.brightness.gateway.reflection.SurfaceControlReflector"

.field private static final mClass:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 13
    const-class v0, Landroid/view/SurfaceControl;

    sput-object v0, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/SurfaceControlReflector;->mClass:Ljava/lang/Class;

    return-void
.end method

.method public static getMotoGammaRValue()F
    .registers 4

    .line 17
    const-string v0, "MOTO_GAMMA_R"

    .line 19
    :try_start_2
    sget-object v1, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/SurfaceControlReflector;->mClass:Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_14

    return v0

    .line 21
    :catch_14
    sget-object v1, Lcom/motorola/server/enterprise/customization/brightness/gateway/reflection/SurfaceControlReflector;->TAG:Ljava/lang/String;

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

    const/4 v0, 0x0

    return v0
.end method
