.class public final Lcom/android/server/appsearch/util/ServiceImplHelper;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

.field public mContext:Landroid/content/Context;

.field public mEnterpriseParentUserLocked:Landroid/os/UserHandle;

.field public mEnterpriseUserLocked:Landroid/os/UserHandle;

.field public mUnlockedUsersLocked:Ljava/util/Set;

.field public mUserManager:Landroid/os/UserManager;


# direct methods
.method public static invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/AppSearchResult;)V
    .registers 3

    .line 1
    :try_start_0
    invoke-static {p1}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-interface {p0, p1}, Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;->onSystemError(Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :catch_8
    move-exception p0

    .line 10
    const-string p1, "AppSearchServiceUtil"

    .line 11
    .line 12
    const-string v0, "Unable to send error to the callback"

    .line 13
    .line 14
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public static invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/Throwable;)V
    .registers 2

    .line 18
    invoke-static {p1}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/AppSearchResult;)V

    return-void
.end method

.method public static invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V
    .registers 3

    .line 16
    :try_start_0
    invoke-interface {p0, p1}, Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;->onResult(Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 17
    const-string p1, "AppSearchServiceUtil"

    const-string v0, "Unable to send result to the callback"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    .registers 3

    .line 14
    :try_start_0
    invoke-interface {p0, p1}, Landroid/app/appsearch/aidl/IAppSearchResultCallback;->onResult(Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 15
    const-string p1, "AppSearchServiceUtil"

    const-string v0, "Unable to send result to the callback"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    .registers 3

    .line 1
    :try_start_0
    invoke-interface {p0, p1}, Landroid/app/appsearch/aidl/IAppSearchResultCallback;->onResultV2(Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_4
    move-exception p0

    .line 6
    const-string p1, "AppSearchServiceUtil"

    .line 7
    .line 8
    const-string v0, "Unable to send result to the callback"

    .line 9
    .line 10
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final getUserToQuery(Landroid/os/UserHandle;Z)Landroid/os/UserHandle;
    .registers 5

    .line 1
    if-nez p2, :cond_3

    .line 2
    .line 3
    return-object p1

    .line 4
    :cond_3
    iget-object p2, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUnlockedUsersLocked:Ljava/util/Set;

    .line 5
    .line 6
    monitor-enter p2

    .line 7
    :try_start_6
    iget-object v0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mEnterpriseUserLocked:Landroid/os/UserHandle;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    if-eqz v0, :cond_1a

    .line 11
    .line 12
    iget-object v0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mEnterpriseParentUserLocked:Landroid/os/UserHandle;

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-nez p1, :cond_14

    .line 19
    .line 20
    goto :goto_1a

    .line 21
    :cond_14
    iget-object p1, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mEnterpriseUserLocked:Landroid/os/UserHandle;

    .line 22
    .line 23
    monitor-exit p2

    .line 24
    goto :goto_1c

    .line 25
    :catchall_18
    move-exception p0

    .line 26
    goto :goto_29

    .line 27
    :cond_1a
    :goto_1a
    monitor-exit p2
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_18

    .line 28
    move-object p1, v1

    .line 29
    :goto_1c
    if-eqz p1, :cond_28

    .line 30
    .line 31
    iget-object p0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 32
    .line 33
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstanceOrNull(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    if-nez p0, :cond_27

    .line 38
    .line 39
    goto :goto_28

    .line 40
    :cond_27
    return-object p1

    .line 41
    :cond_28
    :goto_28
    return-object v1

    .line 42
    :goto_29
    :try_start_29
    monitor-exit p2
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_18

    .line 43
    throw p0
.end method

.method public final handleIncomingUser(Ljava/lang/String;Landroid/os/UserHandle;II)Landroid/os/UserHandle;
    .registers 7

    .line 1
    invoke-static {p4}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_b

    .line 10
    .line 11
    return-object p2

    .line 12
    :cond_b
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-ltz v0, :cond_63

    .line 17
    .line 18
    iget-object v0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mContext:Landroid/content/Context;

    .line 19
    .line 20
    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    .line 21
    .line 22
    invoke-virtual {v0, v1, p3, p4}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    .line 23
    .line 24
    .line 25
    move-result p3

    .line 26
    if-nez p3, :cond_42

    .line 27
    .line 28
    :try_start_1b
    iget-object p0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mContext:Landroid/content/Context;

    .line 29
    .line 30
    const/4 p3, 0x0

    .line 31
    invoke-virtual {p0, p1, p3, p2}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1b .. :try_end_21} :catch_22

    .line 32
    .line 33
    .line 34
    return-object p2

    .line 35
    :catch_22
    new-instance p0, Ljava/lang/SecurityException;

    .line 36
    .line 37
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 38
    .line 39
    .line 40
    move-result p2

    .line 41
    new-instance p3, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string p4, "Package: "

    .line 44
    .line 45
    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string p1, " haven\'t installed for user "

    .line 52
    .line 53
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    throw p0

    .line 67
    :cond_42
    new-instance p0, Ljava/lang/SecurityException;

    .line 68
    .line 69
    new-instance p1, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string p3, "Permission denied while calling from uid "

    .line 72
    .line 73
    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    const-string p3, " with "

    .line 80
    .line 81
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    const-string p2, "; Requires permission: android.permission.INTERACT_ACROSS_USERS_FULL"

    .line 88
    .line 89
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    throw p0

    .line 100
    :cond_63
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 101
    .line 102
    new-instance p1, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    const-string p3, "Call does not support special user "

    .line 105
    .line 106
    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    throw p0
.end method

.method public final isUserLocked(Landroid/os/UserHandle;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUnlockedUsersLocked:Ljava/util/Set;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUnlockedUsersLocked:Ljava/util/Set;

    .line 5
    .line 6
    check-cast v1, Landroid/util/ArraySet;

    .line 7
    .line 8
    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_12

    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    monitor-exit v0

    .line 16
    return p0

    .line 17
    :catchall_10
    move-exception p0

    .line 18
    goto :goto_1c

    .line 19
    :cond_12
    iget-object p0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUserManager:Landroid/os/UserManager;

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(Landroid/os/UserHandle;)Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    xor-int/lit8 p0, p0, 0x1

    .line 26
    .line 27
    monitor-exit v0

    .line 28
    return p0

    .line 29
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_10

    .line 30
    throw p0
.end method

.method public final setUserIsLocked(Landroid/os/UserHandle;Z)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUserManager:Landroid/os/UserManager;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-virtual {v0, v1}, Landroid/os/UserManager;->isManagedProfile(I)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x0

    .line 12
    if-eqz v0, :cond_14

    .line 13
    .line 14
    iget-object v2, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUserManager:Landroid/os/UserManager;

    .line 15
    .line 16
    invoke-virtual {v2, p1}, Landroid/os/UserManager;->getProfileParent(Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    goto :goto_15

    .line 21
    :cond_14
    move-object v2, v1

    .line 22
    :goto_15
    iget-object v3, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUnlockedUsersLocked:Ljava/util/Set;

    .line 23
    .line 24
    monitor-enter v3

    .line 25
    if-eqz p2, :cond_2b

    .line 26
    .line 27
    if-eqz v0, :cond_23

    .line 28
    .line 29
    :try_start_1c
    iput-object v1, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mEnterpriseParentUserLocked:Landroid/os/UserHandle;

    .line 30
    .line 31
    iput-object v1, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mEnterpriseUserLocked:Landroid/os/UserHandle;

    .line 32
    .line 33
    goto :goto_23

    .line 34
    :catchall_21
    move-exception p0

    .line 35
    goto :goto_3a

    .line 36
    :cond_23
    :goto_23
    iget-object p0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUnlockedUsersLocked:Ljava/util/Set;

    .line 37
    .line 38
    check-cast p0, Landroid/util/ArraySet;

    .line 39
    .line 40
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    goto :goto_38

    .line 44
    :cond_2b
    if-eqz v0, :cond_31

    .line 45
    .line 46
    iput-object v2, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mEnterpriseParentUserLocked:Landroid/os/UserHandle;

    .line 47
    .line 48
    iput-object p1, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mEnterpriseUserLocked:Landroid/os/UserHandle;

    .line 49
    .line 50
    :cond_31
    iget-object p0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUnlockedUsersLocked:Ljava/util/Set;

    .line 51
    .line 52
    check-cast p0, Landroid/util/ArraySet;

    .line 53
    .line 54
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    :goto_38
    monitor-exit v3

    .line 58
    return-void

    .line 59
    :goto_3a
    monitor-exit v3
    :try_end_3b
    .catchall {:try_start_1c .. :try_end_3b} :catchall_21

    .line 60
    throw p0
.end method

.method public final verifyCaller(ILandroid/app/appsearch/aidl/AppSearchAttributionSource;)V
    .registers 5

    .line 1
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object p0, p0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mContext:Landroid/content/Context;

    .line 10
    .line 11
    invoke-interface {v1, p0, v0}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p2}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-virtual {v0, p2, v1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    .line 25
    .line 26
    .line 27
    move-result v0
    :try_end_1b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12 .. :try_end_1b} :catch_1c

    .line 28
    goto :goto_1d

    .line 29
    :catch_1c
    const/4 v0, -0x1

    .line 30
    :goto_1d
    if-ne v0, p1, :cond_4a

    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->isInstantApp(Ljava/lang/String;)Z

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    if-nez p1, :cond_2a

    .line 41
    .line 42
    return-void

    .line 43
    :cond_2a
    new-instance p1, Ljava/lang/SecurityException;

    .line 44
    .line 45
    invoke-virtual {p0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    const-string v1, "Caller not allowed to create AppSearch session; userHandle="

    .line 52
    .line 53
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string p0, ", callingPackage="

    .line 60
    .line 61
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    throw p1

    .line 75
    :cond_4a
    new-instance p0, Ljava/lang/SecurityException;

    .line 76
    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    .line 78
    .line 79
    const-string v1, "Specified calling package ["

    .line 80
    .line 81
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    const-string p2, "] does not match the calling uid "

    .line 88
    .line 89
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    throw p0
.end method

.method public final verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;
    .registers 7

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 16
    .line 17
    .line 18
    move-result-wide v2

    .line 19
    :try_start_12
    invoke-virtual {p0, v1, p1}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyCaller(ILandroid/app/appsearch/aidl/AppSearchAttributionSource;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/android/server/appsearch/util/ServiceImplHelper;->handleIncomingUser(Ljava/lang/String;Landroid/os/UserHandle;II)Landroid/os/UserHandle;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 31
    .line 32
    .line 33
    move-result p0
    :try_end_21
    .catchall {:try_start_12 .. :try_end_21} :catchall_3e

    .line 34
    if-nez p0, :cond_27

    .line 35
    .line 36
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 37
    .line 38
    .line 39
    return-object p1

    .line 40
    :cond_27
    :try_start_27
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 41
    .line 42
    new-instance p2, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    const-string p1, " is locked or not running."

    .line 51
    .line 52
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw p0
    :try_end_3e
    .catchall {:try_start_27 .. :try_end_3e} :catchall_3e

    .line 63
    :catchall_3e
    move-exception p0

    .line 64
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 65
    .line 66
    .line 67
    throw p0
.end method

.method public final verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    .line 5
    return-object p0

    .line 6
    :catchall_5
    move-exception p0

    .line 7
    invoke-static {p0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {p3, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 16
    .line 17
    .line 18
    const/4 p0, 0x0

    .line 19
    return-object p0
.end method
