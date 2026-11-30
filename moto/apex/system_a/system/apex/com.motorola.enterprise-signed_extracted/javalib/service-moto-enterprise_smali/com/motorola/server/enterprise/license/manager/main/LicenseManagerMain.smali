.class public Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;
.super Ljava/lang/Object;
.source "LicenseManagerMain.java"


# static fields
.field private static INSTANCE:Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;


# instance fields
.field private final enforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;)V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;->enforcer:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

    return-void
.end method

.method public static declared-synchronized init(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;)Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;
    .registers 3

    const-class v0, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;

    monitor-enter v0

    .line 15
    :try_start_3
    sget-object v1, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;->INSTANCE:Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;

    if-nez v1, :cond_11

    .line 16
    new-instance v1, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;

    invoke-direct {v1, p0}, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;-><init>(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;)V

    sput-object v1, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;->INSTANCE:Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    .line 17
    :cond_11
    :goto_11
    sget-object p0, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;->INSTANCE:Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0

    throw p0
.end method
