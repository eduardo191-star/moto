.class public Landroid/net/connectivity/com/android/server/connectivity/wear/CompanionDeviceManagerProxyService;
.super Landroid/net/wear/ICompanionDeviceManagerProxy$Stub;
.source "CompanionDeviceManagerProxyService.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Landroid/net/wear/ICompanionDeviceManagerProxy$Stub;-><init>()V

    .line 41
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/wear/CompanionDeviceManagerProxyService;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getAllAssociations()Ljava/util/List;
    .registers 4

    .line 50
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/wear/CompanionDeviceManagerProxyService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 51
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 53
    :try_start_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/wear/CompanionDeviceManagerProxyService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/companion/CompanionDeviceManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/companion/CompanionDeviceManager;

    .line 55
    invoke-virtual {p0}, Landroid/companion/CompanionDeviceManager;->getAllAssociations()Ljava/util/List;

    move-result-object p0
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_1b

    .line 57
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_1b
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 58
    throw p0
.end method
