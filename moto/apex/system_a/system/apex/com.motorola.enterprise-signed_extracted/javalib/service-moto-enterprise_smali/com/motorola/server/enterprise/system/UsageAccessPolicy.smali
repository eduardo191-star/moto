.class public Lcom/motorola/server/enterprise/system/UsageAccessPolicy;
.super Lcom/motorola/server/enterprise/system/BasePermissionPolicy;
.source "UsageAccessPolicy.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 25
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    return-void
.end method


# virtual methods
.method protected getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;
    .registers 2

    .line 57
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    return-object p0
.end method

.method protected grantPermissionToApp(Landroid/content/pm/PackageInfo;)V
    .registers 11

    .line 30
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 33
    :cond_5
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_39

    aget-object v4, v0, v3

    .line 34
    const-string v5, "android.permission.PACKAGE_USAGE_STATS"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_21

    .line 35
    iget-object v5, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v6, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v7, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/16 v8, 0x2b

    invoke-virtual {v5, v8, v6, v7, v2}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    .line 38
    :cond_21
    const-string v5, "android.permission.LOADER_USAGE_STATS"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 39
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v5, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v6, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/16 v7, 0x5f

    invoke-virtual {v4, v7, v5, v6, v2}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_39
    return-void
.end method

.method protected isSamePolicyConfiguration(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)Z
    .registers 3

    .line 62
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected resetUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 47
    const-string p0, ""

    iput-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    return-void
.end method

.method protected setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V
    .registers 3

    .line 52
    iput-object p2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    return-void
.end method
