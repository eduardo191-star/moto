.class public final Lcom/android/server/pm/BroadcastHelper;
.super Ljava/lang/Object;
.source "BroadcastHelper.java"


# static fields
.field private static final DEBUG_BROADCASTS:Z = false

.field private static final INSTANT_APP_BROADCAST_PERMISSION:[Ljava/lang/String;

.field private static sPmsExt:Lcom/mediatek/server/pm/PmsExt;


# instance fields
.field private final mAmInternal:Landroid/app/ActivityManagerInternal;

.field private final mAppsFilter:Lcom/android/server/pm/AppsFilterSnapshot;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

.field private final mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

.field private final mUmInternal:Lcom/android/server/pm/UserManagerInternal;


# direct methods
.method public static synthetic $r8$lambda$-FcZtZ1vkHinM4FFfvgPTXyIfDo(Lcom/android/server/pm/BroadcastHelper;Landroid/os/Bundle;ILcom/android/server/pm/Computer;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendDistractingPackagesChanged$10(Landroid/os/Bundle;ILcom/android/server/pm/Computer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5Cc3kpoEpveO0Y_u_LVqvOV2ILo(Lcom/android/server/pm/BroadcastHelper;ZI[Ljava/lang/String;Lcom/android/server/pm/Computer;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendMyPackageSuspendedOrUnsuspended$8(ZI[Ljava/lang/String;Lcom/android/server/pm/Computer;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IbxU0Ljq0v_pVURGEv6C7qaFdM0(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;[I[ILandroid/util/SparseArray;)V
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendPackageChangedBroadcast$4(Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;[I[ILandroid/util/SparseArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LaHdmMUvJ9UawhmO5eyjF4t1D68(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;I[I[IZILandroid/util/SparseArray;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendPackageAddedForNewUsers$2(Ljava/lang/String;I[I[IZILandroid/util/SparseArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Oug9dEN74-YzL_S_zLOLodG8ONM(Lcom/android/server/pm/BroadcastHelper;[ILjava/lang/String;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendPackageAddedForNewUsers$3([ILjava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$Q_srMC1rfTX600KCdTzGPNOQPhk(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendDistractingPackagesChanged$9(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RViQUaTBQc-t6U0AUJJzXitLQ5A(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendPackagesSuspendedOrUnsuspendedForUser$6(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$clcBGnQt-06kKHBsgiJHusWsyNs(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendPackageBroadcastAndNotify$5(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i8o0iZdBhpYueYoVdN3iTtpw0PY(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;Landroid/os/Bundle;ILjava/util/function/BiFunction;Landroid/os/Bundle;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendPackagesSuspendedOrUnsuspendedForUser$7(Ljava/lang/String;Landroid/os/Bundle;ILjava/util/function/BiFunction;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nOHrbCKi_oIEn_MfbAgPLe4KPbA(I)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendPreferredActivityChangedBroadcast$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$sustywsxw3Wmx2HdmqnNCXncVc0(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/BroadcastHelper;->lambda$sendResourcesChangedBroadcast$0(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 91
    const-string v0, "android.permission.ACCESS_INSTANT_APPS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/BroadcastHelper;->INSTANT_APP_BROADCAST_PERMISSION:[Ljava/lang/String;

    .line 105
    invoke-static {}, Lcom/mediatek/server/MtkSystemServiceFactory;->getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/server/MtkSystemServiceFactory;->makePmsExt()Lcom/mediatek/server/pm/PmsExt;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/BroadcastHelper;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    return-void
.end method

.method constructor <init>(Lcom/android/server/pm/PackageManagerServiceInjector;)V
    .registers 3
    .param p1, "injector"    # Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    nop

    .line 103
    invoke-static {}, Lcom/mediatek/server/MtkSystemServiceFactory;->getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/server/MtkSystemServiceFactory;->makePowerHalManager()Lcom/mediatek/server/powerhal/PowerHalManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    .line 107
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mUmInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 108
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getActivityManagerInternal()Landroid/app/ActivityManagerInternal;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mAmInternal:Landroid/app/ActivityManagerInternal;

    .line 109
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    .line 110
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    .line 111
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPackageMonitorCallbackHelper()Lcom/android/server/pm/PackageMonitorCallbackHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    .line 112
    invoke-virtual {p1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getAppsFilter()Lcom/android/server/pm/AppsFilterImpl;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mAppsFilter:Lcom/android/server/pm/AppsFilterSnapshot;

    .line 113
    return-void
.end method

.method private broadcastIntent(Landroid/content/Intent;Landroid/content/IIntentReceiver;ZILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V
    .registers 19
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p3, "isInstantApp"    # Z
    .param p4, "userId"    # I
    .param p5    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6    # Ljava/util/function/BiFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "bOptions"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Landroid/content/IIntentReceiver;",
            "ZI",
            "Landroid/util/SparseArray<",
            "[I>;",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 212
    .local p5, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .local p6, "filterExtrasForReceiver":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    move-object/from16 v0, p5

    const/4 v1, 0x0

    if-eqz p3, :cond_9

    sget-object v2, Lcom/android/server/pm/BroadcastHelper;->INSTANT_APP_BROADCAST_PERMISSION:[Ljava/lang/String;

    move-object v6, v2

    goto :goto_a

    :cond_9
    move-object v6, v1

    .line 220
    .local v6, "requiredPermissions":[Ljava/lang/String;
    :goto_a
    move-object v2, p0

    iget-object v3, v2, Lcom/android/server/pm/BroadcastHelper;->mAmInternal:Landroid/app/ActivityManagerInternal;

    .line 222
    if-nez v0, :cond_12

    move-object v8, v1

    move v1, p4

    goto :goto_1a

    :cond_12
    move v1, p4

    invoke-virtual {v0, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    move-object v8, v4

    .line 220
    :goto_1a
    move-object v4, p1

    move-object v5, p2

    move v7, p4

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    invoke-virtual/range {v3 .. v10}, Landroid/app/ActivityManagerInternal;->broadcastIntentWithCallback(Landroid/content/Intent;Landroid/content/IIntentReceiver;[Ljava/lang/String;I[ILjava/util/function/BiFunction;Landroid/os/Bundle;)I

    .line 224
    return-void
.end method

.method private doSendBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[IZLandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V
    .registers 30
    .param p1, "action"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "extras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "flags"    # I
    .param p5, "targetPkg"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "userIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "isInstantApp"    # Z
    .param p9    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p10    # Ljava/util/function/BiFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p11, "bOptions"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "I",
            "Ljava/lang/String;",
            "Landroid/content/IIntentReceiver;",
            "[IZ",
            "Landroid/util/SparseArray<",
            "[I>;",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 180
    .local p9, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .local p10, "filterExtrasForReceiver":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    move-object/from16 v3, p7

    move-object/from16 v12, p9

    array-length v13, v3

    const/4 v4, 0x0

    move v14, v4

    :goto_d
    if-ge v14, v13, :cond_84

    aget v15, v3, v14

    .line 181
    .local v15, "userId":I
    new-instance v4, Landroid/content/Intent;

    .line 182
    const/4 v5, 0x0

    if-eqz v0, :cond_1d

    const-string/jumbo v6, "package"

    invoke-static {v6, v0, v5}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    :cond_1d
    move-object/from16 v11, p1

    invoke-direct {v4, v11, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    move-object v10, v4

    .line 183
    .local v10, "intent":Landroid/content/Intent;
    if-eqz v1, :cond_28

    .line 184
    invoke-virtual {v10, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 186
    :cond_28
    if-eqz v2, :cond_2d

    .line 187
    invoke-virtual {v10, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 190
    :cond_2d
    const/4 v4, -0x1

    const-string v5, "android.intent.extra.UID"

    invoke-virtual {v10, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 191
    .local v4, "uid":I
    if-ltz v4, :cond_4a

    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v6

    if-eq v6, v15, :cond_4a

    .line 192
    invoke-static {v4}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v6

    invoke-static {v15, v6}, Landroid/os/UserHandle;->getUid(II)I

    move-result v4

    .line 193
    invoke-virtual {v10, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move/from16 v16, v4

    goto :goto_4c

    .line 195
    :cond_4a
    move/from16 v16, v4

    .end local v4    # "uid":I
    .local v16, "uid":I
    :goto_4c
    if-eqz v12, :cond_62

    const-string v4, "android"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_62

    .line 196
    nop

    .line 197
    invoke-virtual {v12, v15}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 196
    const-string v5, "android.intent.extra.VISIBILITY_ALLOW_LIST"

    invoke-virtual {v10, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 199
    :cond_62
    const-string v4, "android.intent.extra.user_handle"

    invoke-virtual {v10, v4, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 200
    const/high16 v4, 0x4000000

    or-int v4, p4, v4

    invoke-virtual {v10, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 201
    move-object/from16 v4, p0

    move-object v5, v10

    move-object/from16 v6, p6

    move/from16 v7, p8

    move v8, v15

    move-object/from16 v9, p9

    move-object/from16 v17, v10

    .end local v10    # "intent":Landroid/content/Intent;
    .local v17, "intent":Landroid/content/Intent;
    move-object/from16 v10, p10

    move-object/from16 v11, p11

    invoke-direct/range {v4 .. v11}, Lcom/android/server/pm/BroadcastHelper;->broadcastIntent(Landroid/content/Intent;Landroid/content/IIntentReceiver;ZILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 180
    .end local v15    # "userId":I
    .end local v16    # "uid":I
    .end local v17    # "intent":Landroid/content/Intent;
    add-int/lit8 v14, v14, 0x1

    goto :goto_d

    .line 204
    :cond_84
    return-void
.end method

.method private static filterExtrasChangedPackageList(Lcom/android/server/pm/Computer;ILandroid/os/Bundle;)Landroid/os/Bundle;
    .registers 11
    .param p0, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "callingUid"    # I
    .param p2, "extras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 761
    invoke-static {p1}, Landroid/os/UserHandle;->isCore(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 763
    return-object p2

    .line 765
    :cond_7
    const-string v0, "android.intent.extra.changed_package_list"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 766
    .local v1, "pkgs":[Ljava/lang/String;
    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 767
    return-object p2

    .line 769
    :cond_14
    nop

    .line 770
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    .line 769
    const-string v3, "android.intent.extra.user_handle"

    invoke-virtual {p2, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 771
    .local v2, "userId":I
    const-string v3, "android.intent.extra.changed_uid_list"

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    .line 772
    .local v4, "uids":[I
    nop

    .line 773
    invoke-static {p0, v1, v4, p1, v2}, Lcom/android/server/pm/BroadcastHelper;->filterPackages(Lcom/android/server/pm/Computer;[Ljava/lang/String;[III)Landroid/util/Pair;

    move-result-object v5

    .line 774
    .local v5, "filteredPkgs":Landroid/util/Pair;, "Landroid/util/Pair<[Ljava/lang/String;[I>;"
    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, [Ljava/lang/String;

    invoke-static {v6}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_36

    .line 776
    const/4 v0, 0x0

    return-object v0

    .line 778
    :cond_36
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6, p2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 779
    .local v6, "filteredExtras":Landroid/os/Bundle;
    iget-object v7, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, [Ljava/lang/String;

    invoke-virtual {v6, v0, v7}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 780
    iget-object v0, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, [I

    invoke-virtual {v6, v3, v0}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 781
    return-object v6
.end method

.method private static filterPackages(Lcom/android/server/pm/Computer;[Ljava/lang/String;[III)Landroid/util/Pair;
    .registers 13
    .param p0, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "pkgs"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uids"    # [I
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "callingUid"    # I
    .param p4, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "[",
            "Ljava/lang/String;",
            "[III)",
            "Landroid/util/Pair<",
            "[",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation

    .line 797
    array-length v0, p1

    .line 798
    .local v0, "pkgSize":I
    invoke-static {p2}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v1

    if-nez v1, :cond_9

    array-length v1, p2

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    .line 800
    .local v1, "uidSize":I
    :goto_a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 801
    .local v2, "pkgList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v3, 0x0

    if-lez v1, :cond_18

    new-instance v4, Landroid/util/IntArray;

    invoke-direct {v4, v1}, Landroid/util/IntArray;-><init>(I)V

    goto :goto_19

    :cond_18
    move-object v4, v3

    .line 802
    .local v4, "uidList":Landroid/util/IntArray;
    :goto_19
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1a
    if-ge v5, v0, :cond_39

    .line 803
    aget-object v6, p1, v5

    .line 804
    .local v6, "packageName":Ljava/lang/String;
    nop

    .line 805
    invoke-interface {p0, v6}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v7

    .line 804
    invoke-interface {p0, v7, p3, p4}, Lcom/android/server/pm/Computer;->shouldFilterApplication(Lcom/android/server/pm/pkg/PackageStateInternal;II)Z

    move-result v7

    if-eqz v7, :cond_2a

    .line 806
    goto :goto_36

    .line 808
    :cond_2a
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 809
    if-eqz v4, :cond_36

    if-ge v5, v1, :cond_36

    .line 810
    aget v7, p2, v5

    invoke-virtual {v4, v7}, Landroid/util/IntArray;->add(I)V

    .line 802
    .end local v6    # "packageName":Ljava/lang/String;
    :cond_36
    :goto_36
    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    :cond_39
    nop

    .line 813
    .end local v5    # "i":I
    new-instance v5, Landroid/util/Pair;

    .line 814
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_4f

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    goto :goto_50

    :cond_4f
    move-object v6, v3

    .line 815
    :goto_50
    if-eqz v4, :cond_5c

    invoke-virtual {v4}, Landroid/util/IntArray;->size()I

    move-result v7

    if-lez v7, :cond_5c

    invoke-virtual {v4}, Landroid/util/IntArray;->toArray()[I

    move-result-object v3

    :cond_5c
    invoke-direct {v5, v6, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 813
    return-object v5
.end method

.method private getTemporaryAppAllowlistBroadcastOptions(I)Landroid/app/BroadcastOptions;
    .registers 11
    .param p1, "reasonCode"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 296
    const-wide/16 v0, 0x2710

    .line 297
    .local v0, "duration":J
    iget-object v2, p0, Lcom/android/server/pm/BroadcastHelper;->mAmInternal:Landroid/app/ActivityManagerInternal;

    if-eqz v2, :cond_c

    .line 298
    iget-object v2, p0, Lcom/android/server/pm/BroadcastHelper;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v2}, Landroid/app/ActivityManagerInternal;->getBootTimeTempAllowListDuration()J

    move-result-wide v0

    .line 300
    :cond_c
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v8

    .line 301
    .local v8, "bOptions":Landroid/app/BroadcastOptions;
    const/4 v5, 0x0

    const-string v7, ""

    move-object v2, v8

    move-wide v3, v0

    move v6, p1

    invoke-virtual/range {v2 .. v7}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 304
    return-object v8
.end method

.method private getTemporaryBroadcastOptionsForSystemPackageUpdate(I)Landroid/app/BroadcastOptions;
    .registers 11
    .param p1, "reasonCode"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "AndroidFrameworkRequiresPermission"
        }
    .end annotation

    .line 921
    const-wide/16 v0, 0x2710

    .line 922
    .local v0, "duration":J
    iget-object v2, p0, Lcom/android/server/pm/BroadcastHelper;->mAmInternal:Landroid/app/ActivityManagerInternal;

    if-eqz v2, :cond_c

    .line 923
    iget-object v2, p0, Lcom/android/server/pm/BroadcastHelper;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v2}, Landroid/app/ActivityManagerInternal;->getBootTimeTempAllowListDuration()J

    move-result-wide v0

    .line 925
    :cond_c
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v8

    .line 926
    .local v8, "bOptions":Landroid/app/BroadcastOptions;
    const/4 v5, 0x0

    const-string v7, ""

    move-object v2, v8

    move-wide v3, v0

    move v6, p1

    invoke-virtual/range {v2 .. v7}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 929
    return-object v8
.end method

.method private static isPrivacySafetyLabelChangeNotificationsEnabled(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 786
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 787
    .local v0, "packageManager":Landroid/content/pm/PackageManager;
    const-string/jumbo v1, "privacy"

    const-string/jumbo v2, "safety_label_change_notifications_enabled"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    nop

    if-eqz v1, :cond_2d

    .line 789
    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_2d

    .line 790
    const-string v1, "android.software.leanback"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_2d

    .line 791
    const-string v1, "android.hardware.type.watch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v3, 0x0

    .line 787
    :goto_2e
    return v3
.end method

.method private synthetic lambda$sendDistractingPackagesChanged$10(Landroid/os/Bundle;ILcom/android/server/pm/Computer;)V
    .registers 16
    .param p1, "extras"    # Landroid/os/Bundle;
    .param p2, "userId"    # I
    .param p3, "snapshot"    # Lcom/android/server/pm/Computer;

    .line 1099
    filled-new-array {p2}, [I

    move-result-object v7

    new-instance v10, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda0;

    invoke-direct {v10, p3}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/Computer;)V

    const/4 v11, 0x0

    const-string v1, "android.intent.action.DISTRACTING_PACKAGES_CHANGED"

    const/4 v2, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v3, p1

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    return-void
.end method

.method private static synthetic lambda$sendDistractingPackagesChanged$9(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4
    .param p0, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p1, "callingUid"    # Ljava/lang/Integer;
    .param p2, "intentExtras"    # Landroid/os/Bundle;

    .line 1104
    nop

    .line 1105
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1104
    invoke-static {p0, v0, p2}, Lcom/android/server/pm/BroadcastHelper;->filterExtrasChangedPackageList(Lcom/android/server/pm/Computer;ILandroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$sendMyPackageSuspendedOrUnsuspended$8(ZI[Ljava/lang/String;Lcom/android/server/pm/Computer;Ljava/lang/String;)V
    .registers 28
    .param p1, "suspended"    # Z
    .param p2, "userId"    # I
    .param p3, "affectedPackages"    # [Ljava/lang/String;
    .param p4, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p5, "action"    # Ljava/lang/String;

    .line 1056
    move-object/from16 v0, p3

    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v1

    .line 1057
    .local v1, "am":Landroid/app/IActivityManager;
    if-nez v1, :cond_2b

    .line 1058
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IActivityManager null. Cannot send MY_PACKAGE_ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1059
    if-eqz p1, :cond_17

    const-string v3, ""

    goto :goto_19

    :cond_17
    const-string v3, "UN"

    :goto_19
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "SUSPENDED broadcasts"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1058
    const-string v3, "PackageManager"

    invoke-static {v3, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1060
    return-void

    .line 1062
    :cond_2b
    filled-new-array/range {p2 .. p2}, [I

    move-result-object v11

    .line 1063
    .local v11, "targetUserIds":[I
    array-length v2, v0

    const/4 v3, 0x0

    :goto_31
    if-ge v3, v2, :cond_80

    aget-object v15, v0, v3

    .line 1064
    .local v15, "packageName":Ljava/lang/String;
    if-eqz p1, :cond_42

    .line 1065
    const/16 v4, 0x3e8

    move/from16 v14, p2

    move-object/from16 v13, p4

    invoke-static {v13, v15, v14, v4}, Lcom/android/server/pm/SuspendPackageHelper;->getSuspendedPackageAppExtras(Lcom/android/server/pm/Computer;Ljava/lang/String;II)Landroid/os/Bundle;

    move-result-object v4

    goto :goto_47

    .line 1067
    :cond_42
    move/from16 v14, p2

    move-object/from16 v13, p4

    const/4 v4, 0x0

    :goto_47
    move-object v12, v4

    .line 1069
    .local v12, "appExtras":Landroid/os/Bundle;
    if-eqz v12, :cond_58

    .line 1070
    new-instance v4, Landroid/os/Bundle;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/os/Bundle;-><init>(I)V

    .line 1071
    .local v4, "intentExtras":Landroid/os/Bundle;
    const-string v5, "android.intent.extra.SUSPENDED_PACKAGE_EXTRAS"

    invoke-virtual {v4, v5, v12}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    move-object/from16 v16, v4

    goto :goto_5b

    .line 1073
    .end local v4    # "intentExtras":Landroid/os/Bundle;
    :cond_58
    const/4 v4, 0x0

    move-object/from16 v16, v4

    .line 1075
    .local v16, "intentExtras":Landroid/os/Bundle;
    :goto_5b
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v6, 0x0

    const/high16 v8, 0x1000000

    const/4 v10, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v4, p0

    move-object/from16 v5, p5

    move-object/from16 v7, v16

    move-object v9, v15

    move-object/from16 v21, v12

    .end local v12    # "appExtras":Landroid/os/Bundle;
    .local v21, "appExtras":Landroid/os/Bundle;
    move/from16 v12, v19

    move-object/from16 v13, v20

    move-object/from16 v14, v17

    move-object/from16 v17, v15

    .end local v15    # "packageName":Ljava/lang/String;
    .local v17, "packageName":Ljava/lang/String;
    move-object/from16 v15, v18

    invoke-direct/range {v4 .. v15}, Lcom/android/server/pm/BroadcastHelper;->doSendBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[IZLandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 1063
    .end local v16    # "intentExtras":Landroid/os/Bundle;
    .end local v17    # "packageName":Ljava/lang/String;
    .end local v21    # "appExtras":Landroid/os/Bundle;
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    .line 1079
    :cond_80
    return-void
.end method

.method private synthetic lambda$sendPackageAddedForNewUsers$2(Ljava/lang/String;I[I[IZILandroid/util/SparseArray;)V
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "appId"    # I
    .param p3, "userIds"    # [I
    .param p4, "instantUserIds"    # [I
    .param p5, "isArchived"    # Z
    .param p6, "dataLoaderType"    # I
    .param p7, "broadcastAllowList"    # Landroid/util/SparseArray;

    .line 671
    invoke-direct/range {p0 .. p7}, Lcom/android/server/pm/BroadcastHelper;->sendPackageAddedForNewUsers(Ljava/lang/String;I[I[IZILandroid/util/SparseArray;)V

    return-void
.end method

.method private synthetic lambda$sendPackageAddedForNewUsers$3([ILjava/lang/String;Z)V
    .registers 7
    .param p1, "userIds"    # [I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "includeStopped"    # Z

    .line 677
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_c

    aget v2, p1, v1

    .line 678
    .local v2, "userId":I
    invoke-direct {p0, p2, p3, v2}, Lcom/android/server/pm/BroadcastHelper;->sendBootCompletedBroadcastToSystemApp(Ljava/lang/String;ZI)V

    .line 677
    .end local v2    # "userId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 681
    :cond_c
    return-void
.end method

.method private synthetic lambda$sendPackageBroadcastAndNotify$5(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V
    .registers 23
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;
    .param p4, "flags"    # I
    .param p5, "targetPkg"    # Ljava/lang/String;
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p7, "userIds"    # [I
    .param p8, "instantUserIds"    # [I
    .param p9, "broadcastAllowList"    # Landroid/util/SparseArray;
    .param p10, "bOptions"    # Landroid/os/Bundle;

    .line 870
    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v11, p10

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic lambda$sendPackageChangedBroadcast$4(Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;[I[ILandroid/util/SparseArray;)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "dontKillApp"    # Z
    .param p3, "componentNames"    # Ljava/util/ArrayList;
    .param p4, "packageUid"    # I
    .param p5, "reason"    # Ljava/lang/String;
    .param p6, "userIds"    # [I
    .param p7, "instantUserIds"    # [I
    .param p8, "broadcastAllowList"    # Landroid/util/SparseArray;

    .line 851
    invoke-direct/range {p0 .. p8}, Lcom/android/server/pm/BroadcastHelper;->sendPackageChangedBroadcast(Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;[I[ILandroid/util/SparseArray;)V

    return-void
.end method

.method private static synthetic lambda$sendPackagesSuspendedOrUnsuspendedForUser$6(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4
    .param p0, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p1, "callingUid"    # Ljava/lang/Integer;
    .param p2, "intentExtras"    # Landroid/os/Bundle;

    .line 1037
    nop

    .line 1038
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1037
    invoke-static {p0, v0, p2}, Lcom/android/server/pm/BroadcastHelper;->filterExtrasChangedPackageList(Lcom/android/server/pm/Computer;ILandroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$sendPackagesSuspendedOrUnsuspendedForUser$7(Ljava/lang/String;Landroid/os/Bundle;ILjava/util/function/BiFunction;Landroid/os/Bundle;)V
    .registers 18
    .param p1, "intent"    # Ljava/lang/String;
    .param p2, "extras"    # Landroid/os/Bundle;
    .param p3, "userId"    # I
    .param p4, "filterExtrasForReceiver"    # Ljava/util/function/BiFunction;
    .param p5, "options"    # Landroid/os/Bundle;

    .line 1039
    filled-new-array {p3}, [I

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/high16 v4, 0x50000000

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    return-void
.end method

.method private static synthetic lambda$sendPreferredActivityChangedBroadcast$1(I)V
    .registers 21
    .param p0, "userId"    # I

    .line 415
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v18

    .line 416
    .local v18, "am":Landroid/app/IActivityManager;
    if-nez v18, :cond_7

    .line 417
    return-void

    .line 420
    :cond_7
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 421
    .local v4, "intent":Landroid/content/Intent;
    const-string v0, "android.intent.extra.user_handle"

    move/from16 v1, p0

    invoke-virtual {v4, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 422
    const/high16 v0, 0x4000000

    invoke-virtual {v4, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 424
    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, -0x1

    const/4 v14, 0x0

    move-object/from16 v1, v18

    move-object/from16 v19, v4

    .end local v4    # "intent":Landroid/content/Intent;
    .local v19, "intent":Landroid/content/Intent;
    move/from16 v17, p0

    :try_start_30
    invoke-interface/range {v1 .. v17}, Landroid/app/IActivityManager;->broadcastIntentWithFeature(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILandroid/os/Bundle;ZZI)I
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_33} :catch_34

    .line 428
    goto :goto_35

    .line 427
    :catch_34
    move-exception v0

    .line 429
    :goto_35
    return-void
.end method

.method private static synthetic lambda$sendResourcesChangedBroadcast$0(Lcom/android/server/pm/Computer;Ljava/lang/Integer;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4
    .param p0, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p1, "callingUid"    # Ljava/lang/Integer;
    .param p2, "intentExtras"    # Landroid/os/Bundle;

    .line 245
    nop

    .line 246
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 245
    invoke-static {p0, v0, p2}, Lcom/android/server/pm/BroadcastHelper;->filterExtrasChangedPackageList(Lcom/android/server/pm/Computer;ILandroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method private notifyPackageMonitor(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;)V
    .registers 18
    .param p1, "action"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "extras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "userIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "instantUserIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7    # Ljava/util/function/BiFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "[I[I",
            "Landroid/util/SparseArray<",
            "[I>;",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;)V"
        }
    .end annotation

    .line 1133
    .local p6, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .local p7, "filterExtras":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    move-object v0, p0

    iget-object v1, v0, Lcom/android/server/pm/BroadcastHelper;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    iget-object v8, v0, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v9, p7

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/pm/PackageMonitorCallbackHelper;->notifyPackageMonitor(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;[I[ILandroid/util/SparseArray;Landroid/os/Handler;Ljava/util/function/BiFunction;)V

    .line 1135
    return-void
.end method

.method private notifyResourcesChanged(ZZ[Ljava/lang/String;[I)V
    .registers 11
    .param p1, "mediaStatus"    # Z
    .param p2, "replacing"    # Z
    .param p3, "pkgNames"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "uids"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1141
    iget-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    iget-object v5, p0, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/PackageMonitorCallbackHelper;->notifyResourcesChanged(ZZ[Ljava/lang/String;[ILandroid/os/Handler;)V

    .line 1143
    return-void
.end method

.method private sendBootCompletedBroadcastToSystemApp(Ljava/lang/String;ZI)V
    .registers 37
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "includeStopped"    # Z
    .param p3, "userId"    # I

    .line 259
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v6, p3

    const-string v0, "android.intent.extra.user_handle"

    iget-object v3, v1, Lcom/android/server/pm/BroadcastHelper;->mUmInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v3, v6}, Lcom/android/server/pm/UserManagerInternal;->isUserRunning(I)Z

    move-result v3

    if-nez v3, :cond_11

    .line 260
    return-void

    .line 262
    :cond_11
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v30

    .line 265
    .local v30, "am":Landroid/app/IActivityManager;
    :try_start_15
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 266
    invoke-virtual {v3, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 267
    .local v3, "lockedBcIntent":Landroid/content/Intent;
    invoke-virtual {v3, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 268
    const/16 v15, 0x20

    if-eqz p2, :cond_2f

    .line 269
    invoke-virtual {v3, v15}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_2f

    .line 289
    .end local v3    # "lockedBcIntent":Landroid/content/Intent;
    :catch_2b
    move-exception v0

    move v4, v6

    goto/16 :goto_ab

    .line 271
    .restart local v3    # "lockedBcIntent":Landroid/content/Intent;
    :cond_2f
    :goto_2f
    const-string v4, "android.permission.RECEIVE_BOOT_COMPLETED"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v12

    .line 272
    .local v12, "requiredPermissions":[Ljava/lang/String;
    const/16 v4, 0xca

    invoke-direct {v1, v4}, Lcom/android/server/pm/BroadcastHelper;->getTemporaryAppAllowlistBroadcastOptions(I)Landroid/app/BroadcastOptions;

    move-result-object v4

    move-object/from16 v31, v4

    .line 274
    .local v31, "bOptions":Landroid/app/BroadcastOptions;
    nop

    .line 276
    invoke-virtual/range {v31 .. v31}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v16
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_42} :catch_2b

    .line 274
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, -0x1

    move/from16 v15, v17

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v32, v3

    .end local v3    # "lockedBcIntent":Landroid/content/Intent;
    .local v32, "lockedBcIntent":Landroid/content/Intent;
    move-object/from16 v3, v30

    move-object/from16 v6, v32

    move/from16 v19, p3

    :try_start_5b
    invoke-interface/range {v3 .. v19}, Landroid/app/IActivityManager;->broadcastIntentWithFeature(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILandroid/os/Bundle;ZZI)I

    .line 279
    iget-object v3, v1, Lcom/android/server/pm/BroadcastHelper;->mUmInternal:Lcom/android/server/pm/UserManagerInternal;
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_5b .. :try_end_60} :catch_a8

    move/from16 v4, p3

    :try_start_62
    invoke-virtual {v3, v4}, Lcom/android/server/pm/UserManagerInternal;->isUserUnlockingOrUnlocked(I)Z

    move-result v3

    if-eqz v3, :cond_a6

    .line 280
    new-instance v3, Landroid/content/Intent;

    const-string v5, "android.intent.action.BOOT_COMPLETED"

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 281
    .local v3, "bcIntent":Landroid/content/Intent;
    invoke-virtual {v3, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 282
    if-eqz p2, :cond_80

    .line 283
    const/16 v0, 0x20

    invoke-virtual {v3, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_80

    .line 289
    .end local v3    # "bcIntent":Landroid/content/Intent;
    .end local v12    # "requiredPermissions":[Ljava/lang/String;
    .end local v31    # "bOptions":Landroid/app/BroadcastOptions;
    .end local v32    # "lockedBcIntent":Landroid/content/Intent;
    :catch_7e
    move-exception v0

    goto :goto_ab

    .line 285
    .restart local v3    # "bcIntent":Landroid/content/Intent;
    .restart local v12    # "requiredPermissions":[Ljava/lang/String;
    .restart local v31    # "bOptions":Landroid/app/BroadcastOptions;
    .restart local v32    # "lockedBcIntent":Landroid/content/Intent;
    :cond_80
    :goto_80
    nop

    .line 287
    invoke-virtual/range {v31 .. v31}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v26

    .line 285
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, -0x1

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v13, v30

    move-object/from16 v16, v3

    move-object/from16 v22, v12

    move/from16 v29, p3

    invoke-interface/range {v13 .. v29}, Landroid/app/IActivityManager;->broadcastIntentWithFeature(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILandroid/os/Bundle;ZZI)I
    :try_end_a6
    .catch Landroid/os/RemoteException; {:try_start_62 .. :try_end_a6} :catch_7e

    .line 291
    .end local v3    # "bcIntent":Landroid/content/Intent;
    .end local v12    # "requiredPermissions":[Ljava/lang/String;
    .end local v31    # "bOptions":Landroid/app/BroadcastOptions;
    .end local v32    # "lockedBcIntent":Landroid/content/Intent;
    :cond_a6
    nop

    .line 292
    return-void

    .line 289
    :catch_a8
    move-exception v0

    move/from16 v4, p3

    :goto_ab
    nop

    .line 290
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method static sendDeviceCustomizationReadyBroadcast()V
    .registers 20

    .line 340
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DEVICE_CUSTOMIZATION_READY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    .line 341
    .local v1, "intent":Landroid/content/Intent;
    const/high16 v0, 0x1000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 342
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v19

    .line 343
    .local v19, "am":Landroid/app/IActivityManager;
    const-string v0, "android.permission.RECEIVE_DEVICE_CUSTOMIZATION_READY"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v11

    .line 347
    .local v11, "requiredPermissions":[Ljava/lang/String;
    const/16 v17, 0x0

    const/16 v18, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, -0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v2, v19

    move-object v5, v1

    :try_start_2b
    invoke-interface/range {v2 .. v18}, Landroid/app/IActivityManager;->broadcastIntentWithFeature(Landroid/app/IApplicationThread;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;ILandroid/os/Bundle;ZZI)I
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_2e} :catch_30

    .line 352
    nop

    .line 353
    return-void

    .line 350
    :catch_30
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 351
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private sendPackageAddedForNewUsers(Lcom/android/server/pm/Computer;Ljava/lang/String;ZZI[I[IZI)V
    .registers 26
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "sendBootCompleted"    # Z
    .param p4, "includeStopped"    # Z
    .param p5, "appId"    # I
    .param p6, "userIds"    # [I
    .param p7, "instantUserIds"    # [I
    .param p8, "isArchived"    # Z
    .param p9, "dataLoaderType"    # I

    .line 664
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p6

    invoke-static/range {p6 .. p6}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static/range {p7 .. p7}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 665
    return-void

    .line 667
    :cond_15
    iget-object v0, v9, Lcom/android/server/pm/BroadcastHelper;->mAppsFilter:Lcom/android/server/pm/AppsFilterSnapshot;

    .line 668
    const/16 v1, 0x3e8

    invoke-interface {v10, v11, v1}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;I)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v1

    .line 669
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v2

    .line 667
    invoke-interface {v0, v10, v1, v12, v2}, Lcom/android/server/pm/AppsFilterSnapshot;->getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILandroid/util/ArrayMap;)Landroid/util/SparseArray;

    move-result-object v13

    .line 670
    .local v13, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    iget-object v14, v9, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v15, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda5;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    move-object v8, v13

    invoke-direct/range {v0 .. v8}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;I[I[IZILandroid/util/SparseArray;)V

    invoke-virtual {v14, v15}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 673
    iget-object v0, v9, Lcom/android/server/pm/BroadcastHelper;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    iget-object v8, v9, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    move-object/from16 v1, p2

    move/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    move-object v7, v13

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/pm/PackageMonitorCallbackHelper;->notifyPackageAddedForNewUsers(Ljava/lang/String;I[I[IZILandroid/util/SparseArray;Landroid/os/Handler;)V

    .line 675
    if-eqz p3, :cond_68

    invoke-static/range {p6 .. p6}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    if-nez v0, :cond_68

    .line 676
    iget-object v0, v9, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda6;

    move/from16 v2, p4

    invoke-direct {v1, v9, v12, v11, v2}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/BroadcastHelper;[ILjava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6a

    .line 675
    :cond_68
    move/from16 v2, p4

    .line 684
    :goto_6a
    return-void
.end method

.method private sendPackageAddedForNewUsers(Ljava/lang/String;I[I[IZILandroid/util/SparseArray;)V
    .registers 25
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "appId"    # I
    .param p3, "userIds"    # [I
    .param p4, "instantUserIds"    # [I
    .param p5, "isArchived"    # Z
    .param p6, "dataLoaderType"    # I
    .param p7    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[I[IZI",
            "Landroid/util/SparseArray<",
            "[I>;)V"
        }
    .end annotation

    .line 693
    .local p7, "broadcastAllowlist":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    move-object/from16 v12, p0

    new-instance v0, Landroid/os/Bundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    move-object v13, v0

    .line 696
    .local v13, "extras":Landroid/os/Bundle;
    invoke-static/range {p3 .. p3}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    aget v0, p4, v2

    goto :goto_15

    :cond_13
    aget v0, p3, v2

    .line 695
    :goto_15
    move/from16 v14, p2

    invoke-static {v0, v14}, Landroid/os/UserHandle;->getUid(II)I

    move-result v15

    .line 697
    .local v15, "uid":I
    const-string v0, "android.intent.extra.UID"

    invoke-virtual {v13, v0, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 698
    if-eqz p5, :cond_27

    .line 699
    const-string v0, "android.intent.extra.ARCHIVAL"

    invoke-virtual {v13, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 701
    :cond_27
    const-string v0, "android.content.pm.extra.DATA_LOADER_TYPE"

    move/from16 v11, p6

    invoke-virtual {v13, v0, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 703
    const/4 v10, 0x0

    const/16 v16, 0x0

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v3, v13

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p7

    move-object/from16 v11, v16

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 708
    iget-object v0, v12, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/pm/BroadcastHelper;->isPrivacySafetyLabelChangeNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 709
    iget-object v0, v12, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    .line 711
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPermissionControllerPackageName()Ljava/lang/String;

    move-result-object v5

    .line 709
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v3, v13

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p7

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 715
    :cond_6c
    return-void
.end method

.method private sendPackageChangedBroadcast(Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;[I[ILandroid/util/SparseArray;)V
    .registers 27
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "dontKillApp"    # Z
    .param p3    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "packageUid"    # I
    .param p5, "reason"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "userIds"    # [I
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "instantUserIds"    # [I
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p8    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "[I[I",
            "Landroid/util/SparseArray<",
            "[I>;)V"
        }
    .end annotation

    .line 315
    .local p3, "componentNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p8, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    move-object/from16 v12, p1

    move-object/from16 v13, p3

    move-object/from16 v14, p5

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_28

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sending package changed: package="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " components="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    :cond_28
    new-instance v0, Landroid/os/Bundle;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    move-object v15, v0

    .line 320
    .local v15, "extras":Landroid/os/Bundle;
    const/4 v0, 0x0

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "android.intent.extra.changed_component_name"

    invoke-virtual {v15, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v11, v1, [Ljava/lang/String;

    .line 322
    .local v11, "nameList":[Ljava/lang/String;
    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 323
    const-string v1, "android.intent.extra.changed_component_name_list"

    invoke-virtual {v15, v1, v11}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 324
    const-string v1, "android.intent.extra.DONT_KILL_APP"

    move/from16 v10, p2

    invoke-virtual {v15, v1, v10}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 325
    const-string v1, "android.intent.extra.UID"

    move/from16 v9, p4

    invoke-virtual {v15, v1, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 326
    if-eqz v14, :cond_5e

    .line 327
    const-string v1, "android.intent.extra.REASON"

    invoke-virtual {v15, v1, v14}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    :cond_5e
    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    .line 333
    const/high16 v0, 0x40000000    # 2.0f

    :goto_66
    move v4, v0

    goto :goto_69

    :cond_68
    goto :goto_66

    .line 334
    .local v4, "flags":I
    :goto_69
    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v3, v15

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, v16

    move-object/from16 v16, v11

    .end local v11    # "nameList":[Ljava/lang/String;
    .local v16, "nameList":[Ljava/lang/String;
    move-object/from16 v11, v17

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 337
    return-void
.end method


# virtual methods
.method canLauncherAccessProfile(Landroid/content/ComponentName;I)Z
    .registers 7
    .param p1, "launcherComponent"    # Landroid/content/ComponentName;
    .param p2, "userId"    # I

    .line 391
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->allowPrivateProfile()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_48

    .line 392
    invoke-static {}, Landroid/multiuser/Flags;->enablePermissionToAccessHiddenProfiles()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 393
    invoke-static {}, Landroid/multiuser/Flags;->enablePrivateSpaceFeatures()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 394
    iget-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mUmInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/UserManagerInternal;->getUserProperties(I)Landroid/content/pm/UserProperties;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/UserProperties;->getProfileApiVisibility()I

    move-result v0

    if-eq v0, v1, :cond_20

    .line 396
    return v1

    .line 398
    :cond_20
    iget-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 400
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 398
    const-string v3, "android.permission.ACCESS_HIDDEN_PROFILES_FULL"

    invoke-virtual {v0, v3, v2}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_33

    .line 402
    return v1

    .line 405
    :cond_33
    iget-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 407
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 405
    const-string v3, "android.permission.ACCESS_HIDDEN_PROFILES"

    invoke-virtual {v0, v3, v2}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_46

    goto :goto_47

    :cond_46
    const/4 v1, 0x0

    :goto_47
    return v1

    .line 410
    :cond_48
    return v1
.end method

.method sendApplicationHiddenForUser(Ljava/lang/String;Lcom/android/server/pm/pkg/PackageStateInternal;ILcom/android/server/pm/PackageSender;)V
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .param p4, "packageSender"    # Lcom/android/server/pm/PackageSender;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 822
    new-instance v0, Lcom/android/server/pm/PackageRemovedInfo;

    invoke-direct {v0}, Lcom/android/server/pm/PackageRemovedInfo;-><init>()V

    .line 823
    .local v0, "info":Lcom/android/server/pm/PackageRemovedInfo;
    iput-object p1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    .line 824
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getInstallSource()Lcom/android/server/pm/InstallSource;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/pm/InstallSource;->mInstallerPackageName:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mInstallerPackageName:Ljava/lang/String;

    .line 825
    filled-new-array {p3}, [I

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedUsers:[I

    .line 826
    filled-new-array {p3}, [I

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastUsers:[I

    .line 827
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v1

    invoke-static {p3, v1}, Landroid/os/UserHandle;->getUid(II)I

    move-result v1

    iput v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    .line 828
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getVersionCode()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackageVersionCode:J

    .line 829
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x1

    move-object v1, p0

    move-object v2, v0

    move-object v3, p4

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/BroadcastHelper;->sendPackageRemovedBroadcasts(Lcom/android/server/pm/PackageRemovedInfo;Lcom/android/server/pm/PackageSender;ZZZ)V

    .line 831
    return-void
.end method

.method sendDistractingPackagesChanged(Lcom/android/server/pm/Computer;[Ljava/lang/String;[III)V
    .registers 9
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkgList"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "uidList"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userId"    # I
    .param p5, "distractionFlags"    # I

    .line 1094
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1095
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "android.intent.extra.changed_package_list"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1096
    const-string v1, "android.intent.extra.changed_uid_list"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 1097
    const-string v1, "android.intent.extra.distraction_restrictions"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1099
    iget-object v1, p0, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p4, p1}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/pm/BroadcastHelper;Landroid/os/Bundle;ILcom/android/server/pm/Computer;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1107
    return-void
.end method

.method sendFirstLaunchBroadcast(Ljava/lang/String;Ljava/lang/String;[I[I)V
    .registers 17
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "installerPkg"    # Ljava/lang/String;
    .param p3, "userIds"    # [I
    .param p4, "instantUserIds"    # [I

    .line 744
    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v1, "android.intent.action.PACKAGE_FIRST_LAUNCH"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v5, p2

    move-object v7, p3

    move-object/from16 v8, p4

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 747
    return-void
.end method

.method sendMyPackageSuspendedOrUnsuspended(Lcom/android/server/pm/Computer;[Ljava/lang/String;ZI)V
    .registers 14
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "affectedPackages"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "suspended"    # Z
    .param p4, "userId"    # I

    .line 1052
    if-eqz p3, :cond_6

    .line 1053
    const-string v0, "android.intent.action.MY_PACKAGE_SUSPENDED"

    move-object v7, v0

    goto :goto_9

    .line 1054
    :cond_6
    const-string v0, "android.intent.action.MY_PACKAGE_UNSUSPENDED"

    move-object v7, v0

    :goto_9
    nop

    .line 1055
    .local v7, "action":Ljava/lang/String;
    iget-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v8, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda1;

    move-object v1, v8

    move-object v2, p0

    move v3, p3

    move v4, p4

    move-object v5, p2

    move-object v6, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/BroadcastHelper;ZI[Ljava/lang/String;Lcom/android/server/pm/Computer;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1080
    return-void
.end method

.method sendPackageAddedForUser(Lcom/android/server/pm/Computer;Ljava/lang/String;Lcom/android/server/pm/pkg/PackageStateInternal;IZILjava/lang/String;)V
    .registers 23
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "packageState"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "userId"    # I
    .param p5, "isArchived"    # Z
    .param p6, "dataLoaderType"    # I
    .param p7, "appPredictionServicePackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 724
    move-object/from16 v10, p2

    move/from16 v11, p4

    invoke-interface/range {p3 .. p4}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v12

    .line 725
    .local v12, "userState":Lcom/android/server/pm/pkg/PackageUserStateInternal;
    invoke-interface/range {p3 .. p3}, Lcom/android/server/pm/pkg/PackageState;->isSystem()Z

    move-result v13

    .line 726
    .local v13, "isSystem":Z
    invoke-interface {v12}, Lcom/android/server/pm/pkg/PackageUserState;->isInstantApp()Z

    move-result v14

    .line 727
    .local v14, "isInstantApp":Z
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz v14, :cond_18

    sget-object v2, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    :goto_16
    move-object v6, v2

    goto :goto_1d

    :cond_18
    new-array v2, v1, [I

    aput v11, v2, v0

    goto :goto_16

    .line 728
    .local v6, "userIds":[I
    :goto_1d
    if-eqz v14, :cond_25

    new-array v1, v1, [I

    aput v11, v1, v0

    move-object v7, v1

    goto :goto_28

    :cond_25
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    move-object v7, v0

    .line 729
    .local v7, "instantUserIds":[I
    :goto_28
    nop

    .line 730
    invoke-interface/range {p3 .. p3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v5

    .line 729
    const/4 v4, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v3, v13

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lcom/android/server/pm/BroadcastHelper;->sendPackageAddedForNewUsers(Lcom/android/server/pm/Computer;Ljava/lang/String;ZZI[I[IZI)V

    .line 734
    new-instance v0, Landroid/content/pm/PackageInstaller$SessionInfo;

    invoke-direct {v0}, Landroid/content/pm/PackageInstaller$SessionInfo;-><init>()V

    .line 735
    .local v0, "info":Landroid/content/pm/PackageInstaller$SessionInfo;
    invoke-interface {v12}, Lcom/android/server/pm/pkg/PackageUserState;->getInstallReason()I

    move-result v1

    iput v1, v0, Landroid/content/pm/PackageInstaller$SessionInfo;->installReason:I

    .line 736
    iput-object v10, v0, Landroid/content/pm/PackageInstaller$SessionInfo;->appPackageName:Ljava/lang/String;

    .line 737
    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p7

    invoke-virtual {p0, v2, v0, v11, v3}, Lcom/android/server/pm/BroadcastHelper;->sendSessionCommitBroadcast(Lcom/android/server/pm/Computer;Landroid/content/pm/PackageInstaller$SessionInfo;ILjava/lang/String;)V

    .line 739
    sget-object v4, Lcom/android/server/pm/BroadcastHelper;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    const/4 v5, 0x0

    invoke-virtual {v4, v10, v5, v11}, Lcom/mediatek/server/pm/PmsExt;->onPackageAdded(Ljava/lang/String;Lcom/android/server/pm/PackageSetting;I)V

    .line 740
    return-void
.end method

.method sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V
    .registers 35
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;
    .param p4, "flags"    # I
    .param p5, "targetPkg"    # Ljava/lang/String;
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p7, "userIds"    # [I
    .param p8, "instantUserIds"    # [I
    .param p9    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p10    # Ljava/util/function/BiFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p11, "bOptions"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "I",
            "Ljava/lang/String;",
            "Landroid/content/IIntentReceiver;",
            "[I[I",
            "Landroid/util/SparseArray<",
            "[I>;",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 138
    .local p9, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .local p10, "filterExtrasForReceiver":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    .line 139
    .local v0, "am":Landroid/app/IActivityManager;
    if-nez v0, :cond_7

    return-void

    .line 141
    :cond_7
    if-nez p7, :cond_10

    .line 142
    invoke-interface {v0}, Landroid/app/IActivityManager;->getRunningUserIds()[I

    move-result-object v1

    .local v1, "resolvedUserIds":[I
    goto :goto_12

    .line 157
    .end local v0    # "am":Landroid/app/IActivityManager;
    .end local v1    # "resolvedUserIds":[I
    :catch_e
    move-exception v0

    goto :goto_4e

    .line 144
    .restart local v0    # "am":Landroid/app/IActivityManager;
    :cond_10
    move-object/from16 v1, p7

    .line 147
    .restart local v1    # "resolvedUserIds":[I
    :goto_12
    invoke-static/range {p8 .. p8}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 148
    const/4 v10, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object v9, v1

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    move-object/from16 v13, p11

    invoke-direct/range {v2 .. v13}, Lcom/android/server/pm/BroadcastHelper;->doSendBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[IZLandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    goto :goto_4d

    .line 153
    :cond_32
    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v19, 0x1

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p3

    move/from16 v15, p4

    move-object/from16 v16, p5

    move-object/from16 v17, p6

    move-object/from16 v18, p8

    move-object/from16 v22, p11

    invoke-direct/range {v11 .. v22}, Lcom/android/server/pm/BroadcastHelper;->doSendBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[IZLandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V
    :try_end_4d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4d} :catch_e

    .line 158
    .end local v0    # "am":Landroid/app/IActivityManager;
    .end local v1    # "resolvedUserIds":[I
    :goto_4d
    nop

    .line 159
    :goto_4e
    return-void
.end method

.method sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V
    .registers 26
    .param p1, "action"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "extras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "flags"    # I
    .param p5, "targetPkg"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "userIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "instantUserIds"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p10, "bOptions"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "I",
            "Ljava/lang/String;",
            "Landroid/content/IIntentReceiver;",
            "[I[I",
            "Landroid/util/SparseArray<",
            "[I>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 870
    .local p9, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    move-object v12, p0

    iget-object v13, v12, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v14, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda10;

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    invoke-virtual {v13, v14}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 873
    if-nez p5, :cond_34

    .line 880
    const/4 v7, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    invoke-direct/range {v0 .. v7}, Lcom/android/server/pm/BroadcastHelper;->notifyPackageMonitor(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;)V

    .line 883
    :cond_34
    return-void
.end method

.method sendPackageBroadcastWithIntent(Landroid/content/Intent;IZI[ILandroid/content/IIntentReceiver;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V
    .registers 21
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "userId"    # I
    .param p3, "isInstantApp"    # Z
    .param p4, "flags"    # I
    .param p5, "visibilityAllowList"    # [I
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p7    # Ljava/util/function/BiFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p8, "bOptions"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "IZI[I",
            "Landroid/content/IIntentReceiver;",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            "Landroid/os/Bundle;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 124
    .local p7, "filterExtrasForReceiver":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    const/high16 v0, 0x4000000

    or-int v0, p4, v0

    move-object v9, p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 125
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 126
    .local v0, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    move v10, p2

    move-object/from16 v11, p5

    invoke-virtual {v0, p2, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 127
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p6

    move v4, p3

    move v5, p2

    move-object v6, v0

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/BroadcastHelper;->broadcastIntent(Landroid/content/Intent;Landroid/content/IIntentReceiver;ZILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 129
    return-void
.end method

.method sendPackageChangedBroadcast(Lcom/android/server/pm/Computer;Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;)V
    .registers 31
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "dontKillApp"    # Z
    .param p4    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "packageUid"    # I
    .param p6, "reason"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 839
    .local p4, "componentNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v15, p2

    const/16 v0, 0x3e8

    invoke-interface {v11, v15, v0}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;I)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v22

    .line 841
    .local v22, "setting":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v22, :cond_f

    .line 842
    return-void

    .line 844
    :cond_f
    invoke-static/range {p5 .. p5}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v14

    .line 845
    .local v14, "userId":I
    nop

    .line 846
    invoke-interface {v11, v15, v14, v0}, Lcom/android/server/pm/Computer;->isInstantAppInternal(Ljava/lang/String;II)Z

    move-result v23

    .line 847
    .local v23, "isInstantApp":Z
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz v23, :cond_1f

    sget-object v2, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    goto :goto_23

    :cond_1f
    new-array v2, v1, [I

    aput v14, v2, v0

    :goto_23
    move-object v13, v2

    .line 848
    .local v13, "userIds":[I
    if-eqz v23, :cond_2c

    new-array v1, v1, [I

    aput v14, v1, v0

    move-object v8, v1

    goto :goto_2f

    :cond_2c
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    move-object v8, v0

    .line 850
    .local v8, "instantUserIds":[I
    :goto_2f
    if-eqz v23, :cond_34

    const/4 v0, 0x0

    :goto_32
    move-object v9, v0

    goto :goto_39

    :cond_34
    invoke-interface {v11, v15, v13}, Lcom/android/server/pm/Computer;->getVisibilityAllowLists(Ljava/lang/String;[I)Landroid/util/SparseArray;

    move-result-object v0

    goto :goto_32

    .line 851
    .local v9, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    :goto_39
    iget-object v12, v10, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda2;

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object v11, v7

    move-object v7, v13

    invoke-direct/range {v0 .. v9}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;[I[ILandroid/util/SparseArray;)V

    invoke-virtual {v12, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 854
    iget-object v12, v10, Lcom/android/server/pm/BroadcastHelper;->mPackageMonitorCallbackHelper:Lcom/android/server/pm/PackageMonitorCallbackHelper;

    iget-object v0, v10, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    move-object v1, v13

    .end local v13    # "userIds":[I
    .local v1, "userIds":[I
    move-object/from16 v13, p2

    move v2, v14

    .end local v14    # "userId":I
    .local v2, "userId":I
    move/from16 v14, p3

    move-object/from16 v15, p4

    move/from16 v16, p5

    move-object/from16 v17, p6

    move-object/from16 v18, v1

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v21, v0

    invoke-virtual/range {v12 .. v21}, Lcom/android/server/pm/PackageMonitorCallbackHelper;->notifyPackageChanged(Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;[I[ILandroid/util/SparseArray;Landroid/os/Handler;)V

    .line 856
    return-void
.end method

.method sendPackageRemovedBroadcasts(Lcom/android/server/pm/PackageRemovedInfo;Lcom/android/server/pm/PackageSender;ZZZ)V
    .registers 31
    .param p1, "packageRemovedInfo"    # Lcom/android/server/pm/PackageRemovedInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageSender"    # Lcom/android/server/pm/PackageSender;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "killApp"    # Z
    .param p4, "removedBySystem"    # Z
    .param p5, "isArchived"    # Z

    .line 939
    move-object/from16 v0, p1

    iget-object v12, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    .line 940
    .local v12, "removedPackage":Ljava/lang/String;
    iget-object v13, v0, Lcom/android/server/pm/PackageRemovedInfo;->mInstallerPackageName:Ljava/lang/String;

    .line 941
    .local v13, "installerPackageName":Ljava/lang/String;
    iget-object v14, v0, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastUsers:[I

    .line 942
    .local v14, "broadcastUserIds":[I
    iget-object v15, v0, Lcom/android/server/pm/PackageRemovedInfo;->mInstantUserIds:[I

    .line 943
    .local v15, "instantUserIds":[I
    iget-object v11, v0, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastAllowList:Landroid/util/SparseArray;

    .line 944
    .local v11, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    iget-boolean v10, v0, Lcom/android/server/pm/PackageRemovedInfo;->mDataRemoved:Z

    .line 945
    .local v10, "dataRemoved":Z
    iget-boolean v9, v0, Lcom/android/server/pm/PackageRemovedInfo;->mIsUpdate:Z

    .line 946
    .local v9, "isUpdate":Z
    iget-boolean v8, v0, Lcom/android/server/pm/PackageRemovedInfo;->mIsRemovedPackageSystemUpdate:Z

    .line 948
    .local v8, "isRemovedPackageSystemUpdate":Z
    iget-boolean v7, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedForAllUsers:Z

    .line 949
    .local v7, "isRemovedForAllUsers":Z
    iget-boolean v6, v0, Lcom/android/server/pm/PackageRemovedInfo;->mIsStaticSharedLib:Z

    .line 951
    .local v6, "isStaticSharedLib":Z
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    move-object v5, v1

    .line 952
    .local v5, "extras":Landroid/os/Bundle;
    const-string v1, "android.intent.extra.UID"

    iget v2, v0, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    invoke-virtual {v5, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 953
    const-string v1, "android.intent.extra.DATA_REMOVED"

    invoke-virtual {v5, v1, v10}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 954
    const-string v1, "android.intent.extra.SYSTEM_UPDATE_UNINSTALL"

    invoke-virtual {v5, v1, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 955
    xor-int/lit8 v1, p3, 0x1

    const-string v2, "android.intent.extra.DONT_KILL_APP"

    invoke-virtual {v5, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 956
    xor-int/lit8 v1, p4, 0x1

    const-string v2, "android.intent.extra.USER_INITIATED"

    invoke-virtual {v5, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 957
    const/4 v1, 0x1

    if-nez v9, :cond_40

    if-eqz v8, :cond_41

    :cond_40
    goto :goto_43

    :cond_41
    const/4 v2, 0x0

    goto :goto_44

    :goto_43
    move v2, v1

    :goto_44
    move/from16 v16, v2

    .line 958
    .local v16, "isReplace":Z
    if-nez v16, :cond_4a

    if-eqz p5, :cond_4f

    .line 959
    :cond_4a
    const-string v2, "android.intent.extra.REPLACING"

    invoke-virtual {v5, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 961
    :cond_4f
    if-eqz p5, :cond_56

    .line 962
    const-string v2, "android.intent.extra.ARCHIVAL"

    invoke-virtual {v5, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 964
    :cond_56
    const-string v1, "android.intent.extra.REMOVED_FOR_ALL_USERS"

    invoke-virtual {v5, v1, v7}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 967
    if-eqz v12, :cond_8a

    if-eqz v13, :cond_8a

    .line 968
    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v1, p0

    move-object v3, v12

    move-object v4, v5

    move-object/from16 v21, v5

    .end local v5    # "extras":Landroid/os/Bundle;
    .local v21, "extras":Landroid/os/Bundle;
    move/from16 v5, v19

    move/from16 v19, v6

    .end local v6    # "isStaticSharedLib":Z
    .local v19, "isStaticSharedLib":Z
    move-object v6, v13

    move/from16 v22, v7

    .end local v7    # "isRemovedForAllUsers":Z
    .local v22, "isRemovedForAllUsers":Z
    move-object/from16 v7, v20

    move/from16 v20, v8

    .end local v8    # "isRemovedPackageSystemUpdate":Z
    .local v20, "isRemovedPackageSystemUpdate":Z
    move-object v8, v14

    move/from16 v23, v9

    .end local v9    # "isUpdate":Z
    .local v23, "isUpdate":Z
    move-object v9, v15

    move/from16 v24, v10

    .end local v10    # "dataRemoved":Z
    .local v24, "dataRemoved":Z
    move-object/from16 v10, v17

    move-object/from16 v17, v11

    .end local v11    # "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .local v17, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    move-object/from16 v11, v18

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    goto :goto_98

    .line 967
    .end local v17    # "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local v19    # "isStaticSharedLib":Z
    .end local v20    # "isRemovedPackageSystemUpdate":Z
    .end local v21    # "extras":Landroid/os/Bundle;
    .end local v22    # "isRemovedForAllUsers":Z
    .end local v23    # "isUpdate":Z
    .end local v24    # "dataRemoved":Z
    .restart local v5    # "extras":Landroid/os/Bundle;
    .restart local v6    # "isStaticSharedLib":Z
    .restart local v7    # "isRemovedForAllUsers":Z
    .restart local v8    # "isRemovedPackageSystemUpdate":Z
    .restart local v9    # "isUpdate":Z
    .restart local v10    # "dataRemoved":Z
    .restart local v11    # "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    :cond_8a
    move-object/from16 v21, v5

    move/from16 v19, v6

    move/from16 v22, v7

    move/from16 v20, v8

    move/from16 v23, v9

    move/from16 v24, v10

    move-object/from16 v17, v11

    .line 972
    .end local v5    # "extras":Landroid/os/Bundle;
    .end local v6    # "isStaticSharedLib":Z
    .end local v7    # "isRemovedForAllUsers":Z
    .end local v8    # "isRemovedPackageSystemUpdate":Z
    .end local v9    # "isUpdate":Z
    .end local v10    # "dataRemoved":Z
    .end local v11    # "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v17    # "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local v19    # "isStaticSharedLib":Z
    .restart local v20    # "isRemovedPackageSystemUpdate":Z
    .restart local v21    # "extras":Landroid/os/Bundle;
    .restart local v22    # "isRemovedForAllUsers":Z
    .restart local v23    # "isUpdate":Z
    .restart local v24    # "dataRemoved":Z
    :goto_98
    if-eqz v19, :cond_9b

    .line 975
    return-void

    .line 977
    :cond_9b
    if-eqz v12, :cond_d8

    .line 978
    const/4 v7, 0x0

    const/4 v11, 0x0

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v3, v12

    move-object/from16 v4, v21

    move-object v8, v14

    move-object v9, v15

    move-object/from16 v10, v17

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 981
    const-string v2, "android.intent.action.PACKAGE_REMOVED_INTERNAL"

    const-string v6, "android"

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 985
    if-eqz v24, :cond_d5

    if-nez v20, :cond_d5

    .line 986
    const/4 v7, 0x0

    const/4 v11, 0x0

    const-string v2, "android.intent.action.PACKAGE_FULLY_REMOVED"

    const/high16 v5, 0x1000000

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v3, v12

    move-object/from16 v4, v21

    move-object v8, v14

    move-object v9, v15

    move-object/from16 v10, v17

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 989
    iget v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    move-object/from16 v11, p2

    invoke-interface {v11, v12, v1}, Lcom/android/server/pm/PackageSender;->notifyPackageRemoved(Ljava/lang/String;I)V

    goto :goto_da

    .line 985
    :cond_d5
    move-object/from16 v11, p2

    goto :goto_da

    .line 977
    :cond_d8
    move-object/from16 v11, p2

    .line 992
    :goto_da
    iget-boolean v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mIsAppIdRemoved:Z

    if-eqz v1, :cond_104

    .line 1002
    if-nez v16, :cond_e2

    if-eqz p5, :cond_e3

    :cond_e2
    goto :goto_e6

    :cond_e3
    move-object/from16 v10, v21

    goto :goto_ed

    .line 1003
    :goto_e6
    const-string v1, "android.intent.extra.PACKAGE_NAME"

    move-object/from16 v10, v21

    .end local v21    # "extras":Landroid/os/Bundle;
    .local v10, "extras":Landroid/os/Bundle;
    invoke-virtual {v10, v1, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1006
    :goto_ed
    const/4 v7, 0x0

    const/16 v18, 0x0

    const-string v2, "android.intent.action.UID_REMOVED"

    const/4 v3, 0x0

    const/high16 v5, 0x1000000

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v4, v10

    move-object v8, v14

    move-object v9, v15

    move-object/from16 v21, v10

    .end local v10    # "extras":Landroid/os/Bundle;
    .restart local v21    # "extras":Landroid/os/Bundle;
    move-object/from16 v10, v17

    move-object/from16 v11, v18

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 1010
    :cond_104
    return-void
.end method

.method sendPackagesSuspendedOrUnsuspendedForUser(Lcom/android/server/pm/Computer;Ljava/lang/String;[Ljava/lang/String;[IZI)V
    .registers 24
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "intent"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "pkgList"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "uidList"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "quarantined"    # Z
    .param p6, "userId"    # I

    .line 1026
    new-instance v0, Landroid/os/Bundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    .line 1027
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "android.intent.extra.changed_package_list"

    move-object/from16 v15, p3

    invoke-virtual {v0, v1, v15}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1028
    const-string v1, "android.intent.extra.changed_uid_list"

    move-object/from16 v14, p4

    invoke-virtual {v0, v1, v14}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 1029
    if-eqz p5, :cond_1c

    .line 1030
    const-string v1, "android.intent.extra.quarantined"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1032
    :cond_1c
    const/high16 v1, 0x50000000

    .line 1033
    .local v1, "flags":I
    new-instance v2, Landroid/app/BroadcastOptions;

    invoke-direct {v2}, Landroid/app/BroadcastOptions;-><init>()V

    .line 1034
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v2

    .line 1035
    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v16

    .line 1036
    .local v16, "options":Landroid/os/Bundle;
    new-instance v7, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda7;

    move-object/from16 v13, p1

    invoke-direct {v7, v13}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/pm/Computer;)V

    .line 1039
    .local v7, "filterExtrasForReceiver":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Ljava/lang/Integer;Landroid/os/Bundle;Landroid/os/Bundle;>;"
    move-object/from16 v12, p0

    iget-object v9, v12, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v10, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda8;

    move-object v2, v10

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move-object v5, v0

    move/from16 v6, p6

    move-object/from16 v8, v16

    invoke-direct/range {v2 .. v8}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/pm/BroadcastHelper;Ljava/lang/String;Landroid/os/Bundle;ILjava/util/function/BiFunction;Landroid/os/Bundle;)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1044
    filled-new-array/range {p6 .. p6}, [I

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v10, 0x0

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    move-object v11, v0

    move-object v12, v2

    move-object v13, v3

    move-object v14, v4

    move-object v15, v7

    invoke-direct/range {v8 .. v15}, Lcom/android/server/pm/BroadcastHelper;->notifyPackageMonitor(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;)V

    .line 1046
    return-void
.end method

.method sendPostInstallBroadcasts(Lcom/android/server/pm/Computer;Lcom/android/server/pm/InstallRequest;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/android/server/pm/PackageSender;ZZZZ)V
    .registers 45
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "request"    # Lcom/android/server/pm/InstallRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "requiredPermissionControllerPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "requiredVerifierPackages"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "requiredInstallerPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p7, "packageSender"    # Lcom/android/server/pm/PackageSender;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8, "isLaunchedForRestore"    # Z
    .param p9, "isKillApp"    # Z
    .param p10, "isUpdate"    # Z
    .param p11, "isArchived"    # Z

    .line 444
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p3

    move-object/from16 v14, p5

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v0

    const-string/jumbo v15, "upgrading pkg "

    const-string v10, "PackageManager"

    const/4 v9, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_73

    .line 445
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mIsExternal:Z

    if-eqz v0, :cond_63

    .line 446
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_3e

    .line 447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is ASEC-hosted -> UNAVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    :cond_3e
    nop

    .line 451
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .line 452
    .local v6, "pkgNames":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v0

    iget v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    filled-new-array {v0}, [I

    move-result-object v0

    move-object v7, v0

    .line 453
    .local v7, "uids":[I
    invoke-direct {v11, v9, v8, v6, v7}, Lcom/android/server/pm/BroadcastHelper;->notifyResourcesChanged(ZZ[Ljava/lang/String;[I)V

    .line 455
    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v6

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/BroadcastHelper;->sendResourcesChangedBroadcast(Lcom/android/server/pm/Computer;ZZ[Ljava/lang/String;[I)V

    .line 458
    .end local v6    # "pkgNames":[Ljava/lang/String;
    .end local v7    # "uids":[I
    :cond_63
    nop

    .line 459
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v1

    .line 458
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p7

    move/from16 v3, p9

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/BroadcastHelper;->sendPackageRemovedBroadcasts(Lcom/android/server/pm/PackageRemovedInfo;Lcom/android/server/pm/PackageSender;ZZZ)V

    .line 463
    :cond_73
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getFirstTimeBroadcastUserIds()[I

    move-result-object v7

    .line 464
    .local v7, "firstUserIds":[I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getFirstTimeBroadcastInstantUserIds()[I

    move-result-object v6

    .line 465
    .local v6, "firstInstantUserIds":[I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getUpdateBroadcastUserIds()[I

    move-result-object v5

    .line 466
    .local v5, "updateUserIds":[I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getUpdateBroadcastInstantUserIds()[I

    move-result-object v16

    .line 469
    .local v16, "instantUserIds":[I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getInstallerPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 470
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getInstallerPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_9c

    .line 471
    :cond_8e
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v0

    if-eqz v0, :cond_9b

    .line 472
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mInstallerPackageName:Ljava/lang/String;

    goto :goto_9c

    .line 473
    :cond_9b
    const/4 v0, 0x0

    :goto_9c
    move-object v4, v0

    .line 475
    .local v4, "installerPackageName":Ljava/lang/String;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v3, v0

    .line 476
    .local v3, "extras":Landroid/os/Bundle;
    const-string v0, "android.intent.extra.UID"

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getAppId()I

    move-result v1

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 477
    if-eqz p10, :cond_b3

    .line 478
    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {v3, v0, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 480
    :cond_b3
    if-eqz p11, :cond_ba

    .line 481
    const-string v0, "android.intent.extra.ARCHIVAL"

    invoke-virtual {v3, v0, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 483
    :cond_ba
    const-string v0, "android.content.pm.extra.DATA_LOADER_TYPE"

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getDataLoaderType()I

    move-result v1

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 485
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getPkg()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v17

    .line 488
    .local v17, "staticSharedLibraryName":Ljava/lang/String;
    if-eqz v4, :cond_103

    if-eqz v17, :cond_103

    .line 489
    nop

    .line 492
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getNewUsers()[I

    move-result-object v18

    .line 489
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v24, v3

    .end local v3    # "extras":Landroid/os/Bundle;
    .local v24, "extras":Landroid/os/Bundle;
    move-object/from16 v25, v4

    .end local v4    # "installerPackageName":Ljava/lang/String;
    .local v25, "installerPackageName":Ljava/lang/String;
    move/from16 v4, v19

    move-object/from16 v26, v5

    .end local v5    # "updateUserIds":[I
    .local v26, "updateUserIds":[I
    move-object/from16 v5, v25

    move-object/from16 v19, v6

    .end local v6    # "firstInstantUserIds":[I
    .local v19, "firstInstantUserIds":[I
    move-object/from16 v6, v20

    move-object/from16 v20, v7

    .end local v7    # "firstUserIds":[I
    .local v20, "firstUserIds":[I
    move-object/from16 v7, v18

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v18, v15

    move-object v15, v10

    move-object/from16 v10, v23

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    goto :goto_110

    .line 488
    .end local v19    # "firstInstantUserIds":[I
    .end local v20    # "firstUserIds":[I
    .end local v24    # "extras":Landroid/os/Bundle;
    .end local v25    # "installerPackageName":Ljava/lang/String;
    .end local v26    # "updateUserIds":[I
    .restart local v3    # "extras":Landroid/os/Bundle;
    .restart local v4    # "installerPackageName":Ljava/lang/String;
    .restart local v5    # "updateUserIds":[I
    .restart local v6    # "firstInstantUserIds":[I
    .restart local v7    # "firstUserIds":[I
    :cond_103
    move-object/from16 v24, v3

    move-object/from16 v25, v4

    move-object/from16 v26, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v18, v15

    move-object v15, v10

    .line 497
    .end local v3    # "extras":Landroid/os/Bundle;
    .end local v4    # "installerPackageName":Ljava/lang/String;
    .end local v5    # "updateUserIds":[I
    .end local v6    # "firstInstantUserIds":[I
    .end local v7    # "firstUserIds":[I
    .restart local v19    # "firstInstantUserIds":[I
    .restart local v20    # "firstUserIds":[I
    .restart local v24    # "extras":Landroid/os/Bundle;
    .restart local v25    # "installerPackageName":Ljava/lang/String;
    .restart local v26    # "updateUserIds":[I
    :goto_110
    if-nez v17, :cond_38d

    .line 500
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getAppId()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v21

    .line 501
    .local v21, "appId":I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->isInstallSystem()Z

    move-result v22

    .line 502
    .local v22, "isSystem":Z
    nop

    .line 503
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getInstallFlags()I

    move-result v0

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    if-eqz v0, :cond_12a

    const/4 v9, 0x1

    goto :goto_12b

    :cond_12a
    const/4 v9, 0x0

    :goto_12b
    move/from16 v23, v9

    .line 504
    .local v23, "isVirtualPreload":Z
    if-nez v22, :cond_131

    if-eqz v23, :cond_132

    :cond_131
    goto :goto_134

    :cond_132
    const/4 v3, 0x0

    goto :goto_135

    :goto_134
    const/4 v3, 0x1

    .line 507
    :goto_135
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getDataLoaderType()I

    move-result v9

    .line 504
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v4, v23

    move/from16 v5, v21

    move-object/from16 v6, v20

    move-object/from16 v7, v19

    move/from16 v8, p11

    invoke-direct/range {v0 .. v9}, Lcom/android/server/pm/BroadcastHelper;->sendPackageAddedForNewUsers(Lcom/android/server/pm/Computer;Ljava/lang/String;ZZI[I[IZI)V

    .line 513
    iget-object v0, v11, Lcom/android/server/pm/BroadcastHelper;->mAppsFilter:Lcom/android/server/pm/AppsFilterSnapshot;

    .line 515
    const/16 v1, 0x3e8

    invoke-interface {v12, v13, v1}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;I)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v1

    .line 516
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v2

    .line 514
    move-object/from16 v10, v26

    .end local v26    # "updateUserIds":[I
    .local v10, "updateUserIds":[I
    invoke-interface {v0, v12, v1, v10, v2}, Lcom/android/server/pm/AppsFilterSnapshot;->getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILandroid/util/ArrayMap;)Landroid/util/SparseArray;

    move-result-object v26

    .line 517
    .local v26, "newBroadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    const/4 v6, 0x0

    const/16 v28, 0x0

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object v7, v10

    move-object/from16 v8, v16

    move-object/from16 v9, v26

    move-object/from16 v29, v10

    .end local v10    # "updateUserIds":[I
    .local v29, "updateUserIds":[I
    move-object/from16 v10, v28

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 522
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->BOOST_THREAD_SUPPORTED_PROPERTY:Z

    const-string v1, "Installation Boost Off"

    if-eqz v0, :cond_18d

    .line 523
    sget-object v0, Lcom/android/server/pm/BroadcastHelper;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    if-eqz v0, :cond_18b

    .line 524
    invoke-static {v15, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    sget-object v0, Lcom/android/server/pm/BroadcastHelper;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Lcom/mediatek/server/pm/PmsExt;->setPerfLockAcquire(Z)V

    goto :goto_19a

    .line 523
    :cond_18b
    const/4 v10, 0x0

    goto :goto_19a

    .line 528
    :cond_18d
    const/4 v10, 0x0

    iget-object v0, v11, Lcom/android/server/pm/BroadcastHelper;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    if-eqz v0, :cond_19a

    .line 529
    invoke-static {v15, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    iget-object v0, v11, Lcom/android/server/pm/BroadcastHelper;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    invoke-virtual {v0, v10}, Lcom/mediatek/server/powerhal/PowerHalManager;->setInstallationBoost(Z)V

    .line 534
    :cond_19a
    :goto_19a
    move-object/from16 v9, v25

    .end local v25    # "installerPackageName":Ljava/lang/String;
    .local v9, "installerPackageName":Ljava/lang/String;
    if-eqz v9, :cond_1bd

    .line 535
    const/16 v25, 0x0

    const/16 v27, 0x0

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object v5, v9

    move-object/from16 v7, v29

    move-object/from16 v8, v16

    move-object/from16 v30, v9

    .end local v9    # "installerPackageName":Ljava/lang/String;
    .local v30, "installerPackageName":Ljava/lang/String;
    move-object/from16 v9, v25

    move/from16 v25, v10

    move-object/from16 v10, v27

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    goto :goto_1c1

    .line 534
    .end local v30    # "installerPackageName":Ljava/lang/String;
    .restart local v9    # "installerPackageName":Ljava/lang/String;
    :cond_1bd
    move-object/from16 v30, v9

    move/from16 v25, v10

    .line 542
    .end local v9    # "installerPackageName":Ljava/lang/String;
    .restart local v30    # "installerPackageName":Ljava/lang/String;
    :goto_1c1
    iget-object v0, v11, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/pm/BroadcastHelper;->isPrivacySafetyLabelChangeNotificationsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1de

    .line 543
    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object/from16 v5, p4

    move-object/from16 v7, v29

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 549
    :cond_1de
    array-length v10, v14

    move/from16 v9, v25

    :goto_1e1
    if-ge v9, v10, :cond_22a

    aget-object v8, v14, v9

    .line 550
    .local v8, "verifierPackageName":Ljava/lang/String;
    if-eqz v8, :cond_21b

    move-object/from16 v7, v30

    .end local v30    # "installerPackageName":Ljava/lang/String;
    .local v7, "installerPackageName":Ljava/lang/String;
    invoke-virtual {v8, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_212

    .line 552
    const/16 v27, 0x0

    const/16 v28, 0x0

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object v5, v8

    move-object/from16 v31, v7

    .end local v7    # "installerPackageName":Ljava/lang/String;
    .local v31, "installerPackageName":Ljava/lang/String;
    move-object/from16 v7, v29

    move-object/from16 v30, v8

    .end local v8    # "verifierPackageName":Ljava/lang/String;
    .local v30, "verifierPackageName":Ljava/lang/String;
    move-object/from16 v8, v16

    move/from16 v32, v9

    move-object/from16 v9, v27

    move/from16 v27, v10

    move-object/from16 v10, v28

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    goto :goto_223

    .line 550
    .end local v30    # "verifierPackageName":Ljava/lang/String;
    .end local v31    # "installerPackageName":Ljava/lang/String;
    .restart local v7    # "installerPackageName":Ljava/lang/String;
    .restart local v8    # "verifierPackageName":Ljava/lang/String;
    :cond_212
    move-object/from16 v31, v7

    move-object/from16 v30, v8

    move/from16 v32, v9

    move/from16 v27, v10

    .end local v7    # "installerPackageName":Ljava/lang/String;
    .end local v8    # "verifierPackageName":Ljava/lang/String;
    .restart local v30    # "verifierPackageName":Ljava/lang/String;
    .restart local v31    # "installerPackageName":Ljava/lang/String;
    goto :goto_223

    .end local v31    # "installerPackageName":Ljava/lang/String;
    .restart local v8    # "verifierPackageName":Ljava/lang/String;
    .local v30, "installerPackageName":Ljava/lang/String;
    :cond_21b
    move/from16 v32, v9

    move/from16 v27, v10

    move-object/from16 v31, v30

    move-object/from16 v30, v8

    .line 549
    .end local v8    # "verifierPackageName":Ljava/lang/String;
    .end local v30    # "installerPackageName":Ljava/lang/String;
    .restart local v31    # "installerPackageName":Ljava/lang/String;
    :goto_223
    add-int/lit8 v9, v32, 0x1

    move/from16 v10, v27

    move-object/from16 v30, v31

    goto :goto_1e1

    .line 562
    .end local v31    # "installerPackageName":Ljava/lang/String;
    .restart local v30    # "installerPackageName":Ljava/lang/String;
    :cond_22a
    move-object/from16 v31, v30

    .end local v30    # "installerPackageName":Ljava/lang/String;
    .restart local v31    # "installerPackageName":Ljava/lang/String;
    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    const/high16 v4, 0x1000000

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object/from16 v5, p6

    move-object/from16 v7, v20

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 568
    if-eqz p10, :cond_2d9

    .line 569
    nop

    .line 573
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getRemovedInfo()Lcom/android/server/pm/PackageRemovedInfo;

    move-result-object v0

    iget-object v9, v0, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastAllowList:Landroid/util/SparseArray;

    .line 569
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object/from16 v7, v29

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 574
    move-object/from16 v10, v31

    .end local v31    # "installerPackageName":Ljava/lang/String;
    .local v10, "installerPackageName":Ljava/lang/String;
    if-eqz v10, :cond_27b

    .line 575
    const/4 v9, 0x0

    const/16 v27, 0x0

    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object v5, v10

    move-object/from16 v7, v29

    move-object/from16 v8, v16

    move-object v12, v10

    .end local v10    # "installerPackageName":Ljava/lang/String;
    .local v12, "installerPackageName":Ljava/lang/String;
    move-object/from16 v10, v27

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    goto :goto_27c

    .line 574
    .end local v12    # "installerPackageName":Ljava/lang/String;
    .restart local v10    # "installerPackageName":Ljava/lang/String;
    :cond_27b
    move-object v12, v10

    .line 581
    .end local v10    # "installerPackageName":Ljava/lang/String;
    .restart local v12    # "installerPackageName":Ljava/lang/String;
    :goto_27c
    array-length v10, v14

    move/from16 v9, v25

    :goto_27f
    if-ge v9, v10, :cond_2b7

    aget-object v8, v14, v9

    .line 582
    .restart local v8    # "verifierPackageName":Ljava/lang/String;
    if-eqz v8, :cond_2ac

    invoke-virtual {v8, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2ac

    .line 584
    const/16 v25, 0x0

    const/16 v27, 0x0

    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    move-object/from16 v3, v24

    move-object v5, v8

    move-object/from16 v7, v29

    move-object/from16 v28, v8

    .end local v8    # "verifierPackageName":Ljava/lang/String;
    .local v28, "verifierPackageName":Ljava/lang/String;
    move-object/from16 v8, v16

    move/from16 v30, v9

    move-object/from16 v9, v25

    move/from16 v25, v10

    move-object/from16 v10, v27

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    goto :goto_2b2

    .line 582
    .end local v28    # "verifierPackageName":Ljava/lang/String;
    .restart local v8    # "verifierPackageName":Ljava/lang/String;
    :cond_2ac
    move-object/from16 v28, v8

    move/from16 v30, v9

    move/from16 v25, v10

    .line 581
    .end local v8    # "verifierPackageName":Ljava/lang/String;
    :goto_2b2
    add-int/lit8 v9, v30, 0x1

    move/from16 v10, v25

    goto :goto_27f

    .line 590
    :cond_2b7
    nop

    .line 595
    const/16 v0, 0x137

    invoke-direct {v11, v0}, Lcom/android/server/pm/BroadcastHelper;->getTemporaryAppAllowlistBroadcastOptions(I)Landroid/app/BroadcastOptions;

    move-result-object v0

    .line 596
    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v10

    .line 590
    const-string v1, "android.intent.action.MY_PACKAGE_REPLACED"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object/from16 v5, p3

    move-object/from16 v7, v29

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    move-object/from16 v8, v19

    move-object/from16 v7, v20

    goto :goto_313

    .line 597
    .end local v12    # "installerPackageName":Ljava/lang/String;
    .restart local v31    # "installerPackageName":Ljava/lang/String;
    :cond_2d9
    move-object/from16 v12, v31

    .end local v31    # "installerPackageName":Ljava/lang/String;
    .restart local v12    # "installerPackageName":Ljava/lang/String;
    if-eqz p8, :cond_30f

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->isInstallSystem()Z

    move-result v0

    if-nez v0, :cond_30f

    .line 600
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_BACKUP:Z

    if-eqz v0, :cond_307

    .line 601
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Post-restore of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " sending FIRST_LAUNCH in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 602
    invoke-static/range {v20 .. v20}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 601
    invoke-static {v15, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    :cond_307
    move-object/from16 v8, v19

    move-object/from16 v7, v20

    .end local v19    # "firstInstantUserIds":[I
    .end local v20    # "firstUserIds":[I
    .local v7, "firstUserIds":[I
    .local v8, "firstInstantUserIds":[I
    invoke-virtual {v11, v13, v12, v7, v8}, Lcom/android/server/pm/BroadcastHelper;->sendFirstLaunchBroadcast(Ljava/lang/String;Ljava/lang/String;[I[I)V

    goto :goto_313

    .line 597
    .end local v7    # "firstUserIds":[I
    .end local v8    # "firstInstantUserIds":[I
    .restart local v19    # "firstInstantUserIds":[I
    .restart local v20    # "firstUserIds":[I
    :cond_30f
    move-object/from16 v8, v19

    move-object/from16 v7, v20

    .line 609
    .end local v19    # "firstInstantUserIds":[I
    .end local v20    # "firstUserIds":[I
    .restart local v7    # "firstUserIds":[I
    .restart local v8    # "firstInstantUserIds":[I
    :goto_313
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getPkg()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->isExternalStorage()Z

    move-result v0

    if-eqz v0, :cond_38c

    .line 610
    if-nez p10, :cond_34c

    .line 611
    iget-object v0, v11, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    .line 612
    .local v0, "storage":Landroid/os/storage/StorageManager;
    nop

    .line 615
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getPkg()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v1

    .line 614
    invoke-static {v1}, Landroid/os/storage/StorageManager;->convert(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    .line 615
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 613
    invoke-virtual {v0, v1}, Landroid/os/storage/StorageManager;->findVolumeByUuid(Ljava/lang/String;)Landroid/os/storage/VolumeInfo;

    move-result-object v1

    .line 616
    .local v1, "volume":Landroid/os/storage/VolumeInfo;
    nop

    .line 617
    const/4 v6, 0x1

    invoke-static {v1, v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->getPackageExternalStorageType(Landroid/os/storage/VolumeInfo;Z)I

    move-result v2

    .line 620
    .local v2, "packageExternalStorageType":I
    if-eqz v2, :cond_34d

    .line 621
    const/16 v3, 0xb5

    invoke-static {v3, v2, v13}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;)V

    goto :goto_34d

    .line 610
    .end local v0    # "storage":Landroid/os/storage/StorageManager;
    .end local v1    # "volume":Landroid/os/storage/VolumeInfo;
    .end local v2    # "packageExternalStorageType":I
    :cond_34c
    const/4 v6, 0x1

    .line 626
    :cond_34d
    :goto_34d
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_36a

    .line 627
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is external"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    :cond_36a
    if-nez p11, :cond_38c

    .line 630
    filled-new-array/range {p3 .. p3}, [Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 631
    .local v9, "pkgNames":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getPkg()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v0

    move-object v10, v0

    .line 632
    .local v10, "uids":[I
    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v9

    move-object v5, v10

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/BroadcastHelper;->sendResourcesChangedBroadcast(Lcom/android/server/pm/Computer;ZZ[Ljava/lang/String;[I)V

    .line 634
    invoke-direct {v11, v6, v6, v9, v10}, Lcom/android/server/pm/BroadcastHelper;->notifyResourcesChanged(ZZ[Ljava/lang/String;[I)V

    .line 638
    .end local v9    # "pkgNames":[Ljava/lang/String;
    .end local v10    # "uids":[I
    .end local v21    # "appId":I
    .end local v22    # "isSystem":Z
    .end local v23    # "isVirtualPreload":Z
    .end local v26    # "newBroadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    :cond_38c
    goto :goto_3d0

    .line 639
    .end local v7    # "firstUserIds":[I
    .end local v8    # "firstInstantUserIds":[I
    .end local v12    # "installerPackageName":Ljava/lang/String;
    .end local v29    # "updateUserIds":[I
    .restart local v19    # "firstInstantUserIds":[I
    .restart local v20    # "firstUserIds":[I
    .restart local v25    # "installerPackageName":Ljava/lang/String;
    .local v26, "updateUserIds":[I
    :cond_38d
    move-object/from16 v8, v19

    move-object/from16 v7, v20

    move-object/from16 v12, v25

    move-object/from16 v29, v26

    .end local v19    # "firstInstantUserIds":[I
    .end local v20    # "firstUserIds":[I
    .end local v25    # "installerPackageName":Ljava/lang/String;
    .end local v26    # "updateUserIds":[I
    .restart local v7    # "firstUserIds":[I
    .restart local v8    # "firstInstantUserIds":[I
    .restart local v12    # "installerPackageName":Ljava/lang/String;
    .restart local v29    # "updateUserIds":[I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/pm/InstallRequest;->getLibraryConsumers()Ljava/util/ArrayList;

    move-result-object v9

    .line 640
    .local v9, "libraryConsumers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    invoke-static {v9}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_3d0

    .line 642
    xor-int/lit8 v3, p10, 0x1

    .line 643
    .local v3, "dontKillApp":Z
    const/4 v0, 0x0

    move v10, v0

    .local v10, "i":I
    :goto_3a3
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v10, v0, :cond_3d0

    .line 644
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/android/server/pm/pkg/AndroidPackage;

    .line 646
    .local v15, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    .line 648
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 649
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v5

    .line 646
    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/pm/BroadcastHelper;->sendPackageChangedBroadcast(Lcom/android/server/pm/Computer;Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;)V

    .line 643
    .end local v15    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    add-int/lit8 v10, v10, 0x1

    goto :goto_3a3

    .line 653
    .end local v3    # "dontKillApp":Z
    .end local v9    # "libraryConsumers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    .end local v10    # "i":I
    :cond_3d0
    :goto_3d0
    return-void
.end method

.method sendPreferredActivityChangedBroadcast(I)V
    .registers 4
    .param p1, "userId"    # I

    .line 414
    iget-object v0, p0, Lcom/android/server/pm/BroadcastHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda9;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 430
    return-void
.end method

.method sendResourcesChangedBroadcast(Lcom/android/server/pm/Computer;ZZ[Ljava/lang/String;[I)V
    .registers 23
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "mediaStatus"    # Z
    .param p3, "replacing"    # Z
    .param p4, "pkgNames"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "uids"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 231
    move/from16 v0, p3

    invoke-static/range {p4 .. p4}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_50

    invoke-static/range {p5 .. p5}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v1

    if-eqz v1, :cond_13

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    goto :goto_54

    .line 234
    :cond_13
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 235
    .local v1, "extras":Landroid/os/Bundle;
    const-string v2, "android.intent.extra.changed_package_list"

    move-object/from16 v14, p4

    invoke-virtual {v1, v2, v14}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 236
    const-string v2, "android.intent.extra.changed_uid_list"

    move-object/from16 v15, p5

    invoke-virtual {v1, v2, v15}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 237
    if-eqz v0, :cond_2d

    .line 238
    const-string v2, "android.intent.extra.REPLACING"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 240
    :cond_2d
    if-eqz p2, :cond_33

    const-string v2, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    move-object v3, v2

    goto :goto_36

    .line 241
    :cond_33
    const-string v2, "android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE"

    move-object v3, v2

    :goto_36
    nop

    .line 242
    .local v3, "action":Ljava/lang/String;
    new-instance v12, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda3;

    move-object/from16 v13, p1

    invoke-direct {v12, v13}, Lcom/android/server/pm/BroadcastHelper$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/pm/Computer;)V

    const/16 v16, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p0

    move-object v5, v1

    move-object/from16 v13, v16

    invoke-virtual/range {v2 .. v13}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Ljava/util/function/BiFunction;Landroid/os/Bundle;)V

    .line 248
    return-void

    .line 231
    .end local v1    # "extras":Landroid/os/Bundle;
    .end local v3    # "action":Ljava/lang/String;
    :cond_50
    move-object/from16 v14, p4

    move-object/from16 v15, p5

    .line 232
    :goto_54
    return-void
.end method

.method sendResourcesChangedBroadcastAndNotify(Lcom/android/server/pm/Computer;ZZLjava/util/ArrayList;)V
    .registers 14
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "mediaStatus"    # Z
    .param p3, "replacing"    # Z
    .param p4    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            "ZZ",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;)V"
        }
    .end annotation

    .line 1113
    .local p4, "packages":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1114
    .local v0, "size":I
    new-array v7, v0, [Ljava/lang/String;

    .line 1115
    .local v7, "packageNames":[Ljava/lang/String;
    new-array v8, v0, [I

    .line 1116
    .local v8, "packageUids":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    if-ge v1, v0, :cond_20

    .line 1117
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/AndroidPackage;

    .line 1118
    .local v2, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v7, v1

    .line 1119
    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v3

    aput v3, v8, v1

    .line 1116
    .end local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_20
    nop

    .line 1121
    .end local v1    # "i":I
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, v7

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/BroadcastHelper;->sendResourcesChangedBroadcast(Lcom/android/server/pm/Computer;ZZ[Ljava/lang/String;[I)V

    .line 1123
    invoke-direct {p0, p2, p3, v7, v8}, Lcom/android/server/pm/BroadcastHelper;->notifyResourcesChanged(ZZ[Ljava/lang/String;[I)V

    .line 1124
    return-void
.end method

.method sendSessionCommitBroadcast(Lcom/android/server/pm/Computer;Landroid/content/pm/PackageInstaller$SessionInfo;ILjava/lang/String;)V
    .registers 15
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "sessionInfo"    # Landroid/content/pm/PackageInstaller$SessionInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .param p4, "appPredictionServicePackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 359
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->getInstance()Lcom/android/server/pm/UserManagerService;

    move-result-object v0

    .line 360
    .local v0, "ums":Lcom/android/server/pm/UserManagerService;
    if-eqz v0, :cond_c

    invoke-virtual {p2}, Landroid/content/pm/PackageInstaller$SessionInfo;->isStaged()Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_6c

    .line 363
    :cond_d
    invoke-virtual {v0, p3}, Lcom/android/server/pm/UserManagerService;->getProfileParent(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 364
    .local v1, "parent":Landroid/content/pm/UserInfo;
    if-eqz v1, :cond_16

    iget v2, v1, Landroid/content/pm/UserInfo;->id:I

    goto :goto_17

    :cond_16
    move v2, p3

    .line 365
    .local v2, "launcherUserId":I
    :goto_17
    invoke-interface {p1, v2}, Lcom/android/server/pm/Computer;->getDefaultHomeActivity(I)Landroid/content/ComponentName;

    move-result-object v3

    .line 366
    .local v3, "launcherComponent":Landroid/content/ComponentName;
    const-string v4, "android.intent.extra.USER"

    const-string v5, "android.content.pm.extra.SESSION"

    const-string v6, "android.content.pm.action.SESSION_COMMITTED"

    if-eqz v3, :cond_4b

    invoke-virtual {p0, v3, p3}, Lcom/android/server/pm/BroadcastHelper;->canLauncherAccessProfile(Landroid/content/ComponentName;I)Z

    move-result v7

    if-eqz v7, :cond_4b

    .line 367
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 368
    invoke-virtual {v7, v5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v7

    .line 369
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v8

    invoke-virtual {v7, v4, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v7

    .line 370
    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v7

    .line 371
    .local v7, "launcherIntent":Landroid/content/Intent;
    iget-object v8, p0, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v9

    invoke-virtual {v8, v7, v9}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 373
    .end local v7    # "launcherIntent":Landroid/content/Intent;
    :cond_4b
    if-eqz p4, :cond_6b

    .line 374
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 375
    invoke-virtual {v7, v5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v5

    .line 376
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v4

    .line 377
    invoke-virtual {v4, p4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 378
    .local v4, "predictorIntent":Landroid/content/Intent;
    iget-object v5, p0, Lcom/android/server/pm/BroadcastHelper;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 380
    .end local v4    # "predictorIntent":Landroid/content/Intent;
    :cond_6b
    return-void

    .line 361
    .end local v1    # "parent":Landroid/content/pm/UserInfo;
    .end local v2    # "launcherUserId":I
    .end local v3    # "launcherComponent":Landroid/content/ComponentName;
    :goto_6c
    return-void
.end method

.method sendSystemPackageUpdatedBroadcasts(Lcom/android/server/pm/PackageRemovedInfo;)V
    .registers 19
    .param p1, "packageRemovedInfo"    # Lcom/android/server/pm/PackageRemovedInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 886
    move-object/from16 v0, p1

    iget-boolean v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mIsRemovedPackageSystemUpdate:Z

    if-nez v1, :cond_7

    .line 887
    return-void

    .line 890
    :cond_7
    iget-object v1, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    .line 891
    .local v1, "removedPackage":Ljava/lang/String;
    iget-object v13, v0, Lcom/android/server/pm/PackageRemovedInfo;->mInstallerPackageName:Ljava/lang/String;

    .line 892
    .local v13, "installerPackageName":Ljava/lang/String;
    iget-object v14, v0, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastAllowList:Landroid/util/SparseArray;

    .line 894
    .local v14, "broadcastAllowList":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    new-instance v2, Landroid/os/Bundle;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/os/Bundle;-><init>(I)V

    move-object v15, v2

    .line 895
    .local v15, "extras":Landroid/os/Bundle;
    const-string v2, "android.intent.extra.UID"

    iget v3, v0, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    invoke-virtual {v15, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 896
    const-string v2, "android.intent.extra.REPLACING"

    const/4 v3, 0x1

    invoke-virtual {v15, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 897
    const/4 v10, 0x0

    const/4 v12, 0x0

    const-string v3, "android.intent.action.PACKAGE_ADDED"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v2, p0

    move-object v4, v1

    move-object v5, v15

    move-object v11, v14

    invoke-virtual/range {v2 .. v12}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 900
    if-eqz v13, :cond_48

    .line 901
    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v3, "android.intent.action.PACKAGE_ADDED"

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v2, p0

    move-object v4, v1

    move-object v5, v15

    move-object v7, v13

    invoke-virtual/range {v2 .. v12}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 905
    const-string v3, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual/range {v2 .. v12}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 910
    :cond_48
    const/4 v10, 0x0

    const/4 v12, 0x0

    const-string v3, "android.intent.action.PACKAGE_REPLACED"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v2, p0

    move-object v4, v1

    move-object v5, v15

    move-object v11, v14

    invoke-virtual/range {v2 .. v12}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 912
    nop

    .line 914
    const/16 v2, 0x137

    move-object/from16 v12, p0

    invoke-direct {v12, v2}, Lcom/android/server/pm/BroadcastHelper;->getTemporaryBroadcastOptionsForSystemPackageUpdate(I)Landroid/app/BroadcastOptions;

    move-result-object v2

    .line 915
    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v16

    .line 912
    const-string v3, "android.intent.action.MY_PACKAGE_REPLACED"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p0

    move-object v7, v1

    move-object/from16 v12, v16

    invoke-virtual/range {v2 .. v12}, Lcom/android/server/pm/BroadcastHelper;->sendPackageBroadcastAndNotify(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    .line 916
    return-void
.end method
