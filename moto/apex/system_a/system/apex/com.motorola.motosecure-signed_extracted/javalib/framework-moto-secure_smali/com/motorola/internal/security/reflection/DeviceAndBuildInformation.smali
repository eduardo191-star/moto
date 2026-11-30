.class public Lcom/motorola/internal/security/reflection/DeviceAndBuildInformation;
.super Ljava/lang/Object;
.source "DeviceAndBuildInformation.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist isDebuggable()Z
    .registers 2

    .line 13
    :try_start_0
    const-class v0, Landroid/os/Build;

    const-string v1, "IS_DEBUGGABLE"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    return v0

    :catch_14
    const/4 v0, 0x0

    return v0
.end method
