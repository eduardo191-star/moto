.class public Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAppFunctionCompat:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$AppFunctionCompat;

.field public final mPermissionManager:Landroid/permission/PermissionManager;

.field public final mPolicyChecker:Lcom/android/server/appsearch/visibilitystore/PolicyChecker;

.field public final mUserContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/visibilitystore/PolicyChecker;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 8
    .line 9
    const-class v0, Landroid/permission/PermissionManager;

    .line 10
    .line 11
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Landroid/permission/PermissionManager;

    .line 16
    .line 17
    iput-object v0, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 18
    .line 19
    iput-object p2, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mPolicyChecker:Lcom/android/server/appsearch/visibilitystore/PolicyChecker;

    .line 20
    .line 21
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 22
    .line 23
    const/16 v0, 0x24

    .line 24
    .line 25
    if-lt p2, v0, :cond_32

    .line 26
    .line 27
    new-instance p2, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$Api36Impl;

    .line 28
    .line 29
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 30
    .line 31
    .line 32
    const-class v0, Landroid/app/appfunctions/AppFunctionManager;

    .line 33
    .line 34
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    check-cast p1, Landroid/app/appfunctions/AppFunctionManager;

    .line 39
    .line 40
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    iput-object p1, p2, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$Api36Impl;->mAppFunctionManager:Landroid/app/appfunctions/AppFunctionManager;

    .line 44
    .line 45
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 46
    .line 47
    .line 48
    iput-object p2, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mAppFunctionCompat:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$AppFunctionCompat;

    .line 49
    .line 50
    return-void

    .line 51
    :cond_32
    new-instance p1, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$Api33Impl;

    .line 52
    .line 53
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p1, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mAppFunctionCompat:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$AppFunctionCompat;

    .line 57
    .line 58
    return-void
.end method


# virtual methods
.method public final checkMatchAllVisibilityConfig(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Landroid/app/appsearch/SchemaVisibilityConfig;Z)Z
    .registers 9

    .line 1
    invoke-virtual {p2}, Landroid/app/appsearch/SchemaVisibilityConfig;->getAllowedPackages()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x1

    .line 10
    const/4 v2, 0x0

    .line 11
    if-nez v0, :cond_1b

    .line 12
    .line 13
    iget-object v0, p1, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getUid()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-virtual {p0, p2, v0}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->isSchemaVisibleToPackages(Landroid/app/appsearch/SchemaVisibilityConfig;I)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-nez v0, :cond_19

    .line 24
    .line 25
    goto :goto_48

    .line 26
    :cond_19
    move v0, v1

    .line 27
    goto :goto_1c

    .line 28
    :cond_1b
    move v0, v2

    .line 29
    :goto_1c
    invoke-virtual {p2}, Landroid/app/appsearch/SchemaVisibilityConfig;->getRequiredPermissions()Ljava/util/Set;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    if-nez v3, :cond_32

    .line 38
    .line 39
    iget-object v0, p1, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 40
    .line 41
    invoke-virtual {p0, p2, v0, p3}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->isSchemaVisibleToPermission(Landroid/app/appsearch/SchemaVisibilityConfig;Landroid/app/appsearch/aidl/AppSearchAttributionSource;Z)Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-nez v0, :cond_2f

    .line 46
    .line 47
    goto :goto_48

    .line 48
    :cond_2f
    move v0, v1

    .line 49
    move v3, v0

    .line 50
    goto :goto_33

    .line 51
    :cond_32
    move v3, v2

    .line 52
    :goto_33
    invoke-virtual {p2}, Landroid/app/appsearch/SchemaVisibilityConfig;->getPubliclyVisibleTargetPackage()Landroid/app/appsearch/PackageIdentifier;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    if-eqz v4, :cond_41

    .line 57
    .line 58
    invoke-virtual {p0, p2, p1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->isSchemaPubliclyVisibleFromPackage(Landroid/app/appsearch/SchemaVisibilityConfig;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;)Z

    .line 59
    .line 60
    .line 61
    move-result p0

    .line 62
    if-nez p0, :cond_40

    .line 63
    .line 64
    goto :goto_48

    .line 65
    :cond_40
    move v0, v1

    .line 66
    :cond_41
    if-eqz v0, :cond_48

    .line 67
    .line 68
    if-eqz p3, :cond_47

    .line 69
    .line 70
    if-eqz v3, :cond_48

    .line 71
    .line 72
    :cond_47
    return v1

    .line 73
    :cond_48
    :goto_48
    return v2
.end method

.method public checkPermissionForDataDeliveryGranted(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)Z
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Landroid/permission/PermissionManager;->checkPermissionForDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_a
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final doesCallerHavePermissionForDataDelivery(ILandroid/app/appsearch/aidl/AppSearchAttributionSource;)Z
    .registers 4

    .line 1
    const/16 v0, 0x9

    .line 2
    .line 3
    if-eq p1, v0, :cond_35

    .line 4
    .line 5
    const/16 v0, 0xb

    .line 6
    .line 7
    if-eq p1, v0, :cond_32

    .line 8
    .line 9
    const/16 v0, 0xd

    .line 10
    .line 11
    if-eq p1, v0, :cond_22

    .line 12
    .line 13
    packed-switch p1, :pswitch_data_42

    .line 14
    .line 15
    .line 16
    goto :goto_2d

    .line 17
    :pswitch_10
    const-string p1, "android.permission.READ_ASSISTANT_APP_SEARCH_DATA"

    .line 18
    .line 19
    goto :goto_37

    .line 20
    :pswitch_13
    const-string p1, "android.permission.READ_HOME_APP_SEARCH_DATA"

    .line 21
    .line 22
    goto :goto_37

    .line 23
    :pswitch_16
    const-string p1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 24
    .line 25
    goto :goto_37

    .line 26
    :pswitch_19
    const-string p1, "android.permission.READ_CONTACTS"

    .line 27
    .line 28
    goto :goto_37

    .line 29
    :pswitch_1c
    const-string p1, "android.permission.READ_CALENDAR"

    .line 30
    .line 31
    goto :goto_37

    .line 32
    :pswitch_1f
    const-string p1, "android.permission.READ_SMS"

    .line 33
    .line 34
    goto :goto_37

    .line 35
    :cond_22
    sget-boolean p1, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 36
    .line 37
    if-nez p1, :cond_29

    .line 38
    .line 39
    invoke-static {}, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 40
    .line 41
    .line 42
    :cond_29
    sget-boolean p1, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionPermissionV2:Z

    .line 43
    .line 44
    if-nez p1, :cond_2f

    .line 45
    .line 46
    :goto_2d
    const/4 p0, 0x0

    .line 47
    return p0

    .line 48
    :cond_2f
    const-string p1, "android.permission.READ_APP_FUNCTION_METADATA"

    .line 49
    .line 50
    goto :goto_37

    .line 51
    :cond_32
    const-string p1, "android.permission.PACKAGE_USAGE_STATS"

    .line 52
    .line 53
    goto :goto_37

    .line 54
    :cond_35
    const-string p1, "android.permission.EXECUTE_APP_FUNCTIONS"

    .line 55
    .line 56
    :goto_37
    invoke-virtual {p2}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getAttributionSource()Landroid/content/AttributionSource;

    .line 57
    .line 58
    .line 59
    move-result-object p2

    .line 60
    const-string v0, "appsearch"

    .line 61
    .line 62
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->checkPermissionForDataDeliveryGranted(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)Z

    .line 63
    .line 64
    .line 65
    move-result p0

    .line 66
    return p0

    .line 67
    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
    .end packed-switch
.end method

.method public final doesCallerHaveSystemAccess(Ljava/lang/String;)Z
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const-string v0, "android.permission.READ_GLOBAL_APP_SEARCH_DATA"

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-nez p0, :cond_13

    .line 17
    .line 18
    const/4 p0, 0x1

    .line 19
    return p0

    .line 20
    :cond_13
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final isSchemaPubliclyVisibleFromPackage(Landroid/app/appsearch/SchemaVisibilityConfig;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;)Z
    .registers 7

    .line 1
    invoke-virtual {p1}, Landroid/app/appsearch/SchemaVisibilityConfig;->getPubliclyVisibleTargetPackage()Landroid/app/appsearch/PackageIdentifier;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-nez p1, :cond_7

    .line 6
    .line 7
    goto :goto_30

    .line 8
    :cond_7
    iget-object v0, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {p1}, Landroid/app/appsearch/PackageIdentifier;->getSha256Certificate()[B

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const/4 v3, 0x1

    .line 23
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/pm/PackageManager;->hasSigningCertificate(Ljava/lang/String;[BI)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_1d

    .line 28
    .line 29
    goto :goto_30

    .line 30
    :cond_1d
    :try_start_1d
    iget-object p0, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    iget-object p2, p2, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 37
    .line 38
    invoke-virtual {p1}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->canPackageQuery(Ljava/lang/String;Ljava/lang/String;)Z

    .line 43
    .line 44
    .line 45
    move-result p0
    :try_end_2d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1d .. :try_end_2d} :catch_30

    .line 46
    if-eqz p0, :cond_30

    .line 47
    .line 48
    return v3

    .line 49
    :catch_30
    :cond_30
    :goto_30
    const/4 p0, 0x0

    .line 50
    return p0
.end method

.method public final isSchemaVisibleToPackages(Landroid/app/appsearch/SchemaVisibilityConfig;I)Z
    .registers 9

    .line 1
    invoke-virtual {p1}, Landroid/app/appsearch/SchemaVisibilityConfig;->getAllowedPackages()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/4 v0, 0x0

    .line 6
    move v1, v0

    .line 7
    :goto_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-ge v1, v2, :cond_46

    .line 12
    .line 13
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Landroid/app/appsearch/PackageIdentifier;

    .line 18
    .line 19
    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    iget-object v4, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 24
    .line 25
    invoke-virtual {v2}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    :try_start_1c
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v4, v5, v0}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    .line 34
    .line 35
    .line 36
    move-result v4
    :try_end_24
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c .. :try_end_24} :catch_25

    .line 37
    goto :goto_26

    .line 38
    :catch_25
    const/4 v4, -0x1

    .line 39
    :goto_26
    invoke-static {v4}, Landroid/os/UserHandle;->getAppId(I)I

    .line 40
    .line 41
    .line 42
    move-result v4

    .line 43
    if-eq v3, v4, :cond_2d

    .line 44
    .line 45
    goto :goto_43

    .line 46
    :cond_2d
    iget-object v3, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 47
    .line 48
    invoke-virtual {v2}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    invoke-virtual {v2}, Landroid/app/appsearch/PackageIdentifier;->getSha256Certificate()[B

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    const/4 v5, 0x1

    .line 61
    invoke-virtual {v3, v4, v2, v5}, Landroid/content/pm/PackageManager;->hasSigningCertificate(Ljava/lang/String;[BI)Z

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    if-eqz v2, :cond_43

    .line 66
    .line 67
    return v5

    .line 68
    :cond_43
    :goto_43
    add-int/lit8 v1, v1, 0x1

    .line 69
    .line 70
    goto :goto_6

    .line 71
    :cond_46
    return v0
.end method

.method public final isSchemaVisibleToPermission(Landroid/app/appsearch/SchemaVisibilityConfig;Landroid/app/appsearch/aidl/AppSearchAttributionSource;Z)Z
    .registers 11

    .line 1
    invoke-virtual {p1}, Landroid/app/appsearch/SchemaVisibilityConfig;->getRequiredPermissions()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x0

    .line 10
    if-nez v0, :cond_8d

    .line 11
    .line 12
    if-nez p2, :cond_f

    .line 13
    .line 14
    goto/16 :goto_8d

    .line 15
    .line 16
    :cond_f
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    :cond_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_8d

    .line 25
    .line 26
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Ljava/util/Set;

    .line 31
    .line 32
    const/4 v2, 0x7

    .line 33
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    const/4 v3, 0x1

    .line 42
    if-eq p3, v2, :cond_2d

    .line 43
    .line 44
    :cond_2b
    :goto_2b
    move v0, v1

    .line 45
    goto :goto_8a

    .line 46
    :cond_2d
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    :cond_31
    :pswitch_31
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    if-eqz v2, :cond_89

    .line 55
    .line 56
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    check-cast v2, Ljava/lang/Integer;

    .line 61
    .line 62
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    packed-switch v2, :pswitch_data_8e

    .line 67
    .line 68
    .line 69
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 70
    .line 71
    const-string p1, "The required permission is unsupported in AppSearch : "

    .line 72
    .line 73
    invoke-static {p1, v2}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    throw p0

    .line 81
    :pswitch_50
    invoke-virtual {p2}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getUid()I

    .line 82
    .line 83
    .line 84
    goto :goto_2b

    .line 85
    :pswitch_54
    invoke-virtual {p0, v2, p2}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHavePermissionForDataDelivery(ILandroid/app/appsearch/aidl/AppSearchAttributionSource;)Z

    .line 86
    .line 87
    .line 88
    move-result v2

    .line 89
    if-nez v2, :cond_31

    .line 90
    .line 91
    goto :goto_2b

    .line 92
    :pswitch_5b
    if-nez p3, :cond_5e

    .line 93
    .line 94
    goto :goto_2b

    .line 95
    :cond_5e
    invoke-virtual {p2}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    if-eqz v2, :cond_2b

    .line 100
    .line 101
    iget-object v4, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mPolicyChecker:Lcom/android/server/appsearch/visibilitystore/PolicyChecker;

    .line 102
    .line 103
    check-cast v4, Lcom/android/server/appsearch/visibilitystore/PolicyCheckerImpl;

    .line 104
    .line 105
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 106
    .line 107
    const/16 v6, 0x22

    .line 108
    .line 109
    if-lt v5, v6, :cond_7b

    .line 110
    .line 111
    iget-object v5, v4, Lcom/android/server/appsearch/visibilitystore/PolicyCheckerImpl;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    .line 112
    .line 113
    iget-object v4, v4, Lcom/android/server/appsearch/visibilitystore/PolicyCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 114
    .line 115
    invoke-virtual {v4}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 116
    .line 117
    .line 118
    move-result-object v4

    .line 119
    invoke-virtual {v5, v4, v2}, Landroid/app/admin/DevicePolicyManager;->hasManagedProfileContactsAccess(Landroid/os/UserHandle;Ljava/lang/String;)Z

    .line 120
    .line 121
    .line 122
    move-result v2

    .line 123
    goto :goto_7f

    .line 124
    :cond_7b
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 125
    .line 126
    .line 127
    move v2, v1

    .line 128
    :goto_7f
    if-nez v2, :cond_31

    .line 129
    .line 130
    goto :goto_2b

    .line 131
    :pswitch_82
    invoke-virtual {p0, v2, p2}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHavePermissionForDataDelivery(ILandroid/app/appsearch/aidl/AppSearchAttributionSource;)Z

    .line 132
    .line 133
    .line 134
    move-result v2

    .line 135
    if-nez v2, :cond_31

    .line 136
    .line 137
    goto :goto_2b

    .line 138
    :cond_89
    move v0, v3

    .line 139
    :goto_8a
    if-eqz v0, :cond_13

    .line 140
    .line 141
    return v3

    .line 142
    :cond_8d
    :goto_8d
    return v1

    .line 143
    :pswitch_data_8e
    .packed-switch 0x1
        :pswitch_82
        :pswitch_82
        :pswitch_82
        :pswitch_82
        :pswitch_82
        :pswitch_82
        :pswitch_31
        :pswitch_5b
        :pswitch_54
        :pswitch_54
        :pswitch_82
        :pswitch_50
        :pswitch_82
    .end packed-switch
.end method

.method public isValidAppFunctionAgent(Ljava/lang/String;)Z
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->mAppFunctionCompat:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$AppFunctionCompat;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl$AppFunctionCompat;->isValidAppFunctionAgent(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
