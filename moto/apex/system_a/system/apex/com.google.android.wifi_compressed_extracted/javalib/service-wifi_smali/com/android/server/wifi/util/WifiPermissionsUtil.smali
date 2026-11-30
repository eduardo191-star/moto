.class public Lcom/android/server/wifi/util/WifiPermissionsUtil;
.super Ljava/lang/Object;
.source "WifiPermissionsUtil.java"


# instance fields
.field private final mAppOps:Landroid/app/AppOpsManager;

.field private final mContext:Landroid/content/Context;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mLocationManager:Landroid/location/LocationManager;

.field private final mLock:Ljava/lang/Object;

.field private mLog:Lcom/android/server/wifi/WifiLog;

.field private final mOemPrivilegedAdminUidCache:Landroid/util/SparseBooleanArray;

.field private final mPermissionManager:Landroid/permission/PermissionManager;

.field private final mUserManager:Landroid/os/UserManager;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/util/WifiPermissionsWrapper;Landroid/content/Context;Landroid/os/UserManager;Lcom/android/server/wifi/WifiInjector;)V
    .registers 6

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLock:Ljava/lang/Object;

    .line 92
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mOemPrivilegedAdminUidCache:Landroid/util/SparseBooleanArray;

    .line 96
    iput-object p1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    .line 97
    iput-object p2, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    .line 98
    invoke-virtual {p4}, Lcom/android/server/wifi/WifiInjector;->getFrameworkFacade()Lcom/android/server/wifi/FrameworkFacade;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 99
    iput-object p3, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mUserManager:Landroid/os/UserManager;

    .line 100
    const-string p1, "appops"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mAppOps:Landroid/app/AppOpsManager;

    .line 101
    const-class p1, Landroid/permission/PermissionManager;

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/permission/PermissionManager;

    iput-object p1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 102
    const-string p1, "WifiPermissionsUtil"

    invoke-virtual {p4, p1}, Lcom/android/server/wifi/WifiInjector;->makeLog(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLog:Lcom/android/server/wifi/WifiLog;

    return-void
.end method

.method private checkAppOpAllowed(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 4

    .line 763
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mAppOps:Landroid/app/AppOpsManager;

    invoke-virtual {p0, p1, p3, p2}, Landroid/app/AppOpsManager;->unsafeCheckOp(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private checkCallerHasPeersMacAddressPermission(I)Z
    .registers 3

    .line 734
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.PEERS_MAC_ADDRESS"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private checkCallersFineLocationPermission(Ljava/lang/String;Ljava/lang/String;IZZ)Z
    .registers 15

    .line 483
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v0, v1, p3}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_d

    return v2

    :cond_d
    if-eqz p4, :cond_16

    .line 492
    const-string p2, "android:fine_location"

    invoke-direct {p0, p2, p1, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkAppOpAllowed(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    goto :goto_21

    .line 494
    :cond_16
    const-string v4, "android:fine_location"

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->noteAppOpAllowed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z

    move-result p0

    :goto_21
    if-nez p0, :cond_27

    if-eqz p5, :cond_26

    goto :goto_27

    :cond_26
    return v2

    :cond_27
    :goto_27
    const/4 p0, 0x1

    return p0
.end method

.method private checkInteractAcrossUsersFull(I)Z
    .registers 3

    .line 751
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private createPackageContextAsUser(I)Landroid/content/Context;
    .registers 7

    .line 943
    const-string v0, "WifiPermissionsUtil"

    const/4 v1, 0x0

    .line 945
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 946
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    const/4 v4, 0x0

    .line 945
    invoke-virtual {p0, v2, v4, v3}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0
    :try_end_12
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_12} :catch_27

    if-nez p0, :cond_26

    .line 952
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to retrieve user context for "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_26
    return-object p0

    .line 948
    :catch_27
    const-string p0, "Unknown package name"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private getDeviceOwner()Landroid/util/Pair;
    .registers 5

    .line 971
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    .line 972
    invoke-static {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveDevicePolicyManagerFromContext(Landroid/content/Context;)Landroid/app/admin/DevicePolicyManager;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    return-object v0

    .line 974
    :cond_a
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 978
    :try_start_e
    invoke-virtual {p0}, Landroid/app/admin/DevicePolicyManager;->getDeviceOwnerUser()Landroid/os/UserHandle;

    move-result-object v3

    .line 979
    invoke-virtual {p0}, Landroid/app/admin/DevicePolicyManager;->getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_3e

    .line 981
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz v3, :cond_3d

    if-nez p0, :cond_1e

    goto :goto_3d

    .line 985
    :cond_1e
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_38

    .line 987
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no package name on device owner component: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiPermissionsUtil"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 990
    :cond_38
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v3, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_3d
    :goto_3d
    return-object v0

    :catchall_3e
    move-exception p0

    .line 981
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 982
    throw p0
.end method

.method private isOemPrivilegedAdminNoCache(I)Z
    .registers 6

    .line 1073
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/high16 v2, 0x7f010000

    .line 1074
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 1075
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 1076
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_38

    .line 1077
    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/server/wifi/util/WifiPermissionsUtil$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_38

    :cond_2e
    const/16 v0, 0x3e8

    .line 1081
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0

    if-nez p0, :cond_38

    const/4 p0, 0x1

    return p0

    :cond_38
    :goto_38
    return v2
.end method

.method private isScanAllowedbyApps(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 10

    .line 744
    const-string v1, "android:wifi_scan"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->noteAppOpAllowed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private noteAppOpAllowed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z
    .registers 7

    .line 758
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mAppOps:Landroid/app/AppOpsManager;

    move-object v0, p3

    move-object p3, p2

    move p2, p4

    move-object p4, v0

    invoke-virtual/range {p0 .. p5}, Landroid/app/AppOpsManager;->noteOpNoThrow(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static retrieveDevicePolicyManagerFromContext(Landroid/content/Context;)Landroid/app/admin/DevicePolicyManager;
    .registers 3

    .line 931
    const-class v0, Landroid/app/admin/DevicePolicyManager;

    .line 932
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    if-nez v0, :cond_1d

    .line 934
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "android.software.device_admin"

    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1d

    .line 936
    const-string p0, "WifiPermissionsUtil"

    const-string v1, "Error retrieving DPM service"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    return-object v0
.end method

.method private retrieveDevicePolicyManagerFromUserContext(I)Landroid/app/admin/DevicePolicyManager;
    .registers 4

    .line 959
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 961
    :try_start_4
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->createPackageContextAsUser(I)Landroid/content/Context;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_17

    if-nez p0, :cond_f

    .line 965
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return-object p0

    .line 963
    :cond_f
    :try_start_f
    invoke-static {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveDevicePolicyManagerFromContext(Landroid/content/Context;)Landroid/app/admin/DevicePolicyManager;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_17

    .line 965
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_17
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 966
    throw p0
.end method

.method private retrieveLocationManagerIfNecessary()Z
    .registers 4

    .line 768
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 769
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLocationManager:Landroid/location/LocationManager;

    if-nez v1, :cond_16

    .line 770
    iget-object v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    const-string v2, "location"

    .line 771
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    iput-object v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLocationManager:Landroid/location/LocationManager;

    goto :goto_16

    :catchall_14
    move-exception p0

    goto :goto_1f

    .line 773
    :cond_16
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_14

    .line 774
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLocationManager:Landroid/location/LocationManager;

    if-eqz p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    const/4 p0, 0x0

    return p0

    .line 773
    :goto_1f
    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_14

    throw p0
.end method


# virtual methods
.method public checkCallersCoarseLocationPermission(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z
    .registers 15

    .line 530
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {v0, v1, p3}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "checkCallersCoarseLocationPermission("

    const-string v3, "WifiPermissionsUtil"

    if-ne v0, v1, :cond_31

    .line 532
    iget-boolean p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_2f

    .line 533
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " doesn\'t have ACCESS_COARSE_LOCATION permission "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    const/4 p0, 0x0

    return p0

    .line 538
    :cond_31
    const-string v5, "android:coarse_location"

    move-object v4, p0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-object v9, p4

    invoke-direct/range {v4 .. v9}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->noteAppOpAllowed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z

    move-result p0

    .line 540
    iget-boolean p1, v4, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_6e

    .line 541
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "): returning "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " because uid "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_5d

    .line 542
    const-string p2, "has"

    goto :goto_5f

    :cond_5d
    const-string p2, "doesn\'t have"

    :goto_5f
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " app-op android:coarse_location"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 541
    invoke-static {v3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    return p0
.end method

.method public checkCallersHardwareLocationPermission(I)Z
    .registers 3

    .line 554
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.LOCATION_HARDWARE"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z
    .registers 16

    const/16 v1, 0x1d

    .line 408
    invoke-virtual {p0, p1, v1, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result v6

    if-eqz p4, :cond_d

    if-eqz v6, :cond_d

    .line 413
    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    goto :goto_f

    .line 415
    :cond_d
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    :goto_f
    iget-object v3, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    invoke-virtual {v3, v1, p3}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result v3

    const/4 v5, -0x1

    const/4 v7, 0x0

    const-string v8, "checkCallersLocationPermission("

    const-string v9, "WifiPermissionsUtil"

    if-ne v3, v5, :cond_41

    .line 417
    iget-boolean v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_40

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): uid "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " doesn\'t have permission "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_40
    return v7

    .line 426
    :cond_41
    const-string v1, "android:fine_location"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->noteAppOpAllowed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 429
    iget-boolean v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_6e

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "): ok because uid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " has app-op android:fine_location"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    const/4 v0, 0x1

    return v0

    :cond_70
    if-eqz p4, :cond_b2

    if-eqz v6, :cond_b2

    .line 436
    const-string v1, "android:coarse_location"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->noteAppOpAllowed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z

    move-result v1

    .line 438
    iget-boolean v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b1

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): returning "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " because uid "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_a0

    .line 440
    const-string v2, "has"

    goto :goto_a2

    :cond_a0
    const-string v2, "doesn\'t have"

    :goto_a2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " app-op android:coarse_location"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 439
    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b1
    return v1

    .line 445
    :cond_b2
    iget-boolean v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_dd

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "): returning false for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": coarseForTargetSdkLessThanQ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isTargetSdkLessThanQ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_dd
    return v7
.end method

.method public checkCallersLocationPermissionInManifest(IZ)Z
    .registers 3

    if-eqz p2, :cond_5

    .line 388
    const-string p2, "android.permission.ACCESS_COARSE_LOCATION"

    goto :goto_7

    :cond_5
    const-string p2, "android.permission.ACCESS_FINE_LOCATION"

    .line 389
    :goto_7
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public checkCameraPermission(I)Z
    .registers 3

    .line 922
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.CAMERA"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkCanAccessWifiDirect(Ljava/lang/String;Ljava/lang/String;IZ)Z
    .registers 15

    .line 688
    const-string v1, "WifiPermissionsUtil"

    const/4 v2, 0x0

    :try_start_3
    invoke-virtual {p0, p3, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_6} :catch_40

    .line 695
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_e

    return v3

    :cond_e
    if-eqz p4, :cond_1c

    .line 700
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result p4

    if-nez p4, :cond_1c

    .line 701
    const-string p0, "Location mode is disabled for the device"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_1c
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    .line 707
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3f

    .line 709
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "UID "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has no location permission"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_3f
    return v3

    :catch_40
    move-exception v0

    move-object p0, v0

    .line 690
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Package check exception - "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public checkConfigOverridePermission(I)Z
    .registers 2

    .line 157
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getOverrideWifiConfigPermission(I)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public checkEnterCarModePrioritized(I)Z
    .registers 3

    .line 815
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.ENTER_CAR_MODE_PRIORITIZED"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkLocalMacAddressPermission(I)Z
    .registers 3

    .line 859
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.LOCAL_MAC_ADDRESS"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkMainlineNetworkStackPermission(I)Z
    .registers 3

    .line 886
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.MAINLINE_NETWORK_STACK"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkManageWifiInterfacesPermission(I)Z
    .registers 3

    .line 823
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.MANAGE_WIFI_INTERFACES"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkManageWifiNetworkSelectionPermission(I)Z
    .registers 3

    .line 832
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.MANAGE_WIFI_NETWORK_SELECTION"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)Z
    .registers 4

    .line 182
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p0, 0x1

    return p0

    :catch_5
    move-exception p0

    .line 184
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "checkNearbyDevicesPermission - "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiPermissionsUtil"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public checkNetworkCarrierProvisioningPermission(I)Z
    .registers 3

    .line 904
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.NETWORK_CARRIER_PROVISIONING"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkNetworkManagedProvisioningPermission(I)Z
    .registers 3

    .line 895
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.NETWORK_MANAGED_PROVISIONING"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkNetworkSettingsPermission(I)Z
    .registers 3

    .line 841
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.NETWORK_SETTINGS"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkNetworkSetupWizardPermission(I)Z
    .registers 3

    .line 868
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.NETWORK_SETUP_WIZARD"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkNetworkStackPermission(I)Z
    .registers 3

    .line 877
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.NETWORK_STACK"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkPackage(ILjava/lang/String;)V
    .registers 3

    if-eqz p2, :cond_8

    .line 727
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mAppOps:Landroid/app/AppOpsManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    return-void

    .line 725
    :cond_8
    const-string p0, "Checking UID "

    const-string p2, " but Package Name is Null"

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public checkReadWifiCredentialPermission(I)Z
    .registers 3

    .line 913
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.READ_WIFI_CREDENTIAL"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkRequestCompanionProfileAutomotiveProjectionPermission(I)Z
    .registers 3

    .line 797
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.REQUEST_COMPANION_PROFILE_AUTOMOTIVE_PROJECTION"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkRequestCompanionProfileNearbyDeviceStreamingPermission(I)Z
    .registers 3

    .line 806
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.REQUEST_COMPANION_PROFILE_NEARBY_DEVICE_STREAMING"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public checkScanWithoutLocationPermission(I)Z
    .registers 3

    .line 850
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v0, "android.permission.RADIO_SCAN_WITHOUT_LOCATION"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public doesUidBelongToCurrentUserOrDeviceOwner(I)Z
    .registers 6

    .line 1168
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    .line 1169
    invoke-virtual {v0}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getCurrentUser()I

    move-result v0

    .line 1168
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToUser(II)Z

    move-result v0

    if-nez v0, :cond_1f

    const/4 v1, -0x1

    .line 1172
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Non foreground user trying to modify wifi configuration"

    const-string v3, "174749461"

    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x534e4554

    invoke-static {v2, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    :cond_1f
    if-nez v0, :cond_2a

    .line 1175
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceOwner(I)Z

    move-result p0

    if-eqz p0, :cond_28

    goto :goto_2a

    :cond_28
    const/4 p0, 0x0

    return p0

    :cond_2a
    :goto_2a
    const/4 p0, 0x1

    return p0
.end method

.method public doesUidBelongToUser(II)Z
    .registers 6

    .line 1205
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x1

    if-eq v0, v1, :cond_29

    .line 1208
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_29

    .line 1211
    :cond_10
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 1212
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 1213
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mUserManager:Landroid/os/UserManager;

    .line 1214
    invoke-virtual {p0, p1, p2}, Landroid/os/UserManager;->isSameProfileGroup(Landroid/os/UserHandle;Landroid/os/UserHandle;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_29

    :cond_27
    const/4 p0, 0x0

    return p0

    :cond_29
    :goto_29
    return v2
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 1221
    iput-boolean p1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public enforceCanAccessScanResults(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 15

    .line 570
    invoke-virtual {p0, p3, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 574
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_10a

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v0

    if-nez v0, :cond_10a

    .line 575
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkManagedProvisioningPermission(I)Z

    move-result v0

    if-nez v0, :cond_10a

    .line 576
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkStackPermission(I)Z

    move-result v0

    if-nez v0, :cond_10a

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkMainlineNetworkStackPermission(I)Z

    move-result v0

    if-nez v0, :cond_10a

    .line 577
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkScanWithoutLocationPermission(I)Z

    move-result v0

    if-eqz v0, :cond_29

    goto/16 :goto_10a

    .line 582
    :cond_29
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v0

    const-string v1, ", uid="

    const-string v2, "enforceCanAccessScanResults(pkg="

    const-string v3, "WifiPermissionsUtil"

    if-nez v0, :cond_59

    .line 583
    iget-boolean p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_53

    .line 584
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "): location is disabled"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    :cond_53
    const-string p0, "Location mode is disabled for the device"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void

    .line 592
    :cond_59
    invoke-direct {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallerHasPeersMacAddressPermission(I)Z

    move-result v0

    const/4 v8, 0x1

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    move-object v9, p4

    .line 595
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z

    move-result p0

    .line 600
    const-string p1, "UID "

    if-nez v0, :cond_9c

    if-nez p0, :cond_9c

    .line 601
    iget-boolean p2, v4, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_96

    .line 602
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "): canCallingUidAccessLocation="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, ", canAppPackageUseLocation="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    :cond_96
    const-string p0, " has no location permission"

    invoke-static {p1, v7, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 609
    :cond_9c
    invoke-direct {v4, v5, v6, v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isScanAllowedbyApps(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_c6

    .line 610
    iget-boolean p0, v4, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_c0

    .line 611
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "): doesn\'t have app-op android:wifi_scan"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    :cond_c0
    const-string p0, " has no wifi scan permission"

    invoke-static {p1, v7, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 618
    :cond_c6
    iget-object p0, v4, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    .line 619
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getCurrentUser()I

    move-result p0

    .line 618
    invoke-virtual {v4, v7, p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToUser(II)Z

    move-result p0

    if-nez p0, :cond_10a

    .line 620
    invoke-direct {v4, v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkInteractAcrossUsersFull(I)Z

    move-result p2

    if-nez p2, :cond_10a

    .line 621
    iget-boolean p2, v4, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_105

    .line 622
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "): isCurrentProfile="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", checkInteractAcrossUsersFull="

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 624
    invoke-direct {v4, v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkInteractAcrossUsersFull(I)Z

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 622
    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    :cond_105
    const-string p0, " profile not permitted"

    invoke-static {p1, v7, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_10a
    :goto_10a
    return-void
.end method

.method public enforceCanAccessScanResultsForWifiScanner(Ljava/lang/String;Ljava/lang/String;IZZ)V
    .registers 12

    .line 645
    invoke-virtual {p0, p3, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 648
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_5d

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_5d

    .line 653
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v0

    if-nez v0, :cond_30

    if-eqz p4, :cond_37

    .line 655
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLog:Lcom/android/server/wifi/WifiLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Request from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " violated location settings"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->w(Ljava/lang/String;)V

    :cond_30
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v5, p4

    move v4, p5

    goto :goto_3d

    .line 658
    :cond_37
    const-string p0, "Location mode is disabled for the device"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void

    .line 663
    :goto_3d
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersFineLocationPermission(Ljava/lang/String;Ljava/lang/String;IZZ)Z

    move-result p0

    const-string p1, "UID "

    if-eqz p0, :cond_58

    .line 664
    invoke-virtual {v0, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersHardwareLocationPermission(I)Z

    move-result p0

    if-eqz p0, :cond_58

    .line 668
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isScanAllowedbyApps(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_52

    goto :goto_5d

    .line 669
    :cond_52
    const-string p0, " has no wifi scan permission"

    invoke-static {p1, v3, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 665
    :cond_58
    const-string p0, " has no location permission"

    invoke-static {p1, v3, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_5d
    :goto_5d
    return-void
.end method

.method public enforceFineLocationPermission(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 10

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 463
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersFineLocationPermission(Ljava/lang/String;Ljava/lang/String;IZZ)Z

    move-result p0

    if-eqz p0, :cond_d

    return-void

    .line 464
    :cond_d
    const-string p0, "UID "

    const-string p1, " does not have Fine Location permission"

    invoke-static {p0, v3, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public enforceLocationPermission(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 10

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 169
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    return-void

    .line 171
    :cond_d
    const-string p0, "UID "

    const-string p1, " does not have Coarse/Fine Location permission"

    invoke-static {p0, v3, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public enforceLocationPermissionInManifest(IZ)V
    .registers 5

    .line 372
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersLocationPermissionInManifest(IZ)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 373
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not have Location permission (isCoarseOnly = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " )"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public enforceNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    .line 203
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v4

    const-string v5, "WifiPermissionsUtil"

    if-eqz v4, :cond_21b

    if-eqz v1, :cond_215

    .line 212
    iget-boolean v4, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_2f

    .line 213
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "enforceNearbyDevicesPermission(attributionSource="

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", checkForLocation="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    :cond_2f
    invoke-virtual {v1}, Landroid/content/AttributionSource;->checkCallingUid()Z

    move-result v4

    if-eqz v4, :cond_20f

    .line 220
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 221
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getUid()I

    move-result v6

    .line 222
    invoke-virtual {v0, v6, v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 225
    invoke-virtual {v0, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v7

    if-nez v7, :cond_20e

    invoke-virtual {v0, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v7

    if-nez v7, :cond_20e

    .line 226
    invoke-virtual {v0, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkManagedProvisioningPermission(I)Z

    move-result v7

    if-nez v7, :cond_20e

    .line 227
    invoke-virtual {v0, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkStackPermission(I)Z

    move-result v7

    if-nez v7, :cond_20e

    invoke-virtual {v0, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkMainlineNetworkStackPermission(I)Z

    move-result v7

    if-nez v7, :cond_20e

    .line 228
    invoke-virtual {v0, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkScanWithoutLocationPermission(I)Z

    move-result v7

    if-eqz v7, :cond_66

    goto/16 :goto_20e

    .line 232
    :cond_66
    iget-object v7, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v8, "android.permission.NEARBY_WIFI_DEVICES"

    invoke-virtual {v7, v8, v1, v3}, Landroid/permission/PermissionManager;->checkPermissionForDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    move-result v7

    .line 234
    const-string v9, " UID="

    const-string v10, "package="

    if-nez v7, :cond_1f1

    .line 238
    iget-boolean v7, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v7, :cond_8e

    .line 239
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "pkg="

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " has NEARBY_WIFI_DEVICES permission."

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8e
    if-nez v2, :cond_92

    goto/16 :goto_20e

    :cond_92
    move-object v2, v1

    .line 252
    :cond_93
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getUid()I

    move-result v7

    .line 253
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 255
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getRenouncedPermissions()Ljava/util/Set;

    move-result-object v12

    const-string v13, "android.permission.ACCESS_FINE_LOCATION"

    invoke-interface {v12, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d0

    iget-object v12, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    const-string v14, "android.permission.RENOUNCE_PERMISSIONS"

    .line 256
    invoke-virtual {v12, v14, v7}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;I)I

    move-result v12

    if-nez v12, :cond_d0

    .line 258
    iget-boolean v0, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_20e

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " has renounced location permission - bypassing location check."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 264
    :cond_d0
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v2

    if-nez v2, :cond_93

    .line 271
    iget-object v2, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 272
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v11

    const/16 v7, 0x3000

    .line 274
    :try_start_e2
    invoke-virtual {v2, v4, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 277
    iget-object v7, v2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v7, :cond_f4

    iget-object v15, v2, Landroid/content/pm/PackageInfo;->requestedPermissionsFlags:[I

    if-nez v15, :cond_ef

    goto :goto_f4

    .line 278
    :cond_ef
    array-length v7, v7

    goto :goto_f5

    :catchall_f1
    move-exception v0

    goto/16 :goto_1ed

    :cond_f4
    :goto_f4
    const/4 v7, 0x0

    :goto_f5
    if-nez v7, :cond_10e

    .line 280
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " unexpectedly has null requestedPermissions or requestPermissionFlags."

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v5, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10e
    const/4 v14, 0x0

    :goto_10f
    if-ge v14, v7, :cond_14d

    .line 284
    iget-object v15, v2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    aget-object v15, v15, v14

    invoke-virtual {v15, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_14a

    iget-object v15, v2, Landroid/content/pm/PackageInfo;->requestedPermissionsFlags:[I

    aget v15, v15, v14

    const/high16 v16, 0x10000

    and-int v15, v15, v16

    if-eqz v15, :cond_14a

    .line 287
    iget-boolean v2, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_146

    .line 288
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " has declared neverForLocation - bypassing location check."

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_146
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e2 .. :try_end_146} :catch_151
    .catchall {:try_start_e2 .. :try_end_146} :catchall_f1

    .line 297
    :cond_146
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :cond_14a
    add-int/lit8 v14, v14, 0x1

    goto :goto_10f

    :cond_14d
    :goto_14d
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_166

    .line 295
    :catch_151
    :try_start_151
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Could not find package for disavowal check: "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_165
    .catchall {:try_start_151 .. :try_end_165} :catchall_f1

    goto :goto_14d

    .line 300
    :goto_166
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7

    .line 302
    :try_start_16a
    invoke-virtual {v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v2

    if-nez v2, :cond_1a0

    .line 303
    iget-boolean v0, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_198

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enforceNearbyDevicesPermission(pkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "): location is disabled"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_198

    :catchall_196
    move-exception v0

    goto :goto_1e9

    .line 308
    :cond_198
    :goto_198
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Location mode is disabled for the device"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1a0
    .catchall {:try_start_16a .. :try_end_1a0} :catchall_196

    .line 311
    :cond_1a0
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 313
    iget-object v2, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mPermissionManager:Landroid/permission/PermissionManager;

    invoke-virtual {v2, v13, v1, v3}, Landroid/permission/PermissionManager;->checkPermissionForDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1ca

    .line 316
    iget-boolean v0, v0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_20e

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " has location permission."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20e

    .line 321
    :cond_1ca
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", UID="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " does not have Fine Location permission"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 311
    :goto_1e9
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 312
    throw v0

    .line 297
    :goto_1ed
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 298
    throw v0

    .line 235
    :cond_1f1
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " does not have nearby devices permission."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20e
    :goto_20e
    return-void

    .line 217
    :cond_20f
    const-string v0, "enforceNearbyDevicesPermission invalid attribution source="

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline3;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 210
    :cond_215
    const-string v0, "enforceNearbyDevicesPermission attributionSource is null"

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void

    .line 204
    :cond_21b
    const-string v0, "enforceNearbyDevicesPermission should never be called on pre-T devices"

    invoke-static {v5, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    const-string v0, "enforceNearbyDevicesPermission requires at least Android T"

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void
.end method

.method public getCurrentUser()I
    .registers 3

    .line 1358
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1360
    :try_start_4
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getCurrentUser()I

    move-result p0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 1362
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_e
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1363
    throw p0
.end method

.method public getWifiCallerType(ILjava/lang/String;)I
    .registers 5

    .line 1242
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_37

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_37

    .line 1244
    :cond_d
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isAdmin(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 p0, 0x2

    return p0

    .line 1246
    :cond_15
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkEnterCarModePrioritized(I)Z

    move-result v0

    if-eqz v0, :cond_1d

    const/4 p0, 0x3

    return p0

    .line 1248
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result v0

    if-nez v0, :cond_2d

    const/4 p0, 0x4

    return p0

    .line 1251
    :cond_2d
    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isSystem(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_35

    const/4 p0, 0x5

    return p0

    :cond_35
    const/4 p0, 0x6

    return p0

    :cond_37
    :goto_37
    const/4 p0, 0x1

    return p0
.end method

.method public getWifiCallerType(Landroid/content/AttributionSource;)I
    .registers 3

    .line 1229
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_16

    if-nez p1, :cond_9

    goto :goto_16

    .line 1232
    :cond_9
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getWifiCallerType(ILjava/lang/String;)I

    move-result p0

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method

.method public isAdmin(ILjava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p2, :cond_b

    .line 1264
    const-string p0, "WifiPermissionsUtil"

    const-string p1, "isAdmin: packageName is null, returning false"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1267
    :cond_b
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isOemPrivilegedAdmin(I)Z

    move-result v1

    goto :goto_17

    :cond_16
    move v1, v0

    .line 1269
    :goto_17
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceOwner(ILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_27

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isProfileOwner(ILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_27

    if-eqz v1, :cond_26

    goto :goto_27

    :cond_26
    return v0

    :cond_27
    :goto_27
    const/4 p0, 0x1

    return p0
.end method

.method public isAdminRestrictedNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_81

    .line 1293
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_81

    .line 1297
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    .line 1298
    invoke-static {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveDevicePolicyManagerFromContext(Landroid/content/Context;)Landroid/app/admin/DevicePolicyManager;

    move-result-object p0

    if-nez p0, :cond_14

    return v0

    .line 1303
    :cond_14
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1305
    :try_start_18
    invoke-virtual {p0}, Landroid/app/admin/DevicePolicyManager;->getMinimumRequiredWifiSecurityLevel()I

    move-result v3

    .line 1306
    invoke-virtual {p0}, Landroid/app/admin/DevicePolicyManager;->getWifiSsidPolicy()Landroid/app/admin/WifiSsidPolicy;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_7c

    .line 1308
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 v1, 0x1

    if-eqz v3, :cond_4e

    .line 1314
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2e
    :goto_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/SecurityParams;

    .line 1316
    invoke-virtual {v4}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v4

    invoke-static {v4}, Landroid/net/wifi/WifiInfo;->convertWifiConfigurationSecurityType(I)I

    move-result v4

    .line 1315
    invoke-static {v4}, Landroid/net/wifi/WifiInfo;->convertSecurityTypeToDpmWifiSecurity(I)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_4a

    goto :goto_2e

    :cond_4a
    if-gt v3, v4, :cond_2e

    goto :goto_4e

    :cond_4d
    return v1

    :cond_4e
    :goto_4e
    if-eqz p0, :cond_7b

    .line 1334
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->osu:Z

    if-nez v2, :cond_7b

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-eqz v2, :cond_5b

    goto :goto_7b

    .line 1336
    :cond_5b
    invoke-virtual {p0}, Landroid/app/admin/WifiSsidPolicy;->getPolicyType()I

    move-result v2

    .line 1337
    invoke-virtual {p0}, Landroid/app/admin/WifiSsidPolicy;->getSsids()Ljava/util/Set;

    move-result-object p0

    .line 1338
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    if-nez v2, :cond_72

    .line 1341
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_72

    return v1

    :cond_72
    if-ne v2, v1, :cond_7b

    .line 1345
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7b

    return v1

    :cond_7b
    :goto_7b
    return v0

    :catchall_7c
    move-exception p0

    .line 1308
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1309
    throw p0

    :cond_81
    :goto_81
    return v0
.end method

.method public isDeviceInDemoMode(Landroid/content/Context;)Z
    .registers 3

    .line 360
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "device_demo_mode"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-lez p0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    return v0
.end method

.method public isDeviceOwner(I)Z
    .registers 7

    .line 1017
    invoke-direct {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getDeviceOwner()Landroid/util/Pair;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1023
    :cond_8
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Landroid/os/UserHandle;

    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    return v1

    .line 1026
    :cond_17
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1027
    iget-object v2, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v2

    .line 1028
    iget-boolean p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    const-string v3, "WifiPermissionsUtil"

    if-eqz p0, :cond_4c

    .line 1029
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "Packages for uid "

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4c
    if-nez v2, :cond_68

    .line 1032
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "isDeviceOwner(): could not find packages for packageName="

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " uid="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1036
    :cond_68
    array-length p0, v2

    move p1, v1

    :goto_6a
    if-ge p1, p0, :cond_79

    aget-object v3, v2, p1

    .line 1037
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_76

    const/4 p0, 0x1

    return p0

    :cond_76
    add-int/lit8 p1, p1, 0x1

    goto :goto_6a

    :cond_79
    return v1
.end method

.method public isDeviceOwner(ILjava/lang/String;)Z
    .registers 7

    .line 999
    const-string v0, "WifiPermissionsUtil"

    const/4 v1, 0x0

    if-nez p2, :cond_b

    .line 1000
    const-string p0, "isDeviceOwner: packageName is null, returning false"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1003
    :cond_b
    invoke-direct {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getDeviceOwner()Landroid/util/Pair;

    move-result-object v2

    .line 1004
    iget-boolean p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_24

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "deviceOwner:"

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24
    if-nez v2, :cond_27

    return v1

    .line 1009
    :cond_27
    iget-object p0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Landroid/os/UserHandle;

    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    iget-object p0, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Landroid/content/ComponentName;

    .line 1010
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    const/4 p0, 0x1

    return p0

    :cond_45
    return v1
.end method

.method public isGuestUser()Z
    .registers 3

    .line 1183
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    .line 1184
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getCurrentUser()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    const/4 v1, 0x0

    .line 1183
    invoke-virtual {v0, p0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/os/UserManager;

    .line 1185
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    if-nez p0, :cond_1d

    const/4 p0, 0x1

    return p0

    .line 1189
    :cond_1d
    invoke-virtual {p0}, Landroid/os/UserManager;->isGuestUser()Z

    move-result p0

    return p0
.end method

.method public isLegacyDeviceAdmin(ILjava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p2, :cond_b

    .line 1280
    const-string p0, "WifiPermissionsUtil"

    const-string p1, "isLegacyDeviceAdmin: packageName is null, returning false"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1284
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveDevicePolicyManagerFromUserContext(I)Landroid/app/admin/DevicePolicyManager;

    move-result-object p0

    if-nez p0, :cond_12

    return v0

    .line 1286
    :cond_12
    invoke-virtual {p0, p2}, Landroid/app/admin/DevicePolicyManager;->packageHasActiveAdmins(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isLocationModeEnabled()Z
    .registers 5

    .line 781
    invoke-direct {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveLocationManagerIfNecessary()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 783
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mLocationManager:Landroid/location/LocationManager;

    iget-object v2, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mWifiPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    .line 784
    invoke-virtual {v2}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getCurrentUser()I

    move-result v2

    .line 783
    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->isLocationEnabledForUser(Landroid/os/UserHandle;)Z

    move-result p0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_18} :catch_19

    return p0

    :catch_19
    move-exception v0

    .line 786
    const-string v2, "WifiPermissionsUtil"

    const-string v3, "Failure to get location mode via API, falling back to settings"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 787
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    const-string v2, "location_mode"

    invoke-virtual {v0, p0, v2, v1}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_2f

    const/4 v1, 0x1

    :cond_2f
    return v1
.end method

.method public isOemPrivilegedAdmin(I)Z
    .registers 4

    .line 1050
    iget-object v0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mOemPrivilegedAdminUidCache:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 1051
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mOemPrivilegedAdminUidCache:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_15

    .line 1053
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mOemPrivilegedAdminUidCache:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, v1}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_13
    move-exception p0

    goto :goto_27

    .line 1055
    :cond_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_13

    .line 1057
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isOemPrivilegedAdminNoCache(I)Z

    move-result v0

    .line 1059
    iget-object v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mOemPrivilegedAdminUidCache:Landroid/util/SparseBooleanArray;

    monitor-enter v1

    .line 1060
    :try_start_1d
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mOemPrivilegedAdminUidCache:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 1061
    monitor-exit v1

    return v0

    :catchall_24
    move-exception p0

    monitor-exit v1
    :try_end_26
    .catchall {:try_start_1d .. :try_end_26} :catchall_24

    throw p0

    .line 1055
    :goto_27
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_13

    throw p0
.end method

.method public isOrganizationOwnedDeviceAdmin(ILjava/lang/String;)Z
    .registers 3

    if-nez p2, :cond_7

    .line 1131
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceOwner(I)Z

    move-result p2

    goto :goto_b

    :cond_7
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceOwner(ILjava/lang/String;)Z

    move-result p2

    :goto_b
    if-nez p2, :cond_16

    .line 1132
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isProfileOwnerOfOrganizationOwnedDevice(I)Z

    move-result p0

    if-eqz p0, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x0

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x1

    return p0
.end method

.method public isProfileOwner(ILjava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p2, :cond_b

    .line 1091
    const-string p0, "WifiPermissionsUtil"

    const-string p1, "isProfileOwner: packageName is null, returning false"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1095
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveDevicePolicyManagerFromUserContext(I)Landroid/app/admin/DevicePolicyManager;

    move-result-object p0

    if-nez p0, :cond_12

    return v0

    .line 1097
    :cond_12
    invoke-virtual {p0, p2}, Landroid/app/admin/DevicePolicyManager;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isProfileOwnerOfOrganizationOwnedDevice(I)Z
    .registers 6

    .line 1106
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->retrieveDevicePolicyManagerFromUserContext(I)Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1110
    :cond_8
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result v2

    if-nez v2, :cond_f

    return v1

    .line 1113
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2f

    .line 1115
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "isProfileOwnerOfOrganizationOwnedDevice(): could not find packages for uid="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiPermissionsUtil"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1119
    :cond_2f
    array-length p1, p0

    move v2, v1

    :goto_31
    if-ge v2, p1, :cond_40

    aget-object v3, p0, v2

    .line 1120
    invoke-virtual {v0, v3}, Landroid/app/admin/DevicePolicyManager;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3d

    const/4 p0, 0x1

    return p0

    :cond_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    :cond_40
    return v1
.end method

.method public isSharedOrPrivateConfigUserRestrictionSet(Z)Z
    .registers 5

    .line 1390
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1392
    :try_start_4
    invoke-static {}, Lcom/android/wifi/x/android/multiuser/Flags;->userRestrictionConfigWifiSharedPrivate()Z

    move-result v2
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_20

    if-eqz v2, :cond_34

    .line 1398
    iget-object v2, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mUserManager:Landroid/os/UserManager;

    if-eqz p1, :cond_22

    .line 1394
    :try_start_e
    const-string p1, "no_config_wifi_shared"

    .line 1396
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getCurrentUser()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    .line 1394
    invoke-virtual {v2, p1, p0}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_20

    .line 1403
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_20
    move-exception p0

    goto :goto_39

    .line 1398
    :cond_22
    :try_start_22
    const-string p1, "no_config_wifi_private"

    .line 1400
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getCurrentUser()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    .line 1398
    invoke-virtual {v2, p1, p0}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0
    :try_end_30
    .catchall {:try_start_22 .. :try_end_30} :catchall_20

    .line 1403
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :cond_34
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_39
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1404
    throw p0
.end method

.method public isSignedWithPlatformKey(I)Z
    .registers 3

    .line 1369
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v0, 0x3e8

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public isSystem(Ljava/lang/String;I)Z
    .registers 7

    .line 1137
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 1139
    :try_start_5
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-static {p2}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v3
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_f} :catch_34
    .catchall {:try_start_5 .. :try_end_f} :catchall_15

    if-eqz v3, :cond_17

    .line 1150
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    :catchall_15
    move-exception p0

    goto :goto_30

    .line 1142
    :cond_17
    :try_start_17
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 1143
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 1142
    invoke-virtual {p0, p1, v2, p2}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 1144
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_27
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_27} :catch_34
    .catchall {:try_start_17 .. :try_end_27} :catchall_15

    and-int/lit16 p0, p0, 0x81

    if-eqz p0, :cond_2c

    const/4 v2, 0x1

    .line 1150
    :cond_2c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    :goto_30
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1151
    throw p0

    .line 1150
    :catch_34
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2
.end method

.method public isTargetSdkLessThan(Ljava/lang/String;II)Z
    .registers 8

    .line 329
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 332
    :try_start_5
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_20

    .line 334
    invoke-direct {p0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->createPackageContextAsUser(I)Landroid/content/Context;

    move-result-object p0
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_f} :catch_3b
    .catchall {:try_start_5 .. :try_end_f} :catchall_1e

    if-nez p0, :cond_15

    .line 350
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    .line 336
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getTargetSdkVersion(Ljava/lang/String;)I

    move-result p0

    goto :goto_30

    :catchall_1e
    move-exception p0

    goto :goto_37

    .line 339
    :cond_20
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 341
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p3

    .line 339
    invoke-virtual {p0, p1, v2, p3}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
    :try_end_30
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_30} :catch_3b
    .catchall {:try_start_15 .. :try_end_30} :catchall_1e

    :goto_30
    if-ge p0, p2, :cond_33

    const/4 v2, 0x1

    .line 350
    :cond_33
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    :goto_37
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 351
    throw p0

    .line 350
    :catch_3b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2
.end method
