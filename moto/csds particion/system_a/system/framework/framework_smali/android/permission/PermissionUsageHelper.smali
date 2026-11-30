.class public Landroid/permission/PermissionUsageHelper;
.super Ljava/lang/Object;
.source "PermissionUsageHelper.java"

# interfaces
.implements Landroid/app/AppOpsManager$OnOpActiveChangedListener;
.implements Landroid/app/AppOpsManager$OnOpStartedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/permission/PermissionUsageHelper$AccessChainLink;,
        Landroid/permission/PermissionUsageHelper$OpUsage;
    }
.end annotation


# static fields
.field private static final blacklist CAMERA_OPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist DEFAULT_RECENT_TIME_MS:J = 0x3a98L

.field private static final blacklist DEFAULT_RUNNING_TIME_MS:J = 0x1388L

.field private static final blacklist LOCATION_OPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist LOG_TAG:Ljava/lang/String;

.field private static final blacklist MIC_OPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist PROPERTY_CAMERA_MIC_ICONS_ENABLED:Ljava/lang/String; = "camera_mic_icons_enabled"

.field private static final blacklist PROPERTY_LOCATION_INDICATORS_ENABLED:Ljava/lang/String; = "location_indicators_enabled"

.field private static final blacklist RECENT_ACCESS_TIME_MS:Ljava/lang/String; = "recent_access_time_ms"

.field private static final blacklist RUNNING_ACCESS_TIME_MS:Ljava/lang/String; = "running_access_time_ms"

.field private static final blacklist SYSTEM_PKG:Ljava/lang/String; = "android"


# instance fields
.field private blacklist mAppOpsManager:Landroid/app/AppOpsManager;

.field private final blacklist mAttributionChains:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/ArrayList<",
            "Landroid/permission/PermissionUsageHelper$AccessChainLink;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mPkgManager:Landroid/content/pm/PackageManager;

.field private blacklist mUserContexts:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mVirtualDeviceManager:Landroid/companion/virtual/VirtualDeviceManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 82
    const-class v0, Landroid/permission/PermissionUsageHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/permission/PermissionUsageHelper;->LOG_TAG:Ljava/lang/String;

    .line 130
    const-string v0, "android:coarse_location"

    const-string v1, "android:fine_location"

    invoke-static {v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/permission/PermissionUsageHelper;->LOCATION_OPS:Ljava/util/List;

    .line 135
    const-string v0, "android:receive_ambient_trigger_audio"

    const-string v1, "android:record_audio"

    const-string v2, "android:phone_call_microphone"

    invoke-static {v2, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/permission/PermissionUsageHelper;->MIC_OPS:Ljava/util/List;

    .line 141
    const-string v0, "android:phone_call_camera"

    const-string v1, "android:camera"

    invoke-static {v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/permission/PermissionUsageHelper;->CAMERA_OPS:Ljava/util/List;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    .line 179
    iput-object p1, p0, Landroid/permission/PermissionUsageHelper;->mContext:Landroid/content/Context;

    .line 180
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Landroid/permission/PermissionUsageHelper;->mPkgManager:Landroid/content/pm/PackageManager;

    .line 181
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Landroid/permission/PermissionUsageHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 182
    const-class v0, Landroid/companion/virtual/VirtualDeviceManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/companion/virtual/VirtualDeviceManager;

    iput-object v0, p0, Landroid/permission/PermissionUsageHelper;->mVirtualDeviceManager:Landroid/companion/virtual/VirtualDeviceManager;

    .line 183
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/permission/PermissionUsageHelper;->mUserContexts:Landroid/util/ArrayMap;

    .line 184
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mUserContexts:Landroid/util/ArrayMap;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    iget-object v2, p0, Landroid/permission/PermissionUsageHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    const-string v0, "android:camera"

    const-string v1, "android:record_audio"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 187
    .local v0, "opStrs":[Ljava/lang/String;
    iget-object v1, p0, Landroid/permission/PermissionUsageHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-virtual {p1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v1, v0, v2, p0}, Landroid/app/AppOpsManager;->startWatchingActive([Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    .line 188
    const/16 v1, 0x1a

    const/16 v2, 0x1b

    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 189
    .local v1, "ops":[I
    iget-object v2, p0, Landroid/permission/PermissionUsageHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-virtual {v2, v1, p0}, Landroid/app/AppOpsManager;->startWatchingStarted([ILandroid/app/AppOpsManager$OnOpStartedListener;)V

    .line 190
    return-void
.end method

.method private blacklist addLinkToChainIfNotPresentLocked(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;II)V
    .registers 15
    .param p1, "op"    # Ljava/lang/String;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "uid"    # I
    .param p4, "attributionTag"    # Ljava/lang/String;
    .param p5, "attributionFlags"    # I
    .param p6, "attributionChainId"    # I

    .line 268
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    .line 269
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/permission/PermissionUsageHelper$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/permission/PermissionUsageHelper$$ExternalSyntheticLambda0;-><init>()V

    .line 268
    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 270
    .local v0, "currentChain":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/permission/PermissionUsageHelper$AccessChainLink;>;"
    new-instance v7, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p4

    move v5, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Landroid/permission/PermissionUsageHelper$AccessChainLink;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 273
    .local v1, "link":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 274
    return-void

    .line 277
    :cond_23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 278
    .local v2, "currSize":I
    if-eqz v2, :cond_61

    invoke-virtual {v1}, Landroid/permission/PermissionUsageHelper$AccessChainLink;->isEnd()Z

    move-result v3

    if-nez v3, :cond_61

    add-int/lit8 v3, v2, -0x1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    invoke-virtual {v3}, Landroid/permission/PermissionUsageHelper$AccessChainLink;->isEnd()Z

    move-result v3

    if-nez v3, :cond_3e

    goto :goto_61

    .line 282
    :cond_3e
    invoke-virtual {v1}, Landroid/permission/PermissionUsageHelper$AccessChainLink;->isStart()Z

    move-result v3

    if-eqz v3, :cond_49

    .line 283
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_64

    .line 284
    :cond_49
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    invoke-virtual {v3}, Landroid/permission/PermissionUsageHelper$AccessChainLink;->isEnd()Z

    move-result v3

    if-eqz v3, :cond_64

    .line 286
    add-int/lit8 v3, v2, -0x1

    invoke-virtual {v0, v3, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_64

    .line 281
    :cond_61
    :goto_61
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 288
    :cond_64
    :goto_64
    return-void
.end method

.method private blacklist formatLabelList(Ljava/util/List;)Ljava/lang/CharSequence;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Ljava/lang/CharSequence;"
        }
    .end annotation

    .line 584
    .local p1, "labels":Ljava/util/List;, "Ljava/util/List<Ljava/lang/CharSequence;>;"
    invoke-static {}, Landroid/icu/text/ListFormatter;->getInstance()Landroid/icu/text/ListFormatter;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/icu/text/ListFormatter;->format(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getGroupForOp(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "op"    # Ljava/lang/String;

    .line 147
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_76

    :cond_7
    goto :goto_4e

    :sswitch_8
    const-string v0, "android:camera"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_4f

    :sswitch_12
    const-string v0, "android:phone_call_camera"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    goto :goto_4f

    :sswitch_1c
    const-string v0, "android:record_audio"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_4f

    :sswitch_26
    const-string v0, "android:receive_ambient_trigger_audio"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_4f

    :sswitch_30
    const-string v0, "android:phone_call_microphone"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto :goto_4f

    :sswitch_3a
    const-string v0, "android:fine_location"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    goto :goto_4f

    :sswitch_44
    const-string v0, "android:coarse_location"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x5

    goto :goto_4f

    :goto_4e
    const/4 v0, -0x1

    :goto_4f
    packed-switch v0, :pswitch_data_94

    .line 160
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown app op: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 158
    :pswitch_6b
    const-string v0, "android.permission-group.LOCATION"

    return-object v0

    .line 155
    :pswitch_6e
    return-object p0

    .line 152
    :pswitch_6f
    const-string v0, "android.permission-group.CAMERA"

    return-object v0

    .line 150
    :pswitch_72
    const-string v0, "android.permission-group.MICROPHONE"

    return-object v0

    nop

    :sswitch_data_76
    .sparse-switch
        -0x639fe5c6 -> :sswitch_44
        -0xc86dd31 -> :sswitch_3a
        0x8da560f -> :sswitch_30
        0x268c0901 -> :sswitch_26
        0x47019993 -> :sswitch_1c
        0x52e1ba8a -> :sswitch_12
        0x5b14ae90 -> :sswitch_8
    .end sparse-switch

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_72
        :pswitch_72
        :pswitch_6f
        :pswitch_6e
        :pswitch_6e
        :pswitch_6b
        :pswitch_6b
    .end packed-switch
.end method

.method private blacklist getOpUsagesByDevice(Ljava/util/List;Ljava/lang/String;)Ljava/util/Map;
    .registers 47
    .param p2, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/permission/PermissionUsageHelper$OpUsage;",
            ">;>;"
        }
    .end annotation

    .line 488
    .local p1, "opNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    :try_start_6
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/permission/flags/Flags;->deviceAwarePermissionApisEnabled()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 489
    iget-object v0, v1, Landroid/permission/PermissionUsageHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Landroid/app/AppOpsManager;->getPackagesForOps([Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .local v0, "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    goto :goto_45

    .line 491
    .end local v0    # "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    :cond_1f
    const-string v0, "default:0"

    invoke-static {v3, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 493
    sget-object v0, Landroid/permission/PermissionUsageHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "device_aware_permission_apis_enabled flag not enabled when deviceId is not default"

    invoke-static {v0, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 498
    :cond_33
    iget-object v0, v1, Landroid/permission/PermissionUsageHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/app/AppOpsManager;->getPackagesForOps([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_45
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_45} :catch_216

    .line 503
    .restart local v0    # "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    :goto_45
    nop

    .line 505
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 506
    .local v4, "now":J
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v6}, Landroid/permission/PermissionUsageHelper;->getRecentThreshold(Ljava/lang/Long;)J

    move-result-wide v6

    .line 507
    .local v6, "recentThreshold":J
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v8}, Landroid/permission/PermissionUsageHelper;->getRunningThreshold(Ljava/lang/Long;)J

    move-result-wide v8

    .line 508
    .local v8, "runningThreshold":J
    const/16 v10, 0xd

    .line 509
    .local v10, "opFlags":I
    new-instance v11, Landroid/util/ArrayMap;

    invoke-direct {v11}, Landroid/util/ArrayMap;-><init>()V

    .line 511
    .local v11, "usages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v12

    .line 512
    .local v12, "numPkgOps":I
    const/4 v13, 0x0

    .local v13, "pkgOpNum":I
    :goto_66
    if-ge v13, v12, :cond_1dd

    .line 513
    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/app/AppOpsManager$PackageOps;

    .line 514
    .local v14, "pkgOps":Landroid/app/AppOpsManager$PackageOps;
    invoke-virtual {v14}, Landroid/app/AppOpsManager$PackageOps;->getUid()I

    move-result v24

    .line 515
    .local v24, "uid":I
    invoke-static/range {v24 .. v24}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v25

    .line 516
    .local v25, "user":Landroid/os/UserHandle;
    invoke-virtual {v14}, Landroid/app/AppOpsManager$PackageOps;->getPackageName()Ljava/lang/String;

    move-result-object v26

    .line 518
    .local v26, "packageName":Ljava/lang/String;
    invoke-virtual {v14}, Landroid/app/AppOpsManager$PackageOps;->getOps()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    .line 519
    .local v15, "numOpEntries":I
    const/16 v16, 0x0

    move-object/from16 v27, v0

    move/from16 v0, v16

    .local v0, "opEntryNum":I
    .local v27, "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    :goto_88
    if-ge v0, v15, :cond_1c9

    .line 520
    invoke-virtual {v14}, Landroid/app/AppOpsManager$PackageOps;->getOps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager$OpEntry;

    .line 521
    .local v1, "opEntry":Landroid/app/AppOpsManager$OpEntry;
    invoke-virtual {v1}, Landroid/app/AppOpsManager$OpEntry;->getOpStr()Ljava/lang/String;

    move-result-object v37

    .line 522
    .local v37, "op":Ljava/lang/String;
    new-instance v2, Ljava/util/ArrayList;

    .line 523
    invoke-virtual {v1}, Landroid/app/AppOpsManager$OpEntry;->getAttributedOpEntries()Ljava/util/Map;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 526
    .local v2, "attributionTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v1}, Landroid/app/AppOpsManager$OpEntry;->getAttributedOpEntries()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    .line 527
    .local v3, "numAttrEntries":I
    const/16 v16, 0x0

    move/from16 v38, v12

    move/from16 v12, v16

    .local v12, "attrOpEntryNum":I
    .local v38, "numPkgOps":I
    :goto_b3
    if-ge v12, v3, :cond_1b1

    .line 528
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v39, v2

    .end local v2    # "attributionTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v39, "attributionTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v2, v16

    check-cast v2, Ljava/lang/String;

    .line 529
    .local v2, "attributionTag":Ljava/lang/String;
    nop

    .line 530
    move/from16 v40, v3

    .end local v3    # "numAttrEntries":I
    .local v40, "numAttrEntries":I
    invoke-virtual {v1}, Landroid/app/AppOpsManager$OpEntry;->getAttributedOpEntries()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AppOpsManager$AttributedOpEntry;

    .line 532
    .local v3, "attrOpEntry":Landroid/app/AppOpsManager$AttributedOpEntry;
    invoke-virtual {v3, v10}, Landroid/app/AppOpsManager$AttributedOpEntry;->getLastAccessTime(I)J

    move-result-wide v16

    .line 533
    .local v16, "lastAccessTime":J
    invoke-virtual {v3}, Landroid/app/AppOpsManager$AttributedOpEntry;->isRunning()Z

    move-result v18

    if-eqz v18, :cond_db

    .line 534
    move-wide/from16 v16, v4

    move-wide/from16 v41, v16

    goto :goto_dd

    .line 533
    :cond_db
    move-wide/from16 v41, v16

    .line 537
    .end local v16    # "lastAccessTime":J
    .local v41, "lastAccessTime":J
    :goto_dd
    cmp-long v16, v41, v6

    if-gez v16, :cond_f1

    invoke-virtual {v3}, Landroid/app/AppOpsManager$AttributedOpEntry;->isRunning()Z

    move-result v16

    if-nez v16, :cond_f1

    .line 538
    move-object/from16 v29, v1

    move-wide/from16 v18, v4

    move-wide/from16 v22, v6

    move/from16 v31, v15

    goto/16 :goto_1a1

    .line 541
    :cond_f1
    invoke-virtual {v3}, Landroid/app/AppOpsManager$AttributedOpEntry;->isRunning()Z

    move-result v16

    if-nez v16, :cond_ff

    cmp-long v16, v41, v8

    if-ltz v16, :cond_fc

    goto :goto_ff

    :cond_fc
    const/16 v16, 0x0

    goto :goto_101

    :cond_ff
    :goto_ff
    const/16 v16, 0x1

    :goto_101
    move/from16 v35, v16

    .line 544
    .local v35, "isRunning":Z
    const/16 v16, 0x0

    .line 545
    .local v16, "proxyUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    invoke-virtual {v3, v10}, Landroid/app/AppOpsManager$AttributedOpEntry;->getLastProxyInfo(I)Landroid/app/AppOpsManager$OpEventProxyInfo;

    move-result-object v43

    .line 546
    .local v43, "proxy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    if-eqz v43, :cond_12f

    invoke-virtual/range {v43 .. v43}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getPackageName()Ljava/lang/String;

    move-result-object v17

    if-eqz v17, :cond_12f

    .line 547
    new-instance v17, Landroid/permission/PermissionUsageHelper$OpUsage;

    invoke-virtual/range {v43 .. v43}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getPackageName()Ljava/lang/String;

    move-result-object v29

    invoke-virtual/range {v43 .. v43}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getAttributionTag()Ljava/lang/String;

    move-result-object v30

    .line 548
    invoke-virtual/range {v43 .. v43}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getUid()I

    move-result v32

    const/16 v36, 0x0

    move-object/from16 v28, v17

    move-object/from16 v31, v37

    move-wide/from16 v33, v41

    invoke-direct/range {v28 .. v36}, Landroid/permission/PermissionUsageHelper$OpUsage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZLandroid/permission/PermissionUsageHelper$OpUsage;)V

    move-object/from16 v16, v17

    move-object/from16 v28, v16

    goto :goto_131

    .line 551
    :cond_12f
    move-object/from16 v28, v16

    .end local v16    # "proxyUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .local v28, "proxyUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    :goto_131
    move-object/from16 v29, v1

    .end local v1    # "opEntry":Landroid/app/AppOpsManager$OpEntry;
    .local v29, "opEntry":Landroid/app/AppOpsManager$OpEntry;
    invoke-static/range {v37 .. v37}, Landroid/permission/PermissionUsageHelper;->getGroupForOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 552
    .local v1, "permGroupName":Ljava/lang/String;
    new-instance v30, Landroid/permission/PermissionUsageHelper$OpUsage;

    move/from16 v31, v15

    .end local v15    # "numOpEntries":I
    .local v31, "numOpEntries":I
    move-object/from16 v15, v30

    move-object/from16 v16, v26

    move-object/from16 v17, v2

    move-object/from16 v18, v37

    move/from16 v19, v24

    move-wide/from16 v20, v41

    move/from16 v22, v35

    move-object/from16 v23, v28

    invoke-direct/range {v15 .. v23}, Landroid/permission/PermissionUsageHelper$OpUsage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZLandroid/permission/PermissionUsageHelper$OpUsage;)V

    .line 555
    .local v15, "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    invoke-virtual {v15}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v16

    .end local v2    # "attributionTag":Ljava/lang/String;
    .local v17, "attributionTag":Ljava/lang/String;
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 556
    .local v2, "packageAttr":Ljava/lang/Integer;
    invoke-interface {v11, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_172

    .line 557
    new-instance v16, Landroid/util/ArrayMap;

    invoke-direct/range {v16 .. v16}, Landroid/util/ArrayMap;-><init>()V

    move-object/from16 v18, v16

    .line 558
    .local v18, "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    move-object/from16 v16, v3

    move-object/from16 v3, v18

    .end local v18    # "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .local v3, "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .local v16, "attrOpEntry":Landroid/app/AppOpsManager$AttributedOpEntry;
    invoke-virtual {v3, v2, v15}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    invoke-interface {v11, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 560
    .end local v3    # "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    move-wide/from16 v18, v4

    move-wide/from16 v22, v6

    goto :goto_1a1

    .line 561
    .end local v16    # "attrOpEntry":Landroid/app/AppOpsManager$AttributedOpEntry;
    .local v3, "attrOpEntry":Landroid/app/AppOpsManager$AttributedOpEntry;
    :cond_172
    move-object/from16 v16, v3

    .line 562
    .end local v3    # "attrOpEntry":Landroid/app/AppOpsManager$AttributedOpEntry;
    .restart local v16    # "attrOpEntry":Landroid/app/AppOpsManager$AttributedOpEntry;
    invoke-interface {v11, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 563
    .local v3, "permGroupUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_188

    .line 564
    invoke-interface {v3, v2, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-wide/from16 v18, v4

    move-wide/from16 v22, v6

    goto :goto_1a1

    .line 565
    :cond_188
    move-wide/from16 v18, v4

    .end local v4    # "now":J
    .local v18, "now":J
    iget-wide v4, v15, Landroid/permission/PermissionUsageHelper$OpUsage;->lastAccessTime:J

    .line 566
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v21, v1

    .end local v1    # "permGroupName":Ljava/lang/String;
    .local v21, "permGroupName":Ljava/lang/String;
    move-object/from16 v1, v20

    check-cast v1, Landroid/permission/PermissionUsageHelper$OpUsage;

    move-wide/from16 v22, v6

    .end local v6    # "recentThreshold":J
    .local v22, "recentThreshold":J
    iget-wide v6, v1, Landroid/permission/PermissionUsageHelper$OpUsage;->lastAccessTime:J

    cmp-long v1, v4, v6

    if-lez v1, :cond_1a1

    .line 567
    invoke-interface {v3, v2, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    .end local v2    # "packageAttr":Ljava/lang/Integer;
    .end local v3    # "permGroupUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .end local v15    # "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .end local v16    # "attrOpEntry":Landroid/app/AppOpsManager$AttributedOpEntry;
    .end local v17    # "attributionTag":Ljava/lang/String;
    .end local v21    # "permGroupName":Ljava/lang/String;
    .end local v28    # "proxyUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .end local v35    # "isRunning":Z
    .end local v41    # "lastAccessTime":J
    .end local v43    # "proxy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    :cond_1a1
    :goto_1a1
    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v4, v18

    move-wide/from16 v6, v22

    move-object/from16 v1, v29

    move/from16 v15, v31

    move-object/from16 v2, v39

    move/from16 v3, v40

    goto/16 :goto_b3

    .end local v18    # "now":J
    .end local v22    # "recentThreshold":J
    .end local v29    # "opEntry":Landroid/app/AppOpsManager$OpEntry;
    .end local v31    # "numOpEntries":I
    .end local v39    # "attributionTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v40    # "numAttrEntries":I
    .local v1, "opEntry":Landroid/app/AppOpsManager$OpEntry;
    .local v2, "attributionTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v3, "numAttrEntries":I
    .restart local v4    # "now":J
    .restart local v6    # "recentThreshold":J
    .local v15, "numOpEntries":I
    :cond_1b1
    move-object/from16 v29, v1

    move-object/from16 v39, v2

    move/from16 v40, v3

    move-wide/from16 v18, v4

    move-wide/from16 v22, v6

    move/from16 v31, v15

    .line 519
    .end local v1    # "opEntry":Landroid/app/AppOpsManager$OpEntry;
    .end local v2    # "attributionTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "numAttrEntries":I
    .end local v4    # "now":J
    .end local v6    # "recentThreshold":J
    .end local v12    # "attrOpEntryNum":I
    .end local v15    # "numOpEntries":I
    .end local v37    # "op":Ljava/lang/String;
    .restart local v18    # "now":J
    .restart local v22    # "recentThreshold":J
    .restart local v31    # "numOpEntries":I
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v12, v38

    goto/16 :goto_88

    .end local v18    # "now":J
    .end local v22    # "recentThreshold":J
    .end local v31    # "numOpEntries":I
    .end local v38    # "numPkgOps":I
    .restart local v4    # "now":J
    .restart local v6    # "recentThreshold":J
    .local v12, "numPkgOps":I
    .restart local v15    # "numOpEntries":I
    :cond_1c9
    move-wide/from16 v18, v4

    move-wide/from16 v22, v6

    move/from16 v38, v12

    move/from16 v31, v15

    .line 512
    .end local v0    # "opEntryNum":I
    .end local v4    # "now":J
    .end local v6    # "recentThreshold":J
    .end local v12    # "numPkgOps":I
    .end local v14    # "pkgOps":Landroid/app/AppOpsManager$PackageOps;
    .end local v15    # "numOpEntries":I
    .end local v24    # "uid":I
    .end local v25    # "user":Landroid/os/UserHandle;
    .end local v26    # "packageName":Ljava/lang/String;
    .restart local v18    # "now":J
    .restart local v22    # "recentThreshold":J
    .restart local v38    # "numPkgOps":I
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, v27

    goto/16 :goto_66

    .end local v18    # "now":J
    .end local v22    # "recentThreshold":J
    .end local v27    # "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    .end local v38    # "numPkgOps":I
    .local v0, "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    .restart local v4    # "now":J
    .restart local v6    # "recentThreshold":J
    .restart local v12    # "numPkgOps":I
    :cond_1dd
    move-object/from16 v27, v0

    move-wide/from16 v18, v4

    move-wide/from16 v22, v6

    move/from16 v38, v12

    .line 574
    .end local v0    # "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    .end local v4    # "now":J
    .end local v6    # "recentThreshold":J
    .end local v12    # "numPkgOps":I
    .end local v13    # "pkgOpNum":I
    .restart local v18    # "now":J
    .restart local v22    # "recentThreshold":J
    .restart local v27    # "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    .restart local v38    # "numPkgOps":I
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 575
    .local v0, "flattenedUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 576
    .local v1, "permGroups":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1f4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_215

    .line 577
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 578
    .local v3, "permGroupName":Ljava/lang/String;
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v11, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 576
    .end local v3    # "permGroupName":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f4

    .line 580
    .end local v2    # "i":I
    :cond_215
    return-object v0

    .line 500
    .end local v0    # "flattenedUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    .end local v1    # "permGroups":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "runningThreshold":J
    .end local v10    # "opFlags":I
    .end local v11    # "usages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    .end local v18    # "now":J
    .end local v22    # "recentThreshold":J
    .end local v27    # "ops":Ljava/util/List;, "Ljava/util/List<Landroid/app/AppOpsManager$PackageOps;>;"
    .end local v38    # "numPkgOps":I
    :catch_216
    move-exception v0

    .line 502
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist getRecentThreshold(Ljava/lang/Long;)J
    .registers 7
    .param p0, "now"    # Ljava/lang/Long;

    .line 121
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-string/jumbo v2, "recent_access_time_ms"

    const-wide/16 v3, 0x3a98

    const-string/jumbo v5, "privacy"

    invoke-static {v5, v2, v3, v4}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private static blacklist getRunningThreshold(Ljava/lang/Long;)J
    .registers 7
    .param p0, "now"    # Ljava/lang/Long;

    .line 126
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-string/jumbo v2, "running_access_time_ms"

    const-wide/16 v3, 0x1388

    const-string/jumbo v5, "privacy"

    invoke-static {v5, v2, v3, v4}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private blacklist getSubattributionLabelsForPackage(Ljava/lang/String;I)Landroid/util/ArrayMap;
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 418
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 419
    .local v0, "attributionLabelMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 421
    .local v1, "user":Landroid/os/UserHandle;
    :try_start_9
    invoke-direct {p0, p1, p2}, Landroid/permission/PermissionUsageHelper;->isSubattributionSupported(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_10

    .line 422
    return-object v0

    .line 424
    :cond_10
    invoke-direct {p0, v1}, Landroid/permission/PermissionUsageHelper;->getUserContext(Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v2

    .line 425
    .local v2, "userContext":Landroid/content/Context;
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 427
    const-wide v4, 0x80001000L    # 1.060999919E-314

    invoke-static {v4, v5}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v4

    .line 425
    invoke-virtual {v3, p1, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 429
    .local v3, "packageInfo":Landroid/content/pm/PackageInfo;
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v4

    .line 430
    .local v4, "pkgContext":Landroid/content/Context;
    iget-object v6, v3, Landroid/content/pm/PackageInfo;->attributions:[Landroid/content/pm/Attribution;

    array-length v7, v6

    :goto_2f
    if-ge v5, v7, :cond_48

    aget-object v8, v6, v5
    :try_end_33
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_33} :catch_49

    .line 432
    .local v8, "attribution":Landroid/content/pm/Attribution;
    :try_start_33
    invoke-virtual {v8}, Landroid/content/pm/Attribution;->getLabel()I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 433
    .local v9, "resourceForLabel":Ljava/lang/String;
    invoke-virtual {v8}, Landroid/content/pm/Attribution;->getTag()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_42
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_33 .. :try_end_42} :catch_44
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_33 .. :try_end_42} :catch_49

    .line 436
    nop

    .end local v9    # "resourceForLabel":Ljava/lang/String;
    goto :goto_45

    .line 434
    :catch_44
    move-exception v9

    .line 430
    .end local v8    # "attribution":Landroid/content/pm/Attribution;
    :goto_45
    add-int/lit8 v5, v5, 0x1

    goto :goto_2f

    .line 440
    .end local v2    # "userContext":Landroid/content/Context;
    .end local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    .end local v4    # "pkgContext":Landroid/content/Context;
    :cond_48
    goto :goto_4a

    .line 438
    :catch_49
    move-exception v2

    .line 441
    :goto_4a
    return-object v0
.end method

.method private blacklist getUniqueUsagesWithLabels(Ljava/lang/String;Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 22
    .param p1, "permGroup"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/permission/PermissionUsageHelper$OpUsage;",
            ">;)",
            "Landroid/util/ArrayMap<",
            "Landroid/permission/PermissionUsageHelper$OpUsage;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 589
    .local p2, "usages":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v4, v0

    .line 591
    .local v4, "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    if-eqz v3, :cond_2e4

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    move-object v10, v4

    goto/16 :goto_2e5

    .line 595
    :cond_17
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v5, v0

    .line 597
    .local v5, "allUsages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v6, v0

    .line 599
    .local v6, "mostRecentUsages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    move-object v7, v0

    .line 601
    .local v7, "proxyPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v8, v0

    .line 603
    .local v8, "proxyLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/util/ArrayList<Ljava/lang/CharSequence;>;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v9, v0

    .line 605
    .local v9, "proxies":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_36
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    if-ge v0, v10, :cond_61

    .line 606
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 607
    .local v10, "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    invoke-virtual {v10}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v5, v11, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 608
    iget-object v11, v10, Landroid/permission/PermissionUsageHelper$OpUsage;->proxy:Landroid/permission/PermissionUsageHelper$OpUsage;

    if-eqz v11, :cond_5e

    .line 609
    iget-object v11, v10, Landroid/permission/PermissionUsageHelper$OpUsage;->proxy:Landroid/permission/PermissionUsageHelper$OpUsage;

    invoke-virtual {v11}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v11, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    .end local v10    # "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_36

    .line 614
    .end local v0    # "i":I
    :cond_61
    const/4 v0, 0x0

    .local v0, "usageNum":I
    :goto_62
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    if-ge v0, v10, :cond_d6

    .line 615
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 616
    .restart local v10    # "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    if-nez v10, :cond_73

    .line 617
    move-object/from16 v16, v4

    goto :goto_cf

    .line 620
    :cond_73
    invoke-virtual {v10}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v11

    .line 623
    .local v11, "usageAttr":I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_a0

    iget-object v12, v10, Landroid/permission/PermissionUsageHelper$OpUsage;->proxy:Landroid/permission/PermissionUsageHelper$OpUsage;

    if-eqz v12, :cond_a0

    const-string v12, "android.permission-group.MICROPHONE"

    .line 624
    invoke-virtual {v12, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_a0

    .line 625
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8, v10, v12}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 626
    invoke-virtual {v10}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 630
    :cond_a0
    invoke-virtual {v10}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v12

    .line 631
    .local v12, "usageId":I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v6, v13}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 632
    .local v13, "lastMostRecent":Landroid/permission/PermissionUsageHelper$OpUsage;
    iget-object v14, v10, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    invoke-direct {v1, v14}, Landroid/permission/PermissionUsageHelper;->shouldShowPackage(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_cd

    if-eqz v13, :cond_c3

    iget-wide v14, v10, Landroid/permission/PermissionUsageHelper$OpUsage;->lastAccessTime:J

    move-object/from16 v16, v4

    .end local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .local v16, "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    iget-wide v3, v13, Landroid/permission/PermissionUsageHelper$OpUsage;->lastAccessTime:J

    cmp-long v3, v14, v3

    if-lez v3, :cond_cf

    goto :goto_c5

    .end local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_c3
    move-object/from16 v16, v4

    .line 634
    .end local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :goto_c5
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v6, v3, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_cf

    .line 632
    .end local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_cd
    move-object/from16 v16, v4

    .line 614
    .end local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .end local v10    # "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .end local v11    # "usageAttr":I
    .end local v12    # "usageId":I
    .end local v13    # "lastMostRecent":Landroid/permission/PermissionUsageHelper$OpUsage;
    .restart local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_cf
    :goto_cf
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v3, p2

    move-object/from16 v4, v16

    goto :goto_62

    .end local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_d6
    move-object/from16 v16, v4

    .line 639
    .end local v0    # "usageNum":I
    .end local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    const/4 v0, 0x0

    move v3, v0

    .local v3, "numStart":I
    :goto_da
    invoke-virtual {v8}, Landroid/util/ArrayMap;->size()I

    move-result v0

    const/4 v10, 0x0

    if-ge v3, v0, :cond_1c0

    .line 640
    invoke-virtual {v8, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 642
    .local v11, "start":Landroid/permission/PermissionUsageHelper$OpUsage;
    invoke-virtual {v11}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 643
    invoke-virtual {v8, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 644
    .local v0, "currentUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    invoke-virtual {v8, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/ArrayList;

    .line 645
    .local v12, "proxyLabelList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/CharSequence;>;"
    if-eqz v0, :cond_1b8

    if-nez v12, :cond_107

    .line 646
    move-object/from16 v10, v16

    goto/16 :goto_1ba

    .line 648
    :cond_107
    const/4 v13, 0x0

    .line 649
    .local v13, "iterNum":I
    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v14

    .line 650
    .local v14, "maxUsages":I
    :goto_10c
    iget-object v15, v0, Landroid/permission/PermissionUsageHelper$OpUsage;->proxy:Landroid/permission/PermissionUsageHelper$OpUsage;

    if-eqz v15, :cond_19a

    .line 652
    iget-object v15, v0, Landroid/permission/PermissionUsageHelper$OpUsage;->proxy:Landroid/permission/PermissionUsageHelper$OpUsage;

    invoke-virtual {v15}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v5, v15}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_133

    .line 653
    iget-object v15, v0, Landroid/permission/PermissionUsageHelper$OpUsage;->proxy:Landroid/permission/PermissionUsageHelper$OpUsage;

    invoke-virtual {v15}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v5, v15}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    move-object v0, v15

    check-cast v0, Landroid/permission/PermissionUsageHelper$OpUsage;

    move-object v4, v0

    goto :goto_141

    .line 657
    :cond_133
    iget-object v15, v0, Landroid/permission/PermissionUsageHelper$OpUsage;->proxy:Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 658
    .local v15, "proxy":Landroid/permission/PermissionUsageHelper$OpUsage;
    iget-object v4, v15, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    invoke-direct {v1, v4}, Landroid/permission/PermissionUsageHelper;->shouldShowPackage(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19a

    .line 659
    move-object v0, v15

    .line 661
    add-int/lit8 v14, v14, 0x1

    move-object v4, v0

    .line 667
    .end local v0    # "currentUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .end local v15    # "proxy":Landroid/permission/PermissionUsageHelper$OpUsage;
    .local v4, "currentUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    :goto_141
    if-eqz v4, :cond_199

    if-eq v13, v14, :cond_199

    .line 668
    invoke-virtual {v4}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v0

    invoke-virtual {v11}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v15

    if-ne v0, v15, :cond_150

    .line 670
    goto :goto_199

    .line 673
    :cond_150
    invoke-virtual {v4}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 675
    iget-object v0, v4, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    iget-object v15, v11, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_193

    iget-object v0, v4, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    .line 676
    invoke-direct {v1, v0}, Landroid/permission/PermissionUsageHelper;->shouldShowPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_193

    .line 678
    nop

    .line 679
    :try_start_16e
    invoke-virtual {v4}, Landroid/permission/PermissionUsageHelper$OpUsage;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/permission/PermissionUsageHelper;->getUserContext(Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 680
    .local v0, "userPkgManager":Landroid/content/pm/PackageManager;
    iget-object v15, v4, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v15, v10}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v15

    .line 682
    .local v15, "appInfo":Landroid/content/pm/ApplicationInfo;
    invoke-virtual {v15, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v17

    move-object/from16 v18, v17

    .line 684
    .local v18, "appLabel":Ljava/lang/CharSequence;
    move-object/from16 v10, v18

    .end local v18    # "appLabel":Ljava/lang/CharSequence;
    .local v10, "appLabel":Ljava/lang/CharSequence;
    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_191

    .line 685
    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_191
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16e .. :try_end_191} :catch_192

    .line 689
    .end local v0    # "userPkgManager":Landroid/content/pm/PackageManager;
    .end local v10    # "appLabel":Ljava/lang/CharSequence;
    .end local v15    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_191
    goto :goto_193

    .line 687
    :catch_192
    move-exception v0

    .line 691
    :cond_193
    :goto_193
    add-int/lit8 v13, v13, 0x1

    move-object v0, v4

    const/4 v10, 0x0

    goto/16 :goto_10c

    .line 696
    :cond_199
    :goto_199
    move-object v0, v4

    .end local v4    # "currentUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .local v0, "currentUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    :cond_19a
    const-string v4, "android.permission-group.MICROPHONE"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1b5

    .line 697
    nop

    .line 698
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1ab

    const/4 v4, 0x0

    goto :goto_1af

    :cond_1ab
    invoke-direct {v1, v12}, Landroid/permission/PermissionUsageHelper;->formatLabelList(Ljava/util/List;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 697
    :goto_1af
    move-object/from16 v10, v16

    .end local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .local v10, "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    invoke-virtual {v10, v11, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ba

    .line 696
    .end local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_1b5
    move-object/from16 v10, v16

    .end local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    goto :goto_1ba

    .line 645
    .end local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .end local v13    # "iterNum":I
    .end local v14    # "maxUsages":I
    .restart local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_1b8
    move-object/from16 v10, v16

    .line 639
    .end local v0    # "currentUsage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .end local v11    # "start":Landroid/permission/PermissionUsageHelper$OpUsage;
    .end local v12    # "proxyLabelList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/CharSequence;>;"
    .end local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :goto_1ba
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v16, v10

    goto/16 :goto_da

    .end local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_1c0
    move-object/from16 v10, v16

    .line 702
    .end local v3    # "numStart":I
    .end local v16    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    iget-object v3, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    monitor-enter v3

    .line 703
    const/4 v0, 0x0

    move v4, v0

    .local v4, "i":I
    :goto_1c7
    :try_start_1c7
    iget-object v0, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-ge v4, v0, :cond_2ac

    .line 704
    iget-object v0, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move-object v11, v0

    .line 705
    .local v11, "usageList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionUsageHelper$AccessChainLink;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 708
    .local v0, "lastVisible":I
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_2a3

    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    invoke-virtual {v12}, Landroid/permission/PermissionUsageHelper$AccessChainLink;->isEnd()Z

    move-result v12

    if-eqz v12, :cond_2a3

    .line 709
    const/4 v12, 0x0

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    invoke-virtual {v13}, Landroid/permission/PermissionUsageHelper$AccessChainLink;->isStart()Z

    move-result v12

    if-eqz v12, :cond_2a1

    .line 710
    const/4 v12, 0x0

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    iget-object v12, v13, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    iget-object v12, v12, Landroid/permission/PermissionUsageHelper$OpUsage;->op:Ljava/lang/String;

    invoke-static {v12}, Landroid/permission/PermissionUsageHelper;->getGroupForOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_29f

    const-string v12, "android.permission-group.MICROPHONE"

    .line 711
    invoke-virtual {v12, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_21d

    .line 712
    const/4 v1, 0x0

    goto/16 :goto_2a4

    .line 716
    :cond_21d
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_221
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_23c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    .line 717
    .local v13, "link":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    iget-object v14, v13, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    invoke-virtual {v14}, Landroid/permission/PermissionUsageHelper$OpUsage;->getPackageIdHash()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v7, v14}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 718
    nop

    .end local v13    # "link":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    goto :goto_221

    .line 720
    :cond_23c
    const/4 v12, 0x0

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    move-object v12, v13

    .line 721
    .local v12, "start":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    move-object v14, v13

    move v13, v0

    .line 722
    .end local v0    # "lastVisible":I
    .local v13, "lastVisible":I
    .local v14, "lastVisibleLink":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    :goto_24c
    if-lez v13, :cond_262

    iget-object v0, v14, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    iget-object v0, v0, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    invoke-direct {v1, v0}, Landroid/permission/PermissionUsageHelper;->shouldShowPackage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_262

    .line 723
    add-int/lit8 v13, v13, -0x1

    .line 724
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/permission/PermissionUsageHelper$AccessChainLink;

    move-object v14, v0

    goto :goto_24c

    .line 726
    :cond_262
    const/4 v15, 0x0

    .line 727
    .local v15, "proxyLabel":Ljava/lang/String;
    iget-object v0, v14, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    iget-object v0, v0, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    iget-object v2, v12, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    iget-object v2, v2, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_26f
    .catchall {:try_start_1c7 .. :try_end_26f} :catchall_2e1

    if-nez v0, :cond_298

    .line 729
    :try_start_271
    iget-object v0, v14, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 730
    invoke-virtual {v0}, Landroid/permission/PermissionUsageHelper$OpUsage;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/permission/PermissionUsageHelper;->getUserContext(Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 731
    .local v0, "userPkgManager":Landroid/content/pm/PackageManager;
    iget-object v2, v14, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    iget-object v2, v2, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;
    :try_end_283
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_271 .. :try_end_283} :catch_295
    .catchall {:try_start_271 .. :try_end_283} :catchall_2e1

    const/4 v1, 0x0

    :try_start_284
    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 733
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    invoke-virtual {v2, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v16
    :try_end_290
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_284 .. :try_end_290} :catch_293
    .catchall {:try_start_284 .. :try_end_290} :catchall_2e1

    move-object/from16 v15, v16

    .line 736
    .end local v0    # "userPkgManager":Landroid/content/pm/PackageManager;
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    goto :goto_299

    .line 734
    :catch_293
    move-exception v0

    goto :goto_299

    :catch_295
    move-exception v0

    const/4 v1, 0x0

    goto :goto_299

    .line 727
    :cond_298
    const/4 v1, 0x0

    .line 738
    :goto_299
    :try_start_299
    iget-object v0, v12, Landroid/permission/PermissionUsageHelper$AccessChainLink;->usage:Landroid/permission/PermissionUsageHelper$OpUsage;

    invoke-virtual {v10, v0, v15}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2a4

    .line 710
    .end local v12    # "start":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    .end local v13    # "lastVisible":I
    .end local v14    # "lastVisibleLink":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    .end local v15    # "proxyLabel":Ljava/lang/String;
    .local v0, "lastVisible":I
    :cond_29f
    const/4 v1, 0x0

    goto :goto_2a4

    .line 709
    :cond_2a1
    const/4 v1, 0x0

    goto :goto_2a4

    .line 708
    :cond_2a3
    const/4 v1, 0x0

    .line 703
    .end local v0    # "lastVisible":I
    .end local v11    # "usageList":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionUsageHelper$AccessChainLink;>;"
    :goto_2a4
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto/16 :goto_1c7

    .line 740
    .end local v4    # "i":I
    :cond_2ac
    monitor-exit v3
    :try_end_2ad
    .catchall {:try_start_299 .. :try_end_2ad} :catchall_2e1

    .line 742
    invoke-virtual {v6}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 743
    .local v1, "packageHash":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2de

    .line 744
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/permission/PermissionUsageHelper$OpUsage;

    const/4 v3, 0x0

    invoke-virtual {v10, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2df

    .line 743
    :cond_2de
    const/4 v3, 0x0

    .line 746
    .end local v1    # "packageHash":I
    :goto_2df
    goto :goto_2b5

    .line 748
    :cond_2e0
    return-object v10

    .line 740
    :catchall_2e1
    move-exception v0

    :try_start_2e2
    monitor-exit v3
    :try_end_2e3
    .catchall {:try_start_2e2 .. :try_end_2e3} :catchall_2e1

    throw v0

    .line 591
    .end local v5    # "allUsages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .end local v6    # "mostRecentUsages":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .end local v7    # "proxyPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    .end local v8    # "proxyLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/util/ArrayList<Ljava/lang/CharSequence;>;>;"
    .end local v9    # "proxies":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .end local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .local v4, "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :cond_2e4
    move-object v10, v4

    .line 592
    .end local v4    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v10    # "usagesAndLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    :goto_2e5
    return-object v10
.end method

.method private blacklist getUserContext(Landroid/os/UserHandle;)Landroid/content/Context;
    .registers 5
    .param p1, "user"    # Landroid/os/UserHandle;

    .line 193
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mUserContexts:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 194
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mUserContexts:Landroid/util/ArrayMap;

    iget-object v1, p0, Landroid/permission/PermissionUsageHelper;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    :cond_14
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mUserContexts:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    return-object v0
.end method

.method private blacklist isLocationProvider(Ljava/lang/String;)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 471
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/location/LocationManager;

    .line 472
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    .line 471
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    .line 472
    invoke-virtual {v0, p1}, Landroid/location/LocationManager;->isProviderPackage(Ljava/lang/String;)Z

    move-result v0

    .line 471
    return v0
.end method

.method private blacklist isSubattributionSupported(Ljava/lang/String;I)Z
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 449
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0, p1}, Landroid/permission/PermissionUsageHelper;->isLocationProvider(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 450
    return v0

    .line 452
    :cond_8
    nop

    .line 453
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/permission/PermissionUsageHelper;->getUserContext(Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 454
    .local v1, "userPkgManager":Landroid/content/pm/PackageManager;
    nop

    .line 455
    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v2

    .line 456
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    .line 454
    invoke-virtual {v1, p1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 457
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v2, :cond_2b

    .line 458
    invoke-virtual {v2}, Landroid/content/pm/ApplicationInfo;->areAttributionsUserVisible()Z

    move-result v0
    :try_end_2a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_2a} :catch_2c

    return v0

    .line 460
    :cond_2b
    return v0

    .line 461
    .end local v1    # "userPkgManager":Landroid/content/pm/PackageManager;
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :catch_2c
    move-exception v1

    .line 462
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    return v0
.end method

.method static synthetic blacklist lambda$addLinkToChainIfNotPresentLocked$0(Ljava/lang/Integer;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "k"    # Ljava/lang/Integer;

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method private static blacklist shouldShowIndicators()Z
    .registers 3

    .line 111
    const-string v0, "camera_mic_icons_enabled"

    const/4 v1, 0x1

    const-string/jumbo v2, "privacy"

    invoke-static {v2, v0, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static blacklist shouldShowLocationIndicator()Z
    .registers 3

    .line 116
    const-string/jumbo v0, "location_indicators_enabled"

    const/4 v1, 0x0

    const-string/jumbo v2, "privacy"

    invoke-static {v2, v0, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private blacklist shouldShowPackage(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 752
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Landroid/permission/PermissionManager;->shouldShowPackageForIndicatorCached(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private blacklist updateSubattributionLabelsMap(Ljava/util/List;Landroid/util/ArrayMap;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/permission/PermissionUsageHelper$OpUsage;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 397
    .local p1, "usages":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .local p2, "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz p1, :cond_34

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_34

    .line 400
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 401
    .local v1, "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    iget-object v2, v1, Landroid/permission/PermissionUsageHelper$OpUsage;->attributionTag:Ljava/lang/String;

    if-eqz v2, :cond_32

    iget-object v2, v1, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    .line 403
    iget-object v2, v1, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    iget-object v3, v1, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    iget v4, v1, Landroid/permission/PermissionUsageHelper$OpUsage;->uid:I

    .line 404
    invoke-direct {p0, v3, v4}, Landroid/permission/PermissionUsageHelper;->getSubattributionLabelsForPackage(Ljava/lang/String;I)Landroid/util/ArrayMap;

    move-result-object v3

    .line 403
    invoke-virtual {p2, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    .end local v1    # "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    :cond_32
    goto :goto_d

    .line 407
    :cond_33
    return-void

    .line 398
    :cond_34
    :goto_34
    return-void
.end method


# virtual methods
.method public blacklist getOpUsageDataByDevice(ZLjava/lang/String;)Ljava/util/List;
    .registers 32
    .param p1, "includeMicrophoneUsage"    # Z
    .param p2, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/permission/PermissionGroupUsage;",
            ">;"
        }
    .end annotation

    .line 296
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 298
    .local v1, "usages":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionGroupUsage;>;"
    invoke-static {}, Landroid/permission/PermissionUsageHelper;->shouldShowIndicators()Z

    move-result v2

    if-nez v2, :cond_e

    .line 299
    return-object v1

    .line 302
    :cond_e
    new-instance v2, Ljava/util/ArrayList;

    sget-object v3, Landroid/permission/PermissionUsageHelper;->CAMERA_OPS:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 303
    .local v2, "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Landroid/permission/PermissionUsageHelper;->shouldShowLocationIndicator()Z

    move-result v3

    if-eqz v3, :cond_20

    .line 304
    sget-object v3, Landroid/permission/PermissionUsageHelper;->LOCATION_OPS:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 306
    :cond_20
    if-eqz p1, :cond_27

    .line 307
    sget-object v3, Landroid/permission/PermissionUsageHelper;->MIC_OPS:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 310
    :cond_27
    move-object/from16 v3, p2

    invoke-direct {v0, v2, v3}, Landroid/permission/PermissionUsageHelper;->getOpUsagesByDevice(Ljava/util/List;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v15

    .line 312
    .local v15, "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v15}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v14, v4

    .line 316
    .local v14, "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v4, v0, Landroid/permission/PermissionUsageHelper;->mContext:Landroid/content/Context;

    const-class v5, Landroid/media/AudioManager;

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, Landroid/media/AudioManager;

    .line 317
    .local v16, "audioManager":Landroid/media/AudioManager;
    const-string v13, "android:phone_call_camera"

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    const-string v12, "android:phone_call_microphone"

    const/4 v5, 0x1

    if-nez v4, :cond_57

    .line 318
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_55

    goto :goto_57

    :cond_55
    const/4 v4, 0x0

    goto :goto_58

    :cond_57
    :goto_57
    move v4, v5

    :goto_58
    move/from16 v17, v4

    .line 319
    .local v17, "hasPhoneCall":Z
    if-eqz v17, :cond_9a

    const-string v4, "android.permission-group.MICROPHONE"

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9a

    invoke-virtual/range {v16 .. v16}, Landroid/media/AudioManager;->getMode()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_9a

    .line 321
    iget-object v6, v0, Landroid/permission/PermissionUsageHelper;->mContext:Landroid/content/Context;

    const-class v7, Landroid/telephony/TelephonyManager;

    .line 322
    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/TelephonyManager;

    .line 323
    .local v6, "telephonyManager":Landroid/telephony/TelephonyManager;
    invoke-interface {v15, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 324
    .local v4, "permUsages":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    const/4 v7, 0x0

    .local v7, "usageNum":I
    :goto_7c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_9a

    .line 325
    nop

    .line 326
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/permission/PermissionUsageHelper$OpUsage;

    iget-object v8, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    .line 325
    invoke-virtual {v6, v8}, Landroid/telephony/TelephonyManager;->checkCarrierPrivilegesForPackage(Ljava/lang/String;)I

    move-result v8

    if-ne v8, v5, :cond_97

    .line 328
    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 329
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 324
    :cond_97
    add-int/lit8 v7, v7, 0x1

    goto :goto_7c

    .line 335
    .end local v4    # "permUsages":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;"
    .end local v6    # "telephonyManager":Landroid/telephony/TelephonyManager;
    .end local v7    # "usageNum":I
    :cond_9a
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    move-object v11, v4

    .line 337
    .local v11, "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    const/4 v4, 0x0

    move v10, v4

    .local v10, "permGroupNum":I
    :goto_a2
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v10, v4, :cond_175

    .line 338
    const/4 v4, 0x0

    .line 339
    .local v4, "isPhone":Z
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 341
    .local v5, "permGroup":Ljava/lang/String;
    nop

    .line 342
    invoke-interface {v15, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-direct {v0, v5, v6}, Landroid/permission/PermissionUsageHelper;->getUniqueUsagesWithLabels(Ljava/lang/String;Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v9

    .line 344
    .local v9, "usagesWithLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    invoke-interface {v15, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-direct {v0, v6, v11}, Landroid/permission/PermissionUsageHelper;->updateSubattributionLabelsMap(Ljava/util/List;Landroid/util/ArrayMap;)V

    .line 346
    invoke-virtual {v5, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d1

    .line 347
    const/4 v4, 0x1

    .line 348
    const-string v5, "android.permission-group.MICROPHONE"

    move/from16 v18, v4

    move-object/from16 v19, v5

    goto :goto_e3

    .line 349
    :cond_d1
    invoke-virtual {v5, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_df

    .line 350
    const/4 v4, 0x1

    .line 351
    const-string v5, "android.permission-group.CAMERA"

    move/from16 v18, v4

    move-object/from16 v19, v5

    goto :goto_e3

    .line 349
    :cond_df
    move/from16 v18, v4

    move-object/from16 v19, v5

    .line 354
    .end local v4    # "isPhone":Z
    .end local v5    # "permGroup":Ljava/lang/String;
    .local v18, "isPhone":Z
    .local v19, "permGroup":Ljava/lang/String;
    :goto_e3
    const/4 v4, 0x0

    move v7, v4

    .restart local v7    # "usageNum":I
    :goto_e5
    invoke-virtual {v9}, Landroid/util/ArrayMap;->size()I

    move-result v4

    if-ge v7, v4, :cond_15c

    .line 355
    invoke-virtual {v9, v7}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Landroid/permission/PermissionUsageHelper$OpUsage;

    .line 356
    .local v8, "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    iget-object v4, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    invoke-virtual {v11, v4, v5}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    iget-object v5, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->attributionTag:Ljava/lang/String;

    .line 357
    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v20, v4

    check-cast v20, Ljava/lang/String;

    .line 358
    .local v20, "attributionLabel":Ljava/lang/String;
    new-instance v6, Landroid/permission/PermissionGroupUsage;

    iget-object v5, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->packageName:Ljava/lang/String;

    iget v4, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->uid:I

    move-object/from16 v21, v2

    .end local v2    # "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v21, "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-wide v2, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->lastAccessTime:J

    iget-boolean v0, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->isRunning:Z

    move-object/from16 v22, v12

    iget-object v12, v8, Landroid/permission/PermissionUsageHelper$OpUsage;->attributionTag:Ljava/lang/String;

    .line 362
    invoke-virtual {v9, v7}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Ljava/lang/CharSequence;

    move/from16 v24, v4

    move-object v4, v6

    move-object/from16 v25, v6

    move/from16 v6, v24

    move/from16 v24, v7

    move-object/from16 v26, v8

    .end local v7    # "usageNum":I
    .end local v8    # "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    .local v24, "usageNum":I
    .local v26, "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    move-wide v7, v2

    move-object v2, v9

    .end local v9    # "usagesWithLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .local v2, "usagesWithLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    move-object/from16 v9, v19

    move v3, v10

    .end local v10    # "permGroupNum":I
    .local v3, "permGroupNum":I
    move v10, v0

    move-object v0, v11

    .end local v11    # "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .local v0, "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    move/from16 v11, v18

    move-object/from16 v27, v13

    move-object/from16 v13, v20

    move-object/from16 v28, v14

    .end local v14    # "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v28, "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object/from16 v14, v23

    move-object/from16 v23, v15

    .end local v15    # "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    .local v23, "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    move-object/from16 v15, p2

    invoke-direct/range {v4 .. v15}, Landroid/permission/PermissionGroupUsage;-><init>(Ljava/lang/String;IJLjava/lang/String;ZZLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V

    .line 358
    move-object/from16 v4, v25

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 354
    .end local v20    # "attributionLabel":Ljava/lang/String;
    .end local v26    # "usage":Landroid/permission/PermissionUsageHelper$OpUsage;
    add-int/lit8 v7, v24, 0x1

    move-object v11, v0

    move-object v9, v2

    move v10, v3

    move-object/from16 v2, v21

    move-object/from16 v12, v22

    move-object/from16 v15, v23

    move-object/from16 v13, v27

    move-object/from16 v14, v28

    move-object/from16 v0, p0

    move-object/from16 v3, p2

    .end local v24    # "usageNum":I
    .restart local v7    # "usageNum":I
    goto :goto_e5

    .end local v0    # "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v3    # "permGroupNum":I
    .end local v21    # "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v23    # "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    .end local v28    # "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v2, "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "usagesWithLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .restart local v10    # "permGroupNum":I
    .restart local v11    # "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .restart local v14    # "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v15    # "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    :cond_15c
    move-object/from16 v21, v2

    move/from16 v24, v7

    move-object v2, v9

    move v3, v10

    move-object v0, v11

    move-object/from16 v22, v12

    move-object/from16 v27, v13

    move-object/from16 v28, v14

    move-object/from16 v23, v15

    .line 337
    .end local v2    # "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "usageNum":I
    .end local v9    # "usagesWithLabels":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/permission/PermissionUsageHelper$OpUsage;Ljava/lang/CharSequence;>;"
    .end local v10    # "permGroupNum":I
    .end local v11    # "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v14    # "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v15    # "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    .end local v18    # "isPhone":Z
    .end local v19    # "permGroup":Ljava/lang/String;
    .restart local v0    # "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .restart local v3    # "permGroupNum":I
    .restart local v21    # "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v23    # "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    .restart local v28    # "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    add-int/lit8 v10, v3, 0x1

    move-object/from16 v3, p2

    move-object/from16 v2, v21

    move-object/from16 v0, p0

    .end local v3    # "permGroupNum":I
    .restart local v10    # "permGroupNum":I
    goto/16 :goto_a2

    .line 366
    .end local v0    # "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v10    # "permGroupNum":I
    .end local v21    # "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v23    # "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    .end local v28    # "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v2    # "ops":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "subAttributionLabelsMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .restart local v14    # "usedPermGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v15    # "rawUsages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Landroid/permission/PermissionUsageHelper$OpUsage;>;>;"
    :cond_175
    return-object v1
.end method

.method public blacklist getOpUsageDataForAllDevices(Z)Ljava/util/List;
    .registers 7
    .param p1, "includeMicrophoneUsage"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Landroid/permission/PermissionGroupUsage;",
            ">;"
        }
    .end annotation

    .line 376
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 377
    .local v0, "allUsages":Ljava/util/List;, "Ljava/util/List<Landroid/permission/PermissionGroupUsage;>;"
    iget-object v1, p0, Landroid/permission/PermissionUsageHelper;->mVirtualDeviceManager:Landroid/companion/virtual/VirtualDeviceManager;

    invoke-virtual {v1}, Landroid/companion/virtual/VirtualDeviceManager;->getVirtualDevices()Ljava/util/List;

    move-result-object v1

    .line 378
    .local v1, "virtualDevices":Ljava/util/List;, "Ljava/util/List<Landroid/companion/virtual/VirtualDevice;>;"
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 380
    .local v2, "persistentDeviceIds":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v3, 0x0

    .local v3, "num":I
    :goto_11
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_27

    .line 381
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/companion/virtual/VirtualDevice;

    invoke-virtual {v4}, Landroid/companion/virtual/VirtualDevice;->getPersistentDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 380
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 383
    .end local v3    # "num":I
    :cond_27
    const-string v3, "default:0"

    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 385
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_2d
    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v4

    if-ge v3, v4, :cond_44

    .line 386
    nop

    .line 388
    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 387
    invoke-virtual {p0, p1, v4}, Landroid/permission/PermissionUsageHelper;->getOpUsageDataByDevice(ZLjava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 386
    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 385
    add-int/lit8 v3, v3, 0x1

    goto :goto_2d

    .line 391
    .end local v3    # "index":I
    :cond_44
    return-object v0
.end method

.method public blacklist onOpActiveChanged(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZII)V
    .registers 23
    .param p1, "op"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "attributionTag"    # Ljava/lang/String;
    .param p5, "active"    # Z
    .param p6, "attributionFlags"    # I
    .param p7, "attributionChainId"    # I

    .line 214
    move-object v1, p0

    if-eqz p5, :cond_4

    .line 216
    return-void

    .line 222
    :cond_4
    iget-object v2, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    monitor-enter v2

    .line 223
    :try_start_7
    iget-object v0, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    iget-object v0, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 225
    .local v0, "numChains":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 226
    .local v3, "toRemove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1c
    if-ge v4, v0, :cond_63

    .line 227
    iget-object v5, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 228
    .local v5, "chainId":I
    iget-object v6, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    invoke-virtual {v6, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    .line 229
    .local v6, "chain":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/permission/PermissionUsageHelper$AccessChainLink;>;"
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 230
    .local v7, "chainSize":I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_37
    if-ge v8, v7, :cond_58

    .line 231
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/permission/PermissionUsageHelper$AccessChainLink;
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_73

    .line 232
    .local v9, "link":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    move-object/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    :try_start_47
    invoke-virtual {v9, v10, v12, v13, v11}, Landroid/permission/PermissionUsageHelper$AccessChainLink;->packageAndOpEquals(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v14

    if-eqz v14, :cond_55

    .line 233
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 234
    goto :goto_60

    .line 230
    .end local v9    # "link":Landroid/permission/PermissionUsageHelper$AccessChainLink;
    :cond_55
    add-int/lit8 v8, v8, 0x1

    goto :goto_37

    :cond_58
    move-object/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    .line 226
    .end local v5    # "chainId":I
    .end local v6    # "chain":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/permission/PermissionUsageHelper$AccessChainLink;>;"
    .end local v7    # "chainSize":I
    .end local v8    # "j":I
    :goto_60
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_63
    move-object/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    .line 238
    .end local v4    # "i":I
    iget-object v4, v1, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->removeAll(Ljava/util/Collection;)Z

    .line 239
    nop

    .end local v0    # "numChains":I
    .end local v3    # "toRemove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    monitor-exit v2

    .line 240
    return-void

    .line 239
    :catchall_73
    move-exception v0

    move-object/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    :goto_7c
    monitor-exit v2
    :try_end_7d
    .catchall {:try_start_47 .. :try_end_7d} :catchall_7e

    throw v0

    :catchall_7e
    move-exception v0

    goto :goto_7c
.end method

.method public whitelist onOpActiveChanged(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 5
    .param p1, "op"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "active"    # Z

    .line 208
    return-void
.end method

.method public blacklist onOpStarted(IILjava/lang/String;Ljava/lang/String;II)V
    .registers 7
    .param p1, "op"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "attributionTag"    # Ljava/lang/String;
    .param p5, "flags"    # I
    .param p6, "result"    # I

    .line 246
    return-void
.end method

.method public blacklist onOpStarted(IILjava/lang/String;Ljava/lang/String;IIIII)V
    .registers 21
    .param p1, "op"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "attributionTag"    # Ljava/lang/String;
    .param p5, "flags"    # I
    .param p6, "result"    # I
    .param p7, "startedType"    # I
    .param p8, "attributionFlags"    # I
    .param p9, "attributionChainId"    # I

    .line 253
    if-eqz p7, :cond_29

    const/4 v0, -0x1

    move/from16 v8, p9

    if-eq v8, v0, :cond_27

    if-eqz p8, :cond_27

    and-int/lit8 v0, p8, 0x8

    if-nez v0, :cond_f

    move-object v9, p0

    goto :goto_2c

    .line 259
    :cond_f
    move-object v9, p0

    iget-object v10, v9, Landroid/permission/PermissionUsageHelper;->mAttributionChains:Landroid/util/ArrayMap;

    monitor-enter v10

    .line 260
    :try_start_13
    invoke-static {p1}, Landroid/app/AppOpsManager;->opToPublicName(I)Ljava/lang/String;

    move-result-object v2

    move-object v1, p0

    move-object v3, p3

    move v4, p2

    move-object v5, p4

    move/from16 v6, p8

    move/from16 v7, p9

    invoke-direct/range {v1 .. v7}, Landroid/permission/PermissionUsageHelper;->addLinkToChainIfNotPresentLocked(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;II)V

    .line 262
    monitor-exit v10

    .line 263
    return-void

    .line 262
    :catchall_24
    move-exception v0

    monitor-exit v10
    :try_end_26
    .catchall {:try_start_13 .. :try_end_26} :catchall_24

    throw v0

    .line 253
    :cond_27
    move-object v9, p0

    goto :goto_2c

    :cond_29
    move-object v9, p0

    move/from16 v8, p9

    .line 257
    :goto_2c
    return-void
.end method

.method public blacklist tearDown()V
    .registers 2

    .line 200
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-virtual {v0, p0}, Landroid/app/AppOpsManager;->stopWatchingActive(Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    .line 201
    iget-object v0, p0, Landroid/permission/PermissionUsageHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-virtual {v0, p0}, Landroid/app/AppOpsManager;->stopWatchingStarted(Landroid/app/AppOpsManager$OnOpStartedListener;)V

    .line 202
    return-void
.end method
