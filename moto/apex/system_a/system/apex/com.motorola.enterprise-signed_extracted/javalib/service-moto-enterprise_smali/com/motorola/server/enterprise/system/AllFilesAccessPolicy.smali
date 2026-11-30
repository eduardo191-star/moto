.class public Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;
.super Lcom/motorola/server/enterprise/system/BasePermissionPolicy;
.source "AllFilesAccessPolicy.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    return-void
.end method


# virtual methods
.method protected getAppsFromData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;
    .registers 2

    .line 51
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    return-object p0
.end method

.method protected grantPermissionToApp(Landroid/content/pm/PackageInfo;)V
    .registers 9

    .line 28
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 31
    :cond_5
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_22

    aget-object v4, v0, v3

    .line 32
    const-string v5, "android.permission.MANAGE_EXTERNAL_STORAGE"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    .line 33
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v5, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    const/16 v6, 0x5c

    invoke-virtual {v4, v6, v5, v2}, Landroid/app/AppOpsManager;->setUidMode(III)V

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_22
    return-void
.end method

.method protected isSamePolicyConfiguration(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)Z
    .registers 3

    .line 56
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected resetUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 41
    const-string p0, ""

    iput-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    return-void
.end method

.method protected setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V
    .registers 3

    .line 46
    iput-object p2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    return-void
.end method
