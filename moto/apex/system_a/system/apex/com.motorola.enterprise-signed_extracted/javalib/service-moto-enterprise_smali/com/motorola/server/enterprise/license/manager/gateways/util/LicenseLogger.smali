.class public abstract Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;
.super Ljava/lang/Object;
.source "LicenseLogger.java"


# static fields
.field public static final DEBUG_LOG:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->DEBUG_LOG:Z

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .registers 2

    .line 28
    sget-boolean v0, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 29
    const-string v0, "EnterpriseLicense"

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .registers 2

    .line 20
    const-string v0, "EnterpriseLicense"

    invoke-static {v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 24
    const-string v0, "EnterpriseLicense"

    invoke-static {v0, p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static i(Ljava/lang/String;)V
    .registers 2

    .line 16
    const-string v0, "EnterpriseLicense"

    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
