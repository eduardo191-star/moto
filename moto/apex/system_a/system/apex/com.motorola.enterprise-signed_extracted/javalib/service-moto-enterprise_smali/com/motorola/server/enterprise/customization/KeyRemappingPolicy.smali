.class public Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;
.super Ljava/lang/Object;
.source "KeyRemappingPolicy.java"


# static fields
.field private static final CLASS_TAG:Ljava/lang/String;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mPackageManager:Landroid/content/pm/PackageManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - KeyRemappingPolicy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V
    .registers 4

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 61
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 63
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private broadcastAction(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;I)V
    .registers 6

    .line 375
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 376
    invoke-virtual {p0, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 377
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 381
    :try_start_b
    invoke-static {p4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p3, p0, v0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_12} :catch_13

    goto :goto_39

    .line 383
    :catch_13
    sget-object p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not send Broadcast. Action: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "Package Name: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "User Id: "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_39
    return-void
.end method

.method private static enforceMyKeySupport(Landroid/content/Context;)V
    .registers 2

    .line 582
    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isRedKeySupported(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isMyKeySupported(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isQuickButtonSupported(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_1b

    .line 583
    :cond_13
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Device does not have support for myKey."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    :goto_1b
    return-void
.end method

.method private static enforceSideKeySupport(Landroid/content/Context;)V
    .registers 2

    .line 576
    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isSideKeySupported(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 577
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Device does not have support for side key."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getContext()Landroid/content/Context;
    .registers 2

    .line 509
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_9

    goto :goto_b

    .line 510
    :cond_9
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    :goto_b
    return-object v0
.end method

.method private getContextualizedLaunchIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 2

    .line 514
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private getSelectedContext(I)Landroid/content/Context;
    .registers 8

    .line 518
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    .line 519
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 521
    const-string v3, "Invalid context"

    const/4 v4, 0x0

    if-eqz p1, :cond_22

    const/4 v5, 0x1

    if-eq p1, v5, :cond_17

    const/4 v5, 0x2

    if-eq p1, v5, :cond_22

    .line 531
    :try_start_11
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e

    .line 528
    :cond_17
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    goto :goto_2e

    .line 524
    :cond_22
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 525
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p1, p0, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_2e} :catch_32
    .catchall {:try_start_11 .. :try_end_2e} :catchall_3b

    .line 536
    :goto_2e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    .line 534
    :catch_32
    :try_start_32
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_3b

    .line 536
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    :catchall_3b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 644
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isAppInstalled(Ljava/lang/String;)Z
    .registers 6

    .line 496
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 498
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    const/high16 v2, 0x400000

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-boolean p0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_e} :catch_14
    .catchall {:try_start_4 .. :try_end_e} :catchall_12

    .line 504
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_12
    move-exception p0

    goto :goto_2f

    .line 501
    :catch_14
    :try_start_14
    sget-object p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Package not found: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2a
    .catchall {:try_start_14 .. :try_end_2a} :catchall_12

    .line 504
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_2f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 505
    throw p0
.end method

.method private static isMyKeySupported(Landroid/content/Context;)Z
    .registers 4

    .line 615
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x11102bd

    .line 616
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    .line 617
    sget-object v0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMyKeySupported: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private static isQuickButtonSupported(Landroid/content/Context;)Z
    .registers 4

    .line 622
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x1110206

    .line 623
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    .line 624
    sget-object v0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isQuickButtonSupported: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private static isRedKeySupported(Landroid/content/Context;)Z
    .registers 4

    .line 608
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x1110207

    .line 609
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    .line 610
    sget-object v0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isRedKeySupported: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private static isSideKeySupported(Landroid/content/Context;)Z
    .registers 4

    .line 594
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0089

    .line 595
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-nez p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    .line 599
    :goto_10
    sget-object v0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSideKeySupported: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public static isSpecialKeySupported(ILandroid/content/Context;)Z
    .registers 3

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    if-eq p0, v0, :cond_17

    const/4 v0, 0x2

    if-eq p0, v0, :cond_12

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 351
    :cond_d
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isQuickButtonSupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 349
    :cond_12
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isMyKeySupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 347
    :cond_17
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isRedKeySupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 345
    :cond_1c
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isSideKeySupported(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private launchApp(Ljava/lang/String;Landroid/content/Context;I)V
    .registers 5

    .line 359
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 360
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    goto :goto_15

    .line 362
    :cond_11
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->getContextualizedLaunchIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    :goto_15
    if-eqz p0, :cond_29

    .line 367
    :try_start_17
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_1e
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_1e} :catch_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_1e} :catch_1f

    goto :goto_29

    :catch_1f
    move-exception p0

    .line 369
    sget-object p1, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    :goto_29
    return-void
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 629
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 630
    sget-object p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->CLASS_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private setLongPressGlobalPropertyValue(I)V
    .registers 5

    .line 634
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 636
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "power_button_long_press"

    invoke-static {p0, v2, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_13

    .line 639
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_13
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 640
    throw p0
.end method


# virtual methods
.method public doAction(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 8

    .line 311
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 313
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 314
    invoke-direct {p0, p4}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->getSelectedContext(I)Landroid/content/Context;

    move-result-object v0

    .line 317
    :cond_10
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    if-eqz p1, :cond_36

    const/4 p4, 0x1

    if-eq p1, p4, :cond_2e

    const/4 p4, 0x2

    if-eq p1, p4, :cond_26

    .line 330
    :try_start_1c
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "doAction called with unrecognized behavior"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3d

    :catchall_24
    move-exception p0

    goto :goto_41

    .line 324
    :cond_26
    invoke-virtual {v0}, Landroid/content/Context;->getUserId()I

    move-result p1

    invoke-direct {p0, p2, p3, v0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->broadcastAction(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;I)V

    goto :goto_3d

    .line 321
    :cond_2e
    invoke-virtual {v0}, Landroid/content/Context;->getUserId()I

    move-result p1

    invoke-direct {p0, p2, v0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->launchApp(Ljava/lang/String;Landroid/content/Context;I)V

    goto :goto_3d

    .line 327
    :cond_36
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "doAction called with NONE behavior. Nothing to do"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3d
    .catchall {:try_start_1c .. :try_end_3d} :catchall_24

    .line 333
    :goto_3d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_41
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 334
    throw p0
.end method

.method public isDoublePressPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 4

    .line 390
    iget p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    const/4 v1, 0x2

    if-eq p0, v1, :cond_9

    goto :goto_23

    .line 396
    :cond_9
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrAction:Ljava/lang/String;

    .line 397
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    return v0

    .line 392
    :cond_1a
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    return v0

    :cond_23
    :goto_23
    const/4 p0, 0x0

    return p0
.end method

.method public isDoublePressRedKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 5

    .line 475
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    const/4 v2, 0x2

    if-eq v0, v2, :cond_9

    goto :goto_23

    .line 481
    :cond_9
    iget-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyAction:Ljava/lang/String;

    .line 482
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    return v1

    .line 477
    :cond_1a
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    return v1

    :cond_23
    :goto_23
    const/4 p0, 0x0

    return p0
.end method

.method public isLongPressPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 5

    .line 406
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_28

    const/4 v2, 0x2

    if-eq v0, v2, :cond_17

    const/4 p0, 0x3

    if-eq v0, p0, :cond_c

    goto :goto_31

    .line 417
    :cond_c
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrCustomAction:Ljava/lang/String;

    const-string p1, "UNDEFINED"

    .line 418
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_31

    return v1

    .line 412
    :cond_17
    iget-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_31

    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrAction:Ljava/lang/String;

    .line 413
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_31

    return v1

    .line 408
    :cond_28
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_31

    return v1

    :cond_31
    :goto_31
    const/4 p0, 0x0

    return p0
.end method

.method public isLongPressRedKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 5

    .line 459
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    const/4 v2, 0x2

    if-eq v0, v2, :cond_9

    goto :goto_23

    .line 465
    :cond_9
    iget-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyAction:Ljava/lang/String;

    .line 466
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    return v1

    .line 461
    :cond_1a
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    return v1

    :cond_23
    :goto_23
    const/4 p0, 0x0

    return p0
.end method

.method public isRedKeyDisabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 4

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isRedKeyDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 492
    iget-boolean p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    return p0
.end method

.method public isSideKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 5

    .line 427
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    const/4 v2, 0x2

    if-eq v0, v2, :cond_9

    goto :goto_23

    .line 433
    :cond_9
    iget-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyAction:Ljava/lang/String;

    .line 434
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    return v1

    .line 429
    :cond_1a
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isAppInstalled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    return v1

    :cond_23
    :goto_23
    const/4 p0, 0x0

    return p0
.end method

.method public isSinglePressRedKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 4

    .line 443
    iget p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    const/4 v1, 0x2

    if-eq p0, v1, :cond_9

    goto :goto_23

    .line 449
    :cond_9
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyAction:Ljava/lang/String;

    .line 450
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    return v0

    .line 445
    :cond_1a
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_23

    return v0

    :cond_23
    :goto_23
    const/4 p0, 0x0

    return p0
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 9

    .line 546
    :try_start_0
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    if-eqz v0, :cond_12

    .line 547
    const-string v3, ""

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseDoublePressPowerBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_12

    :catch_10
    move-exception p0

    goto :goto_5e

    .line 550
    :cond_12
    :goto_12
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    if-eqz v0, :cond_21

    .line 551
    const-string v3, ""

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseLongPressPowerBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 554
    :cond_21
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    if-eqz v0, :cond_30

    .line 555
    const-string v3, ""

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseSideKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 558
    :cond_30
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    if-eqz v0, :cond_3f

    .line 559
    const-string v3, ""

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseSinglePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 562
    :cond_3f
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    if-eqz v0, :cond_4e

    .line 563
    const-string v3, ""

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseLongPressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 566
    :cond_4e
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    if-eqz v0, :cond_65

    .line 567
    const-string v3, ""

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseDoublePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5d} :catch_10

    goto :goto_65

    .line 571
    :goto_5e
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Cannot reset key device remapping"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_65
    :goto_65
    return-void
.end method

.method public setEnterpriseDoublePressPowerBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnterpriseDoublePressPowerBehavior: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    if-ltz p1, :cond_67

    const/4 v0, 0x2

    if-gt p1, v0, :cond_67

    .line 75
    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    if-ne p1, v0, :cond_4b

    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrContext:I

    if-ne p4, v0, :cond_4b

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    .line 77
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrAction:Ljava/lang/String;

    .line 78
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 79
    const-string p1, "New configuration is equal to saved configuration"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 83
    :cond_4b
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 85
    iput p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrContext:I

    .line 89
    :cond_55
    :try_start_55
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseDoubleTapPowerGesture(I)V
    :try_end_58
    .catch Ljava/lang/SecurityException; {:try_start_55 .. :try_end_58} :catch_5f

    .line 95
    iput p1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    .line 96
    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    .line 97
    iput-object p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrAction:Ljava/lang/String;

    return-void

    .line 91
    :catch_5f
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Security Exception: Cannot write to SecureDeviceSettings"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 72
    :cond_67
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid double press power key behavior state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setEnterpriseDoublePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnterpriseDoublePressRedKeyBehavior: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 244
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->enforceMyKeySupport(Landroid/content/Context;)V

    if-ltz p1, :cond_5b

    const/4 v0, 0x2

    if-gt p1, v0, :cond_5b

    .line 250
    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    if-ne p1, v0, :cond_4a

    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyContext:I

    if-ne p4, v0, :cond_4a

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    .line 252
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyAction:Ljava/lang/String;

    .line 253
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 254
    const-string p1, "New configuration is equal to saved configuration"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 258
    :cond_4a
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result p0

    if-eqz p0, :cond_54

    .line 260
    iput p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyContext:I

    .line 263
    :cond_54
    iput p1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    .line 264
    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    .line 265
    iput-object p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyAction:Ljava/lang/String;

    return-void

    .line 247
    :cond_5b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid double press red key behavior state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setEnterpriseDoubleTapPowerGesture(I)V
    .registers 8

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnterpriseDoubletapPowerGesture("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 271
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_20

    return-void

    .line 275
    :cond_20
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x1

    if-eqz p1, :cond_3f

    .line 279
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "camera_double_tap_power_gesture_disabled"

    invoke-static {v3, v4, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 282
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 283
    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getKeyRemappingSecurePropertyName()Ljava/lang/String;

    move-result-object v3

    .line 284
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v5, ""

    invoke-virtual {v4, v3, v5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSecureSettingString(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :cond_3f
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    if-eqz p1, :cond_44

    goto :goto_45

    :cond_44
    const/4 v2, 0x0

    :goto_45
    const-string p1, "enterprise_double_tap_power_setting"

    invoke-virtual {p0, p1, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSecureSettingInt(Ljava/lang/String;I)V

    .line 294
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public setEnterpriseLongPressPowerBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnterpriseLongPressPowerBehavior: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 105
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_2f

    return-void

    :cond_2f
    if-ltz p1, :cond_80

    const/4 v0, 0x3

    if-gt p1, v0, :cond_80

    .line 113
    iget v1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    if-ne p1, v1, :cond_52

    iget v1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrContext:I

    if-ne p4, v1, :cond_52

    iget-object v1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    .line 115
    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    iget-object v1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrAction:Ljava/lang/String;

    .line 116
    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    .line 117
    const-string p1, "New configuration is equal to saved configuration"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 121
    :cond_52
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 123
    iput p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrContext:I

    .line 126
    :cond_5c
    iput p1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    .line 127
    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    .line 128
    iput-object p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrAction:Ljava/lang/String;

    if-ne p1, v0, :cond_67

    .line 131
    iput-object p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrCustomAction:Ljava/lang/String;

    goto :goto_6b

    .line 133
    :cond_67
    const-string p2, "UNDEFINED"

    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrCustomAction:Ljava/lang/String;

    :goto_6b
    if-eqz p1, :cond_6f

    const/4 p1, 0x6

    goto :goto_7c

    .line 139
    :cond_6f
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x10e00d1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 137
    :goto_7c
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setLongPressGlobalPropertyValue(I)V

    return-void

    .line 110
    :cond_80
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid long press power key behavior state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setEnterpriseLongPressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnterpriseLongPressRedKeyBehavior: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 215
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->enforceMyKeySupport(Landroid/content/Context;)V

    if-ltz p1, :cond_5b

    const/4 v0, 0x2

    if-gt p1, v0, :cond_5b

    .line 221
    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    if-ne p1, v0, :cond_4a

    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyContext:I

    if-ne p4, v0, :cond_4a

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    .line 223
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyAction:Ljava/lang/String;

    .line 224
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 225
    const-string p1, "New configuration is equal to saved configuration"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 229
    :cond_4a
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result p0

    if-eqz p0, :cond_54

    .line 231
    iput p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyContext:I

    .line 234
    :cond_54
    iput p1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    .line 235
    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    .line 236
    iput-object p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyAction:Ljava/lang/String;

    return-void

    .line 218
    :cond_5b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid long press red key behavior state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setEnterpriseSideKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 146
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->enforceSideKeySupport(Landroid/content/Context;)V

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnterpriseSideKeyBehavior: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    if-ltz p1, :cond_61

    const/4 v0, 0x2

    if-gt p1, v0, :cond_61

    .line 155
    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    if-ne p1, v0, :cond_50

    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyContext:I

    if-ne p4, v0, :cond_50

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    .line 157
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyAction:Ljava/lang/String;

    .line 158
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    .line 159
    const-string p1, "New configuration is equal to saved configuration"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 163
    :cond_50
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result p0

    if-eqz p0, :cond_5a

    .line 165
    iput p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyContext:I

    .line 168
    :cond_5a
    iput p1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    .line 169
    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    .line 170
    iput-object p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyAction:Ljava/lang/String;

    return-void

    .line 152
    :cond_61
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid side key behavior state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setEnterpriseSinglePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEnterpriseSinglePressRedKeyBehavior: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 178
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->enforceMyKeySupport(Landroid/content/Context;)V

    if-ltz p1, :cond_71

    const/4 v0, 0x2

    if-gt p1, v0, :cond_71

    .line 184
    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    if-ne p1, v0, :cond_4a

    iget v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyContext:I

    if-ne p4, v0, :cond_4a

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    .line 186
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyAction:Ljava/lang/String;

    .line 187
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 188
    const-string p1, "New configuration is equal to saved configuration"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 192
    :cond_4a
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 194
    iput p4, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyContext:I

    .line 197
    :cond_54
    iput p1, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    .line 198
    iput-object p2, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    .line 199
    iput-object p3, p5, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyAction:Ljava/lang/String;

    .line 201
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 204
    :try_start_5e
    const-string p3, "com.motorola.mykey"

    const-string p4, "com.motorola.enterprise.RED_KEY_POLICY_CHANGE"

    iget-object p5, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-direct {p0, p3, p4, p5, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->broadcastAction(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;I)V
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_6c

    .line 206
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_6c
    move-exception p0

    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 207
    throw p0

    .line 181
    :cond_71
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid short press red key behavior state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setRedKeyDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setRedKeyDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 300
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->enforceMyKeySupport(Landroid/content/Context;)V

    .line 302
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    if-ne v0, p1, :cond_23

    .line 303
    const-string p1, "setRedKeyDisabled new value is equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 307
    :cond_23
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    return-void
.end method
