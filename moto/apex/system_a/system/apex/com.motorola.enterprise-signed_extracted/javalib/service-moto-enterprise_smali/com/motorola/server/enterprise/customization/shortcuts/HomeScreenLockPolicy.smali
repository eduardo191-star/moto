.class public Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;
.super Ljava/lang/Object;
.source "HomeScreenLockPolicy.java"


# instance fields
.field mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;->mContext:Landroid/content/Context;

    .line 25
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 47
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 48
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    const/4 v0, 0x0

    .line 43
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;->setHomeScreenLock(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setHomeScreenLock(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 29
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getHomeScreenLockState()Z

    move-result v0

    if-ne v0, p1, :cond_c

    .line 30
    const-string p1, "setHomeScreenLock call with value equal to saved value"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 35
    :cond_c
    :try_start_c
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setHomeScreenLock(Z)V

    .line 36
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setHomeScreenLockState(Z)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_14} :catch_15

    goto :goto_1d

    :catch_15
    move-exception p0

    .line 38
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p2, "HomeScreenLock exception: "

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1d
    return-void
.end method
