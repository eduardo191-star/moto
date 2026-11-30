.class public Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;
.super Lcom/motorola/server/enterprise/system/BasePermissionPolicy;
.source "ModifySystemSettingsPolicy.java"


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
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    return-object p0
.end method

.method protected grantPermissionToApp(Landroid/content/pm/PackageInfo;)V
    .registers 10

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
    if-ge v3, v1, :cond_24

    aget-object v4, v0, v3

    .line 32
    const-string v5, "android.permission.WRITE_SETTINGS"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21

    .line 33
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v5, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v6, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/16 v7, 0x17

    invoke-virtual {v4, v7, v5, v6, v2}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    :cond_21
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_24
    return-void
.end method

.method protected isSamePolicyConfiguration(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)Z
    .registers 3

    .line 56
    iget-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected resetUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 41
    const-string p0, ""

    iput-object p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    return-void
.end method

.method protected setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/lang/String;)V
    .registers 3

    .line 46
    iput-object p2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    return-void
.end method
