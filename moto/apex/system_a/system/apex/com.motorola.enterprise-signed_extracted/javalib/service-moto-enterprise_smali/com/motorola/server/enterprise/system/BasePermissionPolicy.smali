.class public abstract Lcom/motorola/server/enterprise/system/BasePermissionPolicy;
.super Ljava/lang/Object;
.source "BasePermissionPolicy.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field protected final mAppOpsManager:Landroid/app/AppOpsManager;

.field protected final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field protected final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 5

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 51
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 52
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 53
    const-string p2, "appops"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-void
.end method

.method private enforce(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V
    .registers 5

    .line 149
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_7

    .line 150
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->registerBroadcastReceiver()V

    .line 152
    :cond_7
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->setData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V

    .line 153
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 p1, 0x0

    .line 154
    invoke-virtual {p0, p2, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->grantPermissionToApps(Ljava/lang/String;I)V

    .line 155
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private hasValidCertValue(Ljava/lang/String;)Z
    .registers 9

    .line 220
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 221
    :goto_12
    array-length v3, v0

    const/4 v4, 0x1

    if-ge v2, v3, :cond_36

    .line 222
    aget-object v3, v0, v2

    const-string v5, "\\|"

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 223
    aget-object v0, v0, v2

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v4

    goto :goto_38

    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 221
    :cond_36
    const-string v0, ""

    .line 229
    :goto_38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkCert("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    .line 230
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 231
    invoke-virtual {v2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object v2

    .line 230
    invoke-static {v2, p1}, Lcom/motorola/server/enterprise/utils/CertificateUtils;->getSHA256Certificates(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 232
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_67
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_93

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 233
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Checking for: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    .line 234
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_67

    .line 235
    const-string p1, "Certificate match!"

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v4

    .line 239
    :cond_93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No certificate match for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v1
.end method

.method private parseAppsToString(Ljava/util/List;)Ljava/lang/String;
    .registers 2

    .line 262
    const-string p0, ","

    invoke-static {p0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private parseAppsToString([Landroid/os/Bundle;)Ljava/lang/String;
    .registers 8

    .line 244
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 245
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_4d

    aget-object v3, p1, v2

    .line 247
    :try_start_b
    const-string v4, "grant_permission_package_name"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 248
    const-string v5, "grant_permission_certificate"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 250
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4a

    if-eqz v4, :cond_4a

    .line 251
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4a

    if-eqz v3, :cond_4a

    .line 252
    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_34} :catch_35

    goto :goto_4a

    :catch_35
    move-exception v3

    .line 255
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid app: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    :cond_4a
    :goto_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 258
    :cond_4d
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "["

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private registerBroadcastReceiver()V
    .registers 4

    .line 57
    new-instance v0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;-><init>(Lcom/motorola/server/enterprise/system/BasePermissionPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 79
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const/16 v1, 0x3e7

    .line 80
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 81
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 82
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 84
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private setData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V
    .registers 3

    .line 172
    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V

    .line 173
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method protected checkPackageName(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 6

    if-nez p3, :cond_2d

    .line 105
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;

    move-result-object p0

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    move p3, p1

    .line 106
    :goto_14
    array-length v0, p0

    if-ge p3, v0, :cond_2c

    .line 107
    aget-object v0, p0, p3

    const-string v1, "\\|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p1

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 p0, 0x1

    return p0

    :cond_29
    add-int/lit8 p3, p3, 0x1

    goto :goto_14

    :cond_2c
    return p1

    .line 113
    :cond_2d
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected abstract getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;
.end method

.method protected abstract grantPermissionToApp(Landroid/content/pm/PackageInfo;)V
.end method

.method protected grantPermissionToApps(Ljava/lang/String;I)V
    .registers 7

    .line 89
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x1000

    .line 90
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v0

    .line 91
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    if-eqz v1, :cond_14

    .line 92
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_14

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_14

    .line 95
    invoke-virtual {p0, p1, v2, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->checkPackageName(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_14

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 96
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->hasValidCertValue(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v3, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 97
    invoke-virtual {v2, v3}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isUidInManagedContext(I)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 98
    invoke-virtual {p0, v1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->grantPermissionToApp(Landroid/content/pm/PackageInfo;)V

    goto :goto_14

    :cond_48
    return-void
.end method

.method public isEnabled()Z
    .registers 4

    .line 193
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 194
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isEnabled() -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v0
.end method

.method public isEnabledForComponent(Ljava/lang/String;I)Z
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_29

    .line 200
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 201
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_27

    .line 203
    array-length p2, p1

    if-lez p2, :cond_27

    .line 204
    array-length p2, p1

    move v2, v1

    :goto_19
    if-ge v2, p2, :cond_27

    aget-object v3, p1, v2

    .line 205
    invoke-virtual {p0, v3}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isPackageNameUnderPolicy(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_24

    goto :goto_28

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_27
    move v0, v1

    :goto_28
    return v0

    .line 213
    :cond_29
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isPackageNameUnderPolicy(Ljava/lang/String;)Z

    move-result p1

    .line 214
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0, p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isUidInManagedContext(I)Z

    move-result p0

    if-eqz p1, :cond_38

    if-eqz p0, :cond_38

    goto :goto_39

    :cond_38
    move v0, v1

    :goto_39
    return v0
.end method

.method protected isPackageNameUnderPolicy(Ljava/lang/String;)Z
    .registers 5

    .line 177
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 178
    const-string p1, "isPackageNameUnderPolicy() -> app string is null. Returning false."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v1

    .line 181
    :cond_d
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_19

    .line 182
    const-string p1, "isPackageNameUnderPolicy() -> policy is not enabled. Returning false."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v1

    .line 186
    :cond_19
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;

    move-result-object v0

    .line 187
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->hasValidCertValue(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    const/4 v1, 0x1

    .line 188
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPackageNameUnderPolicy() -> package "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " under policy: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v1
.end method

.method protected abstract isSamePolicyConfiguration(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)Z
.end method

.method public release(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 159
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->resetUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 160
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 161
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_23

    .line 163
    :try_start_c
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_17} :catch_18

    goto :goto_20

    :catch_18
    move-exception p1

    .line 165
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Can\'t unregister a non-existent receiver:"

    invoke-static {v0, v1, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_20
    const/4 p1, 0x0

    .line 167
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    :cond_23
    return-void
.end method

.method protected abstract resetUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
.end method

.method public set(Ljava/util/List;)V
    .registers 4

    .line 135
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    if-eqz p1, :cond_23

    .line 136
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_23

    .line 140
    :cond_f
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->parseAppsToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    .line 141
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isSamePolicyConfiguration(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 142
    const-string p1, "New value equals to previous one."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 145
    :cond_1f
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->enforce(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V

    return-void

    .line 137
    :cond_23
    :goto_23
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->release(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public set([Landroid/os/Bundle;)V
    .registers 4

    .line 117
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    if-eqz p1, :cond_2b

    .line 118
    array-length v1, p1

    if-nez v1, :cond_c

    goto :goto_2b

    .line 122
    :cond_c
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->parseAppsToString([Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_27

    .line 123
    const-string v1, ""

    if-ne p1, v1, :cond_17

    goto :goto_27

    .line 127
    :cond_17
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isSamePolicyConfiguration(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 128
    const-string p1, "New value equals to previous one."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 131
    :cond_23
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->enforce(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V

    return-void

    .line 124
    :cond_27
    :goto_27
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->release(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    .line 119
    :cond_2b
    :goto_2b
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->release(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method protected abstract setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V
.end method

.method protected slogd(Ljava/lang/String;)V
    .registers 3

    .line 266
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 267
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method
