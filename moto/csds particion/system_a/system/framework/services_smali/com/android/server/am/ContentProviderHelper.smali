.class public Lcom/android/server/am/ContentProviderHelper;
.super Ljava/lang/Object;
.source "ContentProviderHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/ContentProviderHelper$DevelopmentSettingsObserver;,
        Lcom/android/server/am/ContentProviderHelper$StartActivityRunnable;
    }
.end annotation


# static fields
.field private static final PROCESS_STATE_STATS_FORMAT:[I

.field private static final TAG:Ljava/lang/String; = "ContentProviderHelper"


# instance fields
.field private final mCloneProfileAuthorityRedirectionCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mLaunchingProviders:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ContentProviderRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mProcessStateStatsLongs:[J

.field private final mProviderMap:Lcom/android/server/am/ProviderMap;

.field private final mService:Lcom/android/server/am/ActivityManagerService;

.field private mSystemProvidersInstalled:Z


# direct methods
.method public static synthetic $r8$lambda$7SqNWgaMV7-OpTBuN-1CMmNHiyU(Lcom/android/server/am/ContentProviderHelper;Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/am/ContentProviderHelper;->lambda$checkContentProviderAssociation$4(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Cuz--ZRyWbI5VNWXF2ERo-dfHW4(Lcom/android/server/am/ContentProviderHelper;Ljava/lang/String;ILandroid/os/RemoteCallback;Landroid/os/Bundle;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/am/ContentProviderHelper;->lambda$getMimeTypeFilterAsync$0(Ljava/lang/String;ILandroid/os/RemoteCallback;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JV9jTPlBHAPZLxkKAqq24ds-FLE(Lcom/android/server/am/ContentProviderHelper;Ljava/lang/String;ILandroid/os/RemoteCallback;ILandroid/net/Uri;Landroid/os/Bundle;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/am/ContentProviderHelper;->lambda$getMimeTypeFilterAsync$1(Ljava/lang/String;ILandroid/os/RemoteCallback;ILandroid/net/Uri;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WgT9vu5eZilG5Q2yFu6AlQnBbWA(Lcom/android/server/am/ContentProviderHelper;Lcom/android/server/am/ContentProviderConnection;ZZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/am/ContentProviderHelper;->lambda$decProviderCountLocked$3(Lcom/android/server/am/ContentProviderConnection;ZZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ybb6ASgJllmnwf29cCLpR_JR-Yg(Lcom/android/server/am/ContentProviderHelper;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/ContentProviderHelper;->lambda$installEncryptionUnawareProviders$2(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmService(Lcom/android/server/am/ContentProviderHelper;)Lcom/android/server/am/ActivityManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 1718
    const/16 v0, 0x220

    const/16 v1, 0x2820

    const/16 v2, 0x20

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/am/ContentProviderHelper;->PROCESS_STATE_STATS_FORMAT:[I

    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Z)V
    .registers 5
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "createProviderMap"    # Z

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    .line 125
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mCloneProfileAuthorityRedirectionCache:Ljava/util/Map;

    .line 1724
    const/4 v0, 0x1

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mProcessStateStatsLongs:[J

    .line 128
    iput-object p1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 129
    if-eqz p2, :cond_22

    new-instance v0, Lcom/android/server/am/ProviderMap;

    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-direct {v0, v1}, Lcom/android/server/am/ProviderMap;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    iput-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    .line 130
    return-void
.end method

.method private canAccessContentProviderFromSdkSandbox(Landroid/content/pm/ProviderInfo;I)Z
    .registers 6
    .param p1, "cpi"    # Landroid/content/pm/ProviderInfo;
    .param p2, "callingUid"    # I

    .line 1994
    invoke-static {p2}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1995
    const/4 v0, 0x1

    return v0

    .line 1997
    :cond_8
    const-class v0, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    .line 1998
    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    .line 1999
    .local v0, "sdkSandboxManagerLocal":Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;
    if-eqz v0, :cond_17

    .line 2004
    invoke-interface {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;->canAccessContentProviderFromSdkSandbox(Landroid/content/pm/ProviderInfo;)Z

    move-result v1

    return v1

    .line 2000
    :cond_17
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "SdkSandboxManagerLocal not found when checking whether SDK sandbox uid may access the contentprovider."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private canClearIdentity(III)Z
    .registers 7
    .param p1, "callingPid"    # I
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I

    .line 1120
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p3, :cond_8

    .line 1121
    return v1

    .line 1123
    :cond_8
    const-string v0, "android.permission.INTERACT_ACROSS_USERS"

    const/4 v2, -0x1

    invoke-static {v0, p1, p2, v2, v1}, Lcom/android/server/am/ActivityManagerService;->checkComponentPermission(Ljava/lang/String;IIIZ)I

    move-result v0

    nop

    if-eqz v0, :cond_1d

    .line 1126
    const-string v0, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-static {v0, p1, p2, v2, v1}, Lcom/android/server/am/ActivityManagerService;->checkComponentPermission(Ljava/lang/String;IIIZ)I

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v1, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    nop

    .line 1123
    :goto_1e
    return v1
.end method

.method private checkAssociationAndPermissionLocked(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;IIZLjava/lang/String;J)V
    .registers 23
    .param p1, "callingApp"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "cpi"    # Landroid/content/pm/ProviderInfo;
    .param p3, "callingUid"    # I
    .param p4, "userId"    # I
    .param p5, "checkUser"    # Z
    .param p6, "cprName"    # Ljava/lang/String;
    .param p7, "startTime"    # J

    .line 736
    move-object v7, p0

    move-object v8, p1

    move-wide/from16 v9, p7

    move-object/from16 v11, p2

    move/from16 v12, p3

    invoke-direct {p0, p1, v12, v11}, Lcom/android/server/am/ContentProviderHelper;->checkContentProviderAssociation(Lcom/android/server/am/ProcessRecord;ILandroid/content/pm/ProviderInfo;)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .local v13, "msg":Ljava/lang/String;
    if-nez v0, :cond_43

    .line 740
    const-string/jumbo v0, "getContentProviderImpl: before checkContentProviderPermission"

    invoke-direct {p0, v9, v10, v0}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 741
    nop

    .line 742
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 743
    if-eqz v8, :cond_26

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_24
    move-object v6, v0

    goto :goto_28

    :cond_26
    const/4 v0, 0x0

    goto :goto_24

    .line 741
    :goto_28
    move-object v0, p0

    move-object/from16 v1, p2

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/am/ContentProviderHelper;->checkContentProviderPermission(Landroid/content/pm/ProviderInfo;IIIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .end local v13    # "msg":Ljava/lang/String;
    .local v1, "msg":Ljava/lang/String;
    if-nez v0, :cond_3d

    .line 747
    const-string/jumbo v0, "getContentProviderImpl: after checkContentProviderPermission"

    invoke-direct {p0, v9, v10, v0}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 748
    return-void

    .line 745
    :cond_3d
    new-instance v0, Ljava/lang/SecurityException;

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 737
    .end local v1    # "msg":Ljava/lang/String;
    .restart local v13    # "msg":Ljava/lang/String;
    :cond_43
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Content provider lookup "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " failed: association not allowed with package "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private checkContentProviderAssociation(Lcom/android/server/am/ProcessRecord;ILandroid/content/pm/ProviderInfo;)Ljava/lang/String;
    .registers 8
    .param p1, "callingApp"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "callingUid"    # I
    .param p3, "cpi"    # Landroid/content/pm/ProviderInfo;

    .line 1669
    if-nez p1, :cond_15

    .line 1670
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, p3, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v2, p3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, p2}, Lcom/android/server/am/ActivityManagerService;->validateAssociationAllowedLocked(Ljava/lang/String;ILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1671
    goto :goto_14

    :cond_12
    const-string v3, "<null>"

    .line 1670
    :goto_14
    return-object v3

    .line 1673
    :cond_15
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v0

    new-instance v1, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p3}, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/am/ContentProviderHelper;Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;)V

    invoke-virtual {v0, v1}, Lcom/android/server/am/PackageList;->searchEachPackage(Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1680
    .local v0, "r":Ljava/lang/String;
    return-object v0
.end method

.method private checkContentProviderPermission(Landroid/content/pm/ProviderInfo;IIIZLjava/lang/String;)Ljava/lang/String;
    .registers 24
    .param p1, "cpi"    # Landroid/content/pm/ProviderInfo;
    .param p2, "callingPid"    # I
    .param p3, "callingUid"    # I
    .param p4, "userId"    # I
    .param p5, "checkUser"    # Z
    .param p6, "appName"    # Ljava/lang/String;

    .line 1590
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v10, p2

    move/from16 v11, p3

    move/from16 v12, p5

    invoke-direct {v0, v1, v11}, Lcom/android/server/am/ContentProviderHelper;->canAccessContentProviderFromSdkSandbox(Landroid/content/pm/ProviderInfo;I)Z

    move-result v2

    if-nez v2, :cond_26

    .line 1591
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ContentProvider access not allowed from sdk sandbox UID. ProviderInfo: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1592
    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/ProviderInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1591
    return-object v2

    .line 1594
    :cond_26
    const/4 v2, 0x0

    .line 1595
    .local v2, "checkedGrants":Z
    const/4 v13, 0x0

    if-eqz v12, :cond_75

    .line 1597
    iget-object v3, v0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    move/from16 v14, p4

    invoke-virtual {v3, v14}, Lcom/android/server/am/UserController;->unsafeConvertIncomingUser(I)I

    move-result v15

    .line 1598
    .local v15, "tmpTargetUserId":I
    invoke-static/range {p3 .. p3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    if-eq v15, v3, :cond_49

    .line 1599
    iget-object v3, v0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mUgmInternal:Lcom/android/server/uri/UriGrantsManagerInternal;

    invoke-interface {v3, v11, v1, v15, v12}, Lcom/android/server/uri/UriGrantsManagerInternal;->checkAuthorityGrants(ILandroid/content/pm/ProviderInfo;IZ)Z

    move-result v3

    if-eqz v3, :cond_45

    .line 1601
    return-object v13

    .line 1603
    :cond_45
    const/4 v2, 0x1

    move/from16 v16, v2

    goto :goto_4b

    .line 1598
    :cond_49
    move/from16 v16, v2

    .line 1605
    .end local v2    # "checkedGrants":Z
    .local v16, "checkedGrants":Z
    :goto_4b
    iget-object v2, v0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkContentProviderPermissionLocked "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/am/UserController;->handleIncomingUser(IIIZILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 1608
    .end local p4    # "userId":I
    .local v2, "userId":I
    if-eq v2, v15, :cond_7a

    .line 1613
    const/4 v3, 0x0

    move/from16 v16, v3

    .end local v16    # "checkedGrants":Z
    .local v3, "checkedGrants":Z
    goto :goto_7a

    .line 1595
    .end local v3    # "checkedGrants":Z
    .end local v15    # "tmpTargetUserId":I
    .local v2, "checkedGrants":Z
    .restart local p4    # "userId":I
    :cond_75
    move/from16 v14, p4

    move/from16 v16, v2

    move v2, v14

    .line 1616
    .end local p4    # "userId":I
    .local v2, "userId":I
    .restart local v16    # "checkedGrants":Z
    :cond_7a
    :goto_7a
    iget-object v3, v1, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    iget-object v4, v1, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-boolean v5, v1, Landroid/content/pm/ProviderInfo;->exported:Z

    invoke-static {v3, v10, v11, v4, v5}, Lcom/android/server/am/ActivityManagerService;->checkComponentPermission(Ljava/lang/String;IIIZ)I

    move-result v3

    if-nez v3, :cond_89

    .line 1619
    return-object v13

    .line 1621
    :cond_89
    iget-object v3, v1, Landroid/content/pm/ProviderInfo;->writePermission:Ljava/lang/String;

    iget-object v4, v1, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-boolean v5, v1, Landroid/content/pm/ProviderInfo;->exported:Z

    invoke-static {v3, v10, v11, v4, v5}, Lcom/android/server/am/ActivityManagerService;->checkComponentPermission(Ljava/lang/String;IIIZ)I

    move-result v3

    if-nez v3, :cond_98

    .line 1624
    return-object v13

    .line 1627
    :cond_98
    iget-object v3, v1, Landroid/content/pm/ProviderInfo;->pathPermissions:[Landroid/content/pm/PathPermission;

    .line 1628
    .local v3, "pps":[Landroid/content/pm/PathPermission;
    if-eqz v3, :cond_ca

    .line 1629
    array-length v4, v3

    .line 1630
    .local v4, "i":I
    :goto_9d
    if-lez v4, :cond_ca

    .line 1631
    add-int/lit8 v4, v4, -0x1

    .line 1632
    aget-object v5, v3, v4

    .line 1633
    .local v5, "pp":Landroid/content/pm/PathPermission;
    invoke-virtual {v5}, Landroid/content/pm/PathPermission;->getReadPermission()Ljava/lang/String;

    move-result-object v6

    .line 1634
    .local v6, "pprperm":Ljava/lang/String;
    if-eqz v6, :cond_b6

    iget-object v7, v1, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v7, v7, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-boolean v8, v1, Landroid/content/pm/ProviderInfo;->exported:Z

    invoke-static {v6, v10, v11, v7, v8}, Lcom/android/server/am/ActivityManagerService;->checkComponentPermission(Ljava/lang/String;IIIZ)I

    move-result v7

    if-nez v7, :cond_b6

    .line 1637
    return-object v13

    .line 1639
    :cond_b6
    invoke-virtual {v5}, Landroid/content/pm/PathPermission;->getWritePermission()Ljava/lang/String;

    move-result-object v7

    .line 1640
    .local v7, "ppwperm":Ljava/lang/String;
    if-eqz v7, :cond_c9

    iget-object v8, v1, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v8, v8, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-boolean v9, v1, Landroid/content/pm/ProviderInfo;->exported:Z

    invoke-static {v7, v10, v11, v8, v9}, Lcom/android/server/am/ActivityManagerService;->checkComponentPermission(Ljava/lang/String;IIIZ)I

    move-result v8

    if-nez v8, :cond_c9

    .line 1643
    return-object v13

    .line 1645
    .end local v5    # "pp":Landroid/content/pm/PathPermission;
    .end local v6    # "pprperm":Ljava/lang/String;
    .end local v7    # "ppwperm":Ljava/lang/String;
    :cond_c9
    goto :goto_9d

    .line 1647
    .end local v4    # "i":I
    :cond_ca
    nop

    nop

    if-nez v16, :cond_d9

    iget-object v4, v0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mUgmInternal:Lcom/android/server/uri/UriGrantsManagerInternal;

    .line 1648
    invoke-interface {v4, v11, v1, v2, v12}, Lcom/android/server/uri/UriGrantsManagerInternal;->checkAuthorityGrants(ILandroid/content/pm/ProviderInfo;IZ)Z

    move-result v4

    if-eqz v4, :cond_d9

    .line 1649
    return-object v13

    .line 1653
    :cond_d9
    iget-boolean v4, v1, Landroid/content/pm/ProviderInfo;->exported:Z

    if-nez v4, :cond_f3

    .line 1654
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " that is not exported from UID "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .local v4, "suffix":Ljava/lang/String;
    goto :goto_11d

    .line 1655
    .end local v4    # "suffix":Ljava/lang/String;
    :cond_f3
    const-string v4, "android.permission.MANAGE_DOCUMENTS"

    iget-object v5, v1, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_100

    .line 1656
    const-string v4, " requires that you obtain access using ACTION_OPEN_DOCUMENT or related APIs"

    .restart local v4    # "suffix":Ljava/lang/String;
    goto :goto_11d

    .line 1658
    .end local v4    # "suffix":Ljava/lang/String;
    :cond_100
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " requires "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " or "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Landroid/content/pm/ProviderInfo;->writePermission:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1660
    .restart local v4    # "suffix":Ljava/lang/String;
    :goto_11d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Permission Denial: opening provider "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " from "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1661
    if-eqz p6, :cond_136

    move-object/from16 v6, p6

    goto :goto_138

    :cond_136
    const-string v6, "(null)"

    :goto_138
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " (pid="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", uid="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1663
    .local v5, "msg":Ljava/lang/String;
    const-string v6, "ContentProviderHelper"

    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1664
    return-object v5
.end method

.method private checkGetAnyTypePermission(II)Z
    .registers 5
    .param p1, "callingUid"    # I
    .param p2, "callingPid"    # I

    .line 1105
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string v1, "android.permission.GET_ANY_PROVIDER_TYPE"

    invoke-virtual {v0, v1, p2, p1}, Lcom/android/server/am/ActivityManagerService;->checkPermission(Ljava/lang/String;II)I

    move-result v0

    if-nez v0, :cond_c

    .line 1107
    const/4 v0, 0x1

    return v0

    .line 1109
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private checkTime(JLjava/lang/String;)V
    .registers 18
    .param p1, "startTime"    # J
    .param p3, "where"    # Ljava/lang/String;

    .line 1942
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1943
    .local v0, "now":J
    sub-long v2, v0, p1

    .line 1944
    .local v2, "actualTime":J
    const-wide/16 v4, 0x32

    cmp-long v4, v2, v4

    if-lez v4, :cond_6f

    .line 1947
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Slow operation: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "ms so far, now at "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1948
    .local v4, "reason":Ljava/lang/String;
    const-string v6, "ContentProviderHelper"

    invoke-static {v6, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1949
    const-wide/16 v6, 0x7d0

    cmp-long v8, v2, v6

    const-string v9, "Slow operation"

    const-string v10, ">"

    const-string v11, "ContentProviderHelper=<"

    if-gez v8, :cond_55

    const-wide/16 v12, 0xc8

    cmp-long v8, v2, v12

    if-lez v8, :cond_55

    .line 1950
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9, v2, v3}, Lcom/journey/system/SystemLagEvent;->dataSmartEvent(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_71

    .line 1951
    :cond_55
    cmp-long v6, v2, v6

    if-ltz v6, :cond_71

    .line 1952
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9, v2, v3}, Lcom/journey/system/SystemLagEvent;->reportSystemPerformance(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_71

    .line 1944
    .end local v4    # "reason":Ljava/lang/String;
    :cond_6f
    move-object/from16 v5, p3

    .line 1956
    :cond_71
    :goto_71
    return-void
.end method

.method private decProviderCountLocked(Lcom/android/server/am/ContentProviderConnection;Lcom/android/server/am/ContentProviderRecord;Landroid/os/IBinder;ZZZ)Z
    .registers 12
    .param p1, "conn"    # Lcom/android/server/am/ContentProviderConnection;
    .param p2, "cpr"    # Lcom/android/server/am/ContentProviderRecord;
    .param p3, "externalProcessToken"    # Landroid/os/IBinder;
    .param p4, "stable"    # Z
    .param p5, "enforceDelay"    # Z
    .param p6, "updateOomAdj"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1516
    const/4 v0, 0x0

    if-nez p1, :cond_7

    .line 1517
    invoke-virtual {p2, p3}, Lcom/android/server/am/ContentProviderRecord;->removeExternalProcessHandleLocked(Landroid/os/IBinder;)Z

    .line 1518
    return v0

    .line 1521
    :cond_7
    invoke-virtual {p1}, Lcom/android/server/am/ContentProviderConnection;->totalRefCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_12

    .line 1522
    invoke-virtual {p1, p4}, Lcom/android/server/am/ContentProviderConnection;->decrementCount(Z)I

    .line 1523
    return v0

    .line 1525
    :cond_12
    if-eqz p5, :cond_23

    .line 1528
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p4, p6}, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/am/ContentProviderHelper;Lcom/android/server/am/ContentProviderConnection;ZZ)V

    const-wide/16 v3, 0x1388

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_26

    .line 1532
    :cond_23
    invoke-direct {p0, p1, p4, p6}, Lcom/android/server/am/ContentProviderHelper;->handleProviderRemoval(Lcom/android/server/am/ContentProviderConnection;ZZ)V

    .line 1534
    :goto_26
    return v2
.end method

.method private getContentProviderImpl(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;ZI)Landroid/app/ContentProviderHolder;
    .registers 84
    .param p1, "caller"    # Landroid/app/IApplicationThread;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "token"    # Landroid/os/IBinder;
    .param p4, "callingUid"    # I
    .param p5, "callingPackage"    # Ljava/lang/String;
    .param p6, "callingTag"    # Ljava/lang/String;
    .param p7, "stable"    # Z
    .param p8, "userId"    # I

    .line 177
    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p2

    move/from16 v12, p4

    move-object/from16 v11, p5

    move/from16 v1, p8

    const/4 v2, 0x0

    .line 178
    .local v2, "cpr":Lcom/android/server/am/ContentProviderRecord;
    const/16 v35, 0x0

    .line 179
    .local v35, "conn":Lcom/android/server/am/ContentProviderConnection;
    const/4 v3, 0x0

    .line 180
    .local v3, "cpi":Landroid/content/pm/ProviderInfo;
    const/4 v4, 0x0

    .line 181
    .local v4, "providerRunning":Z
    move/from16 v22, p8

    .line 182
    .local v22, "expectedUserId":I
    iget-object v10, v15, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v10

    .line 183
    :try_start_19
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    move-wide v8, v5

    .line 184
    .local v8, "startTime":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v5
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_10f8

    move-wide v6, v5

    .line 186
    .local v6, "startTimeNs":J
    const/4 v5, 0x0

    .line 187
    .local v5, "r":Lcom/android/server/am/ProcessRecord;
    if-eqz v14, :cond_96

    .line 188
    move-object/from16 v16, v2

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v16, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_28
    iget-object v2, v15, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v2, v14}, Lcom/android/server/am/ActivityManagerService;->getRecordForAppLOSP(Landroid/app/IApplicationThread;)Lcom/android/server/am/ProcessRecord;

    move-result-object v2

    move-object v5, v2

    .line 189
    if-eqz v5, :cond_37

    move-object/from16 v17, v3

    move/from16 v18, v4

    goto/16 :goto_9c

    .line 190
    :cond_37
    new-instance v2, Ljava/lang/SecurityException;
    :try_end_39
    .catchall {:try_start_28 .. :try_end_39} :catchall_86

    move-object/from16 v17, v3

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v17, "cpi":Landroid/content/pm/ProviderInfo;
    :try_start_3b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_76

    move/from16 v18, v4

    .end local v4    # "providerRunning":Z
    .local v18, "providerRunning":Z
    :try_start_42
    const-string v4, "Unable to find app for caller "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " (pid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") when getting content provider "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v18    # "providerRunning":Z
    .end local v22    # "expectedUserId":I
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    .end local p8    # "userId":I
    throw v2
    :try_end_66
    .catchall {:try_start_42 .. :try_end_66} :catchall_66

    .line 671
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "startTimeNs":J
    .end local v8    # "startTime":J
    .restart local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v18    # "providerRunning":Z
    .restart local v22    # "expectedUserId":I
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    .restart local p8    # "userId":I
    :catchall_66
    move-exception v0

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object v1, v0

    move-object v15, v13

    goto/16 :goto_1106

    .end local v18    # "providerRunning":Z
    .restart local v4    # "providerRunning":Z
    :catchall_76
    move-exception v0

    move/from16 v18, v4

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move-object v1, v0

    move-object v15, v13

    .end local v4    # "providerRunning":Z
    .restart local v18    # "providerRunning":Z
    goto/16 :goto_1106

    .end local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v18    # "providerRunning":Z
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v4    # "providerRunning":Z
    :catchall_86
    move-exception v0

    move-object/from16 v17, v3

    move/from16 v18, v4

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v2, v16

    move-object v1, v0

    move-object v15, v13

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v4    # "providerRunning":Z
    .restart local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v18    # "providerRunning":Z
    goto/16 :goto_1106

    .line 187
    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v18    # "providerRunning":Z
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v4    # "providerRunning":Z
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "startTimeNs":J
    .restart local v8    # "startTime":J
    :cond_96
    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move/from16 v18, v4

    .line 196
    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v4    # "providerRunning":Z
    .restart local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v18    # "providerRunning":Z
    :goto_9c
    const/4 v2, 0x1

    .line 198
    .local v2, "checkCrossUser":Z
    :try_start_9d
    const-string/jumbo v3, "getContentProviderImpl: getProviderByName"

    invoke-direct {v15, v8, v9, v3}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 200
    const-class v3, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/UserManagerInternal;

    move-object v4, v3

    .line 210
    .local v4, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    invoke-virtual {v4, v1}, Lcom/android/server/pm/UserManagerInternal;->getUserProperties(I)Landroid/content/pm/UserProperties;

    move-result-object v3
    :try_end_b0
    .catchall {:try_start_9d .. :try_end_b0} :catchall_10e9

    move-object/from16 v43, v3

    .line 211
    .local v43, "userProps":Landroid/content/pm/UserProperties;
    if-eqz v43, :cond_bd

    .line 212
    :try_start_b4
    invoke-virtual/range {v43 .. v43}, Landroid/content/pm/UserProperties;->isMediaSharedWithParent()Z

    move-result v20
    :try_end_b8
    .catchall {:try_start_b4 .. :try_end_b8} :catchall_66

    if-eqz v20, :cond_bd

    const/16 v20, 0x1

    goto :goto_bf

    :cond_bd
    const/16 v20, 0x0

    :goto_bf
    move/from16 v44, v20

    .line 213
    .local v44, "isMediaSharedWithParent":Z
    :try_start_c1
    invoke-direct {v15, v13}, Lcom/android/server/am/ContentProviderHelper;->isAuthorityRedirectedForCloneProfileCached(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_c9

    if-nez v44, :cond_ca

    :cond_c9
    goto :goto_d0

    :cond_ca
    move/from16 v23, v2

    move-object/from16 v2, v16

    goto/16 :goto_143

    .line 215
    :goto_d0
    iget-object v3, v15, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v3, v13, v1}, Lcom/android/server/am/ProviderMap;->getProviderByName(Ljava/lang/String;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v3
    :try_end_d6
    .catchall {:try_start_c1 .. :try_end_d6} :catchall_10e9

    .line 219
    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v3, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_d6
    invoke-direct {v15, v13}, Lcom/android/server/am/ContentProviderHelper;->isAuthorityRedirectedForCloneProfileCached(Ljava/lang/String;)Z

    move-result v16
    :try_end_da
    .catchall {:try_start_d6 .. :try_end_da} :catchall_10d7

    if-eqz v16, :cond_13d

    .line 220
    :try_start_dc
    invoke-static/range {p4 .. p4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v16

    move/from16 v21, v16

    .line 221
    .local v21, "callingUserId":I
    nop

    .line 222
    move/from16 v23, v2

    move/from16 v2, v21

    .end local v21    # "callingUserId":I
    .local v2, "callingUserId":I
    .local v23, "checkCrossUser":Z
    invoke-virtual {v4, v2}, Lcom/android/server/pm/UserManagerInternal;->getUserProperties(I)Landroid/content/pm/UserProperties;

    move-result-object v16
    :try_end_eb
    .catchall {:try_start_dc .. :try_end_eb} :catchall_12b

    .line 223
    .local v16, "userPropsCallingUser":Landroid/content/pm/UserProperties;
    if-eqz v16, :cond_105

    .line 225
    :try_start_ed
    invoke-virtual/range {v16 .. v16}, Landroid/content/pm/UserProperties;->isMediaSharedWithParent()Z

    move-result v21
    :try_end_f1
    .catchall {:try_start_ed .. :try_end_f1} :catchall_f6

    if-eqz v21, :cond_105

    const/16 v21, 0x1

    goto :goto_107

    .line 671
    .end local v2    # "callingUserId":I
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "startTimeNs":J
    .end local v8    # "startTime":J
    .end local v16    # "userPropsCallingUser":Landroid/content/pm/UserProperties;
    .end local v23    # "checkCrossUser":Z
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    :catchall_f6
    move-exception v0

    move v8, v1

    move-object v2, v3

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object v1, v0

    move-object v15, v13

    goto/16 :goto_1106

    .line 225
    .restart local v2    # "callingUserId":I
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "startTimeNs":J
    .restart local v8    # "startTime":J
    .restart local v16    # "userPropsCallingUser":Landroid/content/pm/UserProperties;
    .restart local v23    # "checkCrossUser":Z
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    :cond_105
    const/16 v21, 0x0

    :goto_107
    nop

    .line 226
    .local v21, "isMediaSharedWithParentForCallingUser":Z
    if-eqz v21, :cond_128

    .line 227
    move-object/from16 v24, v3

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v24, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_10c
    invoke-virtual {v4, v2}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result v3
    :try_end_110
    .catchall {:try_start_10c .. :try_end_110} :catchall_118

    if-ne v3, v1, :cond_141

    .line 228
    const/4 v3, 0x0

    move/from16 v23, v3

    move-object/from16 v2, v24

    .end local v23    # "checkCrossUser":Z
    .local v3, "checkCrossUser":Z
    goto :goto_143

    .line 671
    .end local v2    # "callingUserId":I
    .end local v3    # "checkCrossUser":Z
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "startTimeNs":J
    .end local v8    # "startTime":J
    .end local v16    # "userPropsCallingUser":Landroid/content/pm/UserProperties;
    .end local v21    # "isMediaSharedWithParentForCallingUser":Z
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    :catchall_118
    move-exception v0

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v2, v24

    move-object v1, v0

    move-object v15, v13

    goto/16 :goto_1106

    .line 226
    .end local v24    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "callingUserId":I
    .local v3, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "startTimeNs":J
    .restart local v8    # "startTime":J
    .restart local v16    # "userPropsCallingUser":Landroid/content/pm/UserProperties;
    .restart local v21    # "isMediaSharedWithParentForCallingUser":Z
    .restart local v23    # "checkCrossUser":Z
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    :cond_128
    move-object/from16 v24, v3

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v24    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_141

    .line 671
    .end local v2    # "callingUserId":I
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "startTimeNs":J
    .end local v8    # "startTime":J
    .end local v16    # "userPropsCallingUser":Landroid/content/pm/UserProperties;
    .end local v21    # "isMediaSharedWithParentForCallingUser":Z
    .end local v23    # "checkCrossUser":Z
    .end local v24    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .restart local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_12b
    move-exception v0

    move-object/from16 v24, v3

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v2, v24

    move-object v1, v0

    move-object v15, v13

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v24    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :goto_13b
    goto/16 :goto_1106

    .line 219
    .end local v24    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v2, "checkCrossUser":Z
    .restart local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "startTimeNs":J
    .restart local v8    # "startTime":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    :cond_13d
    move/from16 v23, v2

    move-object/from16 v24, v3

    .line 234
    .end local v2    # "checkCrossUser":Z
    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v23    # "checkCrossUser":Z
    .restart local v24    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_141
    :goto_141
    move-object/from16 v2, v24

    .end local v24    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v2, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :goto_143
    if-nez v2, :cond_1f0

    if-eqz v1, :cond_1f0

    .line 235
    :try_start_147
    iget-object v3, v15, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    move-wide/from16 v25, v6

    const/4 v6, 0x0

    .end local v6    # "startTimeNs":J
    .local v25, "startTimeNs":J
    invoke-virtual {v3, v13, v6}, Lcom/android/server/am/ProviderMap;->getProviderByName(Ljava/lang/String;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v3
    :try_end_150
    .catchall {:try_start_147 .. :try_end_150} :catchall_1e2

    move-object v2, v3

    .line 236
    if-eqz v2, :cond_1d6

    .line 237
    :try_start_153
    iget-object v3, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;
    :try_end_155
    .catchall {:try_start_153 .. :try_end_155} :catchall_1c6

    .line 239
    .end local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v3, "cpi":Landroid/content/pm/ProviderInfo;
    :try_start_155
    iget-object v7, v15, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v3, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;
    :try_end_159
    .catchall {:try_start_155 .. :try_end_159} :catchall_1b8

    move-object/from16 v16, v2

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v16, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_15b
    iget-object v2, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    move-wide/from16 v27, v8

    .end local v8    # "startTime":J
    .local v27, "startTime":J
    iget-object v8, v3, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    iget v9, v3, Landroid/content/pm/ProviderInfo;->flags:I

    invoke-virtual {v7, v6, v2, v8, v9}, Lcom/android/server/am/ActivityManagerService;->isSingleton(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_193

    iget-object v2, v15, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 242
    if-nez v5, :cond_16f

    move v6, v12

    goto :goto_171

    :cond_16f
    iget v6, v5, Lcom/android/server/am/ProcessRecord;->uid:I

    :goto_171
    iget-object v7, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v7, v7, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 241
    invoke-virtual {v2, v6, v7}, Lcom/android/server/am/ActivityManagerService;->isValidSingletonCall(II)Z

    move-result v2

    if-eqz v2, :cond_193

    .line 243
    const/4 v1, 0x0

    .line 244
    .end local p8    # "userId":I
    .local v1, "userId":I
    const/16 v23, 0x0

    move v8, v1

    move-object/from16 v9, v16

    move/from16 v45, v23

    goto/16 :goto_1fa

    .line 671
    .end local v1    # "userId":I
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v23    # "checkCrossUser":Z
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .restart local p8    # "userId":I
    :catchall_185
    move-exception v0

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v2, v16

    move/from16 v4, v18

    move-object v1, v0

    move-object v15, v13

    goto/16 :goto_1106

    .line 245
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v23    # "checkCrossUser":Z
    .restart local v25    # "startTimeNs":J
    .restart local v27    # "startTime":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    :cond_193
    invoke-direct {v15, v13}, Lcom/android/server/am/ContentProviderHelper;->isAuthorityRedirectedForCloneProfileCached(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b0

    .line 246
    if-eqz v44, :cond_1a9

    .line 247
    invoke-virtual {v4, v1}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result v2
    :try_end_19f
    .catchall {:try_start_15b .. :try_end_19f} :catchall_185

    move v1, v2

    .line 248
    .end local p8    # "userId":I
    .restart local v1    # "userId":I
    const/16 v23, 0x0

    move v8, v1

    move-object/from16 v9, v16

    move/from16 v45, v23

    goto/16 :goto_1fa

    .line 246
    .end local v1    # "userId":I
    .restart local p8    # "userId":I
    :cond_1a9
    move v8, v1

    move-object/from16 v9, v16

    move/from16 v45, v23

    goto/16 :goto_1fa

    .line 251
    :cond_1b0
    const/4 v2, 0x0

    .line 252
    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    const/4 v3, 0x0

    move v8, v1

    move-object v9, v2

    move/from16 v45, v23

    goto/16 :goto_1fa

    .line 671
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v23    # "checkCrossUser":Z
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    :catchall_1b8
    move-exception v0

    move-object/from16 v16, v2

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move/from16 v4, v18

    move-object v1, v0

    move-object v15, v13

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_1106

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_1c6
    move-exception v0

    move-object/from16 v16, v2

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object v1, v0

    move-object v15, v13

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_1106

    .line 236
    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v8    # "startTime":J
    .restart local v23    # "checkCrossUser":Z
    .restart local v25    # "startTimeNs":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    :cond_1d6
    move-object/from16 v16, v2

    move-wide/from16 v27, v8

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v8    # "startTime":J
    .restart local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v27    # "startTime":J
    move v8, v1

    move-object/from16 v9, v16

    move-object/from16 v3, v17

    move/from16 v45, v23

    goto :goto_1fa

    .line 671
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v23    # "checkCrossUser":Z
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_1e2
    move-exception v0

    move v8, v1

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object v1, v0

    move-object v15, v13

    goto/16 :goto_1106

    .line 234
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "startTimeNs":J
    .restart local v8    # "startTime":J
    .restart local v23    # "checkCrossUser":Z
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    :cond_1f0
    move-wide/from16 v25, v6

    move-wide/from16 v27, v8

    .line 257
    .end local v6    # "startTimeNs":J
    .end local v8    # "startTime":J
    .restart local v25    # "startTimeNs":J
    .restart local v27    # "startTime":J
    move v8, v1

    move-object v9, v2

    move-object/from16 v3, v17

    move/from16 v45, v23

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v23    # "checkCrossUser":Z
    .end local p8    # "userId":I
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v8, "userId":I
    .local v9, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v45, "checkCrossUser":Z
    :goto_1fa
    const/4 v1, 0x0

    .line 258
    .local v1, "dyingProc":Lcom/android/server/am/ProcessRecord;
    if-eqz v9, :cond_25f

    :try_start_1fd
    iget-object v2, v9, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    if-eqz v2, :cond_25f

    .line 259
    iget-object v2, v9, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v2
    :try_end_207
    .catchall {:try_start_1fd .. :try_end_207} :catchall_253

    if-nez v2, :cond_20b

    const/4 v2, 0x1

    goto :goto_20c

    :cond_20b
    const/4 v2, 0x0

    .line 266
    .end local v18    # "providerRunning":Z
    .local v2, "providerRunning":Z
    :goto_20c
    :try_start_20c
    iget-object v6, v9, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v6

    if-eqz v6, :cond_24c

    iget-object v6, v9, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->isKilledByAm()Z

    move-result v6

    if-eqz v6, :cond_24c

    .line 267
    const-string v6, "ContentProviderHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p8, v1

    .end local v1    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .local p8, "dyingProc":Lcom/android/server/am/ProcessRecord;
    iget-object v1, v9, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessRecord;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " was killed by AM but isn\'t really dead"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    iget-object v1, v9, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;
    :try_end_23c
    .catchall {:try_start_20c .. :try_end_23c} :catchall_241

    move-object/from16 v46, v1

    move/from16 v47, v2

    .end local p8    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v1    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    goto :goto_265

    .line 671
    .end local v1    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    :catchall_241
    move-exception v0

    move-object v1, v0

    move v4, v2

    move-object v2, v9

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object v15, v13

    goto/16 :goto_1106

    .line 266
    .restart local v1    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v25    # "startTimeNs":J
    .restart local v27    # "startTime":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    :cond_24c
    move-object/from16 p8, v1

    .line 273
    .end local v1    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local p8    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v46, p8

    move/from16 v47, v2

    goto :goto_265

    .line 671
    .end local v2    # "providerRunning":Z
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local p8    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v18    # "providerRunning":Z
    :catchall_253
    move-exception v0

    move-object v1, v0

    move-object v2, v9

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move/from16 v4, v18

    move-object v15, v13

    goto/16 :goto_1106

    .line 258
    .restart local v1    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v25    # "startTimeNs":J
    .restart local v27    # "startTime":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    :cond_25f
    move-object/from16 p8, v1

    .line 273
    .end local v1    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local p8    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v46, p8

    move/from16 v47, v18

    .end local v18    # "providerRunning":Z
    .end local p8    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .local v46, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .local v47, "providerRunning":Z
    :goto_265
    if-eqz v5, :cond_27c

    .line 274
    :try_start_267
    iget-object v1, v5, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v1
    :try_end_26d
    .catchall {:try_start_267 .. :try_end_26d} :catchall_270

    :goto_26d
    move/from16 v30, v1

    goto :goto_27e

    .line 671
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    :catchall_270
    move-exception v0

    move-object v1, v0

    move-object v2, v9

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move/from16 v4, v47

    move-object v15, v13

    goto/16 :goto_1106

    .line 274
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v25    # "startTimeNs":J
    .restart local v27    # "startTime":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    :cond_27c
    const/4 v1, -0x1

    goto :goto_26d

    :goto_27e
    nop

    .line 276
    .local v30, "callingProcessState":I
    const-wide/16 v6, 0x0

    const/4 v2, 0x0

    if-eqz v47, :cond_592

    .line 277
    :try_start_284
    iget-object v1, v9, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;
    :try_end_286
    .catchall {:try_start_284 .. :try_end_286} :catchall_57e

    move-object v3, v1

    .line 280
    if-eqz v5, :cond_30f

    :try_start_289
    invoke-virtual {v9, v5}, Lcom/android/server/am/ContentProviderRecord;->canRunHere(Lcom/android/server/am/ProcessRecord;)Z

    move-result v1

    if-eqz v1, :cond_30f

    .line 281
    iget-object v1, v9, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    .line 282
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7
    :try_end_295
    .catchall {:try_start_289 .. :try_end_295} :catchall_2fe

    .line 281
    move-object/from16 v1, p0

    move-object v6, v2

    move-object v2, v5

    move-object/from16 p8, v3

    const/4 v14, 0x1

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .local p8, "cpi":Landroid/content/pm/ProviderInfo;
    move-object/from16 v48, v4

    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .local v48, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    move/from16 v4, p4

    move-object/from16 v49, v5

    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .local v49, "r":Lcom/android/server/am/ProcessRecord;
    move v5, v8

    move-object v12, v6

    move-wide/from16 v50, v25

    .end local v25    # "startTimeNs":J
    .local v50, "startTimeNs":J
    move/from16 v6, v45

    move/from16 v54, v8

    move-object v11, v9

    move-wide/from16 v52, v27

    .end local v8    # "userId":I
    .end local v9    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v27    # "startTime":J
    .local v11, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v52, "startTime":J
    .local v54, "userId":I
    move-wide/from16 v8, v52

    :try_start_2af
    invoke-direct/range {v1 .. v9}, Lcom/android/server/am/ContentProviderHelper;->checkAssociationAndPermissionLocked(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;IIZLjava/lang/String;J)V

    .line 288
    invoke-virtual {v11, v12, v14}, Lcom/android/server/am/ContentProviderRecord;->newHolder(Lcom/android/server/am/ContentProviderConnection;Z)Landroid/app/ContentProviderHolder;

    move-result-object v1

    .line 290
    .local v1, "holder":Landroid/app/ContentProviderHolder;
    iput-object v12, v1, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    .line 291
    move-object/from16 v8, v49

    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v8, "r":Lcom/android/server/am/ProcessRecord;
    iget v2, v8, Lcom/android/server/am/ProcessRecord;->uid:I
    :try_end_2bc
    .catchall {:try_start_2af .. :try_end_2bc} :catchall_2ec

    move-object/from16 v9, p8

    .end local p8    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v9, "cpi":Landroid/content/pm/ProviderInfo;
    :try_start_2be
    iget-object v3, v9, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    const/16 v32, 0x0

    const-wide/16 v33, 0x0

    const/16 v23, 0x1dd

    const/16 v26, 0x1

    const/16 v27, 0x1

    move/from16 v24, v2

    move/from16 v25, p4

    move-object/from16 v28, v3

    move-object/from16 v29, p5

    move/from16 v31, v30

    invoke-static/range {v23 .. v34}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIILjava/lang/String;Ljava/lang/String;IIZJ)V

    .line 299
    monitor-exit v10
    :try_end_2d8
    .catchall {:try_start_2be .. :try_end_2d8} :catchall_2dc

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-object v1

    .line 671
    .end local v1    # "holder":Landroid/app/ContentProviderHolder;
    .end local v8    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    .end local v52    # "startTime":J
    :catchall_2dc
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v9

    move-object/from16 v23, v10

    move-object v2, v11

    move-object v14, v15

    move/from16 v4, v47

    move/from16 v8, v54

    move-object v15, v13

    goto/16 :goto_1106

    .end local v9    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local p8    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_2ec
    move-exception v0

    move-object/from16 v9, p8

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v9

    move-object/from16 v23, v10

    move-object v2, v11

    move-object v14, v15

    move/from16 v4, v47

    move/from16 v8, v54

    move-object v15, v13

    .end local p8    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v9    # "cpi":Landroid/content/pm/ProviderInfo;
    goto/16 :goto_1106

    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v54    # "userId":I
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v8, "userId":I
    .local v9, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_2fe
    move-exception v0

    move/from16 v54, v8

    move-object v11, v9

    move-object v9, v3

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v23, v10

    move-object v2, v11

    move-object v14, v15

    move/from16 v4, v47

    move-object v15, v13

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v8    # "userId":I
    .local v9, "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v54    # "userId":I
    goto/16 :goto_1106

    .line 280
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v54    # "userId":I
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v8    # "userId":I
    .local v9, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v25    # "startTimeNs":J
    .restart local v27    # "startTime":J
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    :cond_30f
    move-object v12, v2

    move-object/from16 v48, v4

    move/from16 v54, v8

    move-object v11, v9

    move-wide/from16 v50, v25

    move-wide/from16 v52, v27

    const/4 v14, 0x1

    move-object v9, v3

    move-object v8, v5

    .line 305
    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .local v8, "r":Lcom/android/server/am/ProcessRecord;
    .local v9, "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    .restart local v52    # "startTime":J
    .restart local v54    # "userId":I
    :try_start_31c
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1
    :try_end_320
    .catch Landroid/os/RemoteException; {:try_start_31c .. :try_end_320} :catch_350
    .catchall {:try_start_31c .. :try_end_320} :catchall_33f

    .line 306
    move/from16 v5, v54

    .end local v54    # "userId":I
    .local v5, "userId":I
    :try_start_322
    invoke-interface {v1, v13, v6, v7, v5}, Landroid/content/pm/IPackageManager;->resolveContentProvider(Ljava/lang/String;JI)Landroid/content/pm/ProviderInfo;

    move-result-object v1
    :try_end_326
    .catch Landroid/os/RemoteException; {:try_start_322 .. :try_end_326} :catch_33d
    .catchall {:try_start_322 .. :try_end_326} :catchall_32d

    if-nez v1, :cond_33c

    .line 307
    :try_start_328
    monitor-exit v10
    :try_end_329
    .catchall {:try_start_328 .. :try_end_329} :catchall_32d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-object v12

    .line 671
    .end local v8    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    .end local v52    # "startTime":J
    :catchall_32d
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move v8, v5

    move-object v3, v9

    move-object/from16 v23, v10

    move-object v2, v11

    move-object v14, v15

    move/from16 v4, v47

    move-object v15, v13

    goto/16 :goto_1106

    .line 310
    .restart local v8    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    .restart local v52    # "startTime":J
    :cond_33c
    goto :goto_353

    .line 309
    :catch_33d
    move-exception v0

    goto :goto_353

    .line 671
    .end local v5    # "userId":I
    .end local v8    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    .end local v52    # "startTime":J
    .restart local v54    # "userId":I
    :catchall_33f
    move-exception v0

    move/from16 v5, v54

    move-object/from16 v6, p1

    move-object v1, v0

    move v8, v5

    move-object v3, v9

    move-object/from16 v23, v10

    move-object v2, v11

    move-object v14, v15

    move/from16 v4, v47

    move-object v15, v13

    .end local v54    # "userId":I
    .restart local v5    # "userId":I
    goto/16 :goto_1106

    .line 309
    .end local v5    # "userId":I
    .restart local v8    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    .restart local v52    # "startTime":J
    .restart local v54    # "userId":I
    :catch_350
    move-exception v0

    move/from16 v5, v54

    .line 312
    .end local v54    # "userId":I
    .restart local v5    # "userId":I
    :goto_353
    :try_start_353
    iget-object v1, v11, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    .line 313
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v16
    :try_end_359
    .catchall {:try_start_353 .. :try_end_359} :catchall_569

    .line 312
    move-object/from16 v1, p0

    move-object v2, v8

    const/4 v4, 0x0

    move-object v3, v9

    move/from16 v4, p4

    move/from16 v54, v5

    .end local v5    # "userId":I
    .restart local v54    # "userId":I
    move/from16 v6, v45

    move-object/from16 v7, v16

    move-object/from16 v49, v8

    move-object/from16 v55, v9

    .end local v8    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v9    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v55, "cpi":Landroid/content/pm/ProviderInfo;
    move-wide/from16 v8, v52

    :try_start_36c
    invoke-direct/range {v1 .. v9}, Lcom/android/server/am/ContentProviderHelper;->checkAssociationAndPermissionLocked(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;IIZLjava/lang/String;J)V

    .line 315
    iget-object v1, v11, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v1, v1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v39

    .line 317
    .local v39, "providerProcessState":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1
    :try_end_37b
    .catchall {:try_start_36c .. :try_end_37b} :catchall_555

    move-wide v8, v1

    .line 319
    .local v8, "origId":J
    :try_start_37c
    const-string/jumbo v1, "getContentProviderImpl: incProviderCountLocked"
    :try_end_37f
    .catchall {:try_start_37c .. :try_end_37f} :catchall_53f

    move-wide/from16 v6, v52

    .end local v52    # "startTime":J
    .local v6, "startTime":J
    :try_start_381
    invoke-direct {v15, v6, v7, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 322
    iget-object v1, v15, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;
    :try_end_388
    .catchall {:try_start_381 .. :try_end_388} :catchall_52e

    const/16 v18, 0x1

    move-object/from16 v23, v10

    move-object/from16 v10, p0

    move-object/from16 v5, p5

    move-object v4, v11

    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v4, "cpr":Lcom/android/server/am/ContentProviderRecord;
    move-object/from16 v11, v49

    move/from16 v3, p4

    move-object v2, v12

    move-object v12, v4

    move-wide/from16 v24, v8

    move-object v8, v13

    .end local v8    # "origId":J
    .local v24, "origId":J
    move-object/from16 v13, p3

    move-object/from16 v9, p1

    move/from16 v14, p4

    move-object v9, v15

    move-object/from16 v15, p5

    move-object/from16 v16, p6

    move/from16 v17, p7

    move-wide/from16 v19, v6

    move-object/from16 v21, v1

    :try_start_3ab
    invoke-direct/range {v10 .. v22}, Lcom/android/server/am/ContentProviderHelper;->incProviderCountLocked(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ContentProviderRecord;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;ZZJLcom/android/server/am/ProcessList;I)Lcom/android/server/am/ContentProviderConnection;

    move-result-object v1
    :try_end_3af
    .catchall {:try_start_3ab .. :try_end_3af} :catchall_523

    move-object v14, v2

    move-object v2, v1

    .line 326
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .local v2, "conn":Lcom/android/server/am/ContentProviderConnection;
    :try_start_3b1
    const-string/jumbo v1, "getContentProviderImpl: before updateOomAdj"

    invoke-direct {v9, v6, v7, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 327
    iget-object v1, v4, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v1, v1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getVerifiedAdj()I

    move-result v1

    move v10, v1

    .line 328
    .local v10, "verifiedAdj":I
    invoke-static {}, Lcom/android/server/am/Flags;->serviceBindingOomAdjPolicy()Z

    iget-object v1, v9, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v11, v4, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;
    :try_end_3c9
    .catchall {:try_start_3b1 .. :try_end_3c9} :catchall_516

    .line 329
    move-object/from16 v15, v49

    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v15, "r":Lcom/android/server/am/ProcessRecord;
    :try_start_3cb
    invoke-virtual {v1, v15, v11}, Lcom/android/server/am/OomAdjuster;->evaluateProviderConnectionAdd(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z

    move-result v1
    :try_end_3cf
    .catchall {:try_start_3cb .. :try_end_3cf} :catchall_50b

    if-eqz v1, :cond_3e7

    .line 330
    :try_start_3d1
    iget-object v1, v9, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v11, v4, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    const/4 v12, 0x7

    invoke-virtual {v1, v11, v12}, Lcom/android/server/am/ActivityManagerService;->updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;I)Z

    move-result v1

    goto :goto_3e8

    .line 379
    .end local v10    # "verifiedAdj":I
    :catchall_3db
    move-exception v0

    move-object v1, v0

    move-object/from16 v35, v2

    move-object v12, v4

    move-wide v10, v6

    move/from16 v4, v47

    move-object/from16 v3, v55

    goto/16 :goto_550

    .line 331
    .restart local v10    # "verifiedAdj":I
    :cond_3e7
    const/4 v1, 0x1

    :goto_3e8
    nop

    .line 337
    .local v1, "success":Z
    if-eqz v1, :cond_400

    iget-object v11, v4, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v11, v11, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v11}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v11

    if-eq v10, v11, :cond_400

    iget-object v11, v4, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    .line 338
    invoke-direct {v9, v11}, Lcom/android/server/am/ContentProviderHelper;->isProcessAliveLocked(Lcom/android/server/am/ProcessRecord;)Z

    move-result v11
    :try_end_3fb
    .catchall {:try_start_3d1 .. :try_end_3fb} :catchall_3db

    if-nez v11, :cond_400

    .line 339
    const/4 v1, 0x0

    move v11, v1

    goto :goto_401

    .line 341
    :cond_400
    move v11, v1

    .end local v1    # "success":Z
    .local v11, "success":Z
    :goto_401
    :try_start_401
    iget-object v1, v4, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v1, v1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-direct {v9, v15, v1, v8}, Lcom/android/server/am/ContentProviderHelper;->maybeUpdateProviderUsageStatsLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    const-string/jumbo v1, "getContentProviderImpl: after updateOomAdj"

    invoke-direct {v9, v6, v7, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 343
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROVIDER:Z
    :try_end_410
    .catchall {:try_start_401 .. :try_end_410} :catchall_50b

    if-eqz v1, :cond_428

    .line 344
    :try_start_412
    const-string v1, "ContentProviderHelper"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Adjust success: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_428
    .catchall {:try_start_412 .. :try_end_428} :catchall_3db

    .line 350
    :cond_428
    if-nez v11, :cond_4ae

    .line 355
    :try_start_42a
    const-string v1, "ContentProviderHelper"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Existing provider "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v4, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    invoke-virtual {v13}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " is crashing; detaching "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_44e
    .catchall {:try_start_42a .. :try_end_44e} :catchall_4a2

    .line 357
    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object v3, v4

    move-object/from16 v56, v4

    .end local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v56, "cpr":Lcom/android/server/am/ContentProviderRecord;
    move-object/from16 v4, p3

    move/from16 v16, v11

    move-object v11, v5

    .end local v11    # "success":Z
    .local v16, "success":Z
    move/from16 v5, p7

    move/from16 p8, v10

    move-wide v10, v6

    .end local v6    # "startTime":J
    .local v10, "startTime":J
    .local p8, "verifiedAdj":I
    move v6, v12

    move v7, v13

    :try_start_461
    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/ContentProviderHelper;->decProviderCountLocked(Lcom/android/server/am/ContentProviderConnection;Lcom/android/server/am/ContentProviderRecord;Landroid/os/IBinder;ZZZ)Z

    move-result v1
    :try_end_465
    .catchall {:try_start_461 .. :try_end_465} :catchall_496

    .line 359
    .local v1, "lastRef":Z
    if-nez v1, :cond_482

    .line 362
    nop

    .line 379
    :try_start_468
    invoke-static/range {v24 .. v25}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v23
    :try_end_46c
    .catchall {:try_start_468 .. :try_end_46c} :catchall_470

    .line 362
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-object v14

    .line 671
    .end local v1    # "lastRef":Z
    .end local v10    # "startTime":J
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v16    # "success":Z
    .end local v24    # "origId":J
    .end local v30    # "callingProcessState":I
    .end local v39    # "providerProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    .end local p8    # "verifiedAdj":I
    :catchall_470
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v35, v2

    move-object v15, v8

    move-object v14, v9

    move/from16 v4, v47

    move/from16 v8, v54

    move-object/from16 v3, v55

    move-object/from16 v2, v56

    goto/16 :goto_1106

    .line 365
    .restart local v1    # "lastRef":Z
    .restart local v10    # "startTime":J
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v16    # "success":Z
    .restart local v24    # "origId":J
    .restart local v30    # "callingProcessState":I
    .restart local v39    # "providerProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    .restart local p8    # "verifiedAdj":I
    :cond_482
    const/4 v3, 0x0

    .line 366
    .end local v47    # "providerRunning":Z
    .local v3, "providerRunning":Z
    const/16 v35, 0x0

    .line 367
    .end local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    move-object/from16 v12, v56

    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v12, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_487
    iget-object v2, v12, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;
    :try_end_489
    .catchall {:try_start_487 .. :try_end_489} :catchall_48f

    move-object/from16 v46, v2

    .line 368
    .end local v1    # "lastRef":Z
    move v4, v3

    move-object/from16 v3, v55

    goto :goto_4e6

    .line 379
    .end local v16    # "success":Z
    .end local p8    # "verifiedAdj":I
    :catchall_48f
    move-exception v0

    move-object v1, v0

    move v4, v3

    move-object/from16 v3, v55

    goto/16 :goto_550

    .end local v3    # "providerRunning":Z
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v47    # "providerRunning":Z
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_496
    move-exception v0

    move-object/from16 v12, v56

    move-object v1, v0

    move-object/from16 v35, v2

    move/from16 v4, v47

    move-object/from16 v3, v55

    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_550

    .end local v10    # "startTime":J
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v6    # "startTime":J
    :catchall_4a2
    move-exception v0

    move-object v12, v4

    move-wide v10, v6

    move-object v1, v0

    move-object/from16 v35, v2

    move/from16 v4, v47

    move-object/from16 v3, v55

    .end local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v6    # "startTime":J
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_550

    .line 369
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v6    # "startTime":J
    .local v10, "verifiedAdj":I
    .restart local v11    # "success":Z
    :cond_4ae
    move-object v12, v4

    move/from16 p8, v10

    move/from16 v16, v11

    move-wide v10, v6

    .end local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v6    # "startTime":J
    .end local v11    # "success":Z
    .local v10, "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v16    # "success":Z
    .restart local p8    # "verifiedAdj":I
    :try_start_4b4
    iget-object v1, v12, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v1, v1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    iget-object v3, v12, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v3, v3, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/server/am/ProcessStateRecord;->setVerifiedAdj(I)V

    .line 370
    iget-object v1, v12, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget v1, v1, Lcom/android/server/am/ProcessRecord;->uid:I
    :try_end_4c7
    .catchall {:try_start_4b4 .. :try_end_4c7} :catchall_501

    move-object/from16 v3, v55

    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v3, "cpi":Landroid/content/pm/ProviderInfo;
    :try_start_4c9
    iget-object v4, v3, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    const/16 v40, 0x0

    const-wide/16 v41, 0x0

    const/16 v31, 0x1dd

    const/16 v34, 0x1

    const/16 v35, 0x1

    move/from16 v32, v1

    move/from16 v33, p4

    move-object/from16 v36, v4

    move-object/from16 v37, p5

    move/from16 v38, v30

    invoke-static/range {v31 .. v42}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIILjava/lang/String;Ljava/lang/String;IIZJ)V
    :try_end_4e2
    .catchall {:try_start_4c9 .. :try_end_4e2} :catchall_4f9

    move-object/from16 v35, v2

    move/from16 v4, v47

    .line 379
    .end local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v16    # "success":Z
    .end local v47    # "providerRunning":Z
    .end local p8    # "verifiedAdj":I
    .local v4, "providerRunning":Z
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    :goto_4e6
    :try_start_4e6
    invoke-static/range {v24 .. v25}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 380
    move v13, v4

    move-object/from16 v7, v46

    goto/16 :goto_5a5

    .line 671
    .end local v10    # "startTime":J
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "origId":J
    .end local v30    # "callingProcessState":I
    .end local v39    # "providerProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    :catchall_4ee
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v15, v8

    move-object v14, v9

    move-object v2, v12

    move/from16 v8, v54

    goto/16 :goto_1106

    .line 379
    .end local v4    # "providerRunning":Z
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v10    # "startTime":J
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "origId":J
    .restart local v30    # "callingProcessState":I
    .restart local v39    # "providerProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v47    # "providerRunning":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    :catchall_4f9
    move-exception v0

    move-object v1, v0

    move-object/from16 v35, v2

    move/from16 v4, v47

    goto/16 :goto_550

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_501
    move-exception v0

    move-object/from16 v3, v55

    move-object v1, v0

    move-object/from16 v35, v2

    move/from16 v4, v47

    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    goto/16 :goto_550

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v10    # "startTime":J
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v4, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v6    # "startTime":J
    .restart local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_50b
    move-exception v0

    move-object v12, v4

    move-wide v10, v6

    move-object/from16 v3, v55

    move-object v1, v0

    move-object/from16 v35, v2

    move/from16 v4, v47

    .end local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v6    # "startTime":J
    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_550

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v10    # "startTime":J
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v6    # "startTime":J
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_516
    move-exception v0

    move-object v12, v4

    move-wide v10, v6

    move-object/from16 v15, v49

    move-object/from16 v3, v55

    move-object v1, v0

    move-object/from16 v35, v2

    move/from16 v4, v47

    .end local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v6    # "startTime":J
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    goto :goto_550

    .end local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v10    # "startTime":J
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v6    # "startTime":J
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_523
    move-exception v0

    move-object v12, v4

    move-wide v10, v6

    move-object/from16 v15, v49

    move-object/from16 v3, v55

    move-object v1, v0

    move/from16 v4, v47

    .end local v4    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v6    # "startTime":J
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    goto :goto_550

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v10    # "startTime":J
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "origId":J
    .restart local v6    # "startTime":J
    .restart local v8    # "origId":J
    .local v11, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_52e
    move-exception v0

    move-wide/from16 v24, v8

    move-object/from16 v23, v10

    move-object v12, v11

    move-object v8, v13

    move-object v9, v15

    move-object/from16 v15, v49

    move-object/from16 v3, v55

    move-wide v10, v6

    move-object v1, v0

    move/from16 v4, v47

    .end local v6    # "startTime":J
    .end local v8    # "origId":J
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "origId":J
    goto :goto_550

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v10    # "startTime":J
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "origId":J
    .restart local v8    # "origId":J
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v52    # "startTime":J
    .restart local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_53f
    move-exception v0

    move-wide/from16 v24, v8

    move-object/from16 v23, v10

    move-object v12, v11

    move-object v8, v13

    move-object v9, v15

    move-object/from16 v15, v49

    move-wide/from16 v10, v52

    move-object/from16 v3, v55

    move-object v1, v0

    move/from16 v4, v47

    .end local v8    # "origId":J
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v47    # "providerRunning":Z
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v52    # "startTime":J
    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v4, "providerRunning":Z
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "origId":J
    :goto_550
    invoke-static/range {v24 .. v25}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 380
    nop

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v4    # "providerRunning":Z
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v22    # "expectedUserId":I
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v54    # "userId":I
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    throw v1
    :try_end_555
    .catchall {:try_start_4e6 .. :try_end_555} :catchall_4ee

    .line 671
    .end local v10    # "startTime":J
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "origId":J
    .end local v30    # "callingProcessState":I
    .end local v39    # "providerProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v22    # "expectedUserId":I
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v47    # "providerRunning":Z
    .restart local v54    # "userId":I
    .restart local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :catchall_555
    move-exception v0

    move-object/from16 v23, v10

    move-object v12, v11

    move-object v8, v13

    move-object v9, v15

    move-object/from16 v3, v55

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v15, v8

    move-object v14, v9

    move-object v2, v12

    move/from16 v4, v47

    move/from16 v8, v54

    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v55    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_1106

    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v54    # "userId":I
    .restart local v5    # "userId":I
    .restart local v9    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_569
    move-exception v0

    move/from16 v54, v5

    move-object v3, v9

    move-object/from16 v23, v10

    move-object v12, v11

    move-object v8, v13

    move-object v9, v15

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v15, v8

    move-object v14, v9

    move-object v2, v12

    move/from16 v4, v47

    move/from16 v8, v54

    .end local v5    # "userId":I
    .end local v9    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v54    # "userId":I
    goto/16 :goto_1106

    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v54    # "userId":I
    .local v8, "userId":I
    .local v9, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_57e
    move-exception v0

    move/from16 v54, v8

    move-object v12, v9

    move-object/from16 v23, v10

    move-object v8, v13

    move-object v9, v15

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v15, v8

    move-object v14, v9

    move-object v2, v12

    move/from16 v4, v47

    move/from16 v8, v54

    .end local v8    # "userId":I
    .end local v9    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v54    # "userId":I
    goto/16 :goto_1106

    .line 276
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v54    # "userId":I
    .local v4, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .local v5, "r":Lcom/android/server/am/ProcessRecord;
    .restart local v8    # "userId":I
    .restart local v9    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v25    # "startTimeNs":J
    .restart local v27    # "startTime":J
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    :cond_592
    move-object v14, v2

    move-object/from16 v48, v4

    move/from16 v54, v8

    move-object v12, v9

    move-object/from16 v23, v10

    move-object v8, v13

    move-object v9, v15

    move-wide/from16 v50, v25

    move-wide/from16 v10, v27

    move-object v15, v5

    .end local v4    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "userId":I
    .end local v9    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v25    # "startTimeNs":J
    .end local v27    # "startTime":J
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    .restart local v54    # "userId":I
    move-object/from16 v7, v46

    move/from16 v13, v47

    .line 383
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v47    # "providerRunning":Z
    .local v7, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .local v13, "providerRunning":Z
    :goto_5a5
    if-nez v13, :cond_eaf

    .line 385
    :try_start_5a7
    const-string/jumbo v1, "getContentProviderImpl: before resolveContentProvider"

    invoke-direct {v9, v10, v11, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 386
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1
    :try_end_5b1
    .catch Landroid/os/RemoteException; {:try_start_5a7 .. :try_end_5b1} :catch_5dc
    .catchall {:try_start_5a7 .. :try_end_5b1} :catchall_5cf

    const-wide/16 v4, 0xc00

    move/from16 v2, v54

    .end local v54    # "userId":I
    .local v2, "userId":I
    :try_start_5b5
    invoke-interface {v1, v8, v4, v5, v2}, Landroid/content/pm/IPackageManager;->resolveContentProvider(Ljava/lang/String;JI)Landroid/content/pm/ProviderInfo;

    move-result-object v1

    move-object v3, v1

    .line 390
    const-string/jumbo v1, "getContentProviderImpl: after resolveContentProvider"

    invoke-direct {v9, v10, v11, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V
    :try_end_5c0
    .catch Landroid/os/RemoteException; {:try_start_5b5 .. :try_end_5c0} :catch_5cd
    .catchall {:try_start_5b5 .. :try_end_5c0} :catchall_5c2

    .line 392
    move-object v6, v3

    goto :goto_5e0

    .line 671
    .end local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "startTime":J
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    :catchall_5c2
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v15, v8

    move-object v14, v9

    move v4, v13

    move v8, v2

    move-object v2, v12

    goto/16 :goto_1106

    .line 391
    .restart local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "startTime":J
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    :catch_5cd
    move-exception v0

    goto :goto_5df

    .line 671
    .end local v2    # "userId":I
    .end local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "startTime":J
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    .restart local v54    # "userId":I
    :catchall_5cf
    move-exception v0

    move/from16 v2, v54

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v15, v8

    move-object v14, v9

    move v4, v13

    move v8, v2

    move-object v2, v12

    .end local v54    # "userId":I
    .restart local v2    # "userId":I
    goto/16 :goto_1106

    .line 391
    .end local v2    # "userId":I
    .restart local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "startTime":J
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    .restart local v54    # "userId":I
    :catch_5dc
    move-exception v0

    move/from16 v2, v54

    .end local v54    # "userId":I
    .restart local v2    # "userId":I
    :goto_5df
    move-object v6, v3

    .line 393
    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v6, "cpi":Landroid/content/pm/ProviderInfo;
    :goto_5e0
    if-nez v6, :cond_5f3

    .line 394
    :try_start_5e2
    monitor-exit v23
    :try_end_5e3
    .catchall {:try_start_5e2 .. :try_end_5e3} :catchall_5e7

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-object v14

    .line 671
    .end local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "startTime":J
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    :catchall_5e7
    move-exception v0

    move-object v1, v0

    move-object v3, v6

    move-object v15, v8

    move-object v14, v9

    move v4, v13

    move-object/from16 v6, p1

    move v8, v2

    move-object v2, v12

    goto/16 :goto_1106

    .line 399
    .restart local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "startTime":J
    .restart local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    :cond_5f3
    :try_start_5f3
    iget-object v1, v9, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v6, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    iget-object v4, v6, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v6, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    iget v14, v6, Landroid/content/pm/ProviderInfo;->flags:I

    invoke-virtual {v1, v3, v4, v5, v14}, Lcom/android/server/am/ActivityManagerService;->isSingleton(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Z

    move-result v1
    :try_end_601
    .catchall {:try_start_5f3 .. :try_end_601} :catchall_e9a

    if-eqz v1, :cond_618

    :try_start_603
    iget-object v1, v9, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 402
    if-nez v15, :cond_60a

    move/from16 v3, p4

    goto :goto_60c

    :cond_60a
    iget v3, v15, Lcom/android/server/am/ProcessRecord;->uid:I

    :goto_60c
    iget-object v4, v6, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 401
    invoke-virtual {v1, v3, v4}, Lcom/android/server/am/ActivityManagerService;->isValidSingletonCall(II)Z

    move-result v1
    :try_end_614
    .catchall {:try_start_603 .. :try_end_614} :catchall_5e7

    if-eqz v1, :cond_618

    const/4 v3, 0x1

    goto :goto_619

    :cond_618
    const/4 v3, 0x0

    :goto_619
    move v14, v3

    .line 403
    .local v14, "singleton":Z
    if-eqz v14, :cond_61f

    .line 404
    const/4 v1, 0x0

    move v5, v1

    .end local v2    # "userId":I
    .local v1, "userId":I
    goto :goto_620

    .line 403
    .end local v1    # "userId":I
    .restart local v2    # "userId":I
    :cond_61f
    move v5, v2

    .line 406
    .end local v2    # "userId":I
    .local v5, "userId":I
    :goto_620
    :try_start_620
    iget-object v1, v9, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v6, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1, v2, v5}, Lcom/android/server/am/ActivityManagerService;->getAppInfoForUser(Landroid/content/pm/ApplicationInfo;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iput-object v1, v6, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 407
    const-string/jumbo v1, "getContentProviderImpl: got app info for user"

    invoke-direct {v9, v10, v11, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V
    :try_end_630
    .catchall {:try_start_620 .. :try_end_630} :catchall_e82

    .line 409
    if-nez v14, :cond_635

    const/16 v16, 0x1

    goto :goto_637

    :cond_635
    const/16 v16, 0x0

    :goto_637
    move-object/from16 v1, p0

    move-object v2, v15

    move-object v3, v6

    move/from16 v4, p4

    move/from16 v24, v5

    .end local v5    # "userId":I
    .local v24, "userId":I
    move-object/from16 v56, v12

    move-object v12, v6

    .end local v6    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v12, "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    move/from16 v6, v16

    move/from16 v25, v13

    move-object v13, v7

    .end local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .local v25, "providerRunning":Z
    move-object/from16 v7, p2

    move/from16 v26, v14

    move-object/from16 v49, v15

    move-object v15, v8

    move-object v14, v9

    .end local v14    # "singleton":Z
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .local v26, "singleton":Z
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    move-wide v8, v10

    :try_start_650
    invoke-direct/range {v1 .. v9}, Lcom/android/server/am/ContentProviderHelper;->checkAssociationAndPermissionLocked(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;IIZLjava/lang/String;J)V

    .line 412
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessesReady:Z
    :try_end_657
    .catchall {:try_start_650 .. :try_end_657} :catchall_e4b

    if-nez v1, :cond_664

    :try_start_659
    iget-object v1, v12, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    const-string/jumbo v2, "system"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_665

    :cond_664
    goto :goto_67a

    .line 416
    :cond_665
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Attempt to launch content provider before system ready"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v22    # "expectedUserId":I
    .end local v24    # "userId":I
    .end local v25    # "providerRunning":Z
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    throw v1
    :try_end_66d
    .catchall {:try_start_659 .. :try_end_66d} :catchall_66d

    .line 671
    .end local v10    # "startTime":J
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v26    # "singleton":Z
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v22    # "expectedUserId":I
    .restart local v24    # "userId":I
    .restart local v25    # "providerRunning":Z
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :catchall_66d
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v12

    move/from16 v8, v24

    move/from16 v4, v25

    move-object/from16 v2, v56

    goto/16 :goto_1106

    .line 422
    .restart local v10    # "startTime":J
    .restart local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :goto_67a
    :try_start_67a
    monitor-enter p0
    :try_end_67b
    .catchall {:try_start_67a .. :try_end_67b} :catchall_e4b

    .line 423
    :try_start_67b
    iget-boolean v1, v14, Lcom/android/server/am/ContentProviderHelper;->mSystemProvidersInstalled:Z
    :try_end_67d
    .catchall {:try_start_67b .. :try_end_67d} :catchall_e5f

    if-nez v1, :cond_6c3

    :try_start_67f
    iget-object v1, v12, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1}, Landroid/content/pm/ApplicationInfo;->isSystemApp()Z

    move-result v1

    if-eqz v1, :cond_6c3

    const-string/jumbo v1, "system"

    iget-object v2, v12, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    .line 424
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_693

    goto :goto_6c3

    .line 425
    :cond_693
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot access system provider: \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v12, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' before system providers are installed!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v10    # "startTime":J
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v22    # "expectedUserId":I
    .end local v24    # "userId":I
    .end local v25    # "providerRunning":Z
    .end local v26    # "singleton":Z
    .end local v30    # "callingProcessState":I
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    throw v1
    :try_end_6b1
    .catchall {:try_start_67f .. :try_end_6b1} :catchall_6b1

    .line 428
    .restart local v10    # "startTime":J
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v22    # "expectedUserId":I
    .restart local v24    # "userId":I
    .restart local v25    # "providerRunning":Z
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :catchall_6b1
    move-exception v0

    move-object v1, v0

    move-wide/from16 v52, v10

    move-object/from16 v29, v12

    move-object/from16 v46, v13

    move/from16 v33, v24

    move/from16 v74, v25

    move-object/from16 v27, v49

    move-wide/from16 v31, v50

    goto/16 :goto_e6f

    :cond_6c3
    :goto_6c3
    :try_start_6c3
    monitor-exit p0
    :try_end_6c4
    .catchall {:try_start_6c3 .. :try_end_6c4} :catchall_e5f

    .line 432
    :try_start_6c4
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;
    :try_end_6c8
    .catchall {:try_start_6c4 .. :try_end_6c8} :catchall_e4b

    move/from16 v8, v24

    const/4 v9, 0x0

    .end local v24    # "userId":I
    .restart local v8    # "userId":I
    :try_start_6cb
    invoke-virtual {v1, v8, v9}, Lcom/android/server/am/UserController;->isUserRunning(II)Z

    move-result v1
    :try_end_6cf
    .catchall {:try_start_6cb .. :try_end_6cf} :catchall_e39

    if-nez v1, :cond_71d

    .line 433
    :try_start_6d1
    const-string v1, "ContentProviderHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to launch app "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v12, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v12, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for provider "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " is stopped"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    monitor-exit v23
    :try_end_70d
    .catchall {:try_start_6d1 .. :try_end_70d} :catchall_712

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    const/4 v1, 0x0

    return-object v1

    .line 671
    .end local v10    # "startTime":J
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v26    # "singleton":Z
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    :catchall_712
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v12

    move/from16 v4, v25

    move-object/from16 v2, v56

    goto/16 :goto_1106

    .line 439
    .restart local v10    # "startTime":J
    .restart local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :cond_71d
    :try_start_71d
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, v12, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v3, v12, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v7, v1

    .line 440
    .local v7, "comp":Landroid/content/ComponentName;
    const-string/jumbo v1, "getContentProviderImpl: before getProviderByClass"

    invoke-direct {v14, v10, v11, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 441
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v1, v7, v8}, Lcom/android/server/am/ProviderMap;->getProviderByClass(Landroid/content/ComponentName;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v1
    :try_end_733
    .catchall {:try_start_71d .. :try_end_733} :catchall_e39

    move-object v2, v1

    .line 442
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v2, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_734
    const-string/jumbo v1, "getContentProviderImpl: after getProviderByClass"

    invoke-direct {v14, v10, v11, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V
    :try_end_73a
    .catchall {:try_start_734 .. :try_end_73a} :catchall_e27

    .line 449
    if-eqz v2, :cond_742

    :try_start_73c
    iget-object v1, v2, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;
    :try_end_73e
    .catchall {:try_start_73c .. :try_end_73e} :catchall_745

    if-ne v13, v1, :cond_743

    if-eqz v13, :cond_743

    :cond_742
    goto :goto_74e

    :cond_743
    move v3, v9

    goto :goto_74f

    .line 671
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v10    # "startTime":J
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v26    # "singleton":Z
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    :catchall_745
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v12

    move/from16 v4, v25

    goto/16 :goto_1106

    .line 449
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v10    # "startTime":J
    .restart local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :goto_74e
    const/4 v3, 0x1

    :goto_74f
    move/from16 v24, v3

    .line 450
    .local v24, "firstClass":Z
    if-eqz v24, :cond_811

    .line 451
    :try_start_753
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 456
    .local v3, "ident":J
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    move-object/from16 v6, v49

    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v6, "r":Lcom/android/server/am/ProcessRecord;
    invoke-direct {v14, v12, v6, v8, v1}, Lcom/android/server/am/ContentProviderHelper;->requestTargetProviderPermissionsReviewIfNeededLocked(Landroid/content/pm/ProviderInfo;Lcom/android/server/am/ProcessRecord;ILandroid/content/Context;)Z

    move-result v1
    :try_end_761
    .catchall {:try_start_753 .. :try_end_761} :catchall_806

    if-nez v1, :cond_769

    .line 458
    :try_start_763
    monitor-exit v23
    :try_end_764
    .catchall {:try_start_763 .. :try_end_764} :catchall_745

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    const/4 v1, 0x0

    return-object v1

    .line 462
    :cond_769
    :try_start_769
    const-string/jumbo v1, "getContentProviderImpl: before getApplicationInfo"

    invoke-direct {v14, v10, v11, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 463
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1

    iget-object v5, v12, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    :try_end_777
    .catch Landroid/os/RemoteException; {:try_start_769 .. :try_end_777} :catch_7f8
    .catchall {:try_start_769 .. :try_end_777} :catchall_7f2

    move-wide/from16 v52, v10

    .end local v10    # "startTime":J
    .restart local v52    # "startTime":J
    const-wide/16 v9, 0x400

    :try_start_77b
    invoke-interface {v1, v5, v9, v10, v8}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 466
    .local v1, "ai":Landroid/content/pm/ApplicationInfo;
    const-string/jumbo v5, "getContentProviderImpl: after getApplicationInfo"
    :try_end_782
    .catch Landroid/os/RemoteException; {:try_start_77b .. :try_end_782} :catch_7ec
    .catchall {:try_start_77b .. :try_end_782} :catchall_7e5

    move-wide/from16 v9, v52

    .end local v52    # "startTime":J
    .local v9, "startTime":J
    :try_start_784
    invoke-direct {v14, v9, v10, v5}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 467
    if-nez v1, :cond_7c6

    .line 468
    const-string v5, "ContentProviderHelper"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_790
    .catch Landroid/os/RemoteException; {:try_start_784 .. :try_end_790} :catch_7c2
    .catchall {:try_start_784 .. :try_end_790} :catchall_7bd

    move-object/from16 v27, v2

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v27, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_792
    const-string v2, "No package info for content provider "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v12, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7a3
    .catch Landroid/os/RemoteException; {:try_start_792 .. :try_end_7a3} :catch_7bb
    .catchall {:try_start_792 .. :try_end_7a3} :catchall_7b8

    .line 469
    nop

    .line 476
    :try_start_7a4
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v23
    :try_end_7a8
    .catchall {:try_start_7a4 .. :try_end_7a8} :catchall_7ad

    .line 469
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    const/4 v2, 0x0

    return-object v2

    .line 671
    .end local v1    # "ai":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "ident":J
    .end local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v9    # "startTime":J
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    :catchall_7ad
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v12

    move/from16 v4, v25

    move-object/from16 v2, v27

    goto/16 :goto_1106

    .line 476
    .restart local v3    # "ident":J
    .restart local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v9    # "startTime":J
    .restart local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "firstClass":Z
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    :catchall_7b8
    move-exception v0

    move-object v1, v0

    goto :goto_7fd

    .line 473
    :catch_7bb
    move-exception v0

    goto :goto_802

    .line 476
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_7bd
    move-exception v0

    move-object/from16 v27, v2

    move-object v1, v0

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_7fd

    .line 473
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catch_7c2
    move-exception v0

    move-object/from16 v27, v2

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_802

    .line 471
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v1    # "ai":Landroid/content/pm/ApplicationInfo;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_7c6
    move-object/from16 v27, v2

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_7c8
    iget-object v2, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v2, v1, v8}, Lcom/android/server/am/ActivityManagerService;->getAppInfoForUser(Landroid/content/pm/ApplicationInfo;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v19

    .line 472
    .end local v1    # "ai":Landroid/content/pm/ApplicationInfo;
    .local v19, "ai":Landroid/content/pm/ApplicationInfo;
    new-instance v1, Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v12

    move-object/from16 v20, v7

    move/from16 v21, v26

    invoke-direct/range {v16 .. v21}, Lcom/android/server/am/ContentProviderRecord;-><init>(Lcom/android/server/am/ActivityManagerService;Landroid/content/pm/ProviderInfo;Landroid/content/pm/ApplicationInfo;Landroid/content/ComponentName;Z)V
    :try_end_7df
    .catch Landroid/os/RemoteException; {:try_start_7c8 .. :try_end_7df} :catch_7bb
    .catchall {:try_start_7c8 .. :try_end_7df} :catchall_7b8

    move-object v2, v1

    .line 476
    .end local v19    # "ai":Landroid/content/pm/ApplicationInfo;
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_7e0
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_7e3
    .catchall {:try_start_7e0 .. :try_end_7e3} :catchall_745

    .line 477
    move-object v11, v2

    goto :goto_818

    .line 476
    .end local v9    # "startTime":J
    .restart local v52    # "startTime":J
    :catchall_7e5
    move-exception v0

    move-object/from16 v27, v2

    move-wide/from16 v9, v52

    move-object v1, v0

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v52    # "startTime":J
    .restart local v9    # "startTime":J
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_7fd

    .line 473
    .end local v9    # "startTime":J
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v52    # "startTime":J
    :catch_7ec
    move-exception v0

    move-object/from16 v27, v2

    move-wide/from16 v9, v52

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v52    # "startTime":J
    .restart local v9    # "startTime":J
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_802

    .line 476
    .end local v9    # "startTime":J
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v10    # "startTime":J
    :catchall_7f2
    move-exception v0

    move-object/from16 v27, v2

    move-wide v9, v10

    move-object v1, v0

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v10    # "startTime":J
    .restart local v9    # "startTime":J
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_7fd

    .line 473
    .end local v9    # "startTime":J
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v10    # "startTime":J
    :catch_7f8
    move-exception v0

    move-object/from16 v27, v2

    move-wide v9, v10

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v10    # "startTime":J
    .restart local v9    # "startTime":J
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto :goto_802

    .line 476
    :goto_7fd
    :try_start_7fd
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 477
    nop

    .end local v8    # "userId":I
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v22    # "expectedUserId":I
    .end local v25    # "providerRunning":Z
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    throw v1

    .line 476
    .restart local v8    # "userId":I
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v22    # "expectedUserId":I
    .restart local v25    # "providerRunning":Z
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :goto_802
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_805
    .catchall {:try_start_7fd .. :try_end_805} :catchall_7ad

    .line 477
    goto :goto_816

    .line 671
    .end local v3    # "ident":J
    .end local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v9    # "startTime":J
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_806
    move-exception v0

    move-object/from16 v27, v2

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v12

    move/from16 v4, v25

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_1106

    .line 450
    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v10    # "startTime":J
    .restart local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "firstClass":Z
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :cond_811
    move-object/from16 v27, v2

    move-wide v9, v10

    move-object/from16 v6, v49

    .line 480
    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v10    # "startTime":J
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v9    # "startTime":J
    .restart local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :goto_816
    move-object/from16 v11, v27

    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :goto_818
    :try_start_818
    const-string/jumbo v1, "getContentProviderImpl: now have ContentProviderRecord"

    invoke-direct {v14, v9, v10, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V
    :try_end_81e
    .catchall {:try_start_818 .. :try_end_81e} :catchall_e13

    .line 482
    if-eqz v6, :cond_83b

    :try_start_820
    invoke-virtual {v11, v6}, Lcom/android/server/am/ContentProviderRecord;->canRunHere(Lcom/android/server/am/ProcessRecord;)Z

    move-result v1

    if-eqz v1, :cond_83b

    .line 487
    const/4 v1, 0x0

    const/4 v5, 0x1

    invoke-virtual {v11, v1, v5}, Lcom/android/server/am/ContentProviderRecord;->newHolder(Lcom/android/server/am/ContentProviderConnection;Z)Landroid/app/ContentProviderHolder;

    move-result-object v1

    monitor-exit v23
    :try_end_82d
    .catchall {:try_start_820 .. :try_end_82d} :catchall_831

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-object v1

    .line 671
    .end local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v9    # "startTime":J
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v50    # "startTimeNs":J
    :catchall_831
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v2, v11

    move-object v3, v12

    move/from16 v4, v25

    goto/16 :goto_1106

    .line 482
    .restart local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v9    # "startTime":J
    .restart local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "firstClass":Z
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    :cond_83b
    const/4 v5, 0x1

    .line 490
    :try_start_83c
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROVIDER:Z
    :try_end_83e
    .catchall {:try_start_83c .. :try_end_83e} :catchall_e13

    if-eqz v1, :cond_885

    .line 491
    :try_start_840
    const-string v1, "ContentProviderHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LAUNCHING REMOTE PROVIDER (myuid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_855

    iget v3, v6, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_856

    :cond_855
    const/4 v3, 0x0

    :goto_856
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " pruid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v3, v3, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " callers="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 493
    const/4 v3, 0x6

    invoke-static {v3}, Landroid/os/Debug;->getCallers(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 491
    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_885
    .catchall {:try_start_840 .. :try_end_885} :catchall_831

    .line 498
    :cond_885
    :try_start_885
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1
    :try_end_88b
    .catchall {:try_start_885 .. :try_end_88b} :catchall_e13

    move v4, v1

    .line 500
    .local v4, "numLaunchingProviders":I
    const/4 v1, 0x0

    move v3, v1

    .local v3, "i":I
    :goto_88e
    if-ge v3, v4, :cond_89c

    .line 501
    :try_start_890
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1
    :try_end_896
    .catchall {:try_start_890 .. :try_end_896} :catchall_831

    if-ne v1, v11, :cond_899

    .line 502
    goto :goto_89c

    .line 500
    :cond_899
    add-int/lit8 v3, v3, 0x1

    goto :goto_88e

    .line 507
    :cond_89c
    :goto_89c
    if-lt v3, v4, :cond_d78

    .line 508
    :try_start_89e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1
    :try_end_8a2
    .catchall {:try_start_89e .. :try_end_8a2} :catchall_d68

    move-wide/from16 v16, v1

    .line 511
    .local v16, "origId":J
    :try_start_8a4
    iget-object v1, v11, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    :try_end_8a8
    .catchall {:try_start_8a4 .. :try_end_8a8} :catchall_d4e

    move-object/from16 v49, v6

    move-wide v5, v9

    move-object/from16 v10, p5

    .end local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v9    # "startTime":J
    .local v5, "startTime":J
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    :try_start_8ad
    invoke-static {v1, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_8b1
    .catchall {:try_start_8ad .. :try_end_8b1} :catchall_d38

    if-nez v1, :cond_8d8

    .line 513
    :try_start_8b3
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    iget-object v2, v11, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/16 v9, 0x1f

    invoke-virtual {v1, v2, v8, v9}, Landroid/app/usage/UsageStatsManagerInternal;->reportEvent(Ljava/lang/String;II)V
    :try_end_8c0
    .catchall {:try_start_8b3 .. :try_end_8c0} :catchall_8c1

    goto :goto_8d8

    .line 616
    :catchall_8c1
    move-exception v0

    move-object v1, v0

    move/from16 v18, v3

    move/from16 v19, v4

    move-wide/from16 v72, v5

    move-object/from16 v60, v7

    move/from16 v33, v8

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move-object/from16 v27, v49

    move-object v13, v11

    move-wide/from16 v10, v50

    goto/16 :goto_d63

    .line 518
    :cond_8d8
    :goto_8d8
    :try_start_8d8
    const-string/jumbo v1, "getContentProviderImpl: before set stopped state"

    invoke-direct {v14, v5, v6, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 520
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget-object v2, v11, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 522
    invoke-virtual {v11}, Lcom/android/server/am/ContentProviderRecord;->toString()Ljava/lang/String;

    move-result-object v9

    .line 520
    invoke-virtual {v1, v2, v8, v10, v9}, Landroid/content/pm/PackageManagerInternal;->notifyComponentUsed(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 523
    const-string/jumbo v1, "getContentProviderImpl: after set stopped state"

    invoke-direct {v14, v5, v6, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V
    :try_end_8f3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8d8 .. :try_end_8f3} :catch_8f6
    .catchall {:try_start_8d8 .. :try_end_8f3} :catchall_8c1

    .line 527
    move/from16 v18, v3

    goto :goto_91d

    .line 524
    :catch_8f6
    move-exception v0

    move-object v1, v0

    nop

    .line 525
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    :try_start_8f9
    const-string v2, "ContentProviderHelper"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_900
    .catchall {:try_start_8f9 .. :try_end_900} :catchall_d38

    move/from16 v18, v3

    .end local v3    # "i":I
    .local v18, "i":I
    :try_start_902
    const-string v3, "Failed trying to unstop package "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_91d
    const-string/jumbo v1, "getContentProviderImpl: looking for process record"

    invoke-direct {v14, v5, v6, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 531
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v12, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    iget-object v3, v11, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/am/ActivityManagerService;->getProcessRecordLocked(Ljava/lang/String;I)Lcom/android/server/am/ProcessRecord;

    move-result-object v1
    :try_end_92f
    .catchall {:try_start_902 .. :try_end_92f} :catchall_d24

    move-object v9, v1

    .line 534
    .local v9, "proc":Lcom/android/server/am/ProcessRecord;
    if-eqz v9, :cond_a61

    :try_start_932
    invoke-virtual {v9}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v1

    move-object v3, v1

    .local v3, "thread":Landroid/app/IApplicationThread;
    if-eqz v1, :cond_a4e

    .line 535
    invoke-virtual {v9}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v1

    if-nez v1, :cond_a3b

    .line 536
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROVIDER:Z
    :try_end_941
    .catchall {:try_start_932 .. :try_end_941} :catchall_a1d

    if-eqz v1, :cond_984

    .line 537
    :try_start_943
    const-string v1, "ContentProviderHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_94a
    .catchall {:try_start_943 .. :try_end_94a} :catchall_96f

    move/from16 v19, v4

    .end local v4    # "numLaunchingProviders":I
    .local v19, "numLaunchingProviders":I
    :try_start_94c
    const-string v4, "Installing in existing process "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_95b
    .catchall {:try_start_94c .. :try_end_95b} :catchall_95c

    goto :goto_986

    .line 616
    .end local v3    # "thread":Landroid/app/IApplicationThread;
    .end local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    :catchall_95c
    move-exception v0

    move-object v1, v0

    move-wide/from16 v72, v5

    move-object/from16 v60, v7

    move/from16 v33, v8

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move-object/from16 v27, v49

    move-object v13, v11

    move-wide/from16 v10, v50

    goto/16 :goto_d63

    .end local v19    # "numLaunchingProviders":I
    .restart local v4    # "numLaunchingProviders":I
    :catchall_96f
    move-exception v0

    move/from16 v19, v4

    move-object v1, v0

    move-wide/from16 v72, v5

    move-object/from16 v60, v7

    move/from16 v33, v8

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move-object/from16 v27, v49

    move-object v13, v11

    move-wide/from16 v10, v50

    .end local v4    # "numLaunchingProviders":I
    .restart local v19    # "numLaunchingProviders":I
    goto/16 :goto_d63

    .line 536
    .end local v19    # "numLaunchingProviders":I
    .restart local v3    # "thread":Landroid/app/IApplicationThread;
    .restart local v4    # "numLaunchingProviders":I
    .restart local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    :cond_984
    move/from16 v19, v4

    .line 539
    .end local v4    # "numLaunchingProviders":I
    .restart local v19    # "numLaunchingProviders":I
    :goto_986
    :try_start_986
    iget-object v1, v9, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    move-object v4, v1

    .line 540
    .local v4, "pr":Lcom/android/server/am/ProcessProviderRecord;
    iget-object v1, v12, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, v1}, Lcom/android/server/am/ProcessProviderRecord;->hasProvider(Ljava/lang/String;)Z

    move-result v1
    :try_end_98f
    .catchall {:try_start_986 .. :try_end_98f} :catchall_a01

    if-nez v1, :cond_9a1

    .line 541
    :try_start_991
    const-string/jumbo v1, "getContentProviderImpl: scheduling install"

    invoke-direct {v14, v5, v6, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 542
    iget-object v1, v12, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, v1, v11}, Lcom/android/server/am/ProcessProviderRecord;->installProvider(Ljava/lang/String;Lcom/android/server/am/ContentProviderRecord;)V
    :try_end_99c
    .catchall {:try_start_991 .. :try_end_99c} :catchall_95c

    .line 544
    :try_start_99c
    invoke-interface {v3, v12}, Landroid/app/IApplicationThread;->scheduleInstallProvider(Landroid/content/pm/ProviderInfo;)V
    :try_end_99f
    .catch Landroid/os/RemoteException; {:try_start_99c .. :try_end_99f} :catch_9a0
    .catchall {:try_start_99c .. :try_end_99f} :catchall_95c

    .line 546
    goto :goto_9a1

    .line 545
    :catch_9a0
    move-exception v0

    .line 548
    :cond_9a1
    :goto_9a1
    :try_start_9a1
    iget v2, v9, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v1, v12, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    move-object/from16 v21, v1

    iget-object v1, v9, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 554
    invoke-virtual {v1}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v27
    :try_end_9ad
    .catchall {:try_start_9a1 .. :try_end_9ad} :catchall_a01

    .line 548
    const/16 v1, 0x1dd

    const/16 v28, 0x1

    const/16 v29, 0x1

    const/16 v31, 0x0

    const-wide/16 v32, 0x0

    move-object/from16 v34, v3

    .end local v3    # "thread":Landroid/app/IApplicationThread;
    .local v34, "thread":Landroid/app/IApplicationThread;
    move/from16 v3, p4

    move-object/from16 v36, v4

    .end local v4    # "pr":Lcom/android/server/am/ProcessProviderRecord;
    .local v36, "pr":Lcom/android/server/am/ProcessProviderRecord;
    move/from16 v4, v28

    move-wide/from16 v57, v5

    const/4 v6, 0x1

    .end local v5    # "startTime":J
    .local v57, "startTime":J
    move/from16 v5, v29

    move-object/from16 v59, v49

    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v59, "r":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v6, v21

    move-object/from16 v60, v7

    .end local v7    # "comp":Landroid/content/ComponentName;
    .local v60, "comp":Landroid/content/ComponentName;
    move-object/from16 v7, p5

    move/from16 v61, v8

    .end local v8    # "userId":I
    .local v61, "userId":I
    move/from16 v8, v30

    move-object/from16 v20, v9

    .end local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    .local v20, "proc":Lcom/android/server/am/ProcessRecord;
    move/from16 v9, v27

    move/from16 v10, v31

    move-object v15, v12

    move-object/from16 v21, v13

    move-object v13, v11

    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v15, "cpi":Landroid/content/pm/ProviderInfo;
    .local v21, "dyingProc":Lcom/android/server/am/ProcessRecord;
    move-wide/from16 v11, v32

    :try_start_9dc
    invoke-static/range {v1 .. v12}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIILjava/lang/String;Ljava/lang/String;IIZJ)V
    :try_end_9df
    .catchall {:try_start_9dc .. :try_end_9df} :catchall_9f1

    .line 556
    .end local v36    # "pr":Lcom/android/server/am/ProcessProviderRecord;
    move-object/from16 v71, v13

    move-object/from16 v29, v15

    move-object/from16 v9, v20

    move-wide/from16 v10, v50

    move-wide/from16 v72, v57

    move-object/from16 v27, v59

    move/from16 v33, v61

    move-object/from16 v15, p2

    goto/16 :goto_ca6

    .line 616
    .end local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v34    # "thread":Landroid/app/IApplicationThread;
    :catchall_9f1
    move-exception v0

    move-object v1, v0

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-wide/from16 v72, v57

    move-object/from16 v27, v59

    move/from16 v33, v61

    move-object/from16 v15, p2

    goto/16 :goto_d63

    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "startTime":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v61    # "userId":I
    .restart local v5    # "startTime":J
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    :catchall_a01
    move-exception v0

    move-wide/from16 v57, v5

    move-object/from16 v60, v7

    move/from16 v61, v8

    move-object v15, v12

    move-object/from16 v21, v13

    move-object/from16 v59, v49

    move-object v13, v11

    move-object v1, v0

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-wide/from16 v72, v57

    move-object/from16 v27, v59

    move/from16 v33, v61

    move-object/from16 v15, p2

    .end local v5    # "startTime":J
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "startTime":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v61    # "userId":I
    goto/16 :goto_d63

    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "startTime":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v61    # "userId":I
    .local v4, "numLaunchingProviders":I
    .restart local v5    # "startTime":J
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    :catchall_a1d
    move-exception v0

    move/from16 v19, v4

    move-wide/from16 v57, v5

    move-object/from16 v60, v7

    move/from16 v61, v8

    move-object v15, v12

    move-object/from16 v21, v13

    move-object/from16 v59, v49

    move-object v13, v11

    move-object v1, v0

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-wide/from16 v72, v57

    move-object/from16 v27, v59

    move/from16 v33, v61

    move-object/from16 v15, p2

    .end local v4    # "numLaunchingProviders":I
    .end local v5    # "startTime":J
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v19    # "numLaunchingProviders":I
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "startTime":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v61    # "userId":I
    goto/16 :goto_d63

    .line 535
    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "startTime":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v61    # "userId":I
    .restart local v3    # "thread":Landroid/app/IApplicationThread;
    .restart local v4    # "numLaunchingProviders":I
    .restart local v5    # "startTime":J
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .restart local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_a3b
    move-object/from16 v34, v3

    move/from16 v19, v4

    move-wide/from16 v57, v5

    move-object/from16 v60, v7

    move/from16 v61, v8

    move-object/from16 v20, v9

    move-object v15, v12

    move-object/from16 v21, v13

    move-object/from16 v59, v49

    move-object v13, v11

    .end local v3    # "thread":Landroid/app/IApplicationThread;
    .end local v4    # "numLaunchingProviders":I
    .end local v5    # "startTime":J
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v19    # "numLaunchingProviders":I
    .restart local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v34    # "thread":Landroid/app/IApplicationThread;
    .restart local v57    # "startTime":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v61    # "userId":I
    goto :goto_a71

    .line 534
    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v19    # "numLaunchingProviders":I
    .end local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v34    # "thread":Landroid/app/IApplicationThread;
    .end local v57    # "startTime":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v61    # "userId":I
    .restart local v3    # "thread":Landroid/app/IApplicationThread;
    .restart local v4    # "numLaunchingProviders":I
    .restart local v5    # "startTime":J
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .restart local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_a4e
    move-object/from16 v34, v3

    move/from16 v19, v4

    move-wide/from16 v57, v5

    move-object/from16 v60, v7

    move/from16 v61, v8

    move-object/from16 v20, v9

    move-object v15, v12

    move-object/from16 v21, v13

    move-object/from16 v59, v49

    move-object v13, v11

    .end local v3    # "thread":Landroid/app/IApplicationThread;
    .end local v4    # "numLaunchingProviders":I
    .end local v5    # "startTime":J
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v19    # "numLaunchingProviders":I
    .restart local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v34    # "thread":Landroid/app/IApplicationThread;
    .restart local v57    # "startTime":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v61    # "userId":I
    goto :goto_a71

    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v19    # "numLaunchingProviders":I
    .end local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v34    # "thread":Landroid/app/IApplicationThread;
    .end local v57    # "startTime":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v61    # "userId":I
    .restart local v4    # "numLaunchingProviders":I
    .restart local v5    # "startTime":J
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .restart local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_a61
    move/from16 v19, v4

    move-wide/from16 v57, v5

    move-object/from16 v60, v7

    move/from16 v61, v8

    move-object/from16 v20, v9

    move-object v15, v12

    move-object/from16 v21, v13

    move-object/from16 v59, v49

    move-object v13, v11

    .line 557
    .end local v4    # "numLaunchingProviders":I
    .end local v5    # "startTime":J
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v19    # "numLaunchingProviders":I
    .restart local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "startTime":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v61    # "userId":I
    :goto_a71
    :try_start_a71
    iget-object v1, v13, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v2, 0x200000

    and-int/2addr v1, v2

    if-eqz v1, :cond_a7c

    const/4 v3, 0x1

    goto :goto_a7d

    :cond_a7c
    const/4 v3, 0x0

    :goto_a7d
    move v11, v3

    .line 559
    .local v11, "stopped":Z
    if-eqz v11, :cond_a83

    .line 560
    const/4 v1, 0x2

    move v5, v1

    goto :goto_a84

    .line 561
    :cond_a83
    const/4 v5, 0x1

    :goto_a84
    nop

    .line 562
    .local v5, "packageState":I
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v15, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;
    :try_end_a89
    .catchall {:try_start_a71 .. :try_end_a89} :catchall_d15

    move/from16 v12, v61

    .end local v61    # "userId":I
    .local v12, "userId":I
    :try_start_a8b
    invoke-virtual {v1, v2, v12}, Lcom/android/server/am/ActivityManagerService;->wasPackageEverLaunched(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_a93

    const/4 v3, 0x1

    goto :goto_a94

    :cond_a93
    const/4 v3, 0x0

    :goto_a94
    move v10, v3

    .line 564
    .local v10, "firstLaunch":Z
    const-string/jumbo v1, "getContentProviderImpl: before start process"
    :try_end_a98
    .catchall {:try_start_a8b .. :try_end_a98} :catchall_d05

    move-wide/from16 v8, v57

    .end local v57    # "startTime":J
    .local v8, "startTime":J
    :try_start_a9a
    invoke-direct {v14, v8, v9, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 566
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAmsExt:Lcom/mediatek/server/am/AmsExt;

    iget-object v2, v15, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v3, "content provider"

    iget-object v4, v15, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    move/from16 v7, p4

    invoke-virtual {v1, v2, v7, v3, v4}, Lcom/mediatek/server/am/AmsExt;->onReadyToStartComponent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_aaf
    .catchall {:try_start_a9a .. :try_end_aaf} :catchall_cf5

    move-object v6, v1

    .line 569
    .local v6, "suppressAction":Ljava/lang/String;
    if-eqz v6, :cond_adf

    :try_start_ab2
    const-string/jumbo v1, "skipped"

    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_adf

    .line 570
    const-string v1, "ContentProviderHelper"

    const-string/jumbo v2, "suppress app launched for content provider"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ac3
    .catchall {:try_start_ab2 .. :try_end_ac3} :catchall_acf

    .line 571
    const/4 v1, 0x0

    move-object/from16 v29, v6

    move/from16 v61, v12

    move-object/from16 v28, v13

    move-object/from16 v49, v59

    move-object v13, v1

    .end local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .local v1, "proc":Lcom/android/server/am/ProcessRecord;
    goto/16 :goto_bc7

    .line 616
    .end local v1    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "packageState":I
    .end local v6    # "suppressAction":Ljava/lang/String;
    .end local v10    # "firstLaunch":Z
    .end local v11    # "stopped":Z
    :catchall_acf
    move-exception v0

    move-object v1, v0

    move-wide/from16 v72, v8

    move/from16 v33, v12

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-object/from16 v27, v59

    move-object/from16 v15, p2

    goto/16 :goto_d63

    .line 574
    .restart local v5    # "packageState":I
    .restart local v6    # "suppressAction":Ljava/lang/String;
    .restart local v10    # "firstLaunch":Z
    .restart local v11    # "stopped":Z
    .restart local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    :cond_adf
    const/4 v1, 0x0

    .line 575
    .local v1, "suppressStart":Z
    :try_start_ae0
    iget-object v2, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mTnAutoStartManager:Lcom/android/server/am/ITnAutoStartManager;
    :try_end_ae4
    .catchall {:try_start_ae0 .. :try_end_ae4} :catchall_cf5

    if-eqz v2, :cond_b1f

    :try_start_ae6
    iget-object v2, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mTnAutoStartManager:Lcom/android/server/am/ITnAutoStartManager;
    :try_end_aea
    .catchall {:try_start_ae6 .. :try_end_aea} :catchall_b09

    .line 576
    move-object v3, v13

    move-object/from16 v4, v59

    move-object/from16 v13, p5

    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .local v3, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v4, "r":Lcom/android/server/am/ProcessRecord;
    :try_start_aef
    invoke-interface {v2, v4, v13, v7, v15}, Lcom/android/server/am/ITnAutoStartManager;->suppressStartFromProvider(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;ILandroid/content/pm/ProviderInfo;)Z

    move-result v2
    :try_end_af3
    .catchall {:try_start_aef .. :try_end_af3} :catchall_af8

    if-eqz v2, :cond_b24

    .line 577
    const/4 v1, 0x1

    .line 578
    const/4 v2, 0x0

    .end local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .local v2, "proc":Lcom/android/server/am/ProcessRecord;
    goto :goto_b26

    .line 616
    .end local v1    # "suppressStart":Z
    .end local v2    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "packageState":I
    .end local v6    # "suppressAction":Ljava/lang/String;
    .end local v10    # "firstLaunch":Z
    .end local v11    # "stopped":Z
    :catchall_af8
    move-exception v0

    move-object v1, v0

    move-object v13, v3

    move-object/from16 v27, v4

    move-wide/from16 v72, v8

    move/from16 v33, v12

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-object/from16 v15, p2

    goto/16 :goto_d63

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v4    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    :catchall_b09
    move-exception v0

    move-object v3, v13

    move-object/from16 v4, v59

    move-object/from16 v13, p5

    move-object v1, v0

    move-object v13, v3

    move-object/from16 v27, v4

    move-wide/from16 v72, v8

    move/from16 v33, v12

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-object/from16 v15, p2

    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "r":Lcom/android/server/am/ProcessRecord;
    goto/16 :goto_d63

    .line 575
    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v4    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v1    # "suppressStart":Z
    .restart local v5    # "packageState":I
    .restart local v6    # "suppressAction":Ljava/lang/String;
    .restart local v10    # "firstLaunch":Z
    .restart local v11    # "stopped":Z
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_b1f
    move-object v3, v13

    move-object/from16 v4, v59

    move-object/from16 v13, p5

    .line 580
    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_b24
    move-object/from16 v2, v20

    .end local v20    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v2    # "proc":Lcom/android/server/am/ProcessRecord;
    :goto_b26
    if-nez v1, :cond_bb9

    .line 581
    move/from16 v20, v1

    .end local v1    # "suppressStart":Z
    .local v20, "suppressStart":Z
    :try_start_b2a
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    move-object/from16 v27, v2

    .end local v2    # "proc":Lcom/android/server/am/ProcessRecord;
    .local v27, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v2, v15, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;
    :try_end_b30
    .catchall {:try_start_b2a .. :try_end_b30} :catchall_ba1

    move-object/from16 v49, v4

    .end local v4    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    :try_start_b32
    iget-object v4, v3, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;
    :try_end_b34
    .catchall {:try_start_b32 .. :try_end_b34} :catchall_b8b

    move-object/from16 v28, v3

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v28, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_b36
    new-instance v3, Lcom/android/server/am/HostingRecord;

    move-object/from16 v29, v6

    .end local v6    # "suppressAction":Ljava/lang/String;
    .local v29, "suppressAction":Ljava/lang/String;
    const-string v6, "content provider"

    new-instance v7, Landroid/content/ComponentName;
    :try_end_b3e
    .catchall {:try_start_b36 .. :try_end_b3e} :catchall_b77

    move/from16 v61, v12

    .end local v12    # "userId":I
    .restart local v61    # "userId":I
    :try_start_b40
    iget-object v12, v15, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v13, v15, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-direct {v7, v12, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v3, v6, v7}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Landroid/content/ComponentName;)V

    const/16 v69, 0x0

    const/16 v70, 0x0

    const/16 v65, 0x0

    const/16 v66, 0x0

    const/16 v68, 0x0

    move-object/from16 v62, v1

    move-object/from16 v63, v2

    move-object/from16 v64, v4

    move-object/from16 v67, v3

    invoke-virtual/range {v62 .. v70}, Lcom/android/server/am/ActivityManagerService;->startProcessLocked(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;ZILcom/android/server/am/HostingRecord;IZZ)Lcom/android/server/am/ProcessRecord;

    move-result-object v1
    :try_end_b62
    .catchall {:try_start_b40 .. :try_end_b62} :catchall_b65

    move-object v13, v1

    .end local v27    # "proc":Lcom/android/server/am/ProcessRecord;
    .local v1, "proc":Lcom/android/server/am/ProcessRecord;
    goto/16 :goto_bc7

    .line 616
    .end local v1    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "packageState":I
    .end local v10    # "firstLaunch":Z
    .end local v11    # "stopped":Z
    .end local v20    # "suppressStart":Z
    .end local v29    # "suppressAction":Ljava/lang/String;
    :catchall_b65
    move-exception v0

    move-object v1, v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v15

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    move-object/from16 v15, p2

    goto/16 :goto_d63

    .end local v61    # "userId":I
    .restart local v12    # "userId":I
    :catchall_b77
    move-exception v0

    move/from16 v61, v12

    move-object v1, v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v15

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    move-object/from16 v15, p2

    .end local v12    # "userId":I
    .restart local v61    # "userId":I
    goto/16 :goto_d63

    .end local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v61    # "userId":I
    .restart local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "userId":I
    :catchall_b8b
    move-exception v0

    move-object/from16 v28, v3

    move/from16 v61, v12

    move-object v1, v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v15

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    move-object/from16 v15, p2

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "userId":I
    .restart local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v61    # "userId":I
    goto/16 :goto_d63

    .end local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v61    # "userId":I
    .restart local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v12    # "userId":I
    :catchall_ba1
    move-exception v0

    move-object/from16 v28, v3

    move-object/from16 v49, v4

    move/from16 v61, v12

    move-object v1, v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v15

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    move-object/from16 v15, p2

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v4    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v12    # "userId":I
    .restart local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v61    # "userId":I
    goto/16 :goto_d63

    .line 580
    .end local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v61    # "userId":I
    .local v1, "suppressStart":Z
    .restart local v2    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v4    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v5    # "packageState":I
    .restart local v6    # "suppressAction":Ljava/lang/String;
    .restart local v10    # "firstLaunch":Z
    .restart local v11    # "stopped":Z
    .restart local v12    # "userId":I
    :cond_bb9
    move/from16 v20, v1

    move-object/from16 v27, v2

    move-object/from16 v28, v3

    move-object/from16 v49, v4

    move-object/from16 v29, v6

    move/from16 v61, v12

    .end local v1    # "suppressStart":Z
    .end local v2    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v4    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "suppressAction":Ljava/lang/String;
    .end local v12    # "userId":I
    .restart local v20    # "suppressStart":Z
    .restart local v27    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v29    # "suppressAction":Ljava/lang/String;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v61    # "userId":I
    move-object/from16 v13, v27

    .line 590
    .end local v20    # "suppressStart":Z
    .end local v27    # "proc":Lcom/android/server/am/ProcessRecord;
    .local v13, "proc":Lcom/android/server/am/ProcessRecord;
    :goto_bc7
    :try_start_bc7
    const-string/jumbo v1, "getContentProviderImpl: after start process"

    invoke-direct {v14, v8, v9, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V
    :try_end_bcd
    .catchall {:try_start_bc7 .. :try_end_bcd} :catchall_ce3

    .line 591
    if-nez v13, :cond_c3f

    .line 592
    :try_start_bcf
    const-string v1, "ContentProviderHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to launch app "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for provider "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_bf3
    .catchall {:try_start_bcf .. :try_end_bf3} :catchall_c2c

    move-object v12, v15

    move-object/from16 v15, p2

    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v12, "cpi":Landroid/content/pm/ProviderInfo;
    :try_start_bf6
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": process is bad"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c05
    .catchall {:try_start_bf6 .. :try_end_c05} :catchall_c1c

    .line 596
    nop

    .line 616
    :try_start_c06
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v23
    :try_end_c0a
    .catchall {:try_start_c06 .. :try_end_c0a} :catchall_c0f

    .line 596
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    const/4 v1, 0x0

    return-object v1

    .line 671
    .end local v5    # "packageState":I
    .end local v8    # "startTime":J
    .end local v10    # "firstLaunch":Z
    .end local v11    # "stopped":Z
    .end local v13    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v16    # "origId":J
    .end local v18    # "i":I
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    .end local v29    # "suppressAction":Ljava/lang/String;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .end local v60    # "comp":Landroid/content/ComponentName;
    :catchall_c0f
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v3, v12

    move/from16 v4, v25

    move-object/from16 v2, v28

    move/from16 v8, v61

    goto/16 :goto_1106

    .line 616
    .restart local v8    # "startTime":J
    .restart local v16    # "origId":J
    .restart local v18    # "i":I
    .restart local v19    # "numLaunchingProviders":I
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "firstClass":Z
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    .restart local v60    # "comp":Landroid/content/ComponentName;
    :catchall_c1c
    move-exception v0

    move-object v1, v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v12

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    goto/16 :goto_d63

    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    :catchall_c2c
    move-exception v0

    move-object v12, v15

    move-object/from16 v15, p2

    move-object v1, v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v12

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    goto/16 :goto_d63

    .line 598
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v5    # "packageState":I
    .restart local v10    # "firstLaunch":Z
    .restart local v11    # "stopped":Z
    .restart local v13    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v29    # "suppressAction":Ljava/lang/String;
    :cond_c3f
    move-object v12, v15

    move-object/from16 v15, p2

    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    :try_start_c42
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESSES:Z
    :try_end_c44
    .catchall {:try_start_c42 .. :try_end_c44} :catchall_cd3

    if-eqz v1, :cond_c6e

    .line 599
    :try_start_c46
    const-string v1, "ContentProviderHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Logging provider access for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v12, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", stopped="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", firstLaunch="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c6e
    .catchall {:try_start_c46 .. :try_end_c6e} :catchall_c1c

    .line 602
    :cond_c6e
    :try_start_c6e
    iget v2, v13, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v6, v12, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;
    :try_end_c72
    .catchall {:try_start_c6e .. :try_end_c72} :catchall_cd3

    const/16 v20, 0x14

    const-wide/16 v31, 0x0

    const/16 v1, 0x1dd

    const/4 v4, 0x3

    move-object/from16 v7, v28

    .end local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v7, "cpr":Lcom/android/server/am/ContentProviderRecord;
    move/from16 v3, p4

    move-object/from16 v27, v49

    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .local v27, "r":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v28, v29

    .end local v29    # "suppressAction":Ljava/lang/String;
    .local v28, "suppressAction":Ljava/lang/String;
    move-object/from16 v71, v7

    .end local v7    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v71, "cpr":Lcom/android/server/am/ContentProviderRecord;
    move-object/from16 v7, p5

    move-wide/from16 v72, v8

    .end local v8    # "startTime":J
    .local v72, "startTime":J
    move/from16 v8, v30

    move/from16 v9, v20

    move/from16 v20, v10

    .end local v10    # "firstLaunch":Z
    .local v20, "firstLaunch":Z
    move/from16 v34, v11

    move-object/from16 v29, v12

    move/from16 v33, v61

    .end local v11    # "stopped":Z
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v61    # "userId":I
    .local v29, "cpi":Landroid/content/pm/ProviderInfo;
    .local v33, "userId":I
    .local v34, "stopped":Z
    move-wide/from16 v11, v31

    :try_start_c95
    invoke-static/range {v1 .. v12}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIILjava/lang/String;Ljava/lang/String;IIZJ)V

    .line 610
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getAppStartInfoTracker()Lcom/android/server/am/AppStartInfoTracker;

    move-result-object v1
    :try_end_ca0
    .catchall {:try_start_c95 .. :try_end_ca0} :catchall_ccb

    .line 611
    move-wide/from16 v10, v50

    .end local v50    # "startTimeNs":J
    .local v10, "startTimeNs":J
    :try_start_ca2
    invoke-virtual {v1, v10, v11, v13}, Lcom/android/server/am/AppStartInfoTracker;->handleProcessContentProviderStart(JLcom/android/server/am/ProcessRecord;)V
    :try_end_ca5
    .catchall {:try_start_ca2 .. :try_end_ca5} :catchall_cc5

    move-object v9, v13

    .line 613
    .end local v5    # "packageState":I
    .end local v13    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v20    # "firstLaunch":Z
    .end local v28    # "suppressAction":Ljava/lang/String;
    .end local v34    # "stopped":Z
    .restart local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    :goto_ca6
    move-object/from16 v13, v71

    .end local v71    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :try_start_ca8
    iput-object v9, v13, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    .line 614
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_caf
    .catchall {:try_start_ca8 .. :try_end_caf} :catchall_cc1

    .line 616
    .end local v9    # "proc":Lcom/android/server/am/ProcessRecord;
    :try_start_caf
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 617
    goto/16 :goto_d8b

    .line 671
    .end local v10    # "startTimeNs":J
    .end local v16    # "origId":J
    .end local v18    # "i":I
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v72    # "startTime":J
    :catchall_cb4
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v2, v13

    move/from16 v4, v25

    move-object/from16 v3, v29

    move/from16 v8, v33

    goto/16 :goto_1106

    .line 616
    .restart local v10    # "startTimeNs":J
    .restart local v16    # "origId":J
    .restart local v18    # "i":I
    .restart local v19    # "numLaunchingProviders":I
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "firstClass":Z
    .restart local v26    # "singleton":Z
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v72    # "startTime":J
    :catchall_cc1
    move-exception v0

    move-object v1, v0

    goto/16 :goto_d63

    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v71    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_cc5
    move-exception v0

    move-object/from16 v13, v71

    move-object v1, v0

    .end local v71    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v50    # "startTimeNs":J
    .restart local v71    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_ccb
    move-exception v0

    move-wide/from16 v10, v50

    move-object/from16 v13, v71

    move-object v1, v0

    .end local v50    # "startTimeNs":J
    .end local v71    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v10    # "startTimeNs":J
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    goto/16 :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v72    # "startTime":J
    .restart local v8    # "startTime":J
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v28, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    .restart local v61    # "userId":I
    :catchall_cd3
    move-exception v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v12

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    move-object v1, v0

    .end local v8    # "startTime":J
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .end local v61    # "userId":I
    .restart local v10    # "startTimeNs":J
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v72    # "startTime":J
    goto/16 :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v72    # "startTime":J
    .restart local v8    # "startTime":J
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    .restart local v61    # "userId":I
    :catchall_ce3
    move-exception v0

    move-wide/from16 v72, v8

    move-object/from16 v29, v15

    move-object/from16 v13, v28

    move-object/from16 v27, v49

    move-wide/from16 v10, v50

    move/from16 v33, v61

    move-object/from16 v15, p2

    move-object v1, v0

    .end local v8    # "startTime":J
    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v28    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .end local v61    # "userId":I
    .restart local v10    # "startTimeNs":J
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v72    # "startTime":J
    goto/16 :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v72    # "startTime":J
    .restart local v8    # "startTime":J
    .local v12, "userId":I
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v50    # "startTimeNs":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    :catchall_cf5
    move-exception v0

    move-wide/from16 v72, v8

    move/from16 v33, v12

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-object/from16 v27, v59

    move-object/from16 v15, p2

    move-object v1, v0

    .end local v8    # "startTime":J
    .end local v12    # "userId":I
    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v50    # "startTimeNs":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "startTimeNs":J
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v72    # "startTime":J
    goto/16 :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v72    # "startTime":J
    .restart local v12    # "userId":I
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v50    # "startTimeNs":J
    .restart local v57    # "startTime":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    :catchall_d05
    move-exception v0

    move/from16 v33, v12

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-wide/from16 v72, v57

    move-object/from16 v27, v59

    move-object/from16 v15, p2

    move-object v1, v0

    .end local v12    # "userId":I
    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v50    # "startTimeNs":J
    .end local v57    # "startTime":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "startTimeNs":J
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v72    # "startTime":J
    goto/16 :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v72    # "startTime":J
    .restart local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v50    # "startTimeNs":J
    .restart local v57    # "startTime":J
    .restart local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v61    # "userId":I
    :catchall_d15
    move-exception v0

    move-object/from16 v29, v15

    move-wide/from16 v10, v50

    move-wide/from16 v72, v57

    move-object/from16 v27, v59

    move/from16 v33, v61

    move-object/from16 v15, p2

    move-object v1, v0

    .end local v15    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v50    # "startTimeNs":J
    .end local v57    # "startTime":J
    .end local v59    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v61    # "userId":I
    .restart local v10    # "startTimeNs":J
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v72    # "startTime":J
    goto :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v72    # "startTime":J
    .local v4, "numLaunchingProviders":I
    .local v5, "startTime":J
    .local v7, "comp":Landroid/content/ComponentName;
    .local v8, "userId":I
    .local v11, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v12, "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :catchall_d24
    move-exception v0

    move/from16 v19, v4

    move-wide/from16 v72, v5

    move-object/from16 v60, v7

    move/from16 v33, v8

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move-object/from16 v27, v49

    move-object v13, v11

    move-wide/from16 v10, v50

    move-object v1, v0

    .end local v4    # "numLaunchingProviders":I
    .end local v5    # "startTime":J
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .restart local v10    # "startTimeNs":J
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v19    # "numLaunchingProviders":I
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v72    # "startTime":J
    goto :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v18    # "i":I
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v72    # "startTime":J
    .local v3, "i":I
    .restart local v4    # "numLaunchingProviders":I
    .restart local v5    # "startTime":J
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :catchall_d38
    move-exception v0

    move/from16 v18, v3

    move/from16 v19, v4

    move-wide/from16 v72, v5

    move-object/from16 v60, v7

    move/from16 v33, v8

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move-object/from16 v27, v49

    move-object v13, v11

    move-wide/from16 v10, v50

    move-object v1, v0

    .end local v3    # "i":I
    .end local v4    # "numLaunchingProviders":I
    .end local v5    # "startTime":J
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .restart local v10    # "startTimeNs":J
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v18    # "i":I
    .restart local v19    # "numLaunchingProviders":I
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v72    # "startTime":J
    goto :goto_d63

    .end local v10    # "startTimeNs":J
    .end local v18    # "i":I
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v72    # "startTime":J
    .restart local v3    # "i":I
    .restart local v4    # "numLaunchingProviders":I
    .local v6, "r":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .local v9, "startTime":J
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :catchall_d4e
    move-exception v0

    move/from16 v18, v3

    move/from16 v19, v4

    move-object/from16 v27, v6

    move-object/from16 v60, v7

    move/from16 v33, v8

    move-wide/from16 v72, v9

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move-object v13, v11

    move-wide/from16 v10, v50

    move-object v1, v0

    .end local v3    # "i":I
    .end local v4    # "numLaunchingProviders":I
    .end local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v9    # "startTime":J
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v50    # "startTimeNs":J
    .restart local v10    # "startTimeNs":J
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v18    # "i":I
    .restart local v19    # "numLaunchingProviders":I
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v72    # "startTime":J
    :goto_d63
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 617
    nop

    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v22    # "expectedUserId":I
    .end local v25    # "providerRunning":Z
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    throw v1
    :try_end_d68
    .catchall {:try_start_caf .. :try_end_d68} :catchall_cb4

    .line 671
    .end local v10    # "startTimeNs":J
    .end local v16    # "origId":J
    .end local v18    # "i":I
    .end local v19    # "numLaunchingProviders":I
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v60    # "comp":Landroid/content/ComponentName;
    .end local v72    # "startTime":J
    .restart local v8    # "userId":I
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v22    # "expectedUserId":I
    .restart local v25    # "providerRunning":Z
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :catchall_d68
    move-exception v0

    move/from16 v33, v8

    move-object v13, v11

    move-object/from16 v29, v12

    move-object/from16 v6, p1

    move-object v1, v0

    move-object v2, v13

    move/from16 v4, v25

    move-object/from16 v3, v29

    .end local v8    # "userId":I
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    goto/16 :goto_1106

    .line 507
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .restart local v3    # "i":I
    .restart local v4    # "numLaunchingProviders":I
    .restart local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "comp":Landroid/content/ComponentName;
    .restart local v8    # "userId":I
    .restart local v9    # "startTime":J
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "firstClass":Z
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    :cond_d78
    move/from16 v18, v3

    move/from16 v19, v4

    move-object/from16 v27, v6

    move-object/from16 v60, v7

    move/from16 v33, v8

    move-wide/from16 v72, v9

    move-object/from16 v29, v12

    move-object/from16 v21, v13

    move-object v13, v11

    move-wide/from16 v10, v50

    .line 620
    .end local v3    # "i":I
    .end local v4    # "numLaunchingProviders":I
    .end local v6    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "comp":Landroid/content/ComponentName;
    .end local v8    # "userId":I
    .end local v9    # "startTime":J
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v50    # "startTimeNs":J
    .restart local v10    # "startTimeNs":J
    .local v13, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v18    # "i":I
    .restart local v19    # "numLaunchingProviders":I
    .restart local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v60    # "comp":Landroid/content/ComponentName;
    .restart local v72    # "startTime":J
    :goto_d8b
    :try_start_d8b
    const-string/jumbo v1, "getContentProviderImpl: updating data structures"

    move-wide/from16 v8, v72

    .end local v72    # "startTime":J
    .local v8, "startTime":J
    invoke-direct {v14, v8, v9, v1}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V
    :try_end_d93
    .catchall {:try_start_d8b .. :try_end_d93} :catchall_e01

    .line 624
    if-eqz v24, :cond_d9d

    .line 625
    :try_start_d95
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    move-object/from16 v12, v60

    .end local v60    # "comp":Landroid/content/ComponentName;
    .local v12, "comp":Landroid/content/ComponentName;
    invoke-virtual {v1, v12, v13}, Lcom/android/server/am/ProviderMap;->putProviderByClass(Landroid/content/ComponentName;Lcom/android/server/am/ContentProviderRecord;)V
    :try_end_d9c
    .catchall {:try_start_d95 .. :try_end_d9c} :catchall_cb4

    goto :goto_d9f

    .line 624
    .end local v12    # "comp":Landroid/content/ComponentName;
    .restart local v60    # "comp":Landroid/content/ComponentName;
    :cond_d9d
    move-object/from16 v12, v60

    .line 628
    .end local v60    # "comp":Landroid/content/ComponentName;
    .restart local v12    # "comp":Landroid/content/ComponentName;
    :goto_d9f
    :try_start_d9f
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v1, v15, v13}, Lcom/android/server/am/ProviderMap;->putProviderByName(Ljava/lang/String;Lcom/android/server/am/ContentProviderRecord;)V

    .line 629
    iget-object v1, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;
    :try_end_da8
    .catchall {:try_start_d9f .. :try_end_da8} :catchall_e01

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, v27

    move-object v3, v13

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v17, v7

    move-object/from16 v7, p6

    move-wide/from16 v52, v8

    .end local v8    # "startTime":J
    .restart local v52    # "startTime":J
    move/from16 v8, p7

    move/from16 v9, v16

    move-wide/from16 v31, v10

    .end local v10    # "startTimeNs":J
    .local v31, "startTimeNs":J
    move-wide/from16 v10, v52

    move-object/from16 v16, v12

    .end local v12    # "comp":Landroid/content/ComponentName;
    .local v16, "comp":Landroid/content/ComponentName;
    move-object/from16 v12, v17

    move-object/from16 v17, v13

    move-object/from16 v46, v21

    move/from16 v74, v25

    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v21    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v25    # "providerRunning":Z
    .local v17, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .local v74, "providerRunning":Z
    move/from16 v13, v22

    :try_start_dcf
    invoke-direct/range {v1 .. v13}, Lcom/android/server/am/ContentProviderHelper;->incProviderCountLocked(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ContentProviderRecord;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;ZZJLcom/android/server/am/ProcessList;I)Lcom/android/server/am/ContentProviderConnection;

    move-result-object v1
    :try_end_dd3
    .catchall {:try_start_dcf .. :try_end_dd3} :catchall_df3

    .line 631
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .local v1, "conn":Lcom/android/server/am/ContentProviderConnection;
    if-eqz v1, :cond_de9

    .line 632
    const/4 v4, 0x1

    :try_start_dd6
    iput-boolean v4, v1, Lcom/android/server/am/ContentProviderConnection;->waiting:Z
    :try_end_dd8
    .catchall {:try_start_dd6 .. :try_end_dd8} :catchall_dd9

    goto :goto_dea

    .line 671
    .end local v16    # "comp":Landroid/content/ComponentName;
    .end local v18    # "i":I
    .end local v19    # "numLaunchingProviders":I
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v31    # "startTimeNs":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v52    # "startTime":J
    :catchall_dd9
    move-exception v0

    move-object/from16 v6, p1

    move-object/from16 v35, v1

    move-object/from16 v2, v17

    move-object/from16 v3, v29

    move/from16 v8, v33

    move/from16 v4, v74

    move-object v1, v0

    goto/16 :goto_1106

    .line 631
    .restart local v16    # "comp":Landroid/content/ComponentName;
    .restart local v18    # "i":I
    .restart local v19    # "numLaunchingProviders":I
    .restart local v24    # "firstClass":Z
    .restart local v26    # "singleton":Z
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v31    # "startTimeNs":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v52    # "startTime":J
    :cond_de9
    const/4 v4, 0x1

    .line 635
    .end local v16    # "comp":Landroid/content/ComponentName;
    .end local v18    # "i":I
    .end local v19    # "numLaunchingProviders":I
    .end local v24    # "firstClass":Z
    .end local v26    # "singleton":Z
    :goto_dea
    move-object v5, v1

    move-object/from16 v1, v17

    move-object/from16 v3, v29

    move/from16 v2, v33

    goto/16 :goto_ec4

    .line 671
    .end local v1    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v31    # "startTimeNs":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v52    # "startTime":J
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    :catchall_df3
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v2, v17

    move-object/from16 v3, v29

    move/from16 v8, v33

    move/from16 v4, v74

    goto/16 :goto_1106

    .end local v17    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v74    # "providerRunning":Z
    .restart local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v25    # "providerRunning":Z
    :catchall_e01
    move-exception v0

    move-object/from16 v17, v13

    move/from16 v74, v25

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v2, v17

    move-object/from16 v3, v29

    move/from16 v8, v33

    move/from16 v4, v74

    .end local v13    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v25    # "providerRunning":Z
    .restart local v17    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v74    # "providerRunning":Z
    goto/16 :goto_1106

    .end local v17    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v74    # "providerRunning":Z
    .local v8, "userId":I
    .restart local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v12, "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v25    # "providerRunning":Z
    :catchall_e13
    move-exception v0

    move/from16 v33, v8

    move-object/from16 v17, v11

    move-object/from16 v29, v12

    move/from16 v74, v25

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v2, v17

    move-object/from16 v3, v29

    move/from16 v4, v74

    .end local v8    # "userId":I
    .end local v11    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v25    # "providerRunning":Z
    .restart local v17    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v74    # "providerRunning":Z
    goto/16 :goto_1106

    .end local v17    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v74    # "providerRunning":Z
    .local v2, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v8    # "userId":I
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v25    # "providerRunning":Z
    :catchall_e27
    move-exception v0

    move-object/from16 v27, v2

    move/from16 v33, v8

    move-object/from16 v29, v12

    move/from16 v74, v25

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v3, v29

    move/from16 v4, v74

    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v8    # "userId":I
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v25    # "providerRunning":Z
    .local v27, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v74    # "providerRunning":Z
    goto/16 :goto_1106

    .end local v27    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v74    # "providerRunning":Z
    .restart local v8    # "userId":I
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v25    # "providerRunning":Z
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_e39
    move-exception v0

    move/from16 v33, v8

    move-object/from16 v29, v12

    move/from16 v74, v25

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v3, v29

    move-object/from16 v2, v56

    move/from16 v4, v74

    .end local v8    # "userId":I
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v25    # "providerRunning":Z
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v74    # "providerRunning":Z
    goto/16 :goto_1106

    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v74    # "providerRunning":Z
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v24, "userId":I
    .restart local v25    # "providerRunning":Z
    :catchall_e4b
    move-exception v0

    move-object/from16 v29, v12

    move/from16 v33, v24

    move/from16 v74, v25

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v3, v29

    move/from16 v8, v33

    move-object/from16 v2, v56

    move/from16 v4, v74

    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v24    # "userId":I
    .end local v25    # "providerRunning":Z
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v74    # "providerRunning":Z
    goto/16 :goto_1106

    .line 428
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v74    # "providerRunning":Z
    .local v10, "startTime":J
    .restart local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .local v13, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v24    # "userId":I
    .restart local v25    # "providerRunning":Z
    .restart local v26    # "singleton":Z
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v50    # "startTimeNs":J
    :catchall_e5f
    move-exception v0

    move-wide/from16 v52, v10

    move-object/from16 v29, v12

    move-object/from16 v46, v13

    move/from16 v33, v24

    move/from16 v74, v25

    move-object/from16 v27, v49

    move-wide/from16 v31, v50

    move-object v1, v0

    .end local v10    # "startTime":J
    .end local v12    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v13    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v24    # "userId":I
    .end local v25    # "providerRunning":Z
    .end local v49    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .local v27, "r":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v31    # "startTimeNs":J
    .restart local v33    # "userId":I
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v52    # "startTime":J
    .restart local v74    # "providerRunning":Z
    :goto_e6f
    :try_start_e6f
    monitor-exit p0
    :try_end_e70
    .catchall {:try_start_e6f .. :try_end_e70} :catchall_e7f

    .end local v22    # "expectedUserId":I
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v74    # "providerRunning":Z
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    :try_start_e70
    throw v1
    :try_end_e71
    .catchall {:try_start_e70 .. :try_end_e71} :catchall_e71

    .line 671
    .end local v26    # "singleton":Z
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v31    # "startTimeNs":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v52    # "startTime":J
    .restart local v22    # "expectedUserId":I
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v74    # "providerRunning":Z
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :catchall_e71
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v3, v29

    move/from16 v8, v33

    move-object/from16 v2, v56

    move/from16 v4, v74

    goto/16 :goto_1106

    .line 428
    .restart local v26    # "singleton":Z
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v31    # "startTimeNs":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v52    # "startTime":J
    :catchall_e7f
    move-exception v0

    move-object v1, v0

    goto :goto_e6f

    .line 671
    .end local v26    # "singleton":Z
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v30    # "callingProcessState":I
    .end local v31    # "startTimeNs":J
    .end local v33    # "userId":I
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v52    # "startTime":J
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v74    # "providerRunning":Z
    .local v5, "userId":I
    .local v6, "cpi":Landroid/content/pm/ProviderInfo;
    .local v12, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v13, "providerRunning":Z
    :catchall_e82
    move-exception v0

    move/from16 v33, v5

    move-object/from16 v29, v6

    move-object v15, v8

    move-object v14, v9

    move-object/from16 v56, v12

    move/from16 v74, v13

    move-object/from16 v6, p1

    move-object v1, v0

    move-object/from16 v3, v29

    move/from16 v8, v33

    move-object/from16 v2, v56

    move/from16 v4, v74

    .end local v5    # "userId":I
    .end local v6    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v13    # "providerRunning":Z
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v33    # "userId":I
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v74    # "providerRunning":Z
    goto/16 :goto_1106

    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v33    # "userId":I
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v74    # "providerRunning":Z
    .local v2, "userId":I
    .restart local v6    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v13    # "providerRunning":Z
    :catchall_e9a
    move-exception v0

    move-object/from16 v29, v6

    move-object v15, v8

    move-object v14, v9

    move-object/from16 v56, v12

    move/from16 v74, v13

    move-object/from16 v6, p1

    move-object v1, v0

    move v8, v2

    move-object/from16 v3, v29

    move-object/from16 v2, v56

    move/from16 v4, v74

    .end local v6    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v13    # "providerRunning":Z
    .restart local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v74    # "providerRunning":Z
    goto/16 :goto_1106

    .line 383
    .end local v2    # "userId":I
    .end local v29    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v74    # "providerRunning":Z
    .local v3, "cpi":Landroid/content/pm/ProviderInfo;
    .local v7, "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "startTime":J
    .restart local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v13    # "providerRunning":Z
    .local v15, "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v50    # "startTimeNs":J
    .restart local v54    # "userId":I
    :cond_eaf
    move-object/from16 v46, v7

    move-object v14, v9

    move-wide/from16 v52, v10

    move-object/from16 v56, v12

    move/from16 v74, v13

    move-object/from16 v27, v15

    move-wide/from16 v31, v50

    move/from16 v2, v54

    const/4 v4, 0x1

    move-object v15, v8

    .end local v7    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "startTime":J
    .end local v12    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v13    # "providerRunning":Z
    .end local v15    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v50    # "startTimeNs":J
    .end local v54    # "userId":I
    .restart local v2    # "userId":I
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v31    # "startTimeNs":J
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v52    # "startTime":J
    .restart local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v74    # "providerRunning":Z
    move-object/from16 v5, v35

    move-object/from16 v1, v56

    .line 635
    .end local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v56    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v1, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v5, "conn":Lcom/android/server/am/ContentProviderConnection;
    :goto_ec4
    :try_start_ec4
    const-string/jumbo v6, "getContentProviderImpl: done!"

    move-wide/from16 v7, v52

    .end local v52    # "startTime":J
    .local v7, "startTime":J
    invoke-direct {v14, v7, v8, v6}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 637
    iget-object v6, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v9, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v9, v9, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 638
    invoke-static {v9}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v9

    .line 637
    move/from16 v10, p4

    const/4 v11, 0x0

    invoke-virtual {v6, v2, v11, v10, v9}, Lcom/android/server/am/ActivityManagerService;->grantImplicitAccess(ILandroid/content/Intent;II)V
    :try_end_edc
    .catchall {:try_start_ec4 .. :try_end_edc} :catchall_10d3

    .line 640
    move-object/from16 v6, p1

    if-eqz v6, :cond_f6a

    .line 642
    :try_start_ee0
    monitor-enter v1
    :try_end_ee1
    .catchall {:try_start_ee0 .. :try_end_ee1} :catchall_f36

    .line 643
    :try_start_ee1
    iget-object v9, v1, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;

    if-nez v9, :cond_f5d

    .line 644
    iget-object v9, v1, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    if-nez v9, :cond_f43

    .line 645
    const-string v4, "ContentProviderHelper"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unable to launch app "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v11, v11, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "/"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v11, v11, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " for provider "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ": launching app became null"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    iget-object v4, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 650
    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    iget-object v9, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v9, v9, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v11, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v11, v11, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 649
    invoke-static {v4, v9, v11, v15}, Lcom/android/server/am/EventLogTags;->writeAmProviderLostProcess(ILjava/lang/String;ILjava/lang/String;)V

    .line 653
    monitor-exit v1
    :try_end_f30
    .catchall {:try_start_ee1 .. :try_end_f30} :catchall_f40

    :try_start_f30
    monitor-exit v23
    :try_end_f31
    .catchall {:try_start_f30 .. :try_end_f31} :catchall_f36

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    const/4 v4, 0x0

    return-object v4

    .line 671
    .end local v7    # "startTime":J
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v31    # "startTimeNs":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    :catchall_f36
    move-exception v0

    move v8, v2

    move-object/from16 v35, v5

    move/from16 v4, v74

    move-object v2, v1

    move-object v1, v0

    goto/16 :goto_1106

    .line 665
    .restart local v7    # "startTime":J
    .restart local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "callingProcessState":I
    .restart local v31    # "startTimeNs":J
    .restart local v43    # "userProps":Landroid/content/pm/UserProperties;
    .restart local v44    # "isMediaSharedWithParent":Z
    .restart local v45    # "checkCrossUser":Z
    .restart local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .restart local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    :catchall_f40
    move-exception v0

    move-object v4, v0

    goto :goto_f68

    .line 656
    :cond_f43
    if-eqz v5, :cond_f47

    .line 657
    :try_start_f45
    iput-boolean v4, v5, Lcom/android/server/am/ContentProviderConnection;->waiting:Z

    .line 659
    :cond_f47
    iget-object v4, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v9, 0x49

    invoke-virtual {v4, v9}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 661
    .local v4, "msg":Landroid/os/Message;
    iput-object v1, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 662
    iget-object v9, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v9, v9, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    sget v11, Landroid/content/ContentResolver;->CONTENT_PROVIDER_READY_TIMEOUT_MILLIS:I

    int-to-long v11, v11

    invoke-virtual {v9, v4, v11, v12}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 665
    .end local v4    # "msg":Landroid/os/Message;
    :cond_f5d
    monitor-exit v1
    :try_end_f5e
    .catchall {:try_start_f45 .. :try_end_f5e} :catchall_f40

    .line 669
    const/4 v9, 0x0

    :try_start_f5f
    invoke-virtual {v1, v5, v9}, Lcom/android/server/am/ContentProviderRecord;->newHolder(Lcom/android/server/am/ContentProviderConnection;Z)Landroid/app/ContentProviderHolder;

    move-result-object v4

    monitor-exit v23
    :try_end_f64
    .catchall {:try_start_f5f .. :try_end_f64} :catchall_f36

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-object v4

    .line 665
    :goto_f68
    :try_start_f68
    monitor-exit v1
    :try_end_f69
    .catchall {:try_start_f68 .. :try_end_f69} :catchall_f40

    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v2    # "userId":I
    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v5    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v22    # "expectedUserId":I
    .end local v74    # "providerRunning":Z
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    :try_start_f69
    throw v4
    :try_end_f6a
    .catchall {:try_start_f69 .. :try_end_f6a} :catchall_f36

    .line 640
    .restart local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "userId":I
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v5    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v22    # "expectedUserId":I
    .restart local v74    # "providerRunning":Z
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :cond_f6a
    const/4 v9, 0x0

    .line 671
    .end local v7    # "startTime":J
    .end local v27    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "callingProcessState":I
    .end local v31    # "startTimeNs":J
    .end local v43    # "userProps":Landroid/content/pm/UserProperties;
    .end local v44    # "isMediaSharedWithParent":Z
    .end local v45    # "checkCrossUser":Z
    .end local v46    # "dyingProc":Lcom/android/server/am/ProcessRecord;
    .end local v48    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    :try_start_f6b
    monitor-exit v23
    :try_end_f6c
    .catchall {:try_start_f6b .. :try_end_f6c} :catchall_10c9

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 676
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sget v11, Landroid/content/ContentResolver;->CONTENT_PROVIDER_READY_TIMEOUT_MILLIS:I

    int-to-long v11, v11

    add-long/2addr v7, v11

    .line 677
    .local v7, "timeout":J
    const/4 v11, 0x0

    .line 678
    .local v11, "timedOut":Z
    monitor-enter v1

    .line 679
    :goto_f79
    :try_start_f79
    iget-object v12, v1, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;
    :try_end_f7b
    .catchall {:try_start_f79 .. :try_end_f7b} :catchall_10c0

    if-nez v12, :cond_1041

    .line 680
    :try_start_f7d
    iget-object v12, v1, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    if-nez v12, :cond_fd0

    .line 681
    const-string v4, "ContentProviderHelper"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Unable to launch app "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v12, v12, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " for provider "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ": launching app became null"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 684
    iget-object v4, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 685
    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    iget-object v9, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v9, v9, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v12, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v12, v12, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 684
    invoke-static {v4, v9, v12, v15}, Lcom/android/server/am/EventLogTags;->writeAmProviderLostProcess(ILjava/lang/String;ILjava/lang/String;)V

    .line 687
    monitor-exit v1
    :try_end_fc8
    .catchall {:try_start_f7d .. :try_end_fc8} :catchall_fca

    const/4 v4, 0x0

    return-object v4

    .line 710
    :catchall_fca
    move-exception v0

    move-object v4, v0

    move/from16 v12, v74

    goto/16 :goto_10c4

    .line 690
    :cond_fd0
    :try_start_fd0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long v12, v7, v12

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 691
    .local v12, "wait":J
    sget-boolean v16, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z
    :try_end_fde
    .catch Ljava/lang/InterruptedException; {:try_start_fd0 .. :try_end_fde} :catch_101a
    .catchall {:try_start_fd0 .. :try_end_fde} :catchall_100e

    if-eqz v16, :cond_1014

    .line 692
    :try_start_fe0
    const-string v9, "ActivityManager_MU"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Waiting to start provider "

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " launchingApp="

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " for "

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ms"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_100d
    .catch Ljava/lang/InterruptedException; {:try_start_fe0 .. :try_end_100d} :catch_1011
    .catchall {:try_start_fe0 .. :try_end_100d} :catchall_100e

    goto :goto_1014

    .line 705
    .end local v12    # "wait":J
    :catchall_100e
    move-exception v0

    move-object v4, v0

    goto :goto_1032

    .line 703
    :catch_1011
    move-exception v0

    const/4 v4, 0x1

    goto :goto_1039

    .line 695
    .restart local v12    # "wait":J
    :cond_1014
    :goto_1014
    if-eqz v5, :cond_101c

    .line 696
    const/4 v4, 0x1

    :try_start_1017
    iput-boolean v4, v5, Lcom/android/server/am/ContentProviderConnection;->waiting:Z

    goto :goto_101d

    .line 703
    .end local v12    # "wait":J
    :catch_101a
    move-exception v0

    goto :goto_1039

    .line 695
    .restart local v12    # "wait":J
    :cond_101c
    const/4 v4, 0x1

    .line 698
    :goto_101d
    invoke-virtual {v1, v12, v13}, Ljava/lang/Object;->wait(J)V

    .line 699
    iget-object v9, v1, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;
    :try_end_1022
    .catch Ljava/lang/InterruptedException; {:try_start_1017 .. :try_end_1022} :catch_101a
    .catchall {:try_start_1017 .. :try_end_1022} :catchall_100e

    if-nez v9, :cond_102b

    .line 700
    const/4 v11, 0x1

    .line 705
    if-eqz v5, :cond_1041

    .line 706
    const/4 v4, 0x0

    :try_start_1028
    iput-boolean v4, v5, Lcom/android/server/am/ContentProviderConnection;->waiting:Z

    goto :goto_1041

    .line 699
    :cond_102b
    nop

    .line 705
    .end local v12    # "wait":J
    if-eqz v5, :cond_103c

    .line 706
    :goto_102e
    const/4 v9, 0x0

    iput-boolean v9, v5, Lcom/android/server/am/ContentProviderConnection;->waiting:Z

    goto :goto_103c

    .line 705
    :goto_1032
    if-eqz v5, :cond_1037

    .line 706
    const/4 v9, 0x0

    iput-boolean v9, v5, Lcom/android/server/am/ContentProviderConnection;->waiting:Z

    .line 708
    :cond_1037
    nop

    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v2    # "userId":I
    .end local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v5    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v7    # "timeout":J
    .end local v11    # "timedOut":Z
    .end local v22    # "expectedUserId":I
    .end local v74    # "providerRunning":Z
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "token":Landroid/os/IBinder;
    .end local p4    # "callingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingTag":Ljava/lang/String;
    .end local p7    # "stable":Z
    throw v4
    :try_end_1039
    .catchall {:try_start_1028 .. :try_end_1039} :catchall_fca

    .line 705
    .restart local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v2    # "userId":I
    .restart local v3    # "cpi":Landroid/content/pm/ProviderInfo;
    .restart local v5    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v7    # "timeout":J
    .restart local v11    # "timedOut":Z
    .restart local v22    # "expectedUserId":I
    .restart local v74    # "providerRunning":Z
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "token":Landroid/os/IBinder;
    .restart local p4    # "callingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingTag":Ljava/lang/String;
    .restart local p7    # "stable":Z
    :goto_1039
    if-eqz v5, :cond_103c

    .line 706
    goto :goto_102e

    .line 708
    :cond_103c
    :goto_103c
    move/from16 v10, p4

    const/4 v9, 0x0

    goto/16 :goto_f79

    .line 710
    :cond_1041
    :goto_1041
    :try_start_1041
    monitor-exit v1
    :try_end_1042
    .catchall {:try_start_1041 .. :try_end_1042} :catchall_10c0

    .line 711
    if-eqz v11, :cond_10ba

    .line 713
    const-string/jumbo v4, "unknown"

    .line 714
    .local v4, "callerName":Ljava/lang/String;
    if-eqz v6, :cond_106c

    .line 715
    iget-object v9, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v9, v9, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v9

    .line 716
    :try_start_1051
    iget-object v10, v14, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v10, v10, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 717
    invoke-virtual {v10, v6}, Lcom/android/server/am/ProcessList;->getLRURecordForAppLOSP(Landroid/app/IApplicationThread;)Lcom/android/server/am/ProcessRecord;

    move-result-object v10

    .line 718
    .local v10, "record":Lcom/android/server/am/ProcessRecord;
    if-eqz v10, :cond_1062

    .line 719
    iget-object v12, v10, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    move-object v4, v12

    goto :goto_1062

    .line 721
    .end local v10    # "record":Lcom/android/server/am/ProcessRecord;
    :catchall_105f
    move-exception v0

    move-object v10, v0

    goto :goto_1067

    :cond_1062
    :goto_1062
    monitor-exit v9
    :try_end_1063
    .catchall {:try_start_1051 .. :try_end_1063} :catchall_105f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    goto :goto_106c

    :goto_1067
    :try_start_1067
    monitor-exit v9
    :try_end_1068
    .catchall {:try_start_1067 .. :try_end_1068} :catchall_105f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v10

    .line 724
    :cond_106c
    :goto_106c
    const-string v9, "ContentProviderHelper"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Timeout waiting for provider "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v3, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v12, v12, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " for provider "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " providerRunning="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, v74

    .end local v74    # "providerRunning":Z
    .local v12, "providerRunning":Z
    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, " caller="

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "/"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 727
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 724
    invoke-static {v9, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    const/4 v9, 0x0

    return-object v9

    .line 730
    .end local v4    # "callerName":Ljava/lang/String;
    .end local v12    # "providerRunning":Z
    .restart local v74    # "providerRunning":Z
    :cond_10ba
    const/4 v4, 0x0

    invoke-virtual {v1, v5, v4}, Lcom/android/server/am/ContentProviderRecord;->newHolder(Lcom/android/server/am/ContentProviderConnection;Z)Landroid/app/ContentProviderHolder;

    move-result-object v4

    return-object v4

    .line 710
    :catchall_10c0
    move-exception v0

    move/from16 v12, v74

    move-object v4, v0

    .end local v74    # "providerRunning":Z
    .restart local v12    # "providerRunning":Z
    :goto_10c4
    :try_start_10c4
    monitor-exit v1
    :try_end_10c5
    .catchall {:try_start_10c4 .. :try_end_10c5} :catchall_10c6

    throw v4

    :catchall_10c6
    move-exception v0

    move-object v4, v0

    goto :goto_10c4

    .line 671
    .end local v7    # "timeout":J
    .end local v11    # "timedOut":Z
    .end local v12    # "providerRunning":Z
    .restart local v74    # "providerRunning":Z
    :catchall_10c9
    move-exception v0

    :goto_10ca
    move/from16 v12, v74

    move v8, v2

    move-object/from16 v35, v5

    move v4, v12

    move-object v2, v1

    move-object v1, v0

    .end local v74    # "providerRunning":Z
    .restart local v12    # "providerRunning":Z
    goto :goto_1106

    .end local v12    # "providerRunning":Z
    .restart local v74    # "providerRunning":Z
    :catchall_10d3
    move-exception v0

    move-object/from16 v6, p1

    goto :goto_10ca

    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v2    # "userId":I
    .end local v5    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v74    # "providerRunning":Z
    .local v3, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v17, "cpi":Landroid/content/pm/ProviderInfo;
    .local v18, "providerRunning":Z
    .restart local v35    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .local p8, "userId":I
    :catchall_10d7
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object v15, v13

    move v8, v1

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v2, v24

    move-object v1, v0

    goto/16 :goto_13b

    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v16, "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_10e9
    move-exception v0

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object v15, v13

    move v8, v1

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object v1, v0

    goto :goto_1106

    .end local v16    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v17    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v18    # "providerRunning":Z
    .local v2, "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v3, "cpi":Landroid/content/pm/ProviderInfo;
    .local v4, "providerRunning":Z
    :catchall_10f8
    move-exception v0

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v23, v10

    move-object v6, v14

    move-object v14, v15

    move-object v15, v13

    move v8, v1

    move-object v1, v0

    .end local p8    # "userId":I
    .restart local v8    # "userId":I
    :goto_1106
    :try_start_1106
    monitor-exit v23
    :try_end_1107
    .catchall {:try_start_1106 .. :try_end_1107} :catchall_110b

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1

    :catchall_110b
    move-exception v0

    move-object v1, v0

    goto :goto_1106
.end method

.method private handleProviderRemoval(Lcom/android/server/am/ContentProviderConnection;ZZ)V
    .registers 14
    .param p1, "conn"    # Lcom/android/server/am/ContentProviderConnection;
    .param p2, "stable"    # Z
    .param p3, "updateOomAdj"    # Z

    .line 1549
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1551
    if-eqz p1, :cond_12

    :try_start_8
    iget-object v1, p1, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    if-eqz v1, :cond_12

    invoke-virtual {p1, p2}, Lcom/android/server/am/ContentProviderConnection;->decrementCount(Z)I

    move-result v1

    if-eqz v1, :cond_14

    :cond_12
    goto/16 :goto_95

    .line 1555
    :cond_14
    iget-object v1, p1, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    .line 1556
    .local v1, "cpr":Lcom/android/server/am/ContentProviderRecord;
    invoke-virtual {p1}, Lcom/android/server/am/ContentProviderConnection;->stopAssociation()V

    .line 1557
    iget-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1558
    iget-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    if-eqz v2, :cond_36

    iget-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    invoke-direct {p0, v2}, Lcom/android/server/am/ContentProviderHelper;->hasProviderConnectionLocked(Lcom/android/server/am/ProcessRecord;)Z

    move-result v2

    if-nez v2, :cond_36

    .line 1559
    iget-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    const/16 v3, 0x40

    invoke-virtual {v2, v3}, Lcom/android/server/am/ProcessProfileRecord;->clearHostingComponentType(I)V

    goto :goto_36

    .line 1578
    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_34
    move-exception v1

    goto :goto_9a

    .line 1561
    .restart local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_36
    :goto_36
    iget-object v2, p1, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    invoke-virtual {v2, p1}, Lcom/android/server/am/ProcessProviderRecord;->removeProviderConnection(Lcom/android/server/am/ContentProviderConnection;)Z

    .line 1562
    iget-object v2, p1, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessStateRecord;->getSetProcState()I

    move-result v2

    const/16 v3, 0xf

    if-ge v2, v3, :cond_58

    .line 1567
    iget-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    if-eqz v2, :cond_58

    .line 1568
    iget-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v2, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/android/server/am/ProcessProviderRecord;->setLastProviderTime(J)V

    .line 1571
    :cond_58
    iget-object v2, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, p1, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    iget v3, v3, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v4, p1, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    iget-object v4, v4, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v5, v1, Lcom/android/server/am/ContentProviderRecord;->uid:I

    iget-object v6, v1, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-wide v6, v6, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    iget-object v8, v1, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    iget-object v9, v1, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v9, v9, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/am/ActivityManagerService;->stopAssociationLocked(ILjava/lang/String;IJLandroid/content/ComponentName;Ljava/lang/String;)V

    .line 1573
    if-eqz p3, :cond_90

    invoke-static {}, Lcom/android/server/am/Flags;->serviceBindingOomAdjPolicy()Z

    iget-object v2, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v3, p1, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    iget-object v4, v1, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    .line 1574
    invoke-virtual {v2, v3, v4}, Lcom/android/server/am/OomAdjuster;->evaluateProviderConnectionRemoval(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;)Z

    move-result v2

    nop

    if-eqz v2, :cond_90

    .line 1576
    iget-object v2, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, p1, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v3, v3, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    const/16 v4, 0x8

    invoke-virtual {v2, v3, v4}, Lcom/android/server/am/ActivityManagerService;->updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;I)Z

    .line 1578
    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_90
    monitor-exit v0
    :try_end_91
    .catchall {:try_start_8 .. :try_end_91} :catchall_34

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1579
    return-void

    .line 1552
    :goto_95
    :try_start_95
    monitor-exit v0
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_34

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 1578
    :goto_9a
    :try_start_9a
    monitor-exit v0
    :try_end_9b
    .catchall {:try_start_9a .. :try_end_9b} :catchall_34

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private hasProviderConnectionLocked(Lcom/android/server/am/ProcessRecord;)Z
    .registers 5
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1539
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessProviderRecord;->numberOfProviders()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1c

    .line 1540
    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    invoke-virtual {v2, v0}, Lcom/android/server/am/ProcessProviderRecord;->getProviderAt(I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v2

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_19

    .line 1541
    return v1

    .line 1539
    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_1c
    nop

    .line 1544
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method private incProviderCountLocked(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ContentProviderRecord;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;ZZJLcom/android/server/am/ProcessList;I)Lcom/android/server/am/ContentProviderConnection;
    .registers 39
    .param p1, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "cpr"    # Lcom/android/server/am/ContentProviderRecord;
    .param p3, "externalProcessToken"    # Landroid/os/IBinder;
    .param p4, "callingUid"    # I
    .param p5, "callingPackage"    # Ljava/lang/String;
    .param p6, "callingTag"    # Ljava/lang/String;
    .param p7, "stable"    # Z
    .param p8, "updateLru"    # Z
    .param p9, "startTime"    # J
    .param p11, "processList"    # Lcom/android/server/am/ProcessList;
    .param p12, "expectedUserId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1470
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p7

    move-wide/from16 v4, p9

    const/4 v6, 0x0

    if-nez v1, :cond_17

    .line 1471
    move-object/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v9, p6

    invoke-virtual {v2, v7, v8, v9}, Lcom/android/server/am/ContentProviderRecord;->addExternalProcessHandleLocked(Landroid/os/IBinder;ILjava/lang/String;)V

    .line 1472
    return-object v6

    .line 1476
    :cond_17
    move-object/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v9, p6

    iget-object v10, v1, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    .line 1477
    .local v10, "pr":Lcom/android/server/am/ProcessProviderRecord;
    const/4 v11, 0x0

    .local v11, "i":I
    invoke-virtual {v10}, Lcom/android/server/am/ProcessProviderRecord;->numberOfProviderConnections()I

    move-result v12

    .local v12, "size":I
    :goto_24
    if-ge v11, v12, :cond_36

    .line 1478
    invoke-virtual {v10, v11}, Lcom/android/server/am/ProcessProviderRecord;->getProviderConnectionAt(I)Lcom/android/server/am/ContentProviderConnection;

    move-result-object v13

    .line 1479
    .local v13, "conn":Lcom/android/server/am/ContentProviderConnection;
    iget-object v14, v13, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    if-ne v14, v2, :cond_32

    .line 1480
    invoke-virtual {v13, v3}, Lcom/android/server/am/ContentProviderConnection;->incrementCount(Z)I

    .line 1481
    return-object v13

    .line 1479
    :cond_32
    nop

    .line 1477
    .end local v13    # "conn":Lcom/android/server/am/ContentProviderConnection;
    add-int/lit8 v11, v11, 0x1

    goto :goto_24

    :cond_36
    nop

    .line 1486
    .end local v11    # "i":I
    .end local v12    # "size":I
    new-instance v11, Lcom/android/server/am/ContentProviderConnection;

    move-object/from16 v12, p5

    move/from16 v13, p12

    invoke-direct {v11, v2, v1, v12, v13}, Lcom/android/server/am/ContentProviderConnection;-><init>(Lcom/android/server/am/ContentProviderRecord;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;I)V

    .line 1488
    .local v11, "conn":Lcom/android/server/am/ContentProviderConnection;
    invoke-virtual {v11}, Lcom/android/server/am/ContentProviderConnection;->startAssociationIfNeeded()V

    .line 1489
    invoke-virtual {v11, v3}, Lcom/android/server/am/ContentProviderConnection;->initializeCount(Z)V

    .line 1490
    iget-object v14, v2, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1491
    iget-object v14, v2, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    if-eqz v14, :cond_58

    .line 1492
    iget-object v14, v2, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v14, v14, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    const/16 v15, 0x40

    invoke-virtual {v14, v15}, Lcom/android/server/am/ProcessProfileRecord;->addHostingComponentType(I)V

    .line 1494
    :cond_58
    invoke-virtual {v10, v11}, Lcom/android/server/am/ProcessProviderRecord;->addProviderConnection(Lcom/android/server/am/ContentProviderConnection;)V

    .line 1495
    iget-object v14, v0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v15, v1, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v6, v1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v3, v1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v19

    iget v3, v2, Lcom/android/server/am/ContentProviderRecord;->uid:I

    iget-object v7, v2, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-wide v7, v7, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    iget-object v9, v2, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    move-object/from16 v25, v10

    .end local v10    # "pr":Lcom/android/server/am/ProcessProviderRecord;
    .local v25, "pr":Lcom/android/server/am/ProcessProviderRecord;
    iget-object v10, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v10, v10, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    move-object/from16 v16, v14

    move/from16 v17, v15

    move-object/from16 v18, v6

    move/from16 v20, v3

    move-wide/from16 v21, v7

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    invoke-virtual/range {v16 .. v24}, Lcom/android/server/am/ActivityManagerService;->startAssociationLocked(ILjava/lang/String;IIJLandroid/content/ComponentName;Ljava/lang/String;)Lcom/android/server/am/ActivityManagerService$Association;

    .line 1497
    if-eqz p8, :cond_af

    iget-object v3, v2, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    if-eqz v3, :cond_af

    iget-object v3, v1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1498
    invoke-virtual {v3}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v3

    const/16 v6, 0xfa

    if-gt v3, v6, :cond_ac

    .line 1505
    const-string/jumbo v3, "getContentProviderImpl: before updateLruProcess"

    invoke-direct {v0, v4, v5, v3}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    .line 1506
    iget-object v3, v2, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    const/4 v6, 0x0

    move-object/from16 v7, p11

    const/4 v8, 0x0

    invoke-virtual {v7, v3, v6, v8}, Lcom/android/server/am/ProcessList;->updateLruProcessLocked(Lcom/android/server/am/ProcessRecord;ZLcom/android/server/am/ProcessRecord;)V

    .line 1507
    const-string/jumbo v3, "getContentProviderImpl: after updateLruProcess"

    invoke-direct {v0, v4, v5, v3}, Lcom/android/server/am/ContentProviderHelper;->checkTime(JLjava/lang/String;)V

    goto :goto_b1

    .line 1498
    :cond_ac
    move-object/from16 v7, p11

    goto :goto_b1

    .line 1497
    :cond_af
    move-object/from16 v7, p11

    .line 1509
    :goto_b1
    return-object v11
.end method

.method private isAuthorityRedirectedForCloneProfileCached(Ljava/lang/String;)Z
    .registers 5
    .param p1, "auth"    # Ljava/lang/String;

    .line 2030
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mCloneProfileAuthorityRedirectionCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2031
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mCloneProfileAuthorityRedirectionCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 2032
    .local v0, "retVal":Ljava/lang/Boolean;
    if-nez v0, :cond_14

    const/4 v1, 0x0

    goto :goto_18

    :cond_14
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :goto_18
    return v1

    .line 2034
    .end local v0    # "retVal":Ljava/lang/Boolean;
    :cond_19
    invoke-static {p1}, Landroid/content/ContentProvider;->isAuthorityRedirectedForCloneProfile(Ljava/lang/String;)Z

    move-result v0

    .line 2035
    .local v0, "isAuthRedirected":Z
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mCloneProfileAuthorityRedirectionCache:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2036
    return v0
.end method

.method private isHolderVisibleToCaller(Landroid/app/ContentProviderHolder;II)Z
    .registers 7
    .param p1, "holder"    # Landroid/app/ContentProviderHolder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I

    .line 1133
    const/4 v0, 0x0

    if-eqz p1, :cond_7

    iget-object v1, p1, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    if-nez v1, :cond_8

    :cond_7
    goto :goto_3a

    .line 1137
    :cond_8
    iget-object v1, p1, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    iget-object v1, v1, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/am/ContentProviderHelper;->isAuthorityRedirectedForCloneProfileCached(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 1138
    invoke-static {p3}, Lcom/android/server/am/ContentProviderHelper;->resolveParentUserIdForCloneProfile(I)I

    move-result v1

    if-eq v1, p3, :cond_29

    .line 1141
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v1}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v1

    iget-object v2, p1, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    iget-object v2, v2, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2, p2, p3, v0}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 1145
    :cond_29
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    iget-object v1, p1, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    iget-object v1, v1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, p2, p3}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;II)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 1134
    :goto_3a
    return v0
.end method

.method private isProcessAliveLocked(Lcom/android/server/am/ProcessRecord;)Z
    .registers 10
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 1727
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    .line 1728
    .local v0, "pid":I
    const-string v1, "ActivityManager"

    const/4 v2, 0x0

    if-gtz v0, :cond_22

    .line 1729
    sget-boolean v3, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-eqz v3, :cond_21

    .line 1730
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Process hasn\'t started yet: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1732
    :cond_21
    return v2

    .line 1734
    :cond_22
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/proc/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/stat"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1735
    .local v3, "procStatFile":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/am/ContentProviderHelper;->mProcessStateStatsLongs:[J

    const-wide/16 v5, 0x0

    aput-wide v5, v4, v2

    .line 1736
    sget-object v4, Lcom/android/server/am/ContentProviderHelper;->PROCESS_STATE_STATS_FORMAT:[I

    iget-object v5, p0, Lcom/android/server/am/ContentProviderHelper;->mProcessStateStatsLongs:[J

    const/4 v6, 0x0

    invoke-static {v3, v4, v6, v5, v6}, Landroid/os/Process;->readProcFile(Ljava/lang/String;[I[Ljava/lang/String;[J[F)Z

    move-result v4

    if-nez v4, :cond_62

    .line 1738
    sget-boolean v4, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-eqz v4, :cond_61

    .line 1739
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UNABLE TO RETRIEVE STATE FOR "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1742
    :cond_61
    return v2

    .line 1744
    :cond_62
    iget-object v4, p0, Lcom/android/server/am/ContentProviderHelper;->mProcessStateStatsLongs:[J

    aget-wide v4, v4, v2

    .line 1745
    .local v4, "state":J
    sget-boolean v6, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    if-eqz v6, :cond_88

    .line 1746
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RETRIEVED STATE FOR "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    long-to-int v7, v4

    int-to-char v7, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    :cond_88
    const-wide/16 v6, 0x5a

    cmp-long v1, v4, v6

    if-eqz v1, :cond_aa

    const-wide/16 v6, 0x58

    cmp-long v1, v4, v6

    if-eqz v1, :cond_aa

    const-wide/16 v6, 0x78

    cmp-long v1, v4, v6

    if-eqz v1, :cond_aa

    const-wide/16 v6, 0x4b

    cmp-long v1, v4, v6

    if-eqz v1, :cond_aa

    .line 1750
    invoke-static {v0}, Landroid/os/Process;->getUidForPid(I)I

    move-result v1

    iget v6, p1, Lcom/android/server/am/ProcessRecord;->uid:I

    if-ne v1, v6, :cond_a9

    const/4 v2, 0x1

    :cond_a9
    return v2

    .line 1752
    :cond_aa
    return v2
.end method

.method private isSingletonOrSystemUserOnly(Landroid/content/pm/ProviderInfo;)Z
    .registers 7
    .param p1, "pi"    # Landroid/content/pm/ProviderInfo;

    .line 2044
    invoke-static {}, Landroid/multiuser/Flags;->enableSystemUserOnlyForServicesAndProviders()Z

    move-result v0

    nop

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v1, p1, Landroid/content/pm/ProviderInfo;->flags:I

    .line 2045
    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->isSystemUserOnly(I)Z

    move-result v0

    if-nez v0, :cond_21

    :cond_11
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, p1, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    iget-object v2, p1, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, p1, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    iget v4, p1, Landroid/content/pm/ProviderInfo;->flags:I

    .line 2046
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/am/ActivityManagerService;->isSingleton(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_23

    :cond_21
    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    .line 2044
    :goto_24
    return v0
.end method

.method private synthetic lambda$checkContentProviderAssociation$4(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ProviderInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p1, "callingApp"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "cpi"    # Landroid/content/pm/ProviderInfo;
    .param p3, "pkgName"    # Ljava/lang/String;

    .line 1674
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v1, p1, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v2, p2, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v3, p2, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v0, p3, v1, v2, v3}, Lcom/android/server/am/ActivityManagerService;->validateAssociationAllowedLocked(Ljava/lang/String;ILjava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_13

    .line 1676
    iget-object v0, p2, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    return-object v0

    .line 1678
    :cond_13
    const/4 v0, 0x0

    return-object v0
.end method

.method private synthetic lambda$decProviderCountLocked$3(Lcom/android/server/am/ContentProviderConnection;ZZ)V
    .registers 4
    .param p1, "conn"    # Lcom/android/server/am/ContentProviderConnection;
    .param p2, "stable"    # Z
    .param p3, "updateOomAdj"    # Z

    .line 1529
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/am/ContentProviderHelper;->handleProviderRemoval(Lcom/android/server/am/ContentProviderConnection;ZZ)V

    .line 1530
    return-void
.end method

.method private synthetic lambda$getMimeTypeFilterAsync$0(Ljava/lang/String;ILandroid/os/RemoteCallback;Landroid/os/Bundle;)V
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "safeUserId"    # I
    .param p3, "resultCallback"    # Landroid/os/RemoteCallback;
    .param p4, "result"    # Landroid/os/Bundle;

    .line 1072
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1074
    .local v0, "identity":J
    const/4 v2, 0x0

    :try_start_5
    invoke-virtual {p0, p1, v2, p2}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_10

    .line 1076
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1077
    nop

    .line 1078
    invoke-virtual {p3, p4}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 1079
    return-void

    .line 1076
    :catchall_10
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1077
    throw v2
.end method

.method private synthetic lambda$getMimeTypeFilterAsync$1(Ljava/lang/String;ILandroid/os/RemoteCallback;ILandroid/net/Uri;Landroid/os/Bundle;)V
    .registers 10
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "safeUserId"    # I
    .param p3, "resultCallback"    # Landroid/os/RemoteCallback;
    .param p4, "callingUid"    # I
    .param p5, "uri"    # Landroid/net/Uri;
    .param p6, "result"    # Landroid/os/Bundle;

    .line 1082
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1084
    .local v0, "identity":J
    const/4 v2, 0x0

    :try_start_5
    invoke-virtual {p0, p1, v2, p2}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_19

    .line 1086
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1087
    nop

    .line 1088
    invoke-virtual {p3, p6}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 1089
    invoke-virtual {p6}, Landroid/os/Bundle;->getPairValue()Ljava/lang/String;

    move-result-object v2

    .line 1090
    .local v2, "type":Ljava/lang/String;
    if-eqz v2, :cond_18

    .line 1091
    invoke-direct {p0, p4, p5, v2}, Lcom/android/server/am/ContentProviderHelper;->logGetTypeData(ILandroid/net/Uri;Ljava/lang/String;)V

    .line 1093
    :cond_18
    return-void

    .line 1086
    .end local v2    # "type":Ljava/lang/String;
    :catchall_19
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1087
    throw v2
.end method

.method private synthetic lambda$installEncryptionUnawareProviders$2(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;)V
    .registers 19
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 1433
    move-object/from16 v1, p1

    :try_start_2
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    iget v2, v1, Lcom/android/server/am/ProcessRecord;->userId:I
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_8} :catch_ae

    .line 1434
    const-wide/32 v3, 0x40008

    move-object/from16 v5, p2

    :try_start_d
    invoke-interface {v0, v5, v3, v4, v2}, Landroid/content/pm/IPackageManager;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 1435
    .local v0, "pkgInfo":Landroid/content/pm/PackageInfo;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v2

    .line 1436
    .local v2, "thread":Landroid/app/IApplicationThread;
    if-eqz v0, :cond_ab

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    invoke-static {v3}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ab

    .line 1437
    iget-object v3, v0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    array-length v4, v3

    const/4 v7, 0x0

    :goto_23
    if-ge v7, v4, :cond_a8

    aget-object v8, v3, v7

    .line 1439
    .local v8, "pi":Landroid/content/pm/ProviderInfo;
    iget-object v9, v8, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    iget-object v10, v1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 1440
    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_36

    iget-boolean v9, v8, Landroid/content/pm/ProviderInfo;->multiprocess:Z
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_34} :catch_39

    if-eqz v9, :cond_37

    :cond_36
    goto :goto_3e

    :cond_37
    const/4 v9, 0x0

    goto :goto_3f

    .line 1457
    .end local v0    # "pkgInfo":Landroid/content/pm/PackageInfo;
    .end local v2    # "thread":Landroid/app/IApplicationThread;
    .end local v8    # "pi":Landroid/content/pm/ProviderInfo;
    :catch_39
    move-exception v0

    move-object/from16 v11, p0

    goto/16 :goto_b3

    .line 1440
    .restart local v0    # "pkgInfo":Landroid/content/pm/PackageInfo;
    .restart local v2    # "thread":Landroid/app/IApplicationThread;
    .restart local v8    # "pi":Landroid/content/pm/ProviderInfo;
    :goto_3e
    move v9, v10

    :goto_3f
    nop

    .line 1442
    .local v9, "processMatch":Z
    move-object/from16 v11, p0

    :try_start_42
    invoke-direct {v11, v8}, Lcom/android/server/am/ContentProviderHelper;->isSingletonOrSystemUserOnly(Landroid/content/pm/ProviderInfo;)Z

    move-result v12

    if-eqz v12, :cond_4c

    iget v12, v1, Lcom/android/server/am/ProcessRecord;->userId:I

    if-nez v12, :cond_4d

    :cond_4c
    goto :goto_51

    :cond_4d
    const/4 v12, 0x0

    goto :goto_52

    .line 1457
    .end local v0    # "pkgInfo":Landroid/content/pm/PackageInfo;
    .end local v2    # "thread":Landroid/app/IApplicationThread;
    .end local v8    # "pi":Landroid/content/pm/ProviderInfo;
    .end local v9    # "processMatch":Z
    :catch_4f
    move-exception v0

    goto :goto_b3

    .line 1442
    .restart local v0    # "pkgInfo":Landroid/content/pm/PackageInfo;
    .restart local v2    # "thread":Landroid/app/IApplicationThread;
    .restart local v8    # "pi":Landroid/content/pm/ProviderInfo;
    .restart local v9    # "processMatch":Z
    :goto_51
    move v12, v10

    :goto_52
    nop

    .line 1444
    .local v12, "userMatch":Z
    iget-object v13, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v13}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v13

    .line 1445
    .local v13, "isInstantApp":Z
    iget-object v14, v8, Landroid/content/pm/ProviderInfo;->splitName:Ljava/lang/String;

    if-eqz v14, :cond_6c

    iget-object v14, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v14, v14, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    iget-object v15, v8, Landroid/content/pm/ProviderInfo;->splitName:Ljava/lang/String;

    .line 1446
    invoke-static {v14, v15}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_67} :catch_4f

    if-eqz v14, :cond_6a

    goto :goto_6c

    :cond_6a
    const/4 v10, 0x0

    goto :goto_6d

    :cond_6c
    :goto_6c
    nop

    :goto_6d
    nop

    .line 1448
    .local v10, "splitInstalled":Z
    const-string v14, "ContentProviderHelper"

    if-eqz v9, :cond_90

    if-eqz v12, :cond_90

    if-eqz v13, :cond_78

    if-eqz v10, :cond_90

    .line 1450
    :cond_78
    :try_start_78
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Installing "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1451
    invoke-interface {v2, v8}, Landroid/app/IApplicationThread;->scheduleInstallProvider(Landroid/content/pm/ProviderInfo;)V

    goto :goto_a4

    .line 1453
    :cond_90
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Skipping "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a4
    .catch Landroid/os/RemoteException; {:try_start_78 .. :try_end_a4} :catch_4f

    .line 1437
    .end local v8    # "pi":Landroid/content/pm/ProviderInfo;
    .end local v9    # "processMatch":Z
    .end local v10    # "splitInstalled":Z
    .end local v12    # "userMatch":Z
    .end local v13    # "isInstantApp":Z
    :goto_a4
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_23

    :cond_a8
    move-object/from16 v11, p0

    goto :goto_ad

    .line 1436
    :cond_ab
    move-object/from16 v11, p0

    .line 1458
    .end local v0    # "pkgInfo":Landroid/content/pm/PackageInfo;
    .end local v2    # "thread":Landroid/app/IApplicationThread;
    :goto_ad
    goto :goto_b3

    .line 1457
    :catch_ae
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v5, p2

    .line 1459
    :goto_b3
    return-void
.end method

.method private logGetTypeData(ILandroid/net/Uri;Ljava/lang/String;)V
    .registers 7
    .param p1, "callingUid"    # I
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "type"    # Ljava/lang/String;

    .line 1114
    nop

    .line 1116
    invoke-virtual {p2}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    .line 1114
    const/16 v1, 0x234

    const/4 v2, 0x1

    invoke-static {v1, v2, p1, v0, p3}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIILjava/lang/String;Ljava/lang/String;)V

    .line 1117
    return-void
.end method

.method private maybeUpdateProviderUsageStatsLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "providerPkgName"    # Ljava/lang/String;
    .param p3, "authority"    # Ljava/lang/String;

    .line 1699
    if-eqz p1, :cond_b

    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    const/4 v1, 0x6

    if-le v0, v1, :cond_c

    :cond_b
    goto :goto_4d

    .line 1704
    :cond_c
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    iget v1, p1, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v0, v1}, Lcom/android/server/am/UserController;->getStartedUserState(I)Lcom/android/server/am/UserState;

    move-result-object v0

    .line 1705
    .local v0, "userState":Lcom/android/server/am/UserState;
    if-nez v0, :cond_19

    return-void

    .line 1706
    :cond_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 1707
    .local v1, "now":J
    iget-object v3, v0, Lcom/android/server/am/UserState;->mProviderLastReportedFg:Landroid/util/ArrayMap;

    invoke-virtual {v3, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 1708
    .local v3, "lastReported":Ljava/lang/Long;
    if-eqz v3, :cond_34

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    sub-long v6, v1, v6

    cmp-long v4, v4, v6

    if-gez v4, :cond_4c

    .line 1709
    :cond_34
    iget-object v4, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v4, v4, Lcom/android/server/am/ActivityManagerService;->mSystemReady:Z

    if-eqz v4, :cond_43

    .line 1711
    iget-object v4, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    iget v5, p1, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v4, p3, p2, v5}, Landroid/app/usage/UsageStatsManagerInternal;->reportContentProviderUsage(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1714
    :cond_43
    iget-object v4, v0, Lcom/android/server/am/UserState;->mProviderLastReportedFg:Landroid/util/ArrayMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, p3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1716
    :cond_4c
    return-void

    .line 1701
    .end local v0    # "userState":Lcom/android/server/am/UserState;
    .end local v1    # "now":J
    .end local v3    # "lastReported":Ljava/lang/Long;
    :goto_4d
    return-void
.end method

.method private requestTargetProviderPermissionsReviewIfNeededLocked(Landroid/content/pm/ProviderInfo;Lcom/android/server/am/ProcessRecord;ILandroid/content/Context;)Z
    .registers 12
    .param p1, "cpi"    # Landroid/content/pm/ProviderInfo;
    .param p2, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "userId"    # I
    .param p4, "context"    # Landroid/content/Context;

    .line 1774
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    iget-object v1, p1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, p3}, Landroid/content/pm/PackageManagerInternal;->isPermissionsReviewRequired(Ljava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_10

    .line 1776
    return v1

    .line 1779
    :cond_10
    const/4 v0, 0x0

    nop

    if-eqz p2, :cond_1f

    iget-object v2, p2, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1780
    invoke-virtual {v2}, Lcom/android/server/am/ProcessStateRecord;->getSetSchedGroup()I

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_1f

    :cond_1d
    move v1, v0

    goto :goto_20

    :cond_1f
    :goto_1f
    nop

    :goto_20
    nop

    .line 1783
    .local v1, "callerForeground":Z
    const-string/jumbo v2, "u"

    const-string v3, "ContentProviderHelper"

    if-nez v1, :cond_4a

    .line 1784
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Instantiating a provider in package "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " requires a permissions review"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1786
    return v0

    .line 1789
    :cond_4a
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.REVIEW_PERMISSIONS"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1790
    .local v4, "intent":Landroid/content/Intent;
    const/high16 v5, 0x10800000

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1791
    const-string v5, "android.intent.extra.PACKAGE_NAME"

    iget-object v6, p1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1793
    sget-boolean v5, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PERMISSIONS_REVIEW:Z

    if-eqz v5, :cond_7d

    .line 1794
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Launching permission review for package "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1798
    :cond_7d
    new-instance v2, Landroid/os/UserHandle;

    invoke-direct {v2, p3}, Landroid/os/UserHandle;-><init>(I)V

    .line 1799
    .local v2, "userHandle":Landroid/os/UserHandle;
    iget-object v3, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    new-instance v5, Lcom/android/server/am/ContentProviderHelper$StartActivityRunnable;

    invoke-direct {v5, p4, v4, v2}, Lcom/android/server/am/ContentProviderHelper$StartActivityRunnable;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1801
    return v0
.end method

.method private static resolveParentUserIdForCloneProfile(I)I
    .registers 4
    .param p0, "userId"    # I

    .line 1150
    const-class v0, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerInternal;

    .line 1151
    .local v0, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    invoke-virtual {v0, p0}, Lcom/android/server/pm/UserManagerInternal;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 1153
    .local v1, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->isCloneProfile()Z

    move-result v2

    if-nez v2, :cond_15

    :cond_14
    goto :goto_1a

    .line 1157
    :cond_15
    invoke-virtual {v0, p0}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result v2

    return v2

    .line 1154
    :goto_1a
    return p0
.end method


# virtual methods
.method appNotRespondingViaProvider(Landroid/os/IBinder;)V
    .registers 8
    .param p1, "connection"    # Landroid/os/IBinder;

    .line 1013
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string v1, "android.permission.REMOVE_TASKS"

    const-string v2, "appNotRespondingViaProvider()"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ActivityManagerService;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1016
    move-object v0, p1

    check-cast v0, Lcom/android/server/am/ContentProviderConnection;

    .line 1017
    .local v0, "conn":Lcom/android/server/am/ContentProviderConnection;
    const-string v1, "ContentProviderHelper"

    if-nez v0, :cond_16

    .line 1018
    const-string v2, "ContentProviderConnection is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1019
    return-void

    .line 1022
    :cond_16
    nop

    .line 1024
    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    if-eqz v2, :cond_28

    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    if-eqz v2, :cond_28

    .line 1025
    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v2, v2, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    goto :goto_2a

    :cond_28
    const-string v2, ""

    .line 1022
    :goto_2a
    const-wide/16 v3, 0x40

    const-string v5, "appNotRespondingViaProvider: "

    invoke-static {v3, v4, v5, v2}, Lcom/android/server/am/ActivityManagerService;->traceBegin(JLjava/lang/String;Ljava/lang/String;)V

    .line 1027
    :try_start_31
    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    .line 1028
    .local v2, "host":Lcom/android/server/am/ProcessRecord;
    if-nez v2, :cond_42

    .line 1029
    const-string v5, "Failed to find hosting ProcessRecord"

    invoke-static {v1, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catchall {:try_start_31 .. :try_end_3c} :catchall_40

    .line 1037
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1030
    return-void

    .line 1037
    .end local v2    # "host":Lcom/android/server/am/ProcessRecord;
    :catchall_40
    move-exception v1

    goto :goto_54

    .line 1033
    .restart local v2    # "host":Lcom/android/server/am/ProcessRecord;
    :cond_42
    :try_start_42
    const-string v1, "ContentProvider not responding"

    invoke-static {v1}, Lcom/android/internal/os/TimeoutRecord;->forContentProvider(Ljava/lang/String;)Lcom/android/internal/os/TimeoutRecord;

    move-result-object v1

    .line 1035
    .local v1, "timeoutRecord":Lcom/android/internal/os/TimeoutRecord;
    iget-object v5, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mAnrHelper:Lcom/android/server/am/AnrHelper;

    invoke-virtual {v5, v2, v1}, Lcom/android/server/am/AnrHelper;->appNotResponding(Lcom/android/server/am/ProcessRecord;Lcom/android/internal/os/TimeoutRecord;)V
    :try_end_4f
    .catchall {:try_start_42 .. :try_end_4f} :catchall_40

    .line 1037
    .end local v1    # "timeoutRecord":Lcom/android/internal/os/TimeoutRecord;
    .end local v2    # "host":Lcom/android/server/am/ProcessRecord;
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1038
    nop

    .line 1039
    return-void

    .line 1037
    :goto_54
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1038
    throw v1
.end method

.method checkAppInLaunchingProvidersLocked(Lcom/android/server/am/ProcessRecord;)Z
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 1895
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1b

    .line 1896
    iget-object v2, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/ContentProviderRecord;

    .line 1897
    .local v2, "cpr":Lcom/android/server/am/ContentProviderRecord;
    iget-object v3, v2, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    if-ne v3, p1, :cond_17

    .line 1898
    return v1

    .line 1897
    :cond_17
    nop

    .line 1895
    .end local v2    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_1b
    nop

    .line 1901
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method checkContentProviderAccess(Ljava/lang/String;I)Ljava/lang/String;
    .registers 14
    .param p1, "authority"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 1165
    const/4 v0, 0x1

    .line 1166
    .local v0, "checkUser":Z
    const/4 v1, -0x1

    if-ne p2, v1, :cond_13

    .line 1167
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const-string v3, "ContentProviderHelper"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1169
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result p2

    .line 1172
    :cond_13
    invoke-direct {p0, p1}, Lcom/android/server/am/ContentProviderHelper;->isAuthorityRedirectedForCloneProfileCached(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 1173
    const-class v1, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerInternal;

    .line 1174
    .local v1, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    invoke-virtual {v1, p2}, Lcom/android/server/pm/UserManagerInternal;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v2

    .line 1176
    .local v2, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v2, :cond_32

    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isCloneProfile()Z

    move-result v3

    if-eqz v3, :cond_32

    .line 1177
    invoke-virtual {v1, p2}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result p2

    .line 1178
    const/4 v0, 0x0

    .line 1182
    .end local v1    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v2    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_32
    const/4 v1, 0x0

    .line 1184
    .local v1, "cpi":Landroid/content/pm/ProviderInfo;
    :try_start_33
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v2

    const-wide/32 v3, 0xc0e00

    invoke-interface {v2, p1, v3, v4, p2}, Landroid/content/pm/IPackageManager;->resolveContentProvider(Ljava/lang/String;JI)Landroid/content/pm/ProviderInfo;

    move-result-object v2
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_3e} :catch_40

    move-object v1, v2

    .line 1192
    goto :goto_41

    .line 1191
    :catch_40
    move-exception v2

    .line 1193
    :goto_41
    if-nez v1, :cond_62

    .line 1194
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to find provider "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "; expected to find a valid ContentProvider for this authority"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1198
    :cond_62
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    .line 1201
    .local v2, "callingPid":I
    iget-object v3, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    monitor-enter v3

    .line 1202
    :try_start_6b
    iget-object v4, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    invoke-virtual {v4, v2}, Lcom/android/server/am/ActivityManagerService$PidMap;->get(I)Lcom/android/server/am/ProcessRecord;

    move-result-object v4

    move-object v10, v4

    .line 1203
    .local v10, "r":Lcom/android/server/am/ProcessRecord;
    if-nez v10, :cond_8b

    .line 1204
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to find PID "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    monitor-exit v3

    return-object v4

    .line 1207
    .end local v10    # "r":Lcom/android/server/am/ProcessRecord;
    :catchall_89
    move-exception v4

    goto :goto_9e

    .line 1206
    .restart local v10    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_8b
    invoke-virtual {v10}, Lcom/android/server/am/ProcessRecord;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1207
    .local v9, "appName":Ljava/lang/String;
    monitor-exit v3
    :try_end_90
    .catchall {:try_start_6b .. :try_end_90} :catchall_89

    .line 1209
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    move-object v3, p0

    move-object v4, v1

    move v5, v2

    move v7, p2

    move v8, v0

    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/ContentProviderHelper;->checkContentProviderPermission(Landroid/content/pm/ProviderInfo;IIIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1207
    .end local v9    # "appName":Ljava/lang/String;
    .end local v10    # "r":Lcom/android/server/am/ProcessRecord;
    :goto_9e
    :try_start_9e
    monitor-exit v3
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_89

    throw v4
.end method

.method checkContentProviderUriPermission(Landroid/net/Uri;III)I
    .registers 22
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "userId"    # I
    .param p3, "callingUid"    # I
    .param p4, "modeFlags"    # I

    .line 1214
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    iget-object v0, v7, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mActivityTaskManager:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getGlobalLock()Lcom/android/server/wm/WindowManagerGlobalLock;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Thread;->holdsLock(Ljava/lang/Object;)Z

    move-result v0

    const-string v11, "ContentProviderHelper"

    const/4 v12, -0x1

    if-eqz v0, :cond_24

    .line 1215
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unable to check Uri permission because caller is holding WM lock; assuming permission denied"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v11, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1217
    return v12

    .line 1220
    :cond_24
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v13

    .line 1221
    .local v13, "name":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v14

    .line 1222
    .local v14, "ident":J
    const/16 v16, 0x0

    .line 1224
    .local v16, "holder":Landroid/app/ContentProviderHolder;
    const/4 v6, 0x0

    :try_start_2f
    const-string v5, "*checkContentProviderUriPermission*"
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_31} :catch_f3
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_31} :catch_c5
    .catchall {:try_start_2f .. :try_end_31} :catchall_c0

    const/4 v3, 0x0

    move-object/from16 v1, p0

    move-object v2, v13

    move/from16 v4, p3

    move-object v12, v6

    move/from16 v6, p2

    :try_start_3a
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ContentProviderHelper;->getContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;ILjava/lang/String;I)Landroid/app/ContentProviderHolder;

    move-result-object v0
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_3e} :catch_bc
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3e} :catch_b8
    .catchall {:try_start_3a .. :try_end_3e} :catchall_b3

    move-object v1, v0

    .line 1226
    .end local v16    # "holder":Landroid/app/ContentProviderHolder;
    .local v1, "holder":Landroid/app/ContentProviderHolder;
    if-eqz v1, :cond_9e

    .line 1228
    :try_start_41
    iget-object v0, v7, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    .line 1229
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManagerInternal;->getPackage(I)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_4f} :catch_9a
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_4f} :catch_96
    .catchall {:try_start_41 .. :try_end_4f} :catchall_92

    move-object v2, v0

    .line 1230
    .local v2, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v2, :cond_63

    .line 1231
    nop

    .line 1247
    nop

    .line 1248
    :try_start_54
    invoke-virtual {v7, v13, v12, v9}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_5d

    .line 1251
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    nop

    .line 1231
    const/4 v3, -0x1

    return v3

    .line 1251
    :catchall_5d
    move-exception v0

    move-object v3, v0

    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    throw v3

    .line 1234
    :cond_63
    :try_start_63
    new-instance v0, Landroid/content/AttributionSource;

    .line 1235
    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v10, v3, v12}, Landroid/content/AttributionSource;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    move-object v3, v0

    .line 1236
    .local v3, "attributionSource":Landroid/content/AttributionSource;
    iget-object v0, v1, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;
    :try_end_6f
    .catch Landroid/os/RemoteException; {:try_start_63 .. :try_end_6f} :catch_9a
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_6f} :catch_96
    .catchall {:try_start_63 .. :try_end_6f} :catchall_92

    move/from16 v4, p4

    :try_start_71
    invoke-interface {v0, v3, v8, v10, v4}, Landroid/content/IContentProvider;->checkUriPermission(Landroid/content/AttributionSource;Landroid/net/Uri;II)I

    move-result v0
    :try_end_75
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_75} :catch_8d
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_75} :catch_89
    .catchall {:try_start_71 .. :try_end_75} :catchall_84

    .line 1247
    nop

    .line 1248
    :try_start_76
    invoke-virtual {v7, v13, v12, v9}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_7e

    .line 1251
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    nop

    .line 1236
    return v0

    .line 1251
    :catchall_7e
    move-exception v0

    move-object v5, v0

    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    throw v5

    .line 1246
    .end local v2    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v3    # "attributionSource":Landroid/content/AttributionSource;
    :catchall_84
    move-exception v0

    :goto_85
    move-object/from16 v16, v1

    goto/16 :goto_11f

    .line 1242
    :catch_89
    move-exception v0

    :goto_8a
    move-object/from16 v16, v1

    goto :goto_c9

    .line 1239
    :catch_8d
    move-exception v0

    :goto_8e
    move-object/from16 v16, v1

    goto/16 :goto_f7

    .line 1246
    :catchall_92
    move-exception v0

    move/from16 v4, p4

    goto :goto_85

    .line 1242
    :catch_96
    move-exception v0

    move/from16 v4, p4

    goto :goto_8a

    .line 1239
    :catch_9a
    move-exception v0

    move/from16 v4, p4

    goto :goto_8e

    .line 1247
    :cond_9e
    move/from16 v4, p4

    if-eqz v1, :cond_ac

    .line 1248
    :try_start_a2
    invoke-virtual {v7, v13, v12, v9}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_a5
    .catchall {:try_start_a2 .. :try_end_a5} :catchall_a6

    goto :goto_ac

    .line 1251
    :catchall_a6
    move-exception v0

    move-object v2, v0

    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    throw v2

    .line 1251
    :cond_ac
    :goto_ac
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    nop

    .line 1253
    nop

    .line 1254
    const/4 v2, -0x1

    return v2

    .line 1246
    .end local v1    # "holder":Landroid/app/ContentProviderHolder;
    .restart local v16    # "holder":Landroid/app/ContentProviderHolder;
    :catchall_b3
    move-exception v0

    move/from16 v4, p4

    goto/16 :goto_11f

    .line 1242
    :catch_b8
    move-exception v0

    move/from16 v4, p4

    goto :goto_c9

    .line 1239
    :catch_bc
    move-exception v0

    move/from16 v4, p4

    goto :goto_f7

    .line 1246
    :catchall_c0
    move-exception v0

    move/from16 v4, p4

    move-object v12, v6

    goto :goto_11f

    .line 1242
    :catch_c5
    move-exception v0

    move/from16 v4, p4

    move-object v12, v6

    :goto_c9
    move-object v1, v0

    .line 1243
    .local v1, "e":Ljava/lang/Exception;
    :try_start_ca
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception while determining type of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_de
    .catchall {:try_start_ca .. :try_end_de} :catchall_f1

    .line 1244
    nop

    .line 1247
    if-eqz v16, :cond_eb

    .line 1248
    :try_start_e1
    invoke-virtual {v7, v13, v12, v9}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_e5

    goto :goto_eb

    .line 1251
    :catchall_e5
    move-exception v0

    move-object v2, v0

    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    throw v2

    .line 1251
    :cond_eb
    :goto_eb
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    nop

    .line 1244
    const/4 v2, -0x1

    return v2

    .line 1246
    .end local v1    # "e":Ljava/lang/Exception;
    :catchall_f1
    move-exception v0

    goto :goto_11f

    .line 1239
    :catch_f3
    move-exception v0

    move/from16 v4, p4

    move-object v12, v6

    :goto_f7
    move-object v1, v0

    .line 1240
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_f8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Content provider dead retrieving "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_10c
    .catchall {:try_start_f8 .. :try_end_10c} :catchall_f1

    .line 1241
    nop

    .line 1247
    if-eqz v16, :cond_119

    .line 1248
    :try_start_10f
    invoke-virtual {v7, v13, v12, v9}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_112
    .catchall {:try_start_10f .. :try_end_112} :catchall_113

    goto :goto_119

    .line 1251
    :catchall_113
    move-exception v0

    move-object v2, v0

    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    throw v2

    .line 1251
    :cond_119
    :goto_119
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    nop

    .line 1241
    const/4 v2, -0x1

    return v2

    .line 1247
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_11f
    if-eqz v16, :cond_12b

    .line 1248
    :try_start_121
    invoke-virtual {v7, v13, v12, v9}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_125

    goto :goto_12b

    .line 1251
    :catchall_125
    move-exception v0

    move-object v1, v0

    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    throw v1

    .line 1251
    :cond_12b
    :goto_12b
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1252
    nop

    .line 1253
    throw v0
.end method

.method cleanupAppInLaunchingProvidersLocked(Lcom/android/server/am/ProcessRecord;Z)Z
    .registers 9
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "alwaysBad"    # Z

    .line 1909
    const/4 v0, 0x0

    .line 1910
    .local v0, "restart":Z
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_9
    if-ltz v1, :cond_39

    .line 1911
    iget-object v3, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/ContentProviderRecord;

    .line 1912
    .local v3, "cpr":Lcom/android/server/am/ContentProviderRecord;
    iget-object v4, v3, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    if-eq v4, p1, :cond_18

    .line 1913
    goto :goto_36

    .line 1916
    :cond_18
    iget v4, v3, Lcom/android/server/am/ContentProviderRecord;->mRestartCount:I

    add-int/2addr v4, v2

    iput v4, v3, Lcom/android/server/am/ContentProviderRecord;->mRestartCount:I

    const/4 v5, 0x3

    if-le v4, v5, :cond_21

    .line 1918
    const/4 p2, 0x1

    .line 1920
    :cond_21
    if-nez p2, :cond_33

    iget-object v4, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    invoke-virtual {v4}, Lcom/android/server/am/ProcessErrorStateRecord;->isBad()Z

    move-result v4

    if-nez v4, :cond_33

    invoke-virtual {v3}, Lcom/android/server/am/ContentProviderRecord;->hasConnectionOrHandle()Z

    move-result v4

    if-eqz v4, :cond_33

    .line 1921
    const/4 v0, 0x1

    goto :goto_36

    .line 1923
    :cond_33
    invoke-virtual {p0, p1, v3, v2}, Lcom/android/server/am/ContentProviderHelper;->removeDyingProviderLocked(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ContentProviderRecord;Z)Z

    .line 1910
    .end local v3    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :goto_36
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    :cond_39
    nop

    .line 1926
    .end local v1    # "i":I
    return v0
.end method

.method cleanupLaunchingProvidersLocked()V
    .registers 4

    .line 1930
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_2f

    .line 1931
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/ContentProviderRecord;

    .line 1932
    .local v1, "cpr":Lcom/android/server/am/ContentProviderRecord;
    iget-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gtz v2, :cond_2c

    invoke-virtual {v1}, Lcom/android/server/am/ContentProviderRecord;->hasExternalProcessHandles()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 1933
    monitor-enter v1

    .line 1934
    const/4 v2, 0x0

    :try_start_22
    iput-object v2, v1, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    .line 1935
    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1936
    monitor-exit v1

    goto :goto_2c

    :catchall_29
    move-exception v2

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_29

    throw v2

    .line 1930
    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_2c
    :goto_2c
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_2f
    nop

    .line 1939
    .end local v0    # "i":I
    return-void
.end method

.method protected dumpProvider(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;IZ)Z
    .registers 14
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/String;
    .param p5, "opti"    # I
    .param p6, "dumpAll"    # Z

    .line 2017
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/am/ProviderMap;->dumpProvider(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;IZ)Z

    move-result v0

    return v0
.end method

.method protected dumpProviderProto(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/String;

    .line 2026
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/am/ProviderMap;->dumpProviderProto(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method dumpProvidersLocked(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;IZLjava/lang/String;)V
    .registers 14
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;
    .param p4, "opti"    # I
    .param p5, "dumpAll"    # Z
    .param p6, "dumpPackage"    # Ljava/lang/String;

    .line 1960
    new-instance v0, Lcom/android/server/am/ActivityManagerService$ItemMatcher;

    invoke-direct {v0}, Lcom/android/server/am/ActivityManagerService$ItemMatcher;-><init>()V

    .line 1961
    .local v0, "matcher":Lcom/android/server/am/ActivityManagerService$ItemMatcher;
    invoke-virtual {v0, p3, p4}, Lcom/android/server/am/ActivityManagerService$ItemMatcher;->build([Ljava/lang/String;I)I

    .line 1963
    const-string v1, "ACTIVITY MANAGER CONTENT PROVIDERS (dumpsys activity providers)"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1965
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v1, p2, p5, p6}, Lcom/android/server/am/ProviderMap;->dumpProvidersLocked(Ljava/io/PrintWriter;ZLjava/lang/String;)Z

    move-result v1

    .line 1966
    .local v1, "needSep":Z
    move v2, v1

    .line 1968
    .local v2, "printedAnything":Z
    iget-object v3, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_60

    .line 1969
    const/4 v3, 0x0

    .line 1970
    .local v3, "printed":Z
    iget-object v4, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "i":I
    :goto_25
    if-ltz v4, :cond_60

    .line 1971
    iget-object v5, p0, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/am/ContentProviderRecord;

    .line 1972
    .local v5, "r":Lcom/android/server/am/ContentProviderRecord;
    if-eqz p6, :cond_3e

    iget-object v6, v5, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p6, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e

    .line 1973
    goto :goto_5d

    .line 1975
    :cond_3e
    if-nez v3, :cond_4d

    .line 1976
    if-eqz v1, :cond_45

    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1977
    :cond_45
    const/4 v1, 0x1

    .line 1978
    const-string v6, "  Launching content providers:"

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1979
    const/4 v3, 0x1

    .line 1980
    const/4 v2, 0x1

    .line 1982
    :cond_4d
    const-string v6, "  Launching #"

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(I)V

    const-string v6, ": "

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1983
    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1970
    .end local v5    # "r":Lcom/android/server/am/ContentProviderRecord;
    :goto_5d
    add-int/lit8 v4, v4, -0x1

    goto :goto_25

    .line 1987
    .end local v3    # "printed":Z
    .end local v4    # "i":I
    :cond_60
    if-nez v2, :cond_67

    .line 1988
    const-string v3, "  (nothing)"

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1990
    :cond_67
    return-void
.end method

.method generateApplicationProvidersLocked(Lcom/android/server/am/ProcessRecord;)Ljava/util/List;
    .registers 23
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/ProcessRecord;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/pm/ProviderInfo;",
            ">;"
        }
    .end annotation

    .line 1269
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    :try_start_5
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v4

    iget-object v5, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v6, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    const-wide/32 v7, 0x10000c00

    const/4 v9, 0x0

    invoke-interface/range {v4 .. v9}, Landroid/content/pm/IPackageManager;->queryContentProviders(Ljava/lang/String;IJLjava/lang/String;)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    .line 1273
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_19} :catch_121

    .line 1276
    .local v0, "providers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ProviderInfo;>;"
    nop

    .line 1277
    if-nez v0, :cond_1d

    .line 1278
    return-object v3

    .line 1281
    :cond_1d
    sget-boolean v4, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    const-string v5, "ActivityManager_MU"

    if-eqz v4, :cond_3a

    .line 1282
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "generateApplicationProvidersLocked, app.info.uid = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1285
    :cond_3a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    .line 1286
    .local v4, "numProviders":I
    iget-object v6, v2, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    .line 1287
    .local v6, "pr":Lcom/android/server/am/ProcessProviderRecord;
    invoke-virtual {v6}, Lcom/android/server/am/ProcessProviderRecord;->numberOfProviders()I

    move-result v7

    add-int/2addr v7, v4

    invoke-virtual {v6, v7}, Lcom/android/server/am/ProcessProviderRecord;->ensureProviderCapacity(I)V

    .line 1288
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_49
    if-ge v7, v4, :cond_116

    .line 1290
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/ProviderInfo;

    .line 1291
    .local v8, "cpi":Landroid/content/pm/ProviderInfo;
    iget-object v9, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v10, v8, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    iget-object v11, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v8, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    iget v13, v8, Landroid/content/pm/ProviderInfo;->flags:I

    invoke-virtual {v9, v10, v11, v12, v13}, Lcom/android/server/am/ActivityManagerService;->isSingleton(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Z

    move-result v15

    .line 1293
    .local v15, "singleton":Z
    invoke-direct {v1, v8}, Lcom/android/server/am/ContentProviderHelper;->isSingletonOrSystemUserOnly(Landroid/content/pm/ProviderInfo;)Z

    move-result v9

    const/16 v16, 0x1

    if-eqz v9, :cond_74

    iget v9, v2, Lcom/android/server/am/ProcessRecord;->userId:I

    if-eqz v9, :cond_74

    .line 1298
    invoke-interface {v0, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1299
    add-int/lit8 v4, v4, -0x1

    .line 1300
    add-int/lit8 v7, v7, -0x1

    .line 1301
    goto/16 :goto_111

    .line 1303
    :cond_74
    iget-object v9, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v9}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v17

    .line 1304
    .local v17, "isInstantApp":Z
    iget-object v9, v8, Landroid/content/pm/ProviderInfo;->splitName:Ljava/lang/String;

    if-eqz v9, :cond_8a

    iget-object v9, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v9, v9, Landroid/content/pm/ApplicationInfo;->splitNames:[Ljava/lang/String;

    iget-object v10, v8, Landroid/content/pm/ProviderInfo;->splitName:Ljava/lang/String;

    invoke-static {v9, v10}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8b

    :cond_8a
    goto :goto_8d

    :cond_8b
    const/4 v9, 0x0

    goto :goto_8f

    :goto_8d
    move/from16 v9, v16

    :goto_8f
    move/from16 v18, v9

    .line 1306
    .local v18, "splitInstalled":Z
    if-eqz v17, :cond_9e

    if-nez v18, :cond_9e

    .line 1309
    invoke-interface {v0, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1310
    add-int/lit8 v4, v4, -0x1

    .line 1311
    add-int/lit8 v7, v7, -0x1

    .line 1312
    goto/16 :goto_111

    .line 1315
    :cond_9e
    new-instance v9, Landroid/content/ComponentName;

    iget-object v10, v8, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v11, v8, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-direct {v9, v10, v11}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v14, v9

    .line 1316
    .local v14, "comp":Landroid/content/ComponentName;
    iget-object v9, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    iget v10, v2, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v9, v14, v10}, Lcom/android/server/am/ProviderMap;->getProviderByClass(Landroid/content/ComponentName;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v19

    .line 1317
    .local v19, "cpr":Lcom/android/server/am/ContentProviderRecord;
    if-nez v19, :cond_c7

    .line 1318
    new-instance v20, Lcom/android/server/am/ContentProviderRecord;

    iget-object v10, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v12, v2, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    move-object/from16 v9, v20

    move-object v11, v8

    move-object v13, v14

    move-object v3, v14

    .end local v14    # "comp":Landroid/content/ComponentName;
    .local v3, "comp":Landroid/content/ComponentName;
    move v14, v15

    invoke-direct/range {v9 .. v14}, Lcom/android/server/am/ContentProviderRecord;-><init>(Lcom/android/server/am/ActivityManagerService;Landroid/content/pm/ProviderInfo;Landroid/content/pm/ApplicationInfo;Landroid/content/ComponentName;Z)V

    .line 1319
    .end local v19    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v9, "cpr":Lcom/android/server/am/ContentProviderRecord;
    iget-object v10, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v10, v3, v9}, Lcom/android/server/am/ProviderMap;->putProviderByClass(Landroid/content/ComponentName;Lcom/android/server/am/ContentProviderRecord;)V

    goto :goto_ca

    .line 1317
    .end local v3    # "comp":Landroid/content/ComponentName;
    .end local v9    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v14    # "comp":Landroid/content/ComponentName;
    .restart local v19    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_c7
    move-object v3, v14

    .end local v14    # "comp":Landroid/content/ComponentName;
    .restart local v3    # "comp":Landroid/content/ComponentName;
    move-object/from16 v9, v19

    .line 1321
    .end local v19    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .restart local v9    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :goto_ca
    sget-boolean v10, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    if-eqz v10, :cond_e5

    .line 1322
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "generateApplicationProvidersLocked, cpi.uid = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v9, Lcom/android/server/am/ContentProviderRecord;->uid:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1324
    :cond_e5
    iget-object v10, v8, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v10, v9}, Lcom/android/server/am/ProcessProviderRecord;->installProvider(Ljava/lang/String;Lcom/android/server/am/ContentProviderRecord;)V

    .line 1325
    iget-boolean v10, v8, Landroid/content/pm/ProviderInfo;->multiprocess:Z

    if-eqz v10, :cond_f8

    const-string v10, "android"

    iget-object v11, v8, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_107

    .line 1330
    :cond_f8
    iget-object v10, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v10, v10, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v11, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-wide v11, v11, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    iget-object v13, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v13, v13, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-virtual {v2, v10, v11, v12, v13}, Lcom/android/server/am/ProcessRecord;->addPackage(Ljava/lang/String;JLcom/android/server/am/ProcessStatsService;)Z

    .line 1333
    :cond_107
    iget-object v10, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v11, v8, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v11, v11, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/4 v12, 0x4

    invoke-virtual {v10, v11, v12}, Lcom/android/server/am/ActivityManagerService;->notifyPackageUse(Ljava/lang/String;I)V

    .line 1288
    .end local v3    # "comp":Landroid/content/ComponentName;
    .end local v8    # "cpi":Landroid/content/pm/ProviderInfo;
    .end local v9    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v15    # "singleton":Z
    .end local v17    # "isInstantApp":Z
    .end local v18    # "splitInstalled":Z
    :goto_111
    add-int/lit8 v7, v7, 0x1

    const/4 v3, 0x0

    goto/16 :goto_49

    :cond_116
    nop

    .line 1336
    .end local v7    # "i":I
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_11f

    const/4 v3, 0x0

    goto :goto_120

    :cond_11f
    move-object v3, v0

    :goto_120
    return-object v3

    .line 1274
    .end local v0    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ProviderInfo;>;"
    .end local v4    # "numProviders":I
    .end local v6    # "pr":Lcom/android/server/am/ProcessProviderRecord;
    :catch_121
    move-exception v0

    .line 1275
    .local v0, "ex":Landroid/os/RemoteException;
    const/4 v3, 0x0

    return-object v3
.end method

.method getContentProvider(Landroid/app/IApplicationThread;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/app/ContentProviderHolder;
    .registers 18
    .param p1, "caller"    # Landroid/app/IApplicationThread;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "userId"    # I
    .param p5, "stable"    # Z

    .line 138
    move-object v9, p0

    move-object v10, p2

    iget-object v0, v9, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string/jumbo v1, "getContentProvider"

    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->enforceNotIsolatedCaller(Ljava/lang/String;)V

    .line 139
    if-eqz p1, :cond_4c

    .line 146
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    .line 147
    .local v11, "callingUid":I
    if-eqz v10, :cond_1c

    iget-object v0, v9, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    invoke-virtual {v0, v11, p2}, Lcom/android/server/appop/AppOpsService;->checkPackage(ILjava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1d

    :cond_1c
    goto :goto_3c

    .line 149
    :cond_1d
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Given calling package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " does not match caller\'s uid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :goto_3c
    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move v4, v11

    move-object v5, p2

    move/from16 v7, p5

    move/from16 v8, p4

    invoke-direct/range {v0 .. v8}, Lcom/android/server/am/ContentProviderHelper;->getContentProviderImpl(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;ZI)Landroid/app/ContentProviderHolder;

    move-result-object v0

    return-object v0

    .line 140
    .end local v11    # "callingUid":I
    :cond_4c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "null IApplicationThread when getting content provider "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v1, p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 141
    .local v0, "msg":Ljava/lang/String;
    const-string v2, "ContentProviderHelper"

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    new-instance v2, Ljava/lang/SecurityException;

    invoke-direct {v2, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method getContentProviderExternal(Ljava/lang/String;ILandroid/os/IBinder;Ljava/lang/String;)Landroid/app/ContentProviderHolder;
    .registers 20
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "token"    # Landroid/os/IBinder;
    .param p4, "tag"    # Ljava/lang/String;

    .line 158
    move-object v6, p0

    iget-object v0, v6, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string v1, "android.permission.ACCESS_CONTENT_PROVIDERS_EXTERNALLY"

    const-string v2, "Do not have permission in call getContentProviderExternal()"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ActivityManagerService;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object v0, v6, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v0, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    .line 162
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v8

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    .line 161
    const/4 v11, 0x0

    const/4 v12, 0x2

    const-string/jumbo v13, "getContentProvider"

    const/4 v14, 0x0

    move/from16 v10, p2

    invoke-virtual/range {v7 .. v14}, Lcom/android/server/am/UserController;->handleIncomingUser(IIIZILjava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 164
    .end local p2    # "userId":I
    .local v7, "userId":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 165
    if-eqz p4, :cond_2b

    move-object/from16 v4, p4

    goto :goto_2e

    :cond_2b
    const-string v0, "*external*"

    move-object v4, v0

    .line 164
    :goto_2e
    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/am/ContentProviderHelper;->getContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;ILjava/lang/String;I)Landroid/app/ContentProviderHolder;

    move-result-object v0

    return-object v0
.end method

.method getContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;ILjava/lang/String;I)Landroid/app/ContentProviderHolder;
    .registers 15
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "token"    # Landroid/os/IBinder;
    .param p3, "callingUid"    # I
    .param p4, "callingTag"    # Ljava/lang/String;
    .param p5, "userId"    # I

    .line 170
    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v6, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/android/server/am/ContentProviderHelper;->getContentProviderImpl(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;ZI)Landroid/app/ContentProviderHolder;

    move-result-object v0

    return-object v0
.end method

.method getMimeTypeFilterAsync(Landroid/net/Uri;ILandroid/os/RemoteCallback;)V
    .registers 25
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "userId"    # I
    .param p3, "resultCallback"    # Landroid/os/RemoteCallback;

    .line 1048
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p3

    iget-object v0, v8, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string/jumbo v1, "getProviderMimeTypeAsync"

    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->enforceNotIsolatedCaller(Ljava/lang/String;)V

    .line 1049
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v11

    .line 1050
    .local v11, "name":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v12

    .line 1051
    .local v12, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v13

    .line 1052
    .local v13, "callingPid":I
    iget-object v0, v8, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    move/from16 v14, p2

    invoke-virtual {v0, v14}, Lcom/android/server/am/UserController;->unsafeConvertIncomingUser(I)I

    move-result v15

    .line 1053
    .local v15, "safeUserId":I
    invoke-direct {v8, v13, v12, v15}, Lcom/android/server/am/ContentProviderHelper;->canClearIdentity(III)Z

    move-result v0

    const-wide/16 v16, 0x0

    if-eqz v0, :cond_31

    .line 1054
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    goto :goto_33

    :cond_31
    move-wide/from16 v0, v16

    :goto_33
    move-wide/from16 v18, v0

    .line 1057
    .local v18, "ident":J
    :try_start_35
    const-string v5, "*getmimetype*"

    const/4 v3, 0x0

    move-object/from16 v1, p0

    move-object v2, v11

    move v4, v12

    move v6, v15

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ContentProviderHelper;->getContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;ILjava/lang/String;I)Landroid/app/ContentProviderHolder;

    move-result-object v0
    :try_end_41
    .catchall {:try_start_35 .. :try_end_41} :catchall_c7

    move-object v7, v0

    .line 1060
    .local v7, "holder":Landroid/app/ContentProviderHolder;
    cmp-long v0, v18, v16

    if-eqz v0, :cond_49

    .line 1061
    invoke-static/range {v18 .. v19}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1066
    :cond_49
    :try_start_49
    invoke-direct {v8, v7, v12, v15}, Lcom/android/server/am/ContentProviderHelper;->isHolderVisibleToCaller(Landroid/app/ContentProviderHolder;II)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 1067
    invoke-direct {v8, v12, v13}, Lcom/android/server/am/ContentProviderHelper;->checkGetAnyTypePermission(II)Z

    move-result v0
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_53} :catch_9a

    if-eqz v0, :cond_78

    .line 1068
    :try_start_55
    new-instance v0, Landroid/content/AttributionSource$Builder;

    invoke-direct {v0, v12}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    .line 1069
    invoke-virtual {v0}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object v0

    .line 1070
    .local v0, "attributionSource":Landroid/content/AttributionSource;
    iget-object v1, v7, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    new-instance v2, Landroid/os/RemoteCallback;

    new-instance v3, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda0;

    invoke-direct {v3, v8, v11, v15, v10}, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/am/ContentProviderHelper;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    invoke-direct {v2, v3}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    invoke-interface {v1, v0, v9, v2}, Landroid/content/IContentProvider;->getTypeAsync(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/os/RemoteCallback;)V
    :try_end_6d
    .catch Landroid/os/RemoteException; {:try_start_55 .. :try_end_6d} :catch_72

    .line 1080
    .end local v0    # "attributionSource":Landroid/content/AttributionSource;
    move-object/from16 v16, v7

    move-object/from16 v20, v11

    goto :goto_a9

    .line 1098
    :catch_72
    move-exception v0

    move-object/from16 v16, v7

    move-object/from16 v20, v11

    goto :goto_aa

    .line 1081
    :cond_78
    :try_start_78
    iget-object v0, v7, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    new-instance v6, Landroid/os/RemoteCallback;

    new-instance v5, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda1;
    :try_end_7e
    .catch Landroid/os/RemoteException; {:try_start_78 .. :try_end_7e} :catch_9a

    move-object v1, v5

    move-object/from16 v2, p0

    move-object v3, v11

    move v4, v15

    move-object v8, v5

    move-object/from16 v5, p3

    move-object/from16 v20, v11

    move-object v11, v6

    .end local v11    # "name":Ljava/lang/String;
    .local v20, "name":Ljava/lang/String;
    move v6, v12

    move-object/from16 v16, v7

    .end local v7    # "holder":Landroid/app/ContentProviderHolder;
    .local v16, "holder":Landroid/app/ContentProviderHolder;
    move-object/from16 v7, p1

    :try_start_8e
    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/am/ContentProviderHelper;Ljava/lang/String;ILandroid/os/RemoteCallback;ILandroid/net/Uri;)V

    invoke-direct {v11, v8}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    invoke-interface {v0, v9, v11}, Landroid/content/IContentProvider;->getTypeAnonymousAsync(Landroid/net/Uri;Landroid/os/RemoteCallback;)V

    goto :goto_a9

    .line 1098
    :catch_98
    move-exception v0

    goto :goto_aa

    .end local v16    # "holder":Landroid/app/ContentProviderHolder;
    .end local v20    # "name":Ljava/lang/String;
    .restart local v7    # "holder":Landroid/app/ContentProviderHolder;
    .restart local v11    # "name":Ljava/lang/String;
    :catch_9a
    move-exception v0

    move-object/from16 v16, v7

    move-object/from16 v20, v11

    .end local v7    # "holder":Landroid/app/ContentProviderHolder;
    .end local v11    # "name":Ljava/lang/String;
    .restart local v16    # "holder":Landroid/app/ContentProviderHolder;
    .restart local v20    # "name":Ljava/lang/String;
    goto :goto_aa

    .line 1096
    .end local v16    # "holder":Landroid/app/ContentProviderHolder;
    .end local v20    # "name":Ljava/lang/String;
    .restart local v7    # "holder":Landroid/app/ContentProviderHolder;
    .restart local v11    # "name":Ljava/lang/String;
    :cond_a0
    move-object/from16 v16, v7

    move-object/from16 v20, v11

    .end local v7    # "holder":Landroid/app/ContentProviderHolder;
    .end local v11    # "name":Ljava/lang/String;
    .restart local v16    # "holder":Landroid/app/ContentProviderHolder;
    .restart local v20    # "name":Ljava/lang/String;
    sget-object v0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-virtual {v10, v0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V
    :try_end_a9
    .catch Landroid/os/RemoteException; {:try_start_8e .. :try_end_a9} :catch_98

    .line 1101
    :goto_a9
    goto :goto_c6

    .line 1098
    :goto_aa
    nop

    .line 1099
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Content provider dead retrieving "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ContentProviderHelper"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1100
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-virtual {v10, v1}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 1102
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_c6
    return-void

    .line 1060
    .end local v16    # "holder":Landroid/app/ContentProviderHolder;
    .end local v20    # "name":Ljava/lang/String;
    .restart local v11    # "name":Ljava/lang/String;
    :catchall_c7
    move-exception v0

    move-object/from16 v20, v11

    .end local v11    # "name":Ljava/lang/String;
    .restart local v20    # "name":Ljava/lang/String;
    cmp-long v1, v18, v16

    if-eqz v1, :cond_d1

    .line 1061
    invoke-static/range {v18 .. v19}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1063
    :cond_d1
    throw v0
.end method

.method getProviderInfoLocked(Ljava/lang/String;II)Landroid/content/pm/ProviderInfo;
    .registers 8
    .param p1, "authority"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "pmFlags"    # I

    .line 1684
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/am/ProviderMap;->getProviderByName(Ljava/lang/String;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v0

    .line 1685
    .local v0, "cpr":Lcom/android/server/am/ContentProviderRecord;
    if-eqz v0, :cond_b

    .line 1686
    iget-object v1, v0, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    return-object v1

    .line 1689
    :cond_b
    :try_start_b
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1

    or-int/lit16 v2, p3, 0x800

    int-to-long v2, v2

    invoke-interface {v1, p1, v2, v3, p2}, Landroid/content/pm/IPackageManager;->resolveContentProvider(Ljava/lang/String;JI)Landroid/content/pm/ProviderInfo;

    move-result-object v1
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_16} :catch_17

    return-object v1

    .line 1691
    :catch_17
    move-exception v1

    .line 1692
    .local v1, "ex":Landroid/os/RemoteException;
    const/4 v2, 0x0

    return-object v2
.end method

.method getProviderMap()Lcom/android/server/am/ProviderMap;
    .registers 2

    .line 133
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    return-object v0
.end method

.method installEncryptionUnawareProviders(I)V
    .registers 13
    .param p1, "userId"    # I

    .line 1416
    const v0, 0x40008

    .line 1419
    .local v0, "matchFlags":I
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v1

    .line 1420
    :try_start_b
    iget-object v2, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 1421
    invoke-virtual {v2}, Lcom/android/server/am/ProcessList;->getProcessNamesLOSP()Lcom/android/server/am/ProcessList$MyProcessMap;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v2

    .line 1422
    .local v2, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;>;"
    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v3

    .line 1423
    .local v3, "numProc":I
    const/4 v4, 0x0

    .local v4, "iProc":I
    :goto_1c
    if-ge v4, v3, :cond_58

    .line 1424
    invoke-virtual {v2, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/SparseArray;

    .line 1425
    .local v5, "apps":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;"
    const/4 v6, 0x0

    .local v6, "iApp":I
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v7

    .local v7, "numApps":I
    :goto_29
    if-ge v6, v7, :cond_54

    .line 1426
    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/am/ProcessRecord;

    .line 1427
    .local v8, "app":Lcom/android/server/am/ProcessRecord;
    iget v9, v8, Lcom/android/server/am/ProcessRecord;->userId:I

    if-ne v9, p1, :cond_51

    invoke-virtual {v8}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v9

    if-eqz v9, :cond_51

    invoke-virtual {v8}, Lcom/android/server/am/ProcessRecord;->isUnlocked()Z

    move-result v9

    if-eqz v9, :cond_42

    .line 1428
    goto :goto_51

    .line 1431
    :cond_42
    invoke-virtual {v8}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v9

    new-instance v10, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda4;

    invoke-direct {v10, p0, v8}, Lcom/android/server/am/ContentProviderHelper$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/am/ContentProviderHelper;Lcom/android/server/am/ProcessRecord;)V

    invoke-virtual {v9, v10}, Lcom/android/server/am/PackageList;->forEachPackage(Ljava/util/function/Consumer;)V

    goto :goto_51

    .line 1462
    .end local v2    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;>;"
    .end local v3    # "numProc":I
    .end local v4    # "iProc":I
    .end local v5    # "apps":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;"
    .end local v6    # "iApp":I
    .end local v7    # "numApps":I
    .end local v8    # "app":Lcom/android/server/am/ProcessRecord;
    :catchall_4f
    move-exception v2

    goto :goto_5e

    .line 1425
    .restart local v2    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;>;"
    .restart local v3    # "numProc":I
    .restart local v4    # "iProc":I
    .restart local v5    # "apps":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v6    # "iApp":I
    .restart local v7    # "numApps":I
    :cond_51
    :goto_51
    add-int/lit8 v6, v6, 0x1

    goto :goto_29

    :cond_54
    nop

    .line 1423
    .end local v5    # "apps":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;"
    .end local v6    # "iApp":I
    .end local v7    # "numApps":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_58
    nop

    .line 1462
    .end local v2    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/ProcessRecord;>;>;"
    .end local v3    # "numProc":I
    .end local v4    # "iProc":I
    monitor-exit v1
    :try_end_5a
    .catchall {:try_start_b .. :try_end_5a} :catchall_4f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 1463
    return-void

    .line 1462
    :goto_5e
    :try_start_5e
    monitor-exit v1
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_4f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v2
.end method

.method public final installSystemProviders()V
    .registers 10

    .line 1374
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1375
    :try_start_6
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 1376
    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getProcessNamesLOSP()Lcom/android/server/am/ProcessList$MyProcessMap;

    move-result-object v1

    const-string/jumbo v2, "system"

    const/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/ProcessRecord;

    .line 1377
    .local v1, "app":Lcom/android/server/am/ProcessRecord;
    invoke-virtual {p0, v1}, Lcom/android/server/am/ContentProviderHelper;->generateApplicationProvidersLocked(Lcom/android/server/am/ProcessRecord;)Ljava/util/List;

    move-result-object v2

    .line 1378
    .local v2, "providers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ProviderInfo;>;"
    const/4 v3, 0x1

    if-eqz v2, :cond_5a

    .line 1379
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v3

    .local v4, "i":I
    :goto_25
    if-ltz v4, :cond_5a

    .line 1380
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ProviderInfo;

    .line 1381
    .local v5, "pi":Landroid/content/pm/ProviderInfo;
    iget-object v6, v5, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v6, v3

    if-nez v6, :cond_57

    .line 1382
    const-string v6, "ContentProviderHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Not installing system proc provider "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v5, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ": not system .apk"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1384
    invoke-interface {v2, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_57

    .line 1388
    .end local v1    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v2    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ProviderInfo;>;"
    .end local v4    # "i":I
    .end local v5    # "pi":Landroid/content/pm/ProviderInfo;
    :catchall_55
    move-exception v1

    goto :goto_ae

    .line 1379
    .restart local v1    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v2    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ProviderInfo;>;"
    .restart local v4    # "i":I
    :cond_57
    :goto_57
    add-int/lit8 v4, v4, -0x1

    goto :goto_25

    .line 1388
    .end local v1    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "i":I
    :cond_5a
    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_6 .. :try_end_5b} :catchall_55

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1390
    if-eqz v2, :cond_67

    .line 1391
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mSystemThread:Landroid/app/ActivityThread;

    invoke-virtual {v0, v2}, Landroid/app/ActivityThread;->installSystemProviders(Ljava/util/List;)V

    .line 1393
    :cond_67
    monitor-enter p0

    .line 1394
    :try_start_68
    iput-boolean v3, p0, Lcom/android/server/am/ContentProviderHelper;->mSystemProvidersInstalled:Z

    .line 1395
    monitor-exit p0
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_ab

    .line 1397
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerConstants;->start(Landroid/content/ContentResolver;)V

    .line 1398
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    new-instance v1, Lcom/android/server/am/CoreSettingsObserver;

    iget-object v3, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-direct {v1, v3}, Lcom/android/server/am/CoreSettingsObserver;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    iput-object v1, v0, Lcom/android/server/am/ActivityManagerService;->mCoreSettingsObserver:Lcom/android/server/am/CoreSettingsObserver;

    .line 1399
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mActivityTaskManager:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->installSystemProviders()V

    .line 1400
    new-instance v0, Lcom/android/server/am/ContentProviderHelper$DevelopmentSettingsObserver;

    invoke-direct {v0, p0}, Lcom/android/server/am/ContentProviderHelper$DevelopmentSettingsObserver;-><init>(Lcom/android/server/am/ContentProviderHelper;)V

    .line 1401
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/SettingsToPropertiesMapper;->start(Landroid/content/ContentResolver;)Lcom/android/server/am/SettingsToPropertiesMapper;

    .line 1402
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjuster;->initSettings()V

    .line 1405
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/RescueParty;->onSettingsProviderPublished(Landroid/content/Context;)V

    .line 1406
    return-void

    .line 1395
    :catchall_ab
    move-exception v0

    :try_start_ac
    monitor-exit p0
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_ab

    throw v0

    .line 1388
    .end local v2    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ProviderInfo;>;"
    :goto_ae
    :try_start_ae
    monitor-exit v0
    :try_end_af
    .catchall {:try_start_ae .. :try_end_af} :catchall_55

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method processContentProviderPublishTimedOutLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 10
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1259
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/server/am/ContentProviderHelper;->cleanupAppInLaunchingProvidersLocked(Lcom/android/server/am/ProcessRecord;Z)Z

    .line 1260
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v0, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    const/4 v6, 0x0

    const-string/jumbo v7, "timeout publishing content providers"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x7

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/am/ProcessList;->removeProcessLocked(Lcom/android/server/am/ProcessRecord;ZZIILjava/lang/String;)Z

    .line 1264
    return-void
.end method

.method publishContentProviders(Landroid/app/IApplicationThread;Ljava/util/List;)V
    .registers 23
    .param p1, "caller"    # Landroid/app/IApplicationThread;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/IApplicationThread;",
            "Ljava/util/List<",
            "Landroid/app/ContentProviderHolder;",
            ">;)V"
        }
    .end annotation

    .line 751
    .local p2, "providers":Ljava/util/List;, "Ljava/util/List<Landroid/app/ContentProviderHolder;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    if-nez v3, :cond_9

    .line 752
    return-void

    .line 755
    :cond_9
    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string/jumbo v4, "publishContentProviders"

    invoke-virtual {v0, v4}, Lcom/android/server/am/ActivityManagerService;->enforceNotIsolatedOrSdkSandboxCaller(Ljava/lang/String;)V

    .line 756
    iget-object v4, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v4

    .line 757
    :try_start_17
    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0, v2}, Lcom/android/server/am/ActivityManagerService;->getRecordForAppLOSP(Landroid/app/IApplicationThread;)Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    move-object v5, v0

    .line 759
    .local v5, "r":Lcom/android/server/am/ProcessRecord;
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    if-eqz v0, :cond_40

    if-eqz v5, :cond_40

    .line 760
    const-string v0, "ActivityManager_MU"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ProcessRecord uid = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v5, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_40

    .line 840
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    :catchall_3d
    move-exception v0

    goto/16 :goto_1a2

    .line 763
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_40
    :goto_40
    if-eqz v5, :cond_17a

    .line 769
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 770
    .local v6, "origId":J
    const/4 v0, 0x0

    .line 771
    .local v0, "providersPublished":Z
    const/4 v8, 0x0

    .local v8, "i":I
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v9

    .local v9, "size":I
    :goto_4c
    if-ge v8, v9, :cond_142

    .line 772
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/ContentProviderHolder;

    .line 773
    .local v10, "src":Landroid/app/ContentProviderHolder;
    if-eqz v10, :cond_13a

    iget-object v11, v10, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    if-eqz v11, :cond_13a

    iget-object v11, v10, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    if-nez v11, :cond_62

    .line 774
    move/from16 v16, v9

    goto/16 :goto_13c

    .line 776
    :cond_62
    iget-object v11, v5, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    iget-object v12, v10, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    iget-object v12, v12, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v11, v12}, Lcom/android/server/am/ProcessProviderRecord;->getProvider(Ljava/lang/String;)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v11

    .line 777
    .local v11, "dst":Lcom/android/server/am/ContentProviderRecord;
    if-nez v11, :cond_72

    .line 778
    move/from16 v16, v9

    goto/16 :goto_13c

    .line 780
    :cond_72
    sget-boolean v12, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    if-eqz v12, :cond_8e

    .line 781
    const-string v12, "ActivityManager_MU"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "ContentProviderRecord uid = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v11, Lcom/android/server/am/ContentProviderRecord;->uid:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    :cond_8e
    const/4 v12, 0x1

    .line 785
    .end local v0    # "providersPublished":Z
    .local v12, "providersPublished":Z
    new-instance v0, Landroid/content/ComponentName;

    iget-object v13, v11, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v13, v13, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v14, v11, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v14, v14, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v13, v14}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v13, v0

    .line 786
    .local v13, "comp":Landroid/content/ComponentName;
    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v0, v13, v11}, Lcom/android/server/am/ProviderMap;->putProviderByClass(Landroid/content/ComponentName;Lcom/android/server/am/ContentProviderRecord;)V

    .line 787
    iget-object v0, v11, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v0, v0, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    const-string v14, ";"

    invoke-virtual {v0, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object v14, v0

    .line 788
    .local v14, "names":[Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_ae
    array-length v15, v14

    if-ge v0, v15, :cond_bf

    .line 789
    iget-object v15, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    move/from16 v16, v9

    .end local v9    # "size":I
    .local v16, "size":I
    aget-object v9, v14, v0

    invoke-virtual {v15, v9, v11}, Lcom/android/server/am/ProviderMap;->putProviderByName(Ljava/lang/String;Lcom/android/server/am/ContentProviderRecord;)V

    .line 788
    add-int/lit8 v0, v0, 0x1

    move/from16 v9, v16

    goto :goto_ae

    .end local v16    # "size":I
    .restart local v9    # "size":I
    :cond_bf
    move/from16 v16, v9

    .line 792
    .end local v0    # "j":I
    .end local v9    # "size":I
    .restart local v16    # "size":I
    const/4 v0, 0x0

    .line 793
    .local v0, "wasInLaunchingProviders":Z
    const/4 v9, 0x0

    .local v9, "j":I
    iget-object v15, v1, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v15

    move/from16 v19, v9

    move v9, v0

    move/from16 v0, v19

    .local v0, "j":I
    .local v9, "wasInLaunchingProviders":Z
    .local v15, "numLaunching":I
    :goto_ce
    move/from16 v17, v12

    .end local v12    # "providersPublished":Z
    .local v17, "providersPublished":Z
    if-ge v0, v15, :cond_e9

    .line 794
    iget-object v12, v1, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v11, :cond_e4

    .line 795
    iget-object v12, v1, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 796
    const/4 v9, 0x1

    .line 797
    add-int/lit8 v0, v0, -0x1

    .line 798
    add-int/lit8 v15, v15, -0x1

    .line 793
    :cond_e4
    const/4 v12, 0x1

    add-int/2addr v0, v12

    move/from16 v12, v17

    goto :goto_ce

    :cond_e9
    nop

    .line 801
    .end local v0    # "j":I
    .end local v15    # "numLaunching":I
    if-eqz v9, :cond_fe

    .line 802
    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v12, 0x49

    invoke-virtual {v0, v12, v11}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 804
    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v12, 0x39

    invoke-virtual {v0, v12, v5}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 812
    :cond_fe
    iget-object v0, v11, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v0, v0, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v12, v11, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v12, v12, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    move-object v15, v13

    .end local v13    # "comp":Landroid/content/ComponentName;
    .local v15, "comp":Landroid/content/ComponentName;
    iget-wide v12, v12, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    move/from16 v18, v9

    .end local v9    # "wasInLaunchingProviders":Z
    .local v18, "wasInLaunchingProviders":Z
    iget-object v9, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v9, v9, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-virtual {v5, v0, v12, v13, v9}, Lcom/android/server/am/ProcessRecord;->addPackage(Ljava/lang/String;JLcom/android/server/am/ProcessStatsService;)Z

    .line 814
    monitor-enter v11
    :try_end_115
    .catchall {:try_start_17 .. :try_end_115} :catchall_3d

    .line 815
    :try_start_115
    iget-object v0, v10, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    iput-object v0, v11, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;

    .line 816
    invoke-virtual {v11, v5}, Lcom/android/server/am/ContentProviderRecord;->setProcess(Lcom/android/server/am/ProcessRecord;)V

    .line 817
    invoke-virtual {v11}, Ljava/lang/Object;->notifyAll()V

    .line 818
    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Lcom/android/server/am/ContentProviderRecord;->onProviderPublishStatusLocked(Z)V

    .line 819
    monitor-exit v11
    :try_end_124
    .catchall {:try_start_115 .. :try_end_124} :catchall_137

    .line 820
    const/4 v0, 0x0

    :try_start_125
    iput v0, v11, Lcom/android/server/am/ContentProviderRecord;->mRestartCount:I

    .line 821
    invoke-direct {v1, v5}, Lcom/android/server/am/ContentProviderHelper;->hasProviderConnectionLocked(Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    if-eqz v0, :cond_134

    .line 822
    iget-object v0, v5, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    const/16 v9, 0x40

    invoke-virtual {v0, v9}, Lcom/android/server/am/ProcessProfileRecord;->addHostingComponentType(I)V
    :try_end_134
    .catchall {:try_start_125 .. :try_end_134} :catchall_3d

    .line 771
    .end local v10    # "src":Landroid/app/ContentProviderHolder;
    .end local v11    # "dst":Lcom/android/server/am/ContentProviderRecord;
    .end local v14    # "names":[Ljava/lang/String;
    .end local v15    # "comp":Landroid/content/ComponentName;
    .end local v18    # "wasInLaunchingProviders":Z
    :cond_134
    move/from16 v0, v17

    goto :goto_13c

    .line 819
    .restart local v10    # "src":Landroid/app/ContentProviderHolder;
    .restart local v11    # "dst":Lcom/android/server/am/ContentProviderRecord;
    .restart local v14    # "names":[Ljava/lang/String;
    .restart local v15    # "comp":Landroid/content/ComponentName;
    .restart local v18    # "wasInLaunchingProviders":Z
    :catchall_137
    move-exception v0

    :try_start_138
    monitor-exit v11
    :try_end_139
    .catchall {:try_start_138 .. :try_end_139} :catchall_137

    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/app/ContentProviderHolder;>;"
    :try_start_139
    throw v0

    .line 773
    .end local v11    # "dst":Lcom/android/server/am/ContentProviderRecord;
    .end local v14    # "names":[Ljava/lang/String;
    .end local v15    # "comp":Landroid/content/ComponentName;
    .end local v16    # "size":I
    .end local v17    # "providersPublished":Z
    .end local v18    # "wasInLaunchingProviders":Z
    .local v0, "providersPublished":Z
    .local v9, "size":I
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/app/ContentProviderHolder;>;"
    :cond_13a
    move/from16 v16, v9

    .line 771
    .end local v9    # "size":I
    .end local v10    # "src":Landroid/app/ContentProviderHolder;
    .restart local v16    # "size":I
    :goto_13c
    add-int/lit8 v8, v8, 0x1

    move/from16 v9, v16

    goto/16 :goto_4c

    .end local v16    # "size":I
    .restart local v9    # "size":I
    :cond_142
    move/from16 v16, v9

    .line 827
    .end local v8    # "i":I
    .end local v9    # "size":I
    if-eqz v0, :cond_172

    .line 828
    iget-object v8, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const/4 v9, 0x7

    invoke-virtual {v8, v5, v9}, Lcom/android/server/am/ActivityManagerService;->updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;I)Z

    .line 829
    const/4 v8, 0x0

    .restart local v8    # "i":I
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v9

    .restart local v9    # "size":I
    :goto_151
    if-ge v8, v9, :cond_172

    .line 830
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/ContentProviderHolder;

    .line 831
    .restart local v10    # "src":Landroid/app/ContentProviderHolder;
    if-eqz v10, :cond_16f

    iget-object v11, v10, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    if-eqz v11, :cond_16f

    iget-object v11, v10, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    if-nez v11, :cond_164

    .line 832
    goto :goto_16f

    .line 834
    :cond_164
    iget-object v11, v10, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    iget-object v11, v11, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v12, v10, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    iget-object v12, v12, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-direct {v1, v5, v11, v12}, Lcom/android/server/am/ContentProviderHelper;->maybeUpdateProviderUsageStatsLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;)V

    .line 829
    .end local v10    # "src":Landroid/app/ContentProviderHolder;
    :cond_16f
    :goto_16f
    add-int/lit8 v8, v8, 0x1

    goto :goto_151

    .line 839
    .end local v8    # "i":I
    .end local v9    # "size":I
    :cond_172
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 840
    .end local v0    # "providersPublished":Z
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "origId":J
    monitor-exit v4
    :try_end_176
    .catchall {:try_start_139 .. :try_end_176} :catchall_3d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 841
    return-void

    .line 764
    .restart local v5    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_17a
    :try_start_17a
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unable to find app for caller "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " (pid="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 765
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ") when publishing content providers"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/app/ContentProviderHolder;>;"
    throw v0

    .line 840
    .end local v5    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "providers":Ljava/util/List;, "Ljava/util/List<Landroid/app/ContentProviderHolder;>;"
    :goto_1a2
    monitor-exit v4
    :try_end_1a3
    .catchall {:try_start_17a .. :try_end_1a3} :catchall_3d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0
.end method

.method refContentProvider(Landroid/os/IBinder;II)Z
    .registers 9
    .param p1, "connection"    # Landroid/os/IBinder;
    .param p2, "stable"    # I
    .param p3, "unstable"    # I

    .line 921
    const-string/jumbo v0, "refContentProvider: "

    :try_start_3
    move-object v1, p1

    check-cast v1, Lcom/android/server/am/ContentProviderConnection;
    :try_end_6
    .catch Ljava/lang/ClassCastException; {:try_start_3 .. :try_end_6} :catch_3a

    .line 926
    .local v1, "conn":Lcom/android/server/am/ContentProviderConnection;
    nop

    .line 927
    if-eqz v1, :cond_32

    .line 931
    nop

    .line 932
    iget-object v2, v1, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    if-eqz v2, :cond_1b

    iget-object v2, v1, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    if-eqz v2, :cond_1b

    .line 933
    iget-object v2, v1, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v2, v2, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    goto :goto_1d

    :cond_1b
    const-string v2, ""

    .line 931
    :goto_1d
    const-wide/16 v3, 0x40

    invoke-static {v3, v4, v0, v2}, Lcom/android/server/am/ActivityManagerService;->traceBegin(JLjava/lang/String;Ljava/lang/String;)V

    .line 935
    :try_start_22
    invoke-virtual {v1, p2, p3}, Lcom/android/server/am/ContentProviderConnection;->adjustCounts(II)V

    .line 936
    iget-boolean v0, v1, Lcom/android/server/am/ContentProviderConnection;->dead:Z
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_2d

    .line 938
    xor-int/lit8 v0, v0, 0x1

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 936
    return v0

    .line 938
    :catchall_2d
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 939
    throw v0

    .line 928
    :cond_32
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "connection is null"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 922
    .end local v1    # "conn":Lcom/android/server/am/ContentProviderConnection;
    :catch_3a
    move-exception v1

    .line 923
    .local v1, "e":Ljava/lang/ClassCastException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " not a ContentProviderConnection"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 924
    .local v0, "msg":Ljava/lang/String;
    const-string v2, "ContentProviderHelper"

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method removeContentProvider(Landroid/os/IBinder;Z)V
    .registers 16
    .param p1, "connection"    # Landroid/os/IBinder;
    .param p2, "stable"    # Z

    .line 847
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string/jumbo v1, "removeContentProvider"

    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->enforceNotIsolatedCaller(Ljava/lang/String;)V

    .line 848
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 852
    .local v0, "ident":J
    :try_start_c
    move-object v2, p1

    check-cast v2, Lcom/android/server/am/ContentProviderConnection;
    :try_end_f
    .catch Ljava/lang/ClassCastException; {:try_start_c .. :try_end_f} :catch_61
    .catchall {:try_start_c .. :try_end_f} :catchall_26

    .line 858
    .local v2, "conn":Lcom/android/server/am/ContentProviderConnection;
    nop

    .line 859
    if-eqz v2, :cond_59

    .line 862
    :try_start_12
    const-string/jumbo v3, "removeContentProvider: "

    .line 864
    iget-object v4, v2, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    if-eqz v4, :cond_28

    iget-object v4, v2, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v4, v4, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    if-eqz v4, :cond_28

    .line 865
    iget-object v4, v2, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v4, v4, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v4, v4, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    goto :goto_2a

    .line 874
    .end local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    :catchall_26
    move-exception v2

    goto :goto_84

    .line 865
    .restart local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    :cond_28
    const-string v4, ""

    .line 862
    :goto_2a
    const-wide/16 v10, 0x40

    invoke-static {v10, v11, v3, v4}, Lcom/android/server/am/ActivityManagerService;->traceBegin(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_12 .. :try_end_2f} :catchall_26

    .line 867
    :try_start_2f
    iget-object v12, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v12
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_4c

    .line 868
    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    move-object v4, v2

    move v7, p2

    :try_start_3c
    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/ContentProviderHelper;->decProviderCountLocked(Lcom/android/server/am/ContentProviderConnection;Lcom/android/server/am/ContentProviderRecord;Landroid/os/IBinder;ZZZ)Z

    .line 869
    monitor-exit v12
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_4e

    :try_start_40
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_4c

    .line 871
    :try_start_43
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_26

    .line 872
    nop

    .line 874
    .end local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 875
    nop

    .line 876
    return-void

    .line 871
    .restart local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    :catchall_4c
    move-exception v3

    goto :goto_54

    .line 869
    :catchall_4e
    move-exception v3

    :try_start_4f
    monitor-exit v12
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    :try_start_50
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "ident":J
    .end local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    .end local p2    # "stable":Z
    throw v3
    :try_end_54
    .catchall {:try_start_50 .. :try_end_54} :catchall_4c

    .line 871
    .restart local v0    # "ident":J
    .restart local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    .restart local p2    # "stable":Z
    :goto_54
    :try_start_54
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 872
    nop

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    .end local p2    # "stable":Z
    throw v3

    .line 860
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    .restart local p2    # "stable":Z
    :cond_59
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "connection is null"

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    .end local p2    # "stable":Z
    throw v3

    .line 853
    .end local v2    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    .restart local p2    # "stable":Z
    :catch_61
    move-exception v2

    .line 854
    .local v2, "e":Ljava/lang/ClassCastException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "removeContentProvider: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " not a ContentProviderConnection"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 856
    .local v3, "msg":Ljava/lang/String;
    const-string v4, "ContentProviderHelper"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-direct {v4, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    .end local p2    # "stable":Z
    throw v4
    :try_end_84
    .catchall {:try_start_54 .. :try_end_84} :catchall_26

    .line 874
    .end local v2    # "e":Ljava/lang/ClassCastException;
    .end local v3    # "msg":Ljava/lang/String;
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    .restart local p2    # "stable":Z
    :goto_84
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 875
    throw v2
.end method

.method removeContentProviderExternalAsUser(Ljava/lang/String;Landroid/os/IBinder;I)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "token"    # Landroid/os/IBinder;
    .param p3, "userId"    # I

    .line 879
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string v1, "android.permission.ACCESS_CONTENT_PROVIDERS_EXTERNALLY"

    const-string v2, "Do not have permission in call removeContentProviderExternal()"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ActivityManagerService;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 882
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 884
    .local v0, "ident":J
    :try_start_d
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/am/ContentProviderHelper;->removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_15

    .line 886
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 887
    nop

    .line 888
    return-void

    .line 886
    :catchall_15
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 887
    throw v2
.end method

.method removeContentProviderExternalUnchecked(Ljava/lang/String;Landroid/os/IBinder;I)V
    .registers 11
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "token"    # Landroid/os/IBinder;
    .param p3, "userId"    # I

    .line 891
    iget-object v0, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 892
    :try_start_6
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v1, p1, p3}, Lcom/android/server/am/ProviderMap;->getProviderByName(Ljava/lang/String;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v1

    .line 893
    .local v1, "cpr":Lcom/android/server/am/ContentProviderRecord;
    if-nez v1, :cond_30

    .line 895
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-eqz v2, :cond_2b

    .line 896
    const-string v2, "ContentProviderHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " content provider not found in providers list"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2b

    .line 915
    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :catchall_29
    move-exception v1

    goto :goto_9d

    .line 898
    .restart local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_2b
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_6 .. :try_end_2c} :catchall_29

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 902
    :cond_30
    :try_start_30
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, v1, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v3, v3, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    iget-object v4, v1, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v4, v4, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    .local v2, "comp":Landroid/content/ComponentName;
    iget-object v3, p0, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    invoke-virtual {v3, v2, p3}, Lcom/android/server/am/ProviderMap;->getProviderByClass(Landroid/content/ComponentName;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v3

    .line 904
    .local v3, "localCpr":Lcom/android/server/am/ContentProviderRecord;
    invoke-virtual {v3}, Lcom/android/server/am/ContentProviderRecord;->hasExternalProcessHandles()Z

    move-result v4

    if-eqz v4, :cond_7d

    .line 905
    invoke-virtual {v3, p2}, Lcom/android/server/am/ContentProviderRecord;->removeExternalProcessHandleLocked(Landroid/os/IBinder;)Z

    move-result v4

    if-eqz v4, :cond_59

    .line 906
    iget-object v4, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v3, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    const/16 v6, 0x8

    invoke-virtual {v4, v5, v6}, Lcom/android/server/am/ActivityManagerService;->updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;I)Z

    goto :goto_98

    .line 908
    :cond_59
    const-string v4, "ContentProviderHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Attempt to remove content provider "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " with no external reference for token: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_98

    .line 912
    :cond_7d
    const-string v4, "ContentProviderHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Attempt to remove content provider: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " with no external references."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    .end local v1    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .end local v2    # "comp":Landroid/content/ComponentName;
    .end local v3    # "localCpr":Lcom/android/server/am/ContentProviderRecord;
    :goto_98
    monitor-exit v0
    :try_end_99
    .catchall {:try_start_30 .. :try_end_99} :catchall_29

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 916
    return-void

    .line 915
    :goto_9d
    :try_start_9d
    monitor-exit v0
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_29

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method removeDyingProviderLocked(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ContentProviderRecord;Z)Z
    .registers 24
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "cpr"    # Lcom/android/server/am/ContentProviderRecord;
    .param p3, "always"    # Z

    .line 1813
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    .line 1814
    .local v4, "inLaunching":Z
    const/4 v5, 0x1

    if-eqz v4, :cond_1c

    if-nez p3, :cond_1c

    iget v0, v3, Lcom/android/server/am/ContentProviderRecord;->mRestartCount:I

    add-int/2addr v0, v5

    iput v0, v3, Lcom/android/server/am/ContentProviderRecord;->mRestartCount:I

    const/4 v6, 0x3

    if-le v0, v6, :cond_1c

    .line 1816
    const/4 v0, 0x1

    move v6, v0

    .end local p3    # "always":Z
    .local v0, "always":Z
    goto :goto_1e

    .line 1819
    .end local v0    # "always":Z
    .restart local p3    # "always":Z
    :cond_1c
    move/from16 v6, p3

    .end local p3    # "always":Z
    .local v6, "always":Z
    :goto_1e
    const/4 v7, 0x0

    if-eqz v4, :cond_23

    if-eqz v6, :cond_70

    .line 1820
    :cond_23
    monitor-enter p2

    .line 1821
    const/4 v0, 0x0

    :try_start_25
    iput-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->launchingApp:Lcom/android/server/am/ProcessRecord;

    .line 1822
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->notifyAll()V

    .line 1823
    invoke-virtual {v3, v7}, Lcom/android/server/am/ContentProviderRecord;->onProviderPublishStatusLocked(Z)V

    .line 1824
    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v8, 0x49

    invoke-virtual {v0, v8, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1826
    monitor-exit p2
    :try_end_37
    .catchall {:try_start_25 .. :try_end_37} :catchall_16d

    .line 1827
    iget v0, v3, Lcom/android/server/am/ContentProviderRecord;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 1830
    .local v0, "userId":I
    iget-object v8, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    iget-object v9, v3, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    invoke-virtual {v8, v9, v0}, Lcom/android/server/am/ProviderMap;->getProviderByClass(Landroid/content/ComponentName;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v8

    if-ne v8, v3, :cond_4e

    .line 1831
    iget-object v8, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    iget-object v9, v3, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    invoke-virtual {v8, v9, v0}, Lcom/android/server/am/ProviderMap;->removeProviderByClass(Landroid/content/ComponentName;I)V

    .line 1833
    :cond_4e
    iget-object v8, v3, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v8, v8, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    const-string v9, ";"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1834
    .local v8, "names":[Ljava/lang/String;
    const/4 v9, 0x0

    .local v9, "j":I
    :goto_59
    array-length v10, v8

    if-ge v9, v10, :cond_70

    .line 1837
    iget-object v10, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    aget-object v11, v8, v9

    invoke-virtual {v10, v11, v0}, Lcom/android/server/am/ProviderMap;->getProviderByName(Ljava/lang/String;I)Lcom/android/server/am/ContentProviderRecord;

    move-result-object v10

    if-ne v10, v3, :cond_6d

    .line 1838
    iget-object v10, v1, Lcom/android/server/am/ContentProviderHelper;->mProviderMap:Lcom/android/server/am/ProviderMap;

    aget-object v11, v8, v9

    invoke-virtual {v10, v11, v0}, Lcom/android/server/am/ProviderMap;->removeProviderByName(Ljava/lang/String;I)V

    .line 1834
    :cond_6d
    add-int/lit8 v9, v9, 0x1

    goto :goto_59

    .line 1843
    .end local v0    # "userId":I
    .end local v8    # "names":[Ljava/lang/String;
    .end local v9    # "j":I
    :cond_70
    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v5

    move v8, v0

    .local v8, "i":I
    :goto_78
    if-ltz v8, :cond_15d

    .line 1844
    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/android/server/am/ContentProviderConnection;

    .line 1845
    .local v9, "conn":Lcom/android/server/am/ContentProviderConnection;
    iget-boolean v0, v9, Lcom/android/server/am/ContentProviderConnection;->waiting:Z

    if-eqz v0, :cond_8f

    .line 1849
    if-eqz v4, :cond_8f

    if-nez v6, :cond_8f

    .line 1850
    move/from16 p3, v6

    goto/16 :goto_155

    .line 1853
    :cond_8f
    iget-object v10, v9, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    .line 1854
    .local v10, "capp":Lcom/android/server/am/ProcessRecord;
    invoke-virtual {v10}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v11

    .line 1855
    .local v11, "thread":Landroid/app/IApplicationThread;
    iput-boolean v5, v9, Lcom/android/server/am/ContentProviderConnection;->dead:Z

    .line 1856
    invoke-virtual {v9}, Lcom/android/server/am/ContentProviderConnection;->stableCount()I

    move-result v0

    if-lez v0, :cond_f9

    .line 1857
    invoke-virtual {v10}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    .line 1858
    .local v0, "pid":I
    invoke-virtual {v10}, Lcom/android/server/am/ProcessRecord;->isPersistent()Z

    move-result v12

    if-nez v12, :cond_f6

    if-eqz v11, :cond_f6

    if-eqz v0, :cond_f6

    sget v12, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v0, v12, :cond_f6

    .line 1860
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "depends on provider "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v3, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    .line 1861
    invoke-virtual {v13}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " in dying proc "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1862
    if-eqz v2, :cond_cc

    iget-object v13, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    goto :goto_ce

    :cond_cc
    const-string v13, "??"

    :goto_ce
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " (adj "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1863
    if-eqz v2, :cond_e3

    iget-object v13, v2, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v13}, Lcom/android/server/am/ProcessStateRecord;->getSetAdj()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_e5

    :cond_e3
    const-string v13, "??"

    :goto_e5
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, ")"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1860
    const/16 v13, 0xc

    invoke-virtual {v10, v12, v13, v7, v5}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    .line 1868
    .end local v0    # "pid":I
    :cond_f6
    move/from16 p3, v6

    goto :goto_155

    :cond_f9
    if-eqz v11, :cond_153

    iget-object v0, v9, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v0, v0, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;

    if-eqz v0, :cond_153

    .line 1870
    :try_start_101
    iget-object v0, v9, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v0, v0, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;

    invoke-interface {v0}, Landroid/content/IContentProvider;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v11, v0}, Landroid/app/IApplicationThread;->unstableProviderDied(Landroid/os/IBinder;)V
    :try_end_10c
    .catch Landroid/os/RemoteException; {:try_start_101 .. :try_end_10c} :catch_10d

    .line 1872
    goto :goto_10e

    .line 1871
    :catch_10d
    move-exception v0

    .line 1875
    :goto_10e
    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1876
    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    if-eqz v0, :cond_128

    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    invoke-direct {v1, v0}, Lcom/android/server/am/ContentProviderHelper;->hasProviderConnectionLocked(Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    if-nez v0, :cond_128

    .line 1877
    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mProfile:Lcom/android/server/am/ProcessProfileRecord;

    const/16 v12, 0x40

    invoke-virtual {v0, v12}, Lcom/android/server/am/ProcessProfileRecord;->clearHostingComponentType(I)V

    .line 1879
    :cond_128
    iget-object v0, v9, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mProviders:Lcom/android/server/am/ProcessProviderRecord;

    invoke-virtual {v0, v9}, Lcom/android/server/am/ProcessProviderRecord;->removeProviderConnection(Lcom/android/server/am/ContentProviderConnection;)Z

    move-result v0

    if-eqz v0, :cond_150

    .line 1880
    iget-object v12, v1, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v13, v10, Lcom/android/server/am/ProcessRecord;->uid:I

    iget-object v14, v10, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v15, v3, Lcom/android/server/am/ContentProviderRecord;->uid:I

    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->appInfo:Landroid/content/pm/ApplicationInfo;

    move/from16 p3, v6

    .end local v6    # "always":Z
    .restart local p3    # "always":Z
    iget-wide v5, v0, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    iget-object v0, v3, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    iget-object v7, v3, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v7, v7, Landroid/content/pm/ProviderInfo;->processName:Ljava/lang/String;

    move-wide/from16 v16, v5

    move-object/from16 v18, v0

    move-object/from16 v19, v7

    invoke-virtual/range {v12 .. v19}, Lcom/android/server/am/ActivityManagerService;->stopAssociationLocked(ILjava/lang/String;IJLandroid/content/ComponentName;Ljava/lang/String;)V

    goto :goto_155

    .line 1879
    .end local p3    # "always":Z
    .restart local v6    # "always":Z
    :cond_150
    move/from16 p3, v6

    .end local v6    # "always":Z
    .restart local p3    # "always":Z
    goto :goto_155

    .line 1868
    .end local p3    # "always":Z
    .restart local v6    # "always":Z
    :cond_153
    move/from16 p3, v6

    .line 1843
    .end local v6    # "always":Z
    .end local v9    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v10    # "capp":Lcom/android/server/am/ProcessRecord;
    .end local v11    # "thread":Landroid/app/IApplicationThread;
    .restart local p3    # "always":Z
    :goto_155
    add-int/lit8 v8, v8, -0x1

    move/from16 v6, p3

    const/4 v5, 0x1

    const/4 v7, 0x0

    goto/16 :goto_78

    .end local p3    # "always":Z
    .restart local v6    # "always":Z
    :cond_15d
    move/from16 p3, v6

    .line 1886
    .end local v6    # "always":Z
    .end local v8    # "i":I
    .restart local p3    # "always":Z
    if-eqz v4, :cond_16c

    if-eqz p3, :cond_16c

    .line 1887
    iget-object v0, v1, Lcom/android/server/am/ContentProviderHelper;->mLaunchingProviders:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1888
    const/4 v5, 0x0

    iput v5, v3, Lcom/android/server/am/ContentProviderRecord;->mRestartCount:I

    .line 1889
    const/4 v4, 0x0

    .line 1891
    :cond_16c
    return v4

    .line 1826
    .end local p3    # "always":Z
    .restart local v6    # "always":Z
    :catchall_16d
    move-exception v0

    move/from16 p3, v6

    .end local v6    # "always":Z
    .restart local p3    # "always":Z
    :goto_170
    :try_start_170
    monitor-exit p2
    :try_end_171
    .catchall {:try_start_170 .. :try_end_171} :catchall_172

    throw v0

    :catchall_172
    move-exception v0

    goto :goto_170
.end method

.method unstableProviderDied(Landroid/os/IBinder;)V
    .registers 12
    .param p1, "connection"    # Landroid/os/IBinder;

    .line 945
    :try_start_0
    move-object v0, p1

    check-cast v0, Lcom/android/server/am/ContentProviderConnection;
    :try_end_3
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_3} :catch_10e

    .line 950
    .local v0, "conn":Lcom/android/server/am/ContentProviderConnection;
    nop

    .line 951
    if-eqz v0, :cond_106

    .line 955
    const-string/jumbo v1, "unstableProviderDied: "

    .line 957
    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    if-eqz v2, :cond_1a

    .line 958
    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->info:Landroid/content/pm/ProviderInfo;

    iget-object v2, v2, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    goto :goto_1c

    :cond_1a
    const-string v2, ""

    .line 955
    :goto_1c
    const-wide/16 v3, 0x40

    invoke-static {v3, v4, v1, v2}, Lcom/android/server/am/ActivityManagerService;->traceBegin(JLjava/lang/String;Ljava/lang/String;)V

    .line 963
    :try_start_21
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_7b

    .line 964
    :try_start_27
    iget-object v2, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v2, v2, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;

    .line 965
    .local v2, "provider":Landroid/content/IContentProvider;
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_fc

    :try_start_2c
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_7b

    .line 967
    if-nez v2, :cond_35

    .line 1008
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 969
    return-void

    .line 973
    :cond_35
    :try_start_35
    invoke-interface {v2}, Landroid/content/IContentProvider;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v1}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-eqz v1, :cond_7e

    .line 975
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1
    :try_end_45
    .catchall {:try_start_35 .. :try_end_45} :catchall_7b

    .line 976
    :try_start_45
    const-string v5, "ContentProviderHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "unstableProviderDied: caller "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " says "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " died, but we don\'t agree"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    monitor-exit v1
    :try_end_6e
    .catchall {:try_start_45 .. :try_end_6e} :catchall_75

    .line 1008
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 978
    return-void

    .line 979
    :catchall_75
    move-exception v5

    :try_start_76
    monitor-exit v1
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_75

    :try_start_77
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    throw v5

    .line 1008
    .end local v2    # "provider":Landroid/content/IContentProvider;
    .restart local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    :catchall_7b
    move-exception v1

    goto/16 :goto_102

    .line 983
    .restart local v2    # "provider":Landroid/content/IContentProvider;
    :cond_7e
    iget-object v1, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1
    :try_end_84
    .catchall {:try_start_77 .. :try_end_84} :catchall_7b

    .line 984
    :try_start_84
    iget-object v5, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v5, v5, Lcom/android/server/am/ContentProviderRecord;->provider:Landroid/content/IContentProvider;

    if-eq v5, v2, :cond_94

    .line 986
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_92

    .line 1008
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 986
    return-void

    .line 1006
    :catchall_92
    move-exception v5

    goto :goto_f7

    .line 989
    :cond_94
    :try_start_94
    iget-object v5, v0, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v5, v5, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    .line 990
    .local v5, "proc":Lcom/android/server/am/ProcessRecord;
    if-eqz v5, :cond_a0

    invoke-virtual {v5}, Lcom/android/server/am/ProcessRecord;->getThread()Landroid/app/IApplicationThread;

    move-result-object v6

    if-nez v6, :cond_a1

    :cond_a0
    goto :goto_ef

    .line 997
    :cond_a1
    iget-object v6, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string v7, "ContentProviderHelper"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Process "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v5, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " (pid "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 998
    invoke-virtual {v5}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ") early provider death"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v5, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v9, v9, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 997
    invoke-virtual {v6, v7, v8, v9}, Lcom/android/server/am/ActivityManagerService;->reportUidInfoMessageLocked(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1000
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6
    :try_end_d4
    .catchall {:try_start_94 .. :try_end_d4} :catchall_92

    .line 1002
    .local v6, "token":J
    :try_start_d4
    iget-object v8, p0, Lcom/android/server/am/ContentProviderHelper;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string/jumbo v9, "unstable content provider"

    invoke-virtual {v8, v5, v9}, Lcom/android/server/am/ActivityManagerService;->appDiedLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;)V
    :try_end_dc
    .catchall {:try_start_d4 .. :try_end_dc} :catchall_e9

    .line 1004
    :try_start_dc
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1005
    nop

    .line 1006
    .end local v5    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "token":J
    monitor-exit v1
    :try_end_e1
    .catchall {:try_start_dc .. :try_end_e1} :catchall_92

    :try_start_e1
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_7b

    .line 1008
    .end local v2    # "provider":Landroid/content/IContentProvider;
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1009
    nop

    .line 1010
    return-void

    .line 1004
    .restart local v2    # "provider":Landroid/content/IContentProvider;
    .restart local v5    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "token":J
    :catchall_e9
    move-exception v8

    :try_start_ea
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1005
    nop

    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v2    # "provider":Landroid/content/IContentProvider;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    throw v8

    .line 992
    .end local v6    # "token":J
    .restart local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v2    # "provider":Landroid/content/IContentProvider;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    :goto_ef
    monitor-exit v1
    :try_end_f0
    .catchall {:try_start_ea .. :try_end_f0} :catchall_92

    .line 1008
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 992
    return-void

    .line 1006
    .end local v5    # "proc":Lcom/android/server/am/ProcessRecord;
    :goto_f7
    :try_start_f7
    monitor-exit v1
    :try_end_f8
    .catchall {:try_start_f7 .. :try_end_f8} :catchall_92

    :try_start_f8
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    throw v5
    :try_end_fc
    .catchall {:try_start_f8 .. :try_end_fc} :catchall_7b

    .line 965
    .end local v2    # "provider":Landroid/content/IContentProvider;
    .restart local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    :catchall_fc
    move-exception v2

    :try_start_fd
    monitor-exit v1
    :try_end_fe
    .catchall {:try_start_fd .. :try_end_fe} :catchall_fc

    :try_start_fe
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .end local p1    # "connection":Landroid/os/IBinder;
    throw v2
    :try_end_102
    .catchall {:try_start_fe .. :try_end_102} :catchall_7b

    .line 1008
    .restart local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local p0    # "this":Lcom/android/server/am/ContentProviderHelper;
    .restart local p1    # "connection":Landroid/os/IBinder;
    :goto_102
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1009
    throw v1

    .line 952
    :cond_106
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "connection is null"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 946
    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    :catch_10e
    move-exception v0

    .line 947
    .local v0, "e":Ljava/lang/ClassCastException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "refContentProvider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " not a ContentProviderConnection"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 948
    .local v1, "msg":Ljava/lang/String;
    const-string v2, "ContentProviderHelper"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
