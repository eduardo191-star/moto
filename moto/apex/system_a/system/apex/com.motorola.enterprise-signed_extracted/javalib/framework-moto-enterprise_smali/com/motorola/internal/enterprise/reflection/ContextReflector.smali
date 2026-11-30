.class public Lcom/motorola/internal/enterprise/reflection/ContextReflector;
.super Ljava/lang/Object;
.source "ContextReflector.java"


# static fields
.field private static final blacklist mClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 11
    const-class v0, Landroid/content/Context;

    sput-object v0, Lcom/motorola/internal/enterprise/reflection/ContextReflector;->mClass:Ljava/lang/Class;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getMotoDevicePolicyAdapterServiceName()Ljava/lang/String;
    .registers 2

    .line 33
    :try_start_0
    const-string v0, "MOTO_DEVICE_POLICY_ADAPTER_SERVICE"

    .line 34
    sget-object v1, Lcom/motorola/internal/enterprise/reflection/ContextReflector;->mClass:Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    .line 36
    :catch_10
    const-string v0, ""

    return-object v0
.end method

.method public static blacklist getMotoDevicePolicyManagerServiceName()Ljava/lang/String;
    .registers 2

    .line 15
    :try_start_0
    const-string v0, "MOTO_DEVICE_POLICY_MANAGER_SERVICE"

    .line 16
    sget-object v1, Lcom/motorola/internal/enterprise/reflection/ContextReflector;->mClass:Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    .line 18
    :catch_10
    const-string v0, ""

    return-object v0
.end method

.method public static blacklist getMotoEnterpriseLicenseServiceName()Ljava/lang/String;
    .registers 2

    .line 24
    :try_start_0
    const-string v0, "MOTO_ENTERPRISE_LICENSE_SERVICE"

    .line 25
    sget-object v1, Lcom/motorola/internal/enterprise/reflection/ContextReflector;->mClass:Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    .line 27
    :catch_10
    const-string v0, ""

    return-object v0
.end method
