.class public Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;
.super Ljava/lang/Object;
.source "RecentAppsImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->mContext:Landroid/content/Context;

    .line 26
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private toggleRecentAppsInMotoSettings(I)V
    .registers 5

    .line 53
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 57
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisableRecentAppsPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 59
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 61
    :try_start_11
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_1a

    .line 63
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1a
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 64
    throw p0
.end method

.method private toggleRecentAppsInStatusBarManager(I)V
    .registers 5

    .line 42
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 44
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->mContext:Landroid/content/Context;

    const-string v2, "statusbar"

    .line 45
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/StatusBarManager;

    .line 46
    invoke-virtual {p0, p1}, Landroid/app/StatusBarManager;->disable(I)V
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_15

    .line 48
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_15
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 49
    throw p0
.end method


# virtual methods
.method public hideRecents()V
    .registers 2

    const/high16 v0, 0x1000000

    .line 37
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->toggleRecentAppsInStatusBarManager(I)V

    const/4 v0, 0x1

    .line 38
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->toggleRecentAppsInMotoSettings(I)V

    return-void
.end method

.method public showRecents()V
    .registers 2

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->toggleRecentAppsInStatusBarManager(I)V

    .line 32
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;->toggleRecentAppsInMotoSettings(I)V

    return-void
.end method
