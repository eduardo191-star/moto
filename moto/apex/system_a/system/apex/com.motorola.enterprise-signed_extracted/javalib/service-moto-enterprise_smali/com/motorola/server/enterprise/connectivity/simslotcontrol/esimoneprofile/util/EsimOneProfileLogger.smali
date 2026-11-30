.class public abstract Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;
.super Ljava/lang/Object;
.source "EsimOneProfileLogger.java"


# static fields
.field private static final DEBUG_LOG:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 13
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->DEBUG_LOG:Z

    return-void
.end method

.method public static logd(Ljava/lang/String;)V
    .registers 2

    .line 16
    sget-boolean v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 17
    const-string v0, "EsimOneProfilePolicy"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static logi(Ljava/lang/String;)V
    .registers 2

    .line 22
    const-string v0, "EsimOneProfilePolicy"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
