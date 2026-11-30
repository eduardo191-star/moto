.class public Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;
.super Ljava/lang/Object;
.source "PermissionMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDeviceFirstSdkInt()I
    .registers 1

    .line 278
    sget p0, Landroid/os/Build$VERSION;->DEVICE_INITIAL_SDK_INT:I

    return p0
.end method

.method public getUidsAllowedOnRestrictedNetworks(Landroid/content/Context;)Ljava/util/Set;
    .registers 2

    .line 285
    invoke-static {p1}, Landroid/net/ConnectivitySettingsManager;->getUidsAllowedOnRestrictedNetworks(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public isAccessLocalNetworkPermissionEnabled()Z
    .registers 1

    .line 363
    invoke-static {}, Landroid/net/connectivity/android/permission/flags/Flags;->accessLocalNetworkPermissionEnabled()Z

    move-result p0

    return p0
.end method

.method public isFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 310
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isLnpDeveloperOptInEnabled()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isOptedInToLocalNetworkRestrictions(I)Z
    .registers 4

    .line 302
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_11

    const-wide/32 v0, 0x15c39559

    .line 303
    invoke-static {v0, v1, p1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result p0

    if-eqz p0, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public logPermissionChangeListenerLatency(I)V
    .registers 2

    const/16 p0, 0x472

    .line 318
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write(II)V

    return-void
.end method

.method public registerBpfMap(Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/List;)V
    .registers 7

    .line 337
    const-class v0, Lcom/android/server/permission/PermissionManagerLocal;

    .line 338
    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/permission/PermissionManagerLocal;

    .line 340
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1, p4}, Lcom/android/server/permission/PermissionManagerLocal;->registerBpfMap(Lcom/android/server/permission/PermissionBpfMap;Ljava/util/List;)V

    return-void
.end method

.method public registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .registers 5

    .line 293
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2, p3, p4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method
