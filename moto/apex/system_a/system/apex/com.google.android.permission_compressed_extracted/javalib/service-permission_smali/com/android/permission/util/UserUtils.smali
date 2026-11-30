.class public abstract Lcom/android/permission/util/UserUtils;
.super Ljava/lang/Object;
.source "UserUtils.java"


# direct methods
.method public static enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V
    .registers 11

    .line 49
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 50
    invoke-static {v0}, Landroid/permission/internal/compat/UserHandleCompat;->getUserId(I)I

    move-result v1

    if-ne p0, v1, :cond_d

    if-nez p2, :cond_d

    goto :goto_6d

    .line 54
    :cond_d
    sget v2, Landroid/permission/internal/compat/UserHandleCompat;->USER_SYSTEM:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge p0, v2, :cond_1c

    if-eqz p1, :cond_1a

    sget p1, Landroid/permission/internal/compat/UserHandleCompat;->USER_ALL:I

    if-ne p0, p1, :cond_1a

    goto :goto_1c

    :cond_1a
    move p1, v3

    goto :goto_1d

    :cond_1c
    :goto_1c
    move p1, v4

    :goto_1d
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Invalid user "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 58
    const-string p1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {p4, p1, p3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x7d0

    if-ne v0, p1, :cond_6d

    .line 60
    sget p1, Landroid/permission/internal/compat/UserHandleCompat;->USER_ALL:I

    if-ne p0, p1, :cond_3c

    goto :goto_6d

    :cond_3c
    if-eqz p2, :cond_6a

    .line 65
    const-class p1, Landroid/app/admin/DevicePolicyManager;

    .line 66
    invoke-virtual {p4, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/admin/DevicePolicyManager;

    .line 67
    invoke-virtual {p1}, Landroid/app/admin/DevicePolicyManager;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result p1

    if-nez p1, :cond_4d

    goto :goto_6d

    .line 73
    :cond_4d
    invoke-static {p0, p4, v4}, Lcom/android/permission/util/UserUtils;->getUserProfiles(ILandroid/content/Context;Z)Ljava/util/List;

    move-result-object p0

    .line 74
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    :goto_55
    if-ge v3, p1, :cond_6d

    .line 76
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/UserHandle;

    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p2

    if-ne p2, v1, :cond_64

    goto :goto_67

    .line 80
    :cond_64
    invoke-static {p2, p4}, Lcom/android/permission/util/UserUtils;->enforceShellRestriction(ILandroid/content/Context;)V

    :goto_67
    add-int/lit8 v3, v3, 0x1

    goto :goto_55

    .line 83
    :cond_6a
    invoke-static {p0, p4}, Lcom/android/permission/util/UserUtils;->enforceShellRestriction(ILandroid/content/Context;)V

    :cond_6d
    :goto_6d
    return-void
.end method

.method private static enforceShellRestriction(ILandroid/content/Context;)V
    .registers 4

    .line 88
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 89
    const-string v0, "no_debugging_features"

    .line 90
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 89
    invoke-virtual {p1, v0, v1}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_15

    return-void

    .line 91
    :cond_15
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Shell does not have permission to access user "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static getProfileParent(ILandroid/content/Context;)Landroid/os/UserHandle;
    .registers 4

    .line 168
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->getUserContext(ILandroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    .line 169
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 171
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 173
    :try_start_10
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/UserManager;->getProfileParent(Landroid/os/UserHandle;)Landroid/os/UserHandle;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_10 .. :try_end_18} :catchall_1c

    .line 175
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_1c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 176
    throw p0
.end method

.method public static getProfileParentIdOrSelf(ILandroid/content/Context;)I
    .registers 2

    .line 160
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->getProfileParent(ILandroid/content/Context;)Landroid/os/UserHandle;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 162
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    :cond_a
    return p0
.end method

.method public static getUserContext(ILandroid/content/Context;)Landroid/content/Context;
    .registers 3

    .line 241
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    if-ne v0, p0, :cond_11

    return-object p1

    .line 244
    :cond_11
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static getUserHandles(Landroid/content/Context;)Ljava/util/List;
    .registers 4

    .line 104
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 106
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x1

    .line 108
    :try_start_d
    invoke-virtual {p0, v2}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_15

    .line 110
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_15
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 111
    throw p0
.end method

.method public static getUserProfiles(ILandroid/content/Context;)Ljava/util/List;
    .registers 3

    const/4 v0, 0x0

    .line 118
    invoke-static {p0, p1, v0}, Lcom/android/permission/util/UserUtils;->getUserProfiles(ILandroid/content/Context;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getUserProfiles(ILandroid/content/Context;Z)Ljava/util/List;
    .registers 9

    .line 132
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 134
    :try_start_4
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->getUserContext(ILandroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 135
    const-class p1, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 136
    invoke-virtual {p1}, Landroid/os/UserManager;->getUserProfiles()Ljava/util/List;

    move-result-object p1
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_3a

    if-nez p2, :cond_1a

    .line 150
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p1

    .line 140
    :cond_1a
    :try_start_1a
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 141
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_24
    if-ge v3, v2, :cond_3f

    .line 143
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/UserHandle;

    .line 144
    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    invoke-static {v5, p0}, Lcom/android/permission/util/UserUtils;->isPrivateProfile(ILandroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_3c

    .line 145
    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_39
    .catchall {:try_start_1a .. :try_end_39} :catchall_3a

    goto :goto_3c

    :catchall_3a
    move-exception p0

    goto :goto_43

    :cond_3c
    :goto_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 150
    :cond_3f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p2

    :goto_43
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 151
    throw p0
.end method

.method public static isManagedProfile(ILandroid/content/Context;)Z
    .registers 4

    .line 181
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 183
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 185
    :try_start_c
    invoke-virtual {p1, p0}, Landroid/os/UserManager;->isManagedProfile(I)Z

    move-result p0
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_14

    .line 187
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_14
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 188
    throw p0
.end method

.method public static isPrivateProfile(ILandroid/content/Context;)Z
    .registers 6

    .line 196
    invoke-static {}, Lcom/android/permission/util/UserUtils;->isPrivateProfileSupported()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 203
    :cond_8
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 205
    :try_start_c
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->getUserContext(ILandroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 206
    const-class p1, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    if-eqz p0, :cond_24

    .line 207
    invoke-virtual {p0}, Landroid/os/UserManager;->isPrivateProfile()Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_22

    if-eqz p0, :cond_24

    const/4 v1, 0x1

    goto :goto_24

    :catchall_22
    move-exception p0

    goto :goto_28

    .line 209
    :cond_24
    :goto_24
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    :goto_28
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 210
    throw p0
.end method

.method public static isPrivateProfileSupported()Z
    .registers 1

    .line 220
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    return v0
.end method

.method public static isProfileRunning(ILandroid/content/Context;)Z
    .registers 5

    .line 228
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 230
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 232
    :try_start_c
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/UserManager;->isUserRunning(Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 233
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_22

    if-nez p0, :cond_24

    const/4 p0, 0x1

    goto :goto_25

    :catchall_22
    move-exception p0

    goto :goto_29

    :cond_24
    const/4 p0, 0x0

    .line 235
    :goto_25
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_29
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 236
    throw p0
.end method

.method public static isUserExistent(ILandroid/content/Context;)Z
    .registers 2

    .line 98
    invoke-static {p1}, Lcom/android/permission/util/UserUtils;->getUserHandles(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
