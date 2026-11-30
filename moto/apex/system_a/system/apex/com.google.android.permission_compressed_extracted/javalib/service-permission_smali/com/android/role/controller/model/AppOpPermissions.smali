.class public abstract Lcom/android/role/controller/model/AppOpPermissions;
.super Ljava/lang/Object;
.source "AppOpPermissions.java"


# direct methods
.method public static grantAsUser(Ljava/lang/String;Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 8

    const/16 v0, 0x1000

    .line 53
    invoke-static {p0, v0, p3, p4}, Lcom/android/role/controller/util/PackageUtils;->getPackageInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 58
    :cond_a
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/android/role/controller/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    return v1

    .line 61
    :cond_13
    invoke-static {p1}, Lcom/android/role/controller/compat/AppOpsManagerCompat;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_2a

    .line 63
    invoke-static {p0, v0, p3, p4}, Lcom/android/role/controller/model/Permissions;->getAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_2a

    .line 64
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0}, Lcom/android/role/controller/model/Permissions;->getDefaultAppOpMode(Ljava/lang/String;)I

    move-result v2

    if-eq p2, v2, :cond_2a

    return v1

    .line 68
    :cond_2a
    invoke-static {p0, v0, v1, p3, p4}, Lcom/android/role/controller/model/AppOpPermissions;->setAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_34

    const/4 v0, 0x1

    .line 71
    invoke-static {p0, p1, v0, p3, p4}, Lcom/android/role/controller/model/Permissions;->setPermissionGrantedByRoleAsUser(Ljava/lang/String;Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)V

    :cond_34
    return p2
.end method

.method public static revokeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 7

    .line 89
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->isPermissionGrantedByRoleAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 93
    :cond_8
    invoke-static {p1}, Landroid/app/AppOpsManager;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-static {p0, v0, p2, p3}, Lcom/android/role/controller/model/Permissions;->getAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_21

    .line 96
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_21

    .line 97
    invoke-static {v0}, Lcom/android/role/controller/model/Permissions;->getDefaultAppOpMode(Ljava/lang/String;)I

    move-result v2

    .line 98
    invoke-static {p0, v0, v2, p2, p3}, Lcom/android/role/controller/model/AppOpPermissions;->setAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    goto :goto_22

    :cond_21
    move v0, v1

    .line 100
    :goto_22
    invoke-static {p0, p1, v1, p2, p3}, Lcom/android/role/controller/model/Permissions;->setPermissionGrantedByRoleAsUser(Ljava/lang/String;Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)V

    return v0
.end method

.method private static setAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 7

    .line 107
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_9c

    goto/16 :goto_80

    :sswitch_d
    const-string v0, "android:loader_usage_stats"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_80

    :cond_17
    const/16 v1, 0x9

    goto/16 :goto_80

    :sswitch_1b
    const-string v0, "android:start_foreground"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto/16 :goto_80

    :cond_25
    const/16 v1, 0x8

    goto/16 :goto_80

    :sswitch_29
    const-string v0, "android:manage_ipsec_tunnels"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_80

    :cond_32
    const/4 v1, 0x7

    goto :goto_80

    :sswitch_34
    const-string v0, "android:instant_app_start_foreground"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_80

    :cond_3d
    const/4 v1, 0x6

    goto :goto_80

    :sswitch_3f
    const-string v0, "android:request_install_packages"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    goto :goto_80

    :cond_48
    const/4 v1, 0x5

    goto :goto_80

    :sswitch_4a
    const-string v0, "android:get_usage_stats"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    goto :goto_80

    :cond_53
    const/4 v1, 0x4

    goto :goto_80

    :sswitch_55
    const-string v0, "android:write_settings"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    goto :goto_80

    :cond_5e
    const/4 v1, 0x3

    goto :goto_80

    :sswitch_60
    const-string v0, "android:interact_across_profiles"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    goto :goto_80

    :cond_69
    const/4 v1, 0x2

    goto :goto_80

    :sswitch_6b
    const-string v0, "android:system_alert_window"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    goto :goto_80

    :cond_74
    const/4 v1, 0x1

    goto :goto_80

    :sswitch_76
    const-string v0, "android:access_notifications"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7f

    goto :goto_80

    :cond_7f
    const/4 v1, 0x0

    :goto_80
    packed-switch v1, :pswitch_data_c6

    .line 137
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 127
    :pswitch_88
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p2

    .line 130
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->getDefaultAppOpMode(Ljava/lang/String;)I

    move-result v0

    .line 129
    invoke-static {p0, p1, v0, p3, p4}, Lcom/android/role/controller/model/Permissions;->setAppOpPackageModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    or-int/2addr p0, p2

    return p0

    .line 119
    :pswitch_96
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/Permissions;->setAppOpPackageModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0

    nop

    :sswitch_data_9c
    .sparse-switch
        -0x7bc60e88 -> :sswitch_76
        -0x5b4b3948 -> :sswitch_6b
        -0x483f69b4 -> :sswitch_60
        -0x3314af12 -> :sswitch_55
        -0x1d357df3 -> :sswitch_4a
        -0x182f7a94 -> :sswitch_3f
        0x408eec67 -> :sswitch_34
        0x49d9b267 -> :sswitch_29
        0x6ac2aaeb -> :sswitch_1b
        0x7ed05540 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_96
        :pswitch_96
        :pswitch_88
        :pswitch_96
        :pswitch_96
        :pswitch_96
        :pswitch_96
        :pswitch_96
        :pswitch_96
        :pswitch_96
    .end packed-switch
.end method
