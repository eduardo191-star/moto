.class public Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;
.super Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;
.source "WifiBlockListPolicy.java"


# static fields
.field private static final DEFAULT_LIST:Ljava/util/List;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private final mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

.field private final mWifiBlockListObserver:Landroid/database/ContentObserver;


# direct methods
.method static bridge synthetic -$$Nest$mhandlePackageAdded(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->handlePackageAdded(Landroid/content/Intent;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->DEFAULT_LIST:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 240
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;

    invoke-direct {p1, p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;-><init>(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 61
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 63
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 65
    const-class p1, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {p1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/pm/UserManagerInternal;

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 67
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$1;-><init>(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mWifiBlockListObserver:Landroid/database/ContentObserver;

    .line 77
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->isPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 78
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->wireBroadcastReceiver()V

    :cond_2d
    return-void
.end method

.method private applyPolicy(Ljava/lang/String;Landroid/os/UserHandle;I)V
    .registers 6

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WifiBlockListPolicy: applyPolicy: packageName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    const/4 v0, -0x1

    if-eq p3, v0, :cond_47

    .line 166
    const-string v0, "WifiBlockListPolicy: has valid UID"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/packagequerier/WifiBlockListPackageQuerier;->isLaunchableAsUser(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    .line 168
    invoke-static {v0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/packagequerier/WifiBlockListPackageQuerier;->hasNetworkPermissionAsUser(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_60

    .line 170
    const-string p1, "WifiBlockListPolicy: meets enterprise business logic!"

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 171
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 172
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v0, 0x1

    invoke-virtual {p0, p3, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setUidBlockedOnUnsecureNetworks(IZ)V

    .line 173
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_60

    .line 176
    :cond_47
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "WifiBlockListPolicypackageName: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not installed yet"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    :cond_60
    :goto_60
    return-void
.end method

.method private applyPolicy(Ljava/util/List;)V
    .registers 4

    .line 138
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 139
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->verifyCallerForGetUid(Ljava/lang/String;)V

    goto :goto_4

    .line 141
    :cond_14
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->resetPackagesNotInUse(Ljava/util/List;)V

    .line 142
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->wireBroadcastReceiver()V

    return-void
.end method

.method private enforce(ILjava/util/List;)V
    .registers 5

    .line 103
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->savePolicyValue(I)V

    .line 104
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 105
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->removeObserver()V

    .line 106
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->observePolicy()V

    .line 107
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->updateProvider(I)V

    .line 108
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 109
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->applyPolicy(Ljava/util/List;)V

    .line 110
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->savePolicyAppsList(Ljava/util/List;)V

    return-void
.end method

.method private getAppsToBeBlocked()Ljava/util/List;
    .registers 3

    .line 129
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionAppsToBeBlocked:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 130
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->DEFAULT_LIST:Ljava/util/List;

    return-object p0

    .line 132
    :cond_11
    new-instance v0, Ljava/util/ArrayList;

    .line 133
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionAppsToBeBlocked:Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private getUserHandle()Landroid/os/UserHandle;
    .registers 2

    .line 187
    const-string v0, "WifiBlockListPolicy: getUserHandle"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 189
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isDeviceInPO()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 190
    const-string v0, "WifiBlockListPolicy: device is in PO mode"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 191
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_26

    .line 193
    :cond_19
    const-string v0, "WifiBlockListPolicy: device is in DO mode"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 194
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p0

    :goto_26
    return-object p0
.end method

.method private handlePackageAdded(Landroid/content/Intent;)V
    .registers 3

    .line 262
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 263
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 265
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->isPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->isAppToBeBlocked(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 266
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->verifyCallerForGetUid(Ljava/lang/String;)V

    :cond_1a
    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 329
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isAppToBeBlocked(Ljava/lang/String;)Z
    .registers 5

    .line 271
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->getAppsToBeBlocked()Ljava/util/List;

    move-result-object v0

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WifiBlockListPolicy: isAppToBeBlocked: packageName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 273
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private resetPackagesNotInUse(Ljava/util/List;)V
    .registers 10

    .line 200
    const-string v0, "WifiBlockListPolicy: resetPackagesNotInUse"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 201
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->getAppsToBeBlocked()Ljava/util/List;

    move-result-object v0

    .line 202
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 203
    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 204
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v2

    .line 205
    array-length v3, v2

    const/4 v4, 0x0

    :goto_27
    if-ge v4, v3, :cond_d

    aget v5, v2, v4

    .line 206
    iget-object v6, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    .line 207
    invoke-static {v5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v7

    .line 206
    invoke-static {v6, v1, v7}, Lcom/motorola/server/enterprise/connectivity/packagequerier/WifiBlockListPackageQuerier;->getUIDFromPackageNameAsUser(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)I

    move-result v6

    .line 208
    invoke-static {v5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    invoke-direct {p0, v1, v5, v6}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->resetUid(Ljava/lang/String;Landroid/os/UserHandle;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    :cond_3f
    return-void
.end method

.method private resetUid(Ljava/lang/String;Landroid/os/UserHandle;I)V
    .registers 5

    const/4 v0, -0x1

    if-eq p3, v0, :cond_3f

    .line 216
    const-string v0, "WifiBlockListPolicy: has valid UID"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 217
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/packagequerier/WifiBlockListPackageQuerier;->isLaunchableAsUser(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    .line 219
    invoke-static {v0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/packagequerier/WifiBlockListPackageQuerier;->hasNetworkPermissionAsUser(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p2

    if-eqz p2, :cond_58

    .line 221
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "WifiBlockListPolicy: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " should be removed from the policy"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 222
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 223
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v0, 0x0

    invoke-virtual {p0, p3, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setUidBlockedOnUnsecureNetworks(IZ)V

    .line 224
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_58

    .line 227
    :cond_3f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "WifiBlockListPolicypackageName: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not installed yet"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    :cond_58
    :goto_58
    return-void
.end method

.method private savePolicyAppsList(Ljava/util/List;)V
    .registers 4

    if-eqz p1, :cond_15

    .line 297
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_15

    .line 298
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    const-string v1, ","

    invoke-static {v1, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionAppsToBeBlocked:Ljava/lang/String;

    goto :goto_1d

    .line 300
    :cond_15
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    const-string v0, ""

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionAppsToBeBlocked:Ljava/lang/String;

    .line 303
    :goto_1d
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private savePolicyValue(I)V
    .registers 3

    .line 291
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiBlocklistState:I

    .line 293
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private verifyCallerForGetUid(Ljava/lang/String;)V
    .registers 8

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WifiBlockListPolicy: verifyCallerForGetUid: packageName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isByod()Z

    move-result v0

    if-nez v0, :cond_3c

    .line 148
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v0

    .line 149
    array-length v1, v0

    const/4 v2, 0x0

    :goto_24
    if-ge v2, v1, :cond_49

    aget v3, v0, v2

    .line 150
    iget-object v4, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    .line 151
    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    .line 150
    invoke-static {v4, p1, v5}, Lcom/motorola/server/enterprise/connectivity/packagequerier/WifiBlockListPackageQuerier;->getUIDFromPackageNameAsUser(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)I

    move-result v4

    .line 152
    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-direct {p0, p1, v3, v4}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->applyPolicy(Ljava/lang/String;Landroid/os/UserHandle;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    .line 155
    :cond_3c
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-static {v1, p1, v0}, Lcom/motorola/server/enterprise/connectivity/packagequerier/WifiBlockListPackageQuerier;->getUIDFromPackageNameAsUser(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)I

    move-result v1

    .line 158
    invoke-direct {p0, p1, v0, v1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->applyPolicy(Ljava/lang/String;Landroid/os/UserHandle;I)V

    :cond_49
    return-void
.end method

.method private wireBroadcastReceiver()V
    .registers 7

    .line 232
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 233
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 234
    const-string v0, "package"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 236
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method isOldAndNewValuesSame(ILjava/util/List;)Z
    .registers 4

    .line 324
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiBlocklistState:I

    if-ne v0, p1, :cond_14

    .line 325
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->getAppsToBeBlocked()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method public isPolicyEnabled()Z
    .registers 2

    .line 99
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiBlocklistState:I

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result p0

    return p0
.end method

.method observePolicy()V
    .registers 4

    .line 115
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 116
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getWifiBlocklistGlobalPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 118
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 122
    :cond_d
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 124
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mWifiBlockListObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method removeObserver()V
    .registers 2

    .line 278
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mWifiBlockListObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method resetData()V
    .registers 3

    .line 283
    const-string v0, "WifiBlockListPolicy: cleanData"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 284
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->DEFAULT_LIST:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->applyPolicy(Ljava/util/List;)V

    const/4 v1, 0x3

    .line 285
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->savePolicyValue(I)V

    .line 286
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->savePolicyAppsList(Ljava/util/List;)V

    .line 287
    const-string v0, "com.motorola.enterprise.NETWORK_PROTECTION_WIFI_BLOCKLIST_CHANGE"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    return-void
.end method

.method public setPolicy(I[Ljava/lang/String;)V
    .registers 5

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WifiBlockListPolicy: setPolicy - policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 308
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 310
    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->isOldAndNewValuesSame(ILjava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 311
    const-string p1, "WifiBlockListPolicy: setPolicy: new values are same as old one."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 315
    :cond_24
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 316
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->enforce(ILjava/util/List;)V

    .line 317
    const-string p1, "com.motorola.enterprise.NETWORK_PROTECTION_WIFI_BLOCKLIST_CHANGE"

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    goto :goto_36

    .line 319
    :cond_33
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->release()V

    :goto_36
    return-void
.end method

.method updateProvider(I)V
    .registers 4

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WifiBlockListPolicy: updateProvider: policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 86
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 90
    :cond_1b
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 91
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getWifiBlocklistGlobalPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->convertPolicyStateToSettingValue(I)I

    move-result p1

    .line 94
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V

    return-void
.end method
