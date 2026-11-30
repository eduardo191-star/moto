.class public Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;
.super Ljava/lang/Object;
.source "DeviceAdminPolicy.java"


# static fields
.field private static final DEBUG_LOG:Z

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$misPackageNameUnderPolicy(Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->isPackageNameUnderPolicy(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetActiveAdmins(Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;[Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->setActiveAdmins([Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG_LOG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->DEBUG_LOG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 33
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->DEBUG_LOG:Z

    .line 34
    const-class v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 5

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 50
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mContext:Landroid/content/Context;

    .line 51
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 52
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 54
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 56
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result p2

    if-eqz p2, :cond_2e

    .line 57
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/a11n/Authorizer;->hasProfileOwner()Z

    move-result p2

    if-nez p2, :cond_24

    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isDeviceManaged()Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 58
    :cond_24
    sget-object p1, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Device is under managed context. Registering receiver."

    invoke-static {p1, p2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->registerBroadcastReceiver()V

    :cond_2e
    return-void
.end method

.method private enforce([Ljava/lang/String;)V
    .registers 4

    .line 120
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_7

    .line 121
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->registerBroadcastReceiver()V

    .line 124
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 125
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->setActiveAdmins([Ljava/lang/String;)V

    .line 126
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 128
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->setData([Ljava/lang/String;)V

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isPackageNameUnderPolicy(Ljava/lang/String;)Z
    .registers 5

    .line 185
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 186
    sget-object p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "isPackageNameUnderPolicy() -> app string is null. Returning false."

    invoke-static {p0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 190
    :cond_f
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    const-string v0, ","

    .line 191
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 193
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    .line 194
    sget-object v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPackageNameUnderPolicy() -> package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " under policy: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private registerBroadcastReceiver()V
    .registers 4

    .line 69
    new-instance v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy$1;-><init>(Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 95
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const/16 v1, 0x3e7

    .line 96
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 97
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 98
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 100
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private resolveDeviceAdminComponent(Ljava/util/List;)V
    .registers 6

    .line 164
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 165
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v0, :cond_4

    .line 166
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v2, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 167
    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isUidInManagedContext(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 169
    :try_start_20
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v3, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 173
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setActiveAdmin(Landroid/content/ComponentName;ZI)V

    .line 175
    sget-object v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "resolveDeviceAdminComponent() -> Component granted: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 175
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_51} :catch_52

    goto :goto_4

    :catch_52
    move-exception v0

    .line 178
    sget-object v1, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v2, "resolveDeviceAdminComponent() -> ERROR: "

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    :cond_5b
    return-void
.end method

.method private setActiveAdmins([Ljava/lang/String;)V
    .registers 2

    .line 146
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->traversePolicyDeviceAdminApps([Ljava/lang/String;)V

    return-void
.end method

.method private setData([Ljava/lang/String;)V
    .registers 3

    .line 138
    const-string v0, ","

    invoke-static {v0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 140
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 141
    iput-object p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    .line 142
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private traversePolicyDeviceAdminApps([Ljava/lang/String;)V
    .registers 7

    .line 150
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_28

    aget-object v3, p1, v2

    .line 151
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 152
    invoke-virtual {v4, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    const-string v3, "android.app.action.DEVICE_ADMIN_ENABLED"

    invoke-virtual {v4, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 157
    invoke-virtual {v3, v4, v1}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 159
    invoke-direct {p0, v3}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->resolveDeviceAdminComponent(Ljava/util/List;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_28
    return-void
.end method


# virtual methods
.method public isEnabled()Z
    .registers 4

    .line 201
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    .line 202
    sget-boolean v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->DEBUG_LOG:Z

    if-eqz v0, :cond_28

    .line 203
    sget-object v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isEnabled() -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    return p0
.end method

.method public isEnabledForComponent(Ljava/lang/String;I)Z
    .registers 3

    .line 209
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->isPackageNameUnderPolicy(Ljava/lang/String;)Z

    move-result p1

    .line 210
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0, p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isUidInManagedContext(I)Z

    move-result p0

    if-eqz p1, :cond_10

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public release()V
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 133
    const-string v1, ""

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    .line 134
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public set([Ljava/lang/String;)V
    .registers 5

    .line 105
    sget-object v0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "set() -> apps to be grant device admin: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    .line 106
    invoke-static {v2, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 105
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_23

    return-void

    :cond_23
    if-eqz p1, :cond_2d

    .line 112
    array-length v0, p1

    if-nez v0, :cond_29

    goto :goto_2d

    .line 115
    :cond_29
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->enforce([Ljava/lang/String;)V

    goto :goto_30

    .line 113
    :cond_2d
    :goto_2d
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->release()V

    :goto_30
    return-void
.end method
