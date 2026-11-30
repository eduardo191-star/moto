.class abstract Lcom/android/safetycenter/DevicePolicyResources;
.super Ljava/lang/Object;
.source "DevicePolicyResources.java"


# direct methods
.method public static synthetic $r8$lambda$YJZMtzjWxhcAhotO97rxuWihgZ8(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)Ljava/lang/String;
    .registers 2

    .line 61
    const-string v0, "work_profile_paused"

    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ec4V-zwGd0AqJ0DYp7OFh1a-XU8(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;I)Ljava/lang/String;
    .registers 2

    .line 50
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getEnterpriseString(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Supplier;)Ljava/lang/String;
    .registers 7

    .line 70
    const-string v0, "SafetyCenter."

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 72
    :try_start_6
    const-class v3, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/admin/DevicePolicyManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v3, p0

    check-cast v3, Landroid/app/admin/DevicePolicyManager;

    .line 73
    invoke-virtual {p0}, Landroid/app/admin/DevicePolicyManager;->getResources()Landroid/app/admin/DevicePolicyResourcesManager;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 74
    invoke-virtual {p0, p1, p2}, Landroid/app/admin/DevicePolicyResourcesManager;->getString(Ljava/lang/String;Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_6 .. :try_end_28} :catchall_2c

    .line 76
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_2c
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 77
    throw p0
.end method

.method static getSafetySourceWorkString(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 48
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda0;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;I)V

    .line 47
    invoke-static {v0, p1, v1}, Lcom/android/safetycenter/DevicePolicyResources;->getEnterpriseString(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getWorkProfilePausedString(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)Ljava/lang/String;
    .registers 3

    .line 59
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda1;-><init>(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V

    .line 58
    const-string p0, "WORK_PROFILE_PAUSED"

    invoke-static {v0, p0, v1}, Lcom/android/safetycenter/DevicePolicyResources;->getEnterpriseString(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
