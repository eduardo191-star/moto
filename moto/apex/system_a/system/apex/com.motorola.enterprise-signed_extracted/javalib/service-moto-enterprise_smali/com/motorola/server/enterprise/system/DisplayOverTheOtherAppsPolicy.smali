.class public Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;
.super Lcom/motorola/server/enterprise/system/BasePermissionPolicy;
.source "DisplayOverTheOtherAppsPolicy.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    return-void
.end method


# virtual methods
.method protected getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;
    .registers 2

    .line 95
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    return-object p0
.end method

.method protected grantPermissionToApp(Landroid/content/pm/PackageInfo;)V
    .registers 10

    .line 40
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 43
    :cond_5
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_24

    aget-object v4, v0, v3

    .line 44
    const-string v5, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21

    .line 45
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v5, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v6, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/16 v7, 0x18

    invoke-virtual {v4, v7, v5, v6, v2}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    :cond_21
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_24
    return-void
.end method

.method protected grantPermissionToApps(Ljava/lang/String;I)V
    .registers 7

    .line 53
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x1000

    .line 54
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v0

    .line 55
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    if-eqz v1, :cond_14

    .line 56
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_14

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_14

    .line 59
    invoke-virtual {p0, p1, v2, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->checkPackageName(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v3, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 60
    invoke-virtual {v2, v3}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isUidInManagedContext(I)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 61
    invoke-virtual {p0, v1}, Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;->grantPermissionToApp(Landroid/content/pm/PackageInfo;)V

    goto :goto_14

    :cond_40
    return-void
.end method

.method protected isPackageNameUnderPolicy(Ljava/lang/String;)Z
    .registers 5

    .line 68
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 69
    const-string p1, "isPackageNameUnderPolicy() -> app string is null. Returning false."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v1

    .line 72
    :cond_d
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_19

    .line 73
    const-string p1, "isPackageNameUnderPolicy() -> policy is not enabled. Returning false."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v1

    .line 77
    :cond_19
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;->getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;

    move-result-object v0

    .line 78
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPackageNameUnderPolicy() -> package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " under policy: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    return v0
.end method

.method protected isSamePolicyConfiguration(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)Z
    .registers 3

    .line 100
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected resetUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 85
    const-string p0, ""

    iput-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    return-void
.end method

.method protected setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V
    .registers 3

    .line 90
    iput-object p2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    return-void
.end method
