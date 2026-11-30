.class public final Lcom/android/server/notification/PermissionHelper;
.super Ljava/lang/Object;
.source "PermissionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/notification/PermissionHelper$PackagePermission;
    }
.end annotation


# static fields
.field private static final NOTIFICATION_PERMISSION:Ljava/lang/String; = "android.permission.POST_NOTIFICATIONS"

.field private static final TAG:Ljava/lang/String; = "PermissionHelper"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mPackageManager:Landroid/content/pm/IPackageManager;

.field private final mPermManager:Landroid/permission/IPermissionManager;


# direct methods
.method public static synthetic $r8$lambda$ujfEcEaO8KtQKpKwTI2OrrAIhFM(Lcom/android/server/uri/UriGrantsManagerInternal;ILandroid/net/Uri;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/notification/PermissionHelper;->lambda$grantUriPermission$0(Lcom/android/server/uri/UriGrantsManagerInternal;ILandroid/net/Uri;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/pm/IPackageManager;Landroid/permission/IPermissionManager;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageManager"    # Landroid/content/pm/IPackageManager;
    .param p3, "permManager"    # Landroid/permission/IPermissionManager;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/android/server/notification/PermissionHelper;->mContext:Landroid/content/Context;

    .line 69
    iput-object p2, p0, Lcom/android/server/notification/PermissionHelper;->mPackageManager:Landroid/content/pm/IPackageManager;

    .line 70
    iput-object p3, p0, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    .line 71
    return-void
.end method

.method private getInstalledPackages(I)Ljava/util/List;
    .registers 6
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PackageInfo;",
            ">;"
        }
    .end annotation

    .line 135
    const/4 v0, 0x0

    .line 137
    .local v0, "parceledList":Landroid/content/pm/ParceledListSlice;, "Landroid/content/pm/ParceledListSlice<Landroid/content/pm/PackageInfo;>;"
    :try_start_1
    iget-object v1, p0, Lcom/android/server/notification/PermissionHelper;->mPackageManager:Landroid/content/pm/IPackageManager;

    const-wide/16 v2, 0x1000

    invoke-interface {v1, v2, v3, p1}, Landroid/content/pm/IPackageManager;->getInstalledPackages(JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v1
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_9} :catch_b

    move-object v0, v1

    .line 140
    goto :goto_13

    .line 138
    :catch_b
    move-exception v1

    .line 139
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "PermissionHelper"

    const-string v3, "Could not reach system server"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 141
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_13
    if-nez v0, :cond_1a

    .line 142
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 144
    :cond_1a
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method static grantUriPermission(Lcom/android/server/uri/UriGrantsManagerInternal;Landroid/net/Uri;I)V
    .registers 5
    .param p0, "ugmInternal"    # Lcom/android/server/uri/UriGrantsManagerInternal;
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "sourceUid"    # I

    .line 309
    if-eqz p1, :cond_e

    const-string v0, "content"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_e
    goto :goto_18

    .line 311
    :cond_f
    new-instance v0, Lcom/android/server/notification/PermissionHelper$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/server/notification/PermissionHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uri/UriGrantsManagerInternal;ILandroid/net/Uri;)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 318
    return-void

    .line 309
    :goto_18
    return-void
.end method

.method private static synthetic lambda$grantUriPermission$0(Lcom/android/server/uri/UriGrantsManagerInternal;ILandroid/net/Uri;)V
    .registers 9
    .param p0, "ugmInternal"    # Lcom/android/server/uri/UriGrantsManagerInternal;
    .param p1, "sourceUid"    # I
    .param p2, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 313
    nop

    .line 314
    invoke-static {p2}, Landroid/content/ContentProvider;->getUriWithoutUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v3

    .line 316
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    invoke-static {p2, v0}, Landroid/content/ContentProvider;->getUserIdFromUri(Landroid/net/Uri;I)I

    move-result v5

    .line 313
    const/4 v2, 0x0

    const/4 v4, 0x1

    move-object v0, p0

    move v1, p1

    invoke-interface/range {v0 .. v5}, Lcom/android/server/uri/UriGrantsManagerInternal;->checkGrantUriPermission(ILjava/lang/String;Landroid/net/Uri;II)I

    .line 317
    return-void
.end method

.method private packageRequestsNotificationPermission(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 296
    :try_start_0
    iget-object v0, p0, Lcom/android/server/notification/PermissionHelper;->mPackageManager:Landroid/content/pm/IPackageManager;

    const-wide/16 v1, 0x1000

    invoke-interface {v0, p1, v1, v2, p2}, Landroid/content/pm/IPackageManager;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 297
    .local v0, "pi":Landroid/content/pm/PackageInfo;
    if-eqz v0, :cond_15

    .line 298
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 299
    .local v1, "permissions":[Ljava/lang/String;
    const-string v2, "android.permission.POST_NOTIFICATIONS"

    invoke-static {v1, v2}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    return v2

    .line 301
    .end local v0    # "pi":Landroid/content/pm/PackageInfo;
    .end local v1    # "permissions":[Ljava/lang/String;
    :catch_13
    move-exception v0

    goto :goto_17

    .line 297
    .restart local v0    # "pi":Landroid/content/pm/PackageInfo;
    :cond_15
    nop

    .line 303
    .end local v0    # "pi":Landroid/content/pm/PackageInfo;
    goto :goto_1f

    .line 301
    :goto_17
    nop

    .line 302
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "PermissionHelper"

    const-string v2, "Could not reach system server"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1f
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method getAppsGrantedPermission(I)Ljava/util/Set;
    .registers 9
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 152
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 153
    .local v0, "granted":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    const/4 v1, 0x0

    .line 155
    .local v1, "parceledList":Landroid/content/pm/ParceledListSlice;, "Landroid/content/pm/ParceledListSlice<Landroid/content/pm/PackageInfo;>;"
    :try_start_6
    iget-object v2, p0, Lcom/android/server/notification/PermissionHelper;->mPackageManager:Landroid/content/pm/IPackageManager;

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5, p1}, Landroid/content/pm/IPackageManager;->getPackagesHoldingPermissions([Ljava/lang/String;JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v2
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_14} :catch_16

    move-object v1, v2

    .line 159
    goto :goto_1e

    .line 157
    :catch_16
    move-exception v2

    .line 158
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "PermissionHelper"

    const-string v4, "Could not reach system server"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    if-nez v1, :cond_21

    .line 161
    return-object v0

    .line 163
    :cond_21
    invoke-virtual {v1}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 164
    .local v3, "pi":Landroid/content/pm/PackageInfo;
    new-instance v4, Landroid/util/Pair;

    iget-object v5, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 165
    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    goto :goto_29

    .line 166
    :cond_48
    return-object v0
.end method

.method getAppsRequestingPermission(I)Ljava/util/Set;
    .registers 11
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 115
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 116
    .local v0, "requested":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    invoke-direct {p0, p1}, Lcom/android/server/notification/PermissionHelper;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v1

    .line 117
    .local v1, "pkgs":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_47

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 121
    .local v3, "pi":Landroid/content/pm/PackageInfo;
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez v4, :cond_1e

    .line 122
    goto :goto_d

    .line 124
    :cond_1e
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_22
    nop

    if-ge v6, v5, :cond_46

    aget-object v7, v4, v6

    .line 125
    .local v7, "perm":Ljava/lang/String;
    const-string v8, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v8, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_42

    .line 126
    new-instance v4, Landroid/util/Pair;

    iget-object v5, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 127
    goto :goto_46

    .line 125
    :cond_42
    nop

    .line 124
    .end local v7    # "perm":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_22

    .line 130
    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    :cond_46
    :goto_46
    goto :goto_d

    .line 131
    :cond_47
    return-object v0
.end method

.method public getNotificationPermissionValues(I)Landroid/util/ArrayMap;
    .registers 10
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/ArrayMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation

    .line 173
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 174
    .local v0, "notifPermissions":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;>;"
    invoke-virtual {p0, p1}, Lcom/android/server/notification/PermissionHelper;->getAppsRequestingPermission(I)Ljava/util/Set;

    move-result-object v1

    .line 175
    .local v1, "allRequestingUids":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    invoke-virtual {p0, p1}, Lcom/android/server/notification/PermissionHelper;->getAppsGrantedPermission(I)Ljava/util/Set;

    move-result-object v2

    .line 176
    .local v2, "allApprovedUids":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 177
    .local v4, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    new-instance v5, Landroid/util/Pair;

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-object v7, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    .line 178
    invoke-virtual {p0, v7, p1}, Lcom/android/server/notification/PermissionHelper;->isPermissionUserSet(Ljava/lang/String;I)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 177
    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .end local v4    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    goto :goto_11

    .line 180
    :cond_3a
    return-object v0
.end method

.method public hasPermission(I)Z
    .registers 7
    .param p1, "uid"    # I

    .line 78
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 80
    .local v0, "callingId":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/notification/PermissionHelper;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4, p1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v2
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_16

    if-nez v2, :cond_11

    const/4 v2, 0x1

    goto :goto_12

    :cond_11
    const/4 v2, 0x0

    .line 82
    :goto_12
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 80
    return v2

    .line 82
    :catchall_16
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 83
    throw v2
.end method

.method public hasRequestedPermission(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 13
    .param p1, "permission"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 91
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 93
    .local v0, "callingId":J
    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/android/server/notification/PermissionHelper;->mPackageManager:Landroid/content/pm/IPackageManager;

    const-wide/16 v4, 0x1000

    invoke-interface {v3, p2, v4, v5, p3}, Landroid/content/pm/IPackageManager;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 94
    .local v3, "pi":Landroid/content/pm/PackageInfo;
    if-eqz v3, :cond_13

    iget-object v4, v3, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez v4, :cond_14

    :cond_13
    goto :goto_36

    .line 97
    :cond_14
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v5, v4

    move v6, v2

    :goto_18
    if-ge v6, v5, :cond_30

    aget-object v7, v4, v6

    .line 98
    .local v7, "perm":Ljava/lang/String;
    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_20} :catch_2e
    .catchall {:try_start_5 .. :try_end_20} :catchall_2c

    if-eqz v8, :cond_28

    .line 99
    nop

    .line 105
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 99
    const/4 v2, 0x1

    return v2

    .line 98
    :cond_28
    nop

    .line 97
    .end local v7    # "perm":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_18

    .line 105
    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    :catchall_2c
    move-exception v2

    goto :goto_46

    .line 102
    :catch_2e
    move-exception v3

    goto :goto_3b

    .line 97
    .restart local v3    # "pi":Landroid/content/pm/PackageInfo;
    :cond_30
    nop

    .line 105
    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    nop

    :goto_32
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 106
    goto :goto_45

    .line 95
    .restart local v3    # "pi":Landroid/content/pm/PackageInfo;
    :goto_36
    nop

    .line 105
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 95
    return v2

    .line 102
    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    :goto_3b
    nop

    .line 103
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_3c
    const-string v4, "PermissionHelper"

    const-string v5, "Could not reach system server"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_2c

    .line 105
    nop

    .end local v3    # "e":Landroid/os/RemoteException;
    goto :goto_32

    .line 107
    :goto_45
    return v2

    .line 105
    :goto_46
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 106
    throw v2
.end method

.method public isPermissionFixed(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 243
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 246
    .local v0, "callingId":J
    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    const-string v4, "android.permission.POST_NOTIFICATIONS"

    const-string v5, "default:0"

    invoke-interface {v3, p1, v4, v5, p2}, Landroid/permission/IPermissionManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_1e
    .catchall {:try_start_5 .. :try_end_f} :catchall_1c

    .line 248
    .local v3, "flags":I
    and-int/lit8 v4, v3, 0x10

    if-nez v4, :cond_17

    and-int/lit8 v4, v3, 0x4

    if-eqz v4, :cond_18

    :cond_17
    const/4 v2, 0x1

    .line 255
    :cond_18
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 248
    return v2

    .line 255
    .end local v3    # "flags":I
    :catchall_1c
    move-exception v2

    goto :goto_2c

    .line 250
    :catch_1e
    move-exception v3

    nop

    .line 251
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_20
    const-string v4, "PermissionHelper"

    const-string v5, "Could not reach system server"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_1c

    .line 253
    nop

    .line 255
    .end local v3    # "e":Landroid/os/RemoteException;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 253
    return v2

    .line 255
    :goto_2c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 256
    throw v2
.end method

.method isPermissionGrantedByDefaultOrRole(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 277
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 280
    .local v0, "callingId":J
    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    const-string v4, "android.permission.POST_NOTIFICATIONS"

    const-string v5, "default:0"

    invoke-interface {v3, p1, v4, v5, p2}, Landroid/permission/IPermissionManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_1c
    .catchall {:try_start_5 .. :try_end_f} :catchall_1a

    .line 282
    .local v3, "flags":I
    const v4, 0x8020

    and-int/2addr v4, v3

    if-eqz v4, :cond_16

    const/4 v2, 0x1

    .line 289
    :cond_16
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 282
    return v2

    .line 289
    .end local v3    # "flags":I
    :catchall_1a
    move-exception v2

    goto :goto_2a

    .line 284
    :catch_1c
    move-exception v3

    nop

    .line 285
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_1e
    const-string v4, "PermissionHelper"

    const-string v5, "Could not reach system server"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_25
    .catchall {:try_start_1e .. :try_end_25} :catchall_1a

    .line 287
    nop

    .line 289
    .end local v3    # "e":Landroid/os/RemoteException;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 287
    return v2

    .line 289
    :goto_2a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 290
    throw v2
.end method

.method isPermissionUserSet(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 260
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 263
    .local v0, "callingId":J
    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    const-string v4, "android.permission.POST_NOTIFICATIONS"

    const-string v5, "default:0"

    invoke-interface {v3, p1, v4, v5, p2}, Landroid/permission/IPermissionManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_1a
    .catchall {:try_start_5 .. :try_end_f} :catchall_18

    .line 265
    .local v3, "flags":I
    and-int/lit8 v4, v3, 0x3

    if-eqz v4, :cond_14

    const/4 v2, 0x1

    .line 272
    :cond_14
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 265
    return v2

    .line 272
    .end local v3    # "flags":I
    :catchall_18
    move-exception v2

    goto :goto_28

    .line 267
    :catch_1a
    move-exception v3

    nop

    .line 268
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_1c
    const-string v4, "PermissionHelper"

    const-string v5, "Could not reach system server"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_18

    .line 270
    nop

    .line 272
    .end local v3    # "e":Landroid/os/RemoteException;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 270
    return v2

    .line 272
    :goto_28
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 273
    throw v2
.end method

.method public setNotificationPermission(Lcom/android/server/notification/PermissionHelper$PackagePermission;)V
    .registers 6
    .param p1, "pkgPerm"    # Lcom/android/server/notification/PermissionHelper$PackagePermission;

    .line 233
    if-eqz p1, :cond_6

    iget-object v0, p1, Lcom/android/server/notification/PermissionHelper$PackagePermission;->packageName:Ljava/lang/String;

    if-nez v0, :cond_7

    :cond_6
    goto :goto_1c

    .line 236
    :cond_7
    iget-object v0, p1, Lcom/android/server/notification/PermissionHelper$PackagePermission;->packageName:Ljava/lang/String;

    iget v1, p1, Lcom/android/server/notification/PermissionHelper$PackagePermission;->userId:I

    invoke-virtual {p0, v0, v1}, Lcom/android/server/notification/PermissionHelper;->isPermissionFixed(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 237
    iget-object v0, p1, Lcom/android/server/notification/PermissionHelper$PackagePermission;->packageName:Ljava/lang/String;

    iget v1, p1, Lcom/android/server/notification/PermissionHelper$PackagePermission;->userId:I

    iget-boolean v2, p1, Lcom/android/server/notification/PermissionHelper$PackagePermission;->granted:Z

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/server/notification/PermissionHelper;->setNotificationPermission(Ljava/lang/String;IZZ)V

    .line 240
    :cond_1b
    return-void

    .line 234
    :goto_1c
    return-void
.end method

.method public setNotificationPermission(Ljava/lang/String;IZZ)V
    .registers 21
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "grant"    # Z
    .param p4, "userSet"    # Z

    .line 191
    move-object/from16 v1, p0

    move-object/from16 v10, p1

    move/from16 v11, p2

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v12

    .line 196
    .local v12, "callingId":J
    :try_start_a
    invoke-direct/range {p0 .. p2}, Lcom/android/server/notification/PermissionHelper;->packageRequestsNotificationPermission(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 197
    invoke-virtual/range {p0 .. p2}, Lcom/android/server/notification/PermissionHelper;->isPermissionFixed(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_7a

    .line 198
    invoke-virtual/range {p0 .. p2}, Lcom/android/server/notification/PermissionHelper;->isPermissionGrantedByDefaultOrRole(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1f

    if-nez p4, :cond_1f

    goto :goto_7a

    .line 202
    :cond_1f
    iget-object v0, v1, Lcom/android/server/notification/PermissionHelper;->mPackageManager:Landroid/content/pm/IPackageManager;

    const-wide/16 v2, 0x0

    invoke-interface {v0, v10, v2, v3, v11}, Landroid/content/pm/IPackageManager;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    .line 203
    .local v0, "uid":I
    invoke-virtual {v1, v0}, Lcom/android/server/notification/PermissionHelper;->hasPermission(I)Z

    move-result v2

    move v14, v2

    .line 204
    .local v14, "currentlyGranted":Z
    if-eqz p3, :cond_3e

    if-nez v14, :cond_3e

    .line 205
    iget-object v2, v1, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    const-string v4, "default:0"

    invoke-interface {v2, v10, v3, v4, v11}, Landroid/permission/IPermissionManager;->grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_51

    .line 224
    .end local v0    # "uid":I
    .end local v14    # "currentlyGranted":Z
    :catchall_3a
    move-exception v0

    goto :goto_89

    .line 221
    :catch_3c
    move-exception v0

    goto :goto_7e

    .line 207
    .restart local v0    # "uid":I
    .restart local v14    # "currentlyGranted":Z
    :cond_3e
    if-nez p3, :cond_51

    if-eqz v14, :cond_51

    .line 208
    iget-object v2, v1, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    const-string v4, "android.permission.POST_NOTIFICATIONS"

    const-string v5, "default:0"

    const-string v7, "PermissionHelper"

    move-object/from16 v3, p1

    move/from16 v6, p2

    invoke-interface/range {v2 .. v7}, Landroid/permission/IPermissionManager;->revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 211
    :cond_51
    :goto_51
    const/4 v15, 0x3

    .line 212
    .local v15, "flagMask":I
    if-eqz p4, :cond_65

    .line 213
    iget-object v2, v1, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    const-string v4, "android.permission.POST_NOTIFICATIONS"

    const-string v8, "default:0"

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object/from16 v3, p1

    move v5, v15

    move/from16 v9, p2

    invoke-interface/range {v2 .. v9}, Landroid/permission/IPermissionManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;I)V

    goto :goto_75

    .line 217
    :cond_65
    iget-object v2, v1, Lcom/android/server/notification/PermissionHelper;->mPermManager:Landroid/permission/IPermissionManager;

    const-string v4, "android.permission.POST_NOTIFICATIONS"

    const-string v8, "default:0"

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object/from16 v3, p1

    move v5, v15

    move/from16 v9, p2

    invoke-interface/range {v2 .. v9}, Landroid/permission/IPermissionManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;I)V
    :try_end_75
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_75} :catch_3c
    .catchall {:try_start_a .. :try_end_75} :catchall_3a

    .line 224
    .end local v0    # "uid":I
    .end local v14    # "currentlyGranted":Z
    .end local v15    # "flagMask":I
    :goto_75
    nop

    :goto_76
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 225
    goto :goto_88

    .line 224
    :cond_7a
    :goto_7a
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 199
    return-void

    .line 221
    :goto_7e
    nop

    .line 222
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_7f
    const-string v2, "PermissionHelper"

    const-string v3, "Could not reach system server"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_86
    .catchall {:try_start_7f .. :try_end_86} :catchall_3a

    .line 224
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_76

    .line 226
    :goto_88
    return-void

    .line 224
    :goto_89
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 225
    throw v0
.end method
