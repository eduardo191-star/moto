.class final Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;
.super Landroid/permission/IPermissionChecker$Stub;
.source "PermissionManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/pm/permission/PermissionManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PermissionCheckerService"
.end annotation


# static fields
.field private static final sAttributionChainIds:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final sPlatformPermissions:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/PermissionInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mPermissionManagerServiceInternal:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smfinishDataDelivery(Landroid/content/Context;ILandroid/content/AttributionSourceState;Z)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->finishDataDelivery(Landroid/content/Context;ILandroid/content/AttributionSourceState;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 989
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->sPlatformPermissions:Ljava/util/concurrent/ConcurrentHashMap;

    .line 992
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->sAttributionChainIds:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 997
    invoke-direct {p0}, Landroid/permission/IPermissionChecker$Stub;-><init>()V

    .line 998
    iput-object p1, p0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->mContext:Landroid/content/Context;

    .line 999
    const-class v0, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    .line 1000
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    iput-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->mPermissionManagerServiceInternal:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    .line 1001
    return-void
.end method

.method private static checkAppOpPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;ZZ)I
    .registers 32
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "permissionManagerServiceInt"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permission"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "attributionSource"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "forDataDelivery"    # Z
    .param p6, "fromDatasource"    # Z

    .line 1174
    move-object/from16 v14, p0

    move-object/from16 v15, p2

    move-object/from16 v13, p3

    invoke-static/range {p2 .. p2}, Landroid/app/AppOpsManager;->permissionToOpCode(Ljava/lang/String;)I

    move-result v16

    .line 1175
    .local v16, "op":I
    const/16 v17, 0x2

    if-gez v16, :cond_2c

    .line 1176
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Appop permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " with no app op defined!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1177
    return v17

    .line 1180
    :cond_2c
    move-object/from16 v0, p3

    .line 1181
    .local v0, "current":Landroid/content/AttributionSource;
    const/4 v1, 0x0

    move-object v12, v0

    .line 1184
    .end local v0    # "current":Landroid/content/AttributionSource;
    .local v1, "next":Landroid/content/AttributionSource;
    .local v12, "current":Landroid/content/AttributionSource;
    :goto_30
    const/4 v0, 0x1

    const/16 v18, 0x0

    if-nez p6, :cond_37

    if-eqz v1, :cond_38

    :cond_37
    goto :goto_3b

    :cond_38
    move/from16 v2, v18

    goto :goto_3c

    :goto_3b
    move v2, v0

    :goto_3c
    move/from16 v19, v2

    .line 1186
    .local v19, "skipCurrentChecks":Z
    invoke-virtual {v12}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v11

    .line 1190
    .end local v1    # "next":Landroid/content/AttributionSource;
    .local v11, "next":Landroid/content/AttributionSource;
    if-eqz p6, :cond_4a

    invoke-virtual {v12, v13}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    :cond_4a
    if-eqz v11, :cond_53

    .line 1191
    invoke-virtual {v12, v14}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_53

    .line 1192
    return v17

    .line 1198
    :cond_53
    if-eqz p6, :cond_65

    .line 1199
    invoke-virtual {v12, v13}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    if-eqz v11, :cond_65

    .line 1200
    invoke-virtual {v11}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v1

    if-nez v1, :cond_65

    move v1, v0

    goto :goto_67

    :cond_65
    move/from16 v1, v18

    :goto_67
    move/from16 v20, v1

    .line 1201
    .local v20, "singleReceiverFromDatasource":Z
    if-nez v20, :cond_6d

    if-nez v11, :cond_6e

    :cond_6d
    goto :goto_71

    :cond_6e
    move/from16 v8, v18

    goto :goto_72

    :goto_71
    move v8, v0

    .line 1203
    .local v8, "selfAccess":Z
    :goto_72
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getToken()Landroid/os/IBinder;

    move-result-object v1

    const/16 v21, 0x0

    const/16 v22, -0x1

    const/4 v6, 0x0

    const/4 v10, -0x1

    const/16 v23, 0x0

    move-object/from16 v0, p0

    move/from16 v2, v16

    move-object v3, v12

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v7, v19

    move/from16 v9, v20

    move-object/from16 v24, v11

    .end local v11    # "next":Landroid/content/AttributionSource;
    .local v24, "next":Landroid/content/AttributionSource;
    move/from16 v11, v23

    move-object/from16 v23, v12

    .end local v12    # "current":Landroid/content/AttributionSource;
    .local v23, "current":Landroid/content/AttributionSource;
    move/from16 v12, v21

    move/from16 v13, v22

    invoke-static/range {v0 .. v13}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->performOpTransaction(Landroid/content/Context;Landroid/os/IBinder;ILandroid/content/AttributionSource;Ljava/lang/String;ZZZZZIIII)I

    move-result v0

    .line 1210
    .local v0, "opMode":I
    packed-switch v0, :pswitch_data_ca

    move-object/from16 v2, p1

    move-object/from16 v1, v24

    goto :goto_b9

    .line 1216
    :pswitch_a1
    if-nez v19, :cond_aa

    invoke-static/range {p0 .. p3}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z

    move-result v1

    if-nez v1, :cond_aa

    .line 1218
    return v17

    .line 1220
    :cond_aa
    move-object/from16 v1, v24

    .end local v24    # "next":Landroid/content/AttributionSource;
    .restart local v1    # "next":Landroid/content/AttributionSource;
    if-eqz v1, :cond_b7

    move-object/from16 v2, p1

    invoke-static {v14, v2, v15, v1}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z

    move-result v3

    if-nez v3, :cond_b9

    .line 1222
    return v17

    .line 1220
    :cond_b7
    move-object/from16 v2, p1

    .line 1227
    :cond_b9
    :goto_b9
    if-eqz v1, :cond_c1

    invoke-virtual {v1}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v3

    if-nez v3, :cond_c2

    :cond_c1
    goto :goto_c7

    .line 1231
    :cond_c2
    move-object v12, v1

    .line 1232
    .end local v0    # "opMode":I
    .end local v8    # "selfAccess":Z
    .end local v19    # "skipCurrentChecks":Z
    .end local v20    # "singleReceiverFromDatasource":Z
    .end local v23    # "current":Landroid/content/AttributionSource;
    .restart local v12    # "current":Landroid/content/AttributionSource;
    move-object/from16 v13, p3

    goto/16 :goto_30

    .line 1228
    .end local v12    # "current":Landroid/content/AttributionSource;
    .restart local v0    # "opMode":I
    .restart local v8    # "selfAccess":Z
    .restart local v19    # "skipCurrentChecks":Z
    .restart local v20    # "singleReceiverFromDatasource":Z
    .restart local v23    # "current":Landroid/content/AttributionSource;
    :goto_c7
    return v18

    .line 1213
    .end local v1    # "next":Landroid/content/AttributionSource;
    .restart local v24    # "next":Landroid/content/AttributionSource;
    :pswitch_c8
    return v17

    nop

    :pswitch_data_ca
    .packed-switch 0x1
        :pswitch_c8
        :pswitch_c8
        :pswitch_a1
    .end packed-switch
.end method

.method private static checkOp(Landroid/content/Context;ILcom/android/server/pm/permission/PermissionManagerServiceInternal;Landroid/content/AttributionSource;Ljava/lang/String;ZZ)I
    .registers 35
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "op"    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permissionManagerServiceInt"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "attributionSource"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "forDataDelivery"    # Z
    .param p6, "startDataDelivery"    # Z

    .line 1445
    move-object/from16 v14, p0

    move-object/from16 v13, p3

    const/16 v21, 0x2

    if-ltz p1, :cond_e

    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10

    :cond_e
    goto/16 :goto_e4

    .line 1449
    :cond_10
    nop

    .line 1450
    move/from16 v10, p6

    invoke-static {v10, v13}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->getAttributionChainId(ZLandroid/content/AttributionSource;)I

    move-result v9

    .line 1451
    .local v9, "attributionChainId":I
    const/4 v0, -0x1

    const/16 v22, 0x1

    const/16 v23, 0x0

    if-eq v9, v0, :cond_21

    move/from16 v0, v22

    goto :goto_23

    :cond_21
    move/from16 v0, v23

    :goto_23
    move/from16 v24, v0

    .line 1453
    .local v24, "hasChain":Z
    move-object/from16 v0, p3

    .line 1454
    .local v0, "current":Landroid/content/AttributionSource;
    const/4 v1, 0x0

    .line 1458
    .local v1, "next":Landroid/content/AttributionSource;
    if-eqz v24, :cond_38

    const-string v2, "android.permission.UPDATE_APP_OPS_STATS"

    move-object/from16 v8, p2

    invoke-static {v14, v8, v2, v0}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z

    move-result v2

    if-eqz v2, :cond_35

    goto :goto_3a

    :cond_35
    move/from16 v2, v23

    goto :goto_3c

    :cond_38
    move-object/from16 v8, p2

    :goto_3a
    move/from16 v2, v22

    :goto_3c
    move/from16 v25, v2

    move-object v7, v0

    .line 1462
    .end local v0    # "current":Landroid/content/AttributionSource;
    .local v7, "current":Landroid/content/AttributionSource;
    .local v25, "isChainStartTrusted":Z
    :goto_3f
    if-eqz v1, :cond_44

    move/from16 v0, v22

    goto :goto_46

    :cond_44
    move/from16 v0, v23

    :goto_46
    move/from16 v26, v0

    .line 1463
    .local v26, "skipCurrentChecks":Z
    invoke-virtual {v7}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v6

    .line 1467
    .end local v1    # "next":Landroid/content/AttributionSource;
    .local v6, "next":Landroid/content/AttributionSource;
    if-eqz v6, :cond_55

    invoke-virtual {v7, v14}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_55

    .line 1468
    return v21

    .line 1472
    :cond_55
    if-nez v6, :cond_5a

    move/from16 v19, v22

    goto :goto_5c

    :cond_5a
    move/from16 v19, v23

    .line 1473
    .local v19, "selfAccess":Z
    :goto_5c
    if-eqz v25, :cond_75

    .line 1474
    invoke-virtual {v7, v14}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_6a

    invoke-virtual {v7, v13}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    :cond_6a
    if-eqz v6, :cond_72

    .line 1475
    invoke-virtual {v6, v14}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_75

    :cond_72
    move/from16 v20, v22

    goto :goto_77

    :cond_75
    move/from16 v20, v23

    :goto_77
    nop

    .line 1477
    .local v20, "isLinkTrusted":Z
    if-nez v26, :cond_8a

    if-eqz v24, :cond_8a

    .line 1478
    const/16 v17, 0x0

    move-object/from16 v15, p3

    move-object/from16 v16, v7

    move/from16 v18, p6

    invoke-static/range {v15 .. v20}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveProxyAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZ)I

    move-result v0

    move v11, v0

    goto :goto_8c

    .line 1480
    :cond_8a
    move/from16 v11, v23

    :goto_8c
    nop

    .line 1481
    .local v11, "proxyAttributionFlags":I
    if-eqz v24, :cond_9f

    const/4 v2, 0x0

    move-object/from16 v0, p3

    move-object v1, v6

    move/from16 v3, p6

    move/from16 v4, v19

    move/from16 v5, v20

    invoke-static/range {v0 .. v5}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveProxiedAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZ)I

    move-result v0

    move v12, v0

    goto :goto_a1

    .line 1483
    :cond_9f
    move/from16 v12, v23

    :goto_a1
    nop

    .line 1485
    .local v12, "proxiedAttributionFlags":I
    invoke-virtual {v7}, Landroid/content/AttributionSource;->getToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v15, 0x0

    const/16 v16, -0x1

    move-object/from16 v0, p0

    move/from16 v2, p1

    move-object v3, v7

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v17, v6

    .end local v6    # "next":Landroid/content/AttributionSource;
    .local v17, "next":Landroid/content/AttributionSource;
    move/from16 v6, p6

    move-object/from16 v18, v7

    .end local v7    # "current":Landroid/content/AttributionSource;
    .local v18, "current":Landroid/content/AttributionSource;
    move/from16 v7, v26

    move/from16 v8, v19

    move/from16 v27, v9

    .end local v9    # "attributionChainId":I
    .local v27, "attributionChainId":I
    move v9, v15

    move/from16 v10, v16

    move/from16 v13, v27

    invoke-static/range {v0 .. v13}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->performOpTransaction(Landroid/content/Context;Landroid/os/IBinder;ILandroid/content/AttributionSource;Ljava/lang/String;ZZZZZIIII)I

    move-result v0

    .line 1490
    .local v0, "opMode":I
    packed-switch v0, :pswitch_data_e6

    .line 1499
    if-eqz v17, :cond_d2

    invoke-virtual/range {v17 .. v17}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v1

    if-nez v1, :cond_d3

    :cond_d2
    goto :goto_e1

    .line 1503
    :cond_d3
    move-object/from16 v7, v17

    .line 1504
    .end local v0    # "opMode":I
    .end local v11    # "proxyAttributionFlags":I
    .end local v12    # "proxiedAttributionFlags":I
    .end local v18    # "current":Landroid/content/AttributionSource;
    .end local v19    # "selfAccess":Z
    .end local v20    # "isLinkTrusted":Z
    .end local v26    # "skipCurrentChecks":Z
    .restart local v7    # "current":Landroid/content/AttributionSource;
    move-object/from16 v8, p2

    move-object/from16 v13, p3

    move/from16 v10, p6

    move-object/from16 v1, v17

    move/from16 v9, v27

    goto/16 :goto_3f

    .line 1500
    .end local v7    # "current":Landroid/content/AttributionSource;
    .restart local v0    # "opMode":I
    .restart local v11    # "proxyAttributionFlags":I
    .restart local v12    # "proxiedAttributionFlags":I
    .restart local v18    # "current":Landroid/content/AttributionSource;
    .restart local v19    # "selfAccess":Z
    .restart local v20    # "isLinkTrusted":Z
    .restart local v26    # "skipCurrentChecks":Z
    :goto_e1
    return v23

    .line 1492
    :pswitch_e2
    return v21

    .line 1495
    :pswitch_e3
    return v22

    .line 1446
    .end local v0    # "opMode":I
    .end local v11    # "proxyAttributionFlags":I
    .end local v12    # "proxiedAttributionFlags":I
    .end local v17    # "next":Landroid/content/AttributionSource;
    .end local v18    # "current":Landroid/content/AttributionSource;
    .end local v19    # "selfAccess":Z
    .end local v20    # "isLinkTrusted":Z
    .end local v24    # "hasChain":Z
    .end local v25    # "isChainStartTrusted":Z
    .end local v26    # "skipCurrentChecks":Z
    .end local v27    # "attributionChainId":I
    :goto_e4
    return v21

    nop

    :pswitch_data_e6
    .packed-switch 0x1
        :pswitch_e3
        :pswitch_e2
    .end packed-switch
.end method

.method private static checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;ZZZI)I
    .registers 22
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "permissionManagerServiceInt"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permission"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "attributionSource"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "forDataDelivery"    # Z
    .param p6, "startDataDelivery"    # Z
    .param p7, "fromDatasource"    # Z
    .param p8, "attributedOp"    # I

    .line 1130
    move-object v10, p2

    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->sPlatformPermissions:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/pm/PermissionInfo;

    .line 1131
    .local v1, "permissionInfo":Landroid/content/pm/PermissionInfo;
    const/4 v2, 0x2

    const/4 v0, 0x0

    if-nez v1, :cond_37

    .line 1133
    :try_start_e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, p2, v0}, Landroid/content/pm/PackageManager;->getPermissionInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionInfo;

    move-result-object v3

    move-object v1, v3

    .line 1134
    const-string v3, "android"

    iget-object v4, v1, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_1f} :catch_33

    if-nez v3, :cond_2b

    .line 1135
    move-object v11, p0

    :try_start_22
    invoke-static {p0, p2}, Landroid/health/connect/HealthConnectManager;->isHealthPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_2c

    .line 1140
    :catch_29
    move-exception v0

    goto :goto_35

    .line 1134
    :cond_2b
    move-object v11, p0

    .line 1138
    :goto_2c
    sget-object v3, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->sPlatformPermissions:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, p2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_31
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_22 .. :try_end_31} :catch_29

    .line 1142
    :cond_31
    move-object v12, v1

    goto :goto_39

    .line 1140
    :catch_33
    move-exception v0

    move-object v11, p0

    :goto_35
    nop

    .line 1141
    .local v0, "ignored":Landroid/content/pm/PackageManager$NameNotFoundException;
    return v2

    .line 1131
    .end local v0    # "ignored":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_37
    move-object v11, p0

    move-object v12, v1

    .line 1145
    .end local v1    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .local v12, "permissionInfo":Landroid/content/pm/PermissionInfo;
    :goto_39
    invoke-virtual {v12}, Landroid/content/pm/PermissionInfo;->isAppOp()Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 1146
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p7

    invoke-static/range {v1 .. v7}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkAppOpPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;ZZ)I

    move-result v0

    return v0

    .line 1149
    :cond_4f
    invoke-virtual {v12}, Landroid/content/pm/PermissionInfo;->isRuntime()Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 1150
    invoke-static/range {p0 .. p8}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkRuntimePermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;ZZZI)I

    move-result v0

    return v0

    .line 1155
    :cond_5a
    if-nez p7, :cond_63

    invoke-static/range {p0 .. p3}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z

    move-result v1

    if-nez v1, :cond_63

    .line 1157
    return v2

    .line 1160
    :cond_63
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v1

    if-eqz v1, :cond_7f

    .line 1161
    nop

    .line 1162
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v4

    .line 1161
    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v9, p8

    invoke-static/range {v1 .. v9}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;ZZZI)I

    move-result v0

    return v0

    .line 1166
    :cond_7f
    return v0
.end method

.method private static checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "permissionManagerServiceInt"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permission"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "attributionSource"    # Landroid/content/AttributionSource;

    .line 1364
    invoke-virtual {p3}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    .line 1365
    .local v0, "uid":I
    invoke-virtual {p3}, Landroid/content/AttributionSource;->getDeviceId()I

    move-result v1

    .line 1366
    .local v1, "deviceId":I
    invoke-virtual {p0}, Landroid/content/Context;->getDeviceId()I

    move-result v2

    if-ne v2, v1, :cond_10

    move-object v2, p0

    goto :goto_14

    .line 1367
    :cond_10
    invoke-virtual {p0, v1}, Landroid/content/Context;->createDeviceContext(I)Landroid/content/Context;

    move-result-object v2

    :goto_14
    nop

    .line 1368
    .local v2, "deviceContext":Landroid/content/Context;
    const/4 v3, -0x1

    invoke-virtual {v2, p2, v3, v0}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_20

    move v4, v5

    goto :goto_21

    :cond_20
    move v4, v6

    .line 1376
    .local v4, "permissionGranted":Z
    :goto_21
    if-nez v4, :cond_5a

    .line 1377
    invoke-static {v0}, Landroid/os/Process;->isIsolated(I)Z

    move-result v7

    nop

    if-eqz v7, :cond_5a

    .line 1378
    const-string v7, "android.permission.RECORD_AUDIO"

    invoke-virtual {p2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4a

    const-string v7, "android.permission.CAPTURE_AUDIO_HOTWORD"

    invoke-virtual {p2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4a

    .line 1379
    const-string v7, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {p2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4a

    const-string v7, "android.permission.CAMERA"

    invoke-virtual {p2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5a

    .line 1380
    :cond_4a
    nop

    .line 1381
    invoke-interface {p1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->getHotwordDetectionServiceProvider()Lcom/android/server/pm/permission/PermissionManagerServiceInternal$HotwordDetectionServiceProvider;

    move-result-object v7

    .line 1382
    .local v7, "hotwordServiceProvider":Lcom/android/server/pm/permission/PermissionManagerServiceInternal$HotwordDetectionServiceProvider;
    if-eqz v7, :cond_58

    .line 1383
    invoke-interface {v7}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$HotwordDetectionServiceProvider;->getUid()I

    move-result v8

    if-ne v0, v8, :cond_58

    goto :goto_59

    :cond_58
    move v5, v6

    :goto_59
    move v4, v5

    .line 1385
    .end local v7    # "hotwordServiceProvider":Lcom/android/server/pm/permission/PermissionManagerServiceInternal$HotwordDetectionServiceProvider;
    :cond_5a
    invoke-virtual {p3}, Landroid/content/AttributionSource;->getRenouncedPermissions()Ljava/util/Set;

    move-result-object v5

    .line 1386
    .local v5, "renouncedPermissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v4, :cond_6f

    invoke-interface {v5, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6f

    .line 1387
    const-string v7, "android.permission.RENOUNCE_PERMISSIONS"

    invoke-virtual {v2, v7, v3, v0}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v3

    if-nez v3, :cond_6f

    .line 1389
    return v6

    .line 1391
    :cond_6f
    return v4
.end method

.method private static checkRuntimePermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;ZZZI)I
    .registers 40
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "permissionManagerServiceInt"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "permission"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "attributionSource"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "forDataDelivery"    # Z
    .param p6, "startDataDelivery"    # Z
    .param p7, "fromDatasource"    # Z
    .param p8, "attributedOp"    # I

    .line 1241
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move-object/from16 v10, p3

    move/from16 v9, p6

    move/from16 v8, p7

    invoke-static/range {p2 .. p2}, Landroid/app/AppOpsManager;->permissionToOpCode(Ljava/lang/String;)I

    move-result v7

    .line 1242
    .local v7, "op":I
    nop

    .line 1243
    invoke-static {v9, v10}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->getAttributionChainId(ZLandroid/content/AttributionSource;)I

    move-result v6

    .line 1244
    .local v6, "attributionChainId":I
    const/4 v0, -0x1

    const/16 v22, 0x1

    const/4 v12, 0x0

    if-eq v6, v0, :cond_1e

    move/from16 v0, v22

    goto :goto_1f

    :cond_1e
    move v0, v12

    :goto_1f
    move/from16 v23, v0

    .line 1245
    .local v23, "hasChain":Z
    move-object/from16 v0, p3

    .line 1246
    .local v0, "current":Landroid/content/AttributionSource;
    const/4 v1, 0x0

    .line 1247
    .local v1, "next":Landroid/content/AttributionSource;
    const/4 v2, 0x0

    .line 1250
    .local v2, "prev":Landroid/content/AttributionSource;
    if-eqz v23, :cond_2f

    const-string v3, "android.permission.UPDATE_APP_OPS_STATS"

    invoke-static {v14, v15, v3, v0}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z

    move-result v3

    if-eqz v3, :cond_30

    :cond_2f
    goto :goto_32

    :cond_30
    move v3, v12

    goto :goto_34

    :goto_32
    move/from16 v3, v22

    :goto_34
    move/from16 v24, v3

    move-object v5, v0

    move-object/from16 v25, v2

    .line 1254
    .end local v0    # "current":Landroid/content/AttributionSource;
    .end local v2    # "prev":Landroid/content/AttributionSource;
    .local v5, "current":Landroid/content/AttributionSource;
    .local v24, "isChainStartTrusted":Z
    .local v25, "prev":Landroid/content/AttributionSource;
    :goto_39
    if-nez v8, :cond_3d

    if-eqz v1, :cond_3e

    :cond_3d
    goto :goto_40

    :cond_3e
    move v0, v12

    goto :goto_42

    :goto_40
    move/from16 v0, v22

    :goto_42
    move/from16 v26, v0

    .line 1255
    .local v26, "skipCurrentChecks":Z
    invoke-virtual {v5}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v4

    .line 1259
    .end local v1    # "next":Landroid/content/AttributionSource;
    .local v4, "next":Landroid/content/AttributionSource;
    if-eqz v8, :cond_53

    invoke-virtual {v5, v10}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    move/from16 v0, v22

    goto :goto_54

    :cond_53
    move v0, v12

    :goto_54
    move/from16 v27, v0

    .line 1260
    .local v27, "isDatasource":Z
    const/16 v28, 0x2

    if-nez v27, :cond_63

    if-eqz v4, :cond_63

    invoke-virtual {v5, v14}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 1261
    return v28

    .line 1265
    :cond_63
    if-nez v26, :cond_6c

    invoke-static {v14, v15, v13, v5}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z

    move-result v0

    if-nez v0, :cond_6c

    .line 1267
    return v28

    .line 1270
    :cond_6c
    if-eqz v4, :cond_75

    invoke-static {v14, v15, v13, v4}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;)Z

    move-result v0

    if-nez v0, :cond_75

    .line 1272
    return v28

    .line 1275
    :cond_75
    if-gez v7, :cond_b4

    .line 1277
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->sPlatformPermissions:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-eqz v0, :cond_ae

    .line 1278
    const-string v0, "android.permission.ACCESS_BACKGROUND_LOCATION"

    invoke-virtual {v0, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_ae

    .line 1279
    const-string v0, "android.permission.BODY_SENSORS_BACKGROUND"

    invoke-virtual {v0, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ae

    .line 1280
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Platform runtime permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " with no app op defined!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1283
    :cond_ae
    if-nez v4, :cond_b1

    .line 1284
    return v12

    .line 1286
    :cond_b1
    move-object v5, v4

    .line 1287
    move-object v1, v4

    goto :goto_39

    .line 1293
    :cond_b4
    if-eqz v8, :cond_c7

    .line 1294
    invoke-virtual {v5, v10}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c7

    if-eqz v4, :cond_c7

    .line 1295
    invoke-virtual {v4}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v0

    if-nez v0, :cond_c7

    move/from16 v0, v22

    goto :goto_c8

    :cond_c7
    move v0, v12

    :goto_c8
    move/from16 v29, v0

    .line 1296
    .local v29, "singleReceiverFromDatasource":Z
    if-nez v29, :cond_ce

    if-nez v4, :cond_cf

    :cond_ce
    goto :goto_d2

    :cond_cf
    move/from16 v20, v12

    goto :goto_d4

    :goto_d2
    move/from16 v20, v22

    .line 1297
    .local v20, "selfAccess":Z
    :goto_d4
    if-eqz v24, :cond_ed

    .line 1298
    invoke-virtual {v5, v14}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_e2

    invoke-virtual {v5, v10}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ed

    :cond_e2
    if-eqz v4, :cond_ea

    .line 1299
    invoke-virtual {v4, v14}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_ed

    :cond_ea
    move/from16 v21, v22

    goto :goto_ef

    :cond_ed
    move/from16 v21, v12

    :goto_ef
    nop

    .line 1301
    .local v21, "isLinkTrusted":Z
    if-nez v26, :cond_102

    if-eqz v23, :cond_102

    .line 1302
    move-object/from16 v16, p3

    move-object/from16 v17, v5

    move/from16 v18, p7

    move/from16 v19, p6

    invoke-static/range {v16 .. v21}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveProxyAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZ)I

    move-result v0

    move v11, v0

    goto :goto_103

    .line 1304
    :cond_102
    move v11, v12

    :goto_103
    nop

    .line 1305
    .local v11, "proxyAttributionFlags":I
    if-eqz v23, :cond_11a

    move-object/from16 v0, p3

    move-object v1, v4

    move/from16 v2, p7

    move/from16 v3, p6

    move-object/from16 v16, v4

    .end local v4    # "next":Landroid/content/AttributionSource;
    .local v16, "next":Landroid/content/AttributionSource;
    move/from16 v4, v20

    move-object/from16 v17, v5

    .end local v5    # "current":Landroid/content/AttributionSource;
    .local v17, "current":Landroid/content/AttributionSource;
    move/from16 v5, v21

    invoke-static/range {v0 .. v5}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveProxiedAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZ)I

    move-result v0

    goto :goto_11f

    .line 1307
    .end local v16    # "next":Landroid/content/AttributionSource;
    .end local v17    # "current":Landroid/content/AttributionSource;
    .restart local v4    # "next":Landroid/content/AttributionSource;
    .restart local v5    # "current":Landroid/content/AttributionSource;
    :cond_11a
    move-object/from16 v16, v4

    move-object/from16 v17, v5

    .end local v4    # "next":Landroid/content/AttributionSource;
    .end local v5    # "current":Landroid/content/AttributionSource;
    .restart local v16    # "next":Landroid/content/AttributionSource;
    .restart local v17    # "current":Landroid/content/AttributionSource;
    move v0, v12

    :goto_11f
    move v5, v12

    move v12, v0

    .line 1309
    .local v12, "proxiedAttributionFlags":I
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getToken()Landroid/os/IBinder;

    move-result-object v1

    move-object/from16 v0, p0

    move v2, v7

    move-object/from16 v3, v17

    move-object/from16 v4, p4

    move v15, v5

    move/from16 v5, p5

    move/from16 v18, v6

    .end local v6    # "attributionChainId":I
    .local v18, "attributionChainId":I
    move/from16 v6, p6

    move/from16 v30, v7

    .end local v7    # "op":I
    .local v30, "op":I
    move/from16 v7, v26

    move/from16 v8, v20

    move/from16 v9, v29

    move/from16 v10, p8

    move/from16 v13, v18

    invoke-static/range {v0 .. v13}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->performOpTransaction(Landroid/content/Context;Landroid/os/IBinder;ILandroid/content/AttributionSource;Ljava/lang/String;ZZZZZIIII)I

    move-result v0

    .line 1314
    .local v0, "opMode":I
    if-eqz p6, :cond_167

    if-eqz v0, :cond_167

    .line 1320
    if-eqz v25, :cond_162

    .line 1321
    invoke-virtual/range {v25 .. v25}, Landroid/content/AttributionSource;->asState()Landroid/content/AttributionSourceState;

    move-result-object v1

    .line 1322
    .local v1, "cutAttrSourceState":Landroid/content/AttributionSourceState;
    iget-object v2, v1, Landroid/content/AttributionSourceState;->next:[Landroid/content/AttributionSourceState;

    array-length v2, v2

    if-lez v2, :cond_15a

    .line 1323
    iget-object v2, v1, Landroid/content/AttributionSourceState;->next:[Landroid/content/AttributionSourceState;

    aget-object v2, v2, v15

    new-array v3, v15, [Landroid/content/AttributionSourceState;

    iput-object v3, v2, Landroid/content/AttributionSourceState;->next:[Landroid/content/AttributionSourceState;

    .line 1325
    :cond_15a
    move/from16 v2, p7

    move/from16 v3, p8

    invoke-static {v14, v3, v1, v2}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->finishDataDelivery(Landroid/content/Context;ILandroid/content/AttributionSourceState;Z)V

    goto :goto_16b

    .line 1320
    .end local v1    # "cutAttrSourceState":Landroid/content/AttributionSourceState;
    :cond_162
    move/from16 v2, p7

    move/from16 v3, p8

    goto :goto_16b

    .line 1314
    :cond_167
    move/from16 v2, p7

    move/from16 v3, p8

    .line 1330
    :goto_16b
    packed-switch v0, :pswitch_data_1de

    .line 1345
    if-eqz p6, :cond_185

    .line 1346
    new-instance v1, Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;

    move-object/from16 v5, v17

    move/from16 v4, v30

    .end local v17    # "current":Landroid/content/AttributionSource;
    .end local v30    # "op":I
    .local v4, "op":I
    .restart local v5    # "current":Landroid/content/AttributionSource;
    invoke-direct {v1, v14, v4, v5, v2}, Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;-><init>(Landroid/content/Context;ILandroid/content/AttributionSource;Z)V

    .line 1348
    .local v1, "registered":Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetsRunningAttributionSources()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v6

    invoke-virtual {v5}, Landroid/content/AttributionSource;->getToken()Landroid/os/IBinder;

    move-result-object v7

    invoke-virtual {v6, v7, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_189

    .line 1345
    .end local v1    # "registered":Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;
    .end local v4    # "op":I
    .end local v5    # "current":Landroid/content/AttributionSource;
    .restart local v17    # "current":Landroid/content/AttributionSource;
    .restart local v30    # "op":I
    :cond_185
    move-object/from16 v5, v17

    move/from16 v4, v30

    .line 1351
    .end local v17    # "current":Landroid/content/AttributionSource;
    .end local v30    # "op":I
    .restart local v4    # "op":I
    .restart local v5    # "current":Landroid/content/AttributionSource;
    :goto_189
    if-eqz v16, :cond_191

    invoke-virtual/range {v16 .. v16}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v1

    if-nez v1, :cond_192

    :cond_191
    goto :goto_1a7

    .line 1356
    :cond_192
    move-object/from16 v25, v5

    .line 1357
    move-object/from16 v5, v16

    .line 1358
    .end local v0    # "opMode":I
    .end local v11    # "proxyAttributionFlags":I
    .end local v12    # "proxiedAttributionFlags":I
    .end local v20    # "selfAccess":Z
    .end local v21    # "isLinkTrusted":Z
    .end local v26    # "skipCurrentChecks":Z
    .end local v27    # "isDatasource":Z
    .end local v29    # "singleReceiverFromDatasource":Z
    move-object/from16 v13, p2

    move-object/from16 v10, p3

    move/from16 v9, p6

    move v8, v2

    move v7, v4

    move v12, v15

    move-object/from16 v1, v16

    move/from16 v6, v18

    move-object/from16 v15, p1

    goto/16 :goto_39

    .line 1352
    .restart local v0    # "opMode":I
    .restart local v11    # "proxyAttributionFlags":I
    .restart local v12    # "proxiedAttributionFlags":I
    .restart local v20    # "selfAccess":Z
    .restart local v21    # "isLinkTrusted":Z
    .restart local v26    # "skipCurrentChecks":Z
    .restart local v27    # "isDatasource":Z
    .restart local v29    # "singleReceiverFromDatasource":Z
    :goto_1a7
    return v15

    .line 1332
    .end local v4    # "op":I
    .end local v5    # "current":Landroid/content/AttributionSource;
    .restart local v17    # "current":Landroid/content/AttributionSource;
    .restart local v30    # "op":I
    :pswitch_1a8
    move-object/from16 v5, v17

    move/from16 v4, v30

    .end local v17    # "current":Landroid/content/AttributionSource;
    .end local v30    # "op":I
    .restart local v4    # "op":I
    .restart local v5    # "current":Landroid/content/AttributionSource;
    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    move-object/from16 v6, p2

    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d9

    .line 1333
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "BLUETOOTH_CONNECT permission hard denied as op mode is MODE_ERRORED. Permission check was requested for: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, p3

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " and op transaction was invoked for "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1db

    .line 1332
    :cond_1d9
    move-object/from16 v8, p3

    .line 1338
    :goto_1db
    return v28

    .line 1341
    .end local v4    # "op":I
    .end local v5    # "current":Landroid/content/AttributionSource;
    .restart local v17    # "current":Landroid/content/AttributionSource;
    .restart local v30    # "op":I
    :pswitch_1dc
    return v22

    nop

    :pswitch_data_1de
    .packed-switch 0x1
        :pswitch_1dc
        :pswitch_1a8
    .end packed-switch
.end method

.method private static finishDataDelivery(Landroid/content/Context;ILandroid/content/AttributionSourceState;Z)V
    .registers 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "op"    # I
    .param p2, "attributionSourceState"    # Landroid/content/AttributionSourceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "fromDatasource"    # Z

    .line 1038
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1039
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 1041
    .local v0, "appOpsManager":Landroid/app/AppOpsManager;
    const/4 v1, -0x1

    if-ne p1, v1, :cond_f

    .line 1042
    return-void

    .line 1045
    :cond_f
    new-instance v1, Landroid/content/AttributionSource;

    invoke-direct {v1, p2}, Landroid/content/AttributionSource;-><init>(Landroid/content/AttributionSourceState;)V

    .line 1046
    .local v1, "current":Landroid/content/AttributionSource;
    const/4 v2, 0x0

    .line 1049
    .local v2, "next":Landroid/content/AttributionSource;
    :goto_15
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez p3, :cond_1b

    if-eqz v2, :cond_1c

    :cond_1b
    goto :goto_1e

    :cond_1c
    move v5, v4

    goto :goto_1f

    :goto_1e
    move v5, v3

    .line 1051
    .local v5, "skipCurrentFinish":Z
    :goto_1f
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v2

    .line 1055
    if-eqz p3, :cond_2b

    invoke-virtual {v1}, Landroid/content/AttributionSource;->asState()Landroid/content/AttributionSourceState;

    move-result-object v6

    if-eq v6, p2, :cond_34

    :cond_2b
    if-eqz v2, :cond_34

    .line 1056
    invoke-virtual {v1, p0}, Landroid/content/AttributionSource;->isTrusted(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_34

    .line 1057
    return-void

    .line 1063
    :cond_34
    if-eqz p3, :cond_46

    .line 1064
    invoke-virtual {v1}, Landroid/content/AttributionSource;->asState()Landroid/content/AttributionSourceState;

    move-result-object v6

    if-ne v6, p2, :cond_46

    if-eqz v2, :cond_46

    .line 1065
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v6

    if-nez v6, :cond_46

    move v6, v3

    goto :goto_47

    :cond_46
    move v6, v4

    :goto_47
    nop

    .line 1066
    .local v6, "singleReceiverFromDatasource":Z
    if-nez v6, :cond_4c

    if-nez v2, :cond_4d

    :cond_4c
    goto :goto_4e

    :cond_4d
    move v3, v4

    .line 1068
    .local v3, "selfAccess":Z
    :goto_4e
    if-nez v6, :cond_52

    .line 1069
    move-object v4, v1

    goto :goto_53

    :cond_52
    move-object v4, v2

    .line 1071
    .local v4, "accessorSource":Landroid/content/AttributionSource;
    :goto_53
    if-eqz v3, :cond_67

    .line 1072
    invoke-static {p0, v4}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolvePackageName(Landroid/content/Context;Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v7

    .line 1073
    .local v7, "resolvedPackageName":Ljava/lang/String;
    if-nez v7, :cond_5c

    .line 1074
    return-void

    .line 1076
    :cond_5c
    nop

    .line 1077
    invoke-virtual {v4, v7}, Landroid/content/AttributionSource;->withPackageName(Ljava/lang/String;)Landroid/content/AttributionSource;

    move-result-object v8

    .line 1079
    .local v8, "resolvedAccessorSource":Landroid/content/AttributionSource;
    iget-object v9, p2, Landroid/content/AttributionSourceState;->token:Landroid/os/IBinder;

    invoke-virtual {v0, v9, p1, v8}, Landroid/app/AppOpsManager;->finishOp(Landroid/os/IBinder;ILandroid/content/AttributionSource;)V

    .line 1081
    .end local v7    # "resolvedPackageName":Ljava/lang/String;
    .end local v8    # "resolvedAccessorSource":Landroid/content/AttributionSource;
    goto :goto_7c

    .line 1082
    :cond_67
    nop

    .line 1083
    invoke-static {p0, v4}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveAttributionSource(Landroid/content/Context;Landroid/content/AttributionSource;)Landroid/content/AttributionSource;

    move-result-object v7

    .line 1084
    .local v7, "resolvedAttributionSource":Landroid/content/AttributionSource;
    invoke-virtual {v7}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_73

    .line 1085
    return-void

    .line 1087
    :cond_73
    iget-object v8, p2, Landroid/content/AttributionSourceState;->token:Landroid/os/IBinder;

    .line 1088
    invoke-static {p1}, Landroid/app/AppOpsManager;->opToPublicName(I)Ljava/lang/String;

    move-result-object v9

    .line 1087
    invoke-virtual {v0, v8, v9, v7, v5}, Landroid/app/AppOpsManager;->finishProxyOp(Landroid/os/IBinder;Ljava/lang/String;Landroid/content/AttributionSource;Z)V

    .line 1091
    .end local v7    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    :goto_7c
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetsRunningAttributionSources()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v7

    .line 1092
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getToken()Landroid/os/IBinder;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;

    .line 1093
    .local v7, "registered":Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;
    if-eqz v7, :cond_8f

    .line 1094
    invoke-virtual {v7}, Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;->unregister()Z

    .line 1097
    :cond_8f
    if-eqz v2, :cond_97

    invoke-virtual {v2}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v8

    if-nez v8, :cond_98

    :cond_97
    goto :goto_9b

    .line 1106
    :cond_98
    move-object v1, v2

    .line 1107
    .end local v3    # "selfAccess":Z
    .end local v4    # "accessorSource":Landroid/content/AttributionSource;
    .end local v5    # "skipCurrentFinish":Z
    .end local v6    # "singleReceiverFromDatasource":Z
    .end local v7    # "registered":Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;
    goto/16 :goto_15

    .line 1098
    .restart local v3    # "selfAccess":Z
    .restart local v4    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v5    # "skipCurrentFinish":Z
    .restart local v6    # "singleReceiverFromDatasource":Z
    .restart local v7    # "registered":Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;
    :goto_9b
    if-eqz v2, :cond_b1

    .line 1099
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetsRunningAttributionSources()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v8

    invoke-virtual {v2}, Landroid/content/AttributionSource;->getToken()Landroid/os/IBinder;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v7, v8

    check-cast v7, Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;

    .line 1100
    if-eqz v7, :cond_b1

    .line 1101
    invoke-virtual {v7}, Lcom/android/server/pm/permission/PermissionManagerService$RegisteredAttribution;->unregister()Z

    .line 1104
    :cond_b1
    return-void
.end method

.method private static getAttributionChainId(ZLandroid/content/AttributionSource;)I
    .registers 5
    .param p0, "startDataDelivery"    # Z
    .param p1, "source"    # Landroid/content/AttributionSource;

    .line 1692
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v0

    if-eqz v0, :cond_a

    if-nez p0, :cond_b

    :cond_a
    goto :goto_1b

    .line 1695
    :cond_b
    sget-object v0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->sAttributionChainIds:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 1698
    .local v0, "attributionChainId":I
    if-gez v0, :cond_1a

    .line 1699
    const/4 v0, 0x0

    .line 1700
    sget-object v1, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->sAttributionChainIds:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 1702
    :cond_1a
    return v0

    .line 1693
    .end local v0    # "attributionChainId":I
    :goto_1b
    const/4 v0, -0x1

    return v0
.end method

.method private static performOpTransaction(Landroid/content/Context;Landroid/os/IBinder;ILandroid/content/AttributionSource;Ljava/lang/String;ZZZZZIIII)I
    .registers 39
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "chainStartToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "op"    # I
    .param p3, "attributionSource"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "forDataDelivery"    # Z
    .param p6, "startDataDelivery"    # Z
    .param p7, "skipProxyOperation"    # Z
    .param p8, "selfAccess"    # Z
    .param p9, "singleReceiverFromDatasource"    # Z
    .param p10, "attributedOp"    # I
    .param p11, "proxyAttributionFlags"    # I
    .param p12, "proxiedAttributionFlags"    # I
    .param p13, "attributionChainId"    # I

    .line 1519
    move-object/from16 v1, p0

    move/from16 v2, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move/from16 v14, p7

    move/from16 v15, p10

    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/app/AppOpsManager;

    .line 1520
    .local v11, "appOpsManager":Landroid/app/AppOpsManager;
    if-nez p9, :cond_19

    .line 1521
    move-object v0, v12

    goto :goto_1d

    :cond_19
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v0

    :goto_1d
    move-object v10, v0

    .line 1522
    .local v10, "accessorSource":Landroid/content/AttributionSource;
    const/4 v3, 0x2

    if-nez p5, :cond_54

    .line 1523
    invoke-static {v1, v10}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolvePackageName(Landroid/content/Context;Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v0

    .line 1525
    .local v0, "resolvedAccessorPackageName":Ljava/lang/String;
    if-nez v0, :cond_28

    .line 1526
    return v3

    .line 1528
    :cond_28
    nop

    .line 1529
    invoke-virtual {v10, v0}, Landroid/content/AttributionSource;->withPackageName(Ljava/lang/String;)Landroid/content/AttributionSource;

    move-result-object v4

    .line 1539
    .local v4, "resolvedAttributionSource":Landroid/content/AttributionSource;
    if-eqz v14, :cond_33

    if-nez p9, :cond_33

    .line 1540
    const/4 v5, 0x0

    goto :goto_37

    .line 1541
    :cond_33
    invoke-virtual {v11, v2, v4}, Landroid/app/AppOpsManager;->unsafeCheckOpRawNoThrow(ILandroid/content/AttributionSource;)I

    move-result v5

    :goto_37
    nop

    .line 1543
    .local v5, "opMode":I
    invoke-virtual {v10}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v6

    .line 1544
    .local v6, "next":Landroid/content/AttributionSource;
    if-nez p8, :cond_53

    if-nez v5, :cond_53

    if-eqz v6, :cond_53

    .line 1545
    invoke-static {v1, v6}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolvePackageName(Landroid/content/Context;Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v7

    .line 1546
    .local v7, "resolvedNextPackageName":Ljava/lang/String;
    if-nez v7, :cond_49

    .line 1547
    return v3

    .line 1549
    :cond_49
    nop

    .line 1550
    invoke-virtual {v6, v7}, Landroid/content/AttributionSource;->withPackageName(Ljava/lang/String;)Landroid/content/AttributionSource;

    move-result-object v3

    .line 1551
    .local v3, "resolvedNextAttributionSource":Landroid/content/AttributionSource;
    invoke-virtual {v11, v2, v3}, Landroid/app/AppOpsManager;->unsafeCheckOpRawNoThrow(ILandroid/content/AttributionSource;)I

    move-result v8

    return v8

    .line 1553
    .end local v3    # "resolvedNextAttributionSource":Landroid/content/AttributionSource;
    .end local v7    # "resolvedNextPackageName":Ljava/lang/String;
    :cond_53
    return v5

    .line 1554
    .end local v0    # "resolvedAccessorPackageName":Ljava/lang/String;
    .end local v4    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    .end local v5    # "opMode":I
    .end local v6    # "next":Landroid/content/AttributionSource;
    :cond_54
    const-string v9, " with source "

    const-string v8, "Security exception for op "

    const-string v7, "android.permission.UPDATE_APP_OPS_STATS"

    const-string v6, " while not having "

    const-string v5, " protecting data with platform defined runtime permission "

    const-string v4, "Datasource "

    const/4 v0, -0x1

    const-string v3, ", "

    const-string v14, ":"

    if-eqz p6, :cond_1a8

    .line 1555
    move-object/from16 v17, v7

    invoke-static {v1, v10}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveAttributionSource(Landroid/content/Context;Landroid/content/AttributionSource;)Landroid/content/AttributionSource;

    move-result-object v7

    .line 1557
    .local v7, "resolvedAttributionSource":Landroid/content/AttributionSource;
    invoke-virtual {v7}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v18

    if-nez v18, :cond_75

    .line 1558
    const/4 v3, 0x2

    return v3

    .line 1565
    :cond_75
    move/from16 v18, p2

    .line 1566
    .local v18, "startedOp":I
    const/16 v19, 0x0

    .line 1573
    .local v19, "checkedOpResult":I
    if-eq v15, v0, :cond_8d

    if-eq v15, v2, :cond_8d

    .line 1574
    invoke-virtual {v11, v2, v7}, Landroid/app/AppOpsManager;->checkOpNoThrow(ILandroid/content/AttributionSource;)I

    move-result v0

    .line 1575
    .end local v19    # "checkedOpResult":I
    .local v0, "checkedOpResult":I
    move-object/from16 v20, v3

    const/4 v3, 0x2

    if-ne v0, v3, :cond_87

    .line 1576
    return v0

    .line 1578
    :cond_87
    move/from16 v18, p10

    move v13, v0

    move/from16 v3, v18

    goto :goto_93

    .line 1573
    .end local v0    # "checkedOpResult":I
    .restart local v19    # "checkedOpResult":I
    :cond_8d
    move-object/from16 v20, v3

    .line 1580
    move/from16 v3, v18

    move/from16 v13, v19

    .end local v18    # "startedOp":I
    .end local v19    # "checkedOpResult":I
    .local v3, "startedOp":I
    .local v13, "checkedOpResult":I
    :goto_93
    if-eqz p8, :cond_100

    .line 1582
    const/4 v0, 0x0

    move v14, v3

    .end local v3    # "startedOp":I
    .local v14, "startedOp":I
    move-object v3, v11

    move-object v9, v4

    move-object/from16 v4, p1

    move-object v8, v5

    move v5, v14

    move-object v2, v6

    move-object v6, v7

    move-object/from16 v16, v7

    move-object/from16 v15, v17

    .end local v7    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    .local v16, "resolvedAttributionSource":Landroid/content/AttributionSource;
    move v7, v0

    move-object/from16 v21, v8

    move-object/from16 v8, p4

    move-object/from16 v22, v9

    move/from16 v9, p11

    move-object/from16 v23, v10

    .end local v10    # "accessorSource":Landroid/content/AttributionSource;
    .local v23, "accessorSource":Landroid/content/AttributionSource;
    move/from16 v10, p13

    :try_start_b0
    invoke-virtual/range {v3 .. v10}, Landroid/app/AppOpsManager;->startOpNoThrow(Landroid/os/IBinder;ILandroid/content/AttributionSource;ZLjava/lang/String;II)I

    move-result v0
    :try_end_b4
    .catch Ljava/lang/SecurityException; {:try_start_b0 .. :try_end_b4} :catch_b9

    .line 1594
    .local v0, "startedOpResult":I
    move-object/from16 v17, v11

    move v15, v14

    goto/16 :goto_123

    .line 1586
    .end local v0    # "startedOpResult":I
    :catch_b9
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 1587
    .local v0, "e":Ljava/lang/SecurityException;
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, v22

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v21

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1589
    invoke-static/range {p2 .. p2}, Landroid/app/AppOpsManager;->opToPermission(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1587
    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1591
    move-object v3, v11

    move-object/from16 v4, p1

    move/from16 v5, p10

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move/from16 v8, p7

    move/from16 v9, p11

    move/from16 v10, p12

    move-object v2, v11

    .end local v11    # "appOpsManager":Landroid/app/AppOpsManager;
    .local v2, "appOpsManager":Landroid/app/AppOpsManager;
    move/from16 v11, p13

    invoke-virtual/range {v3 .. v11}, Landroid/app/AppOpsManager;->startProxyOpNoThrow(Landroid/os/IBinder;ILandroid/content/AttributionSource;Ljava/lang/String;ZIII)I

    move-result v0

    .line 1594
    .local v0, "startedOpResult":I
    move-object/from16 v17, v2

    move v15, v14

    goto :goto_123

    .line 1597
    .end local v0    # "startedOpResult":I
    .end local v2    # "appOpsManager":Landroid/app/AppOpsManager;
    .end local v14    # "startedOp":I
    .end local v16    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    .end local v23    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v3    # "startedOp":I
    .restart local v7    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    .restart local v10    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v11    # "appOpsManager":Landroid/app/AppOpsManager;
    :cond_100
    move v15, v3

    move-object/from16 v16, v7

    move-object/from16 v23, v10

    move-object v2, v11

    .end local v3    # "startedOp":I
    .end local v7    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    .end local v10    # "accessorSource":Landroid/content/AttributionSource;
    .end local v11    # "appOpsManager":Landroid/app/AppOpsManager;
    .restart local v2    # "appOpsManager":Landroid/app/AppOpsManager;
    .local v15, "startedOp":I
    .restart local v16    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    .restart local v23    # "accessorSource":Landroid/content/AttributionSource;
    move-object/from16 v11, v20

    move-object v3, v2

    move-object/from16 v4, p1

    move v5, v15

    move-object/from16 v6, v16

    move-object/from16 v7, p4

    move-object v10, v8

    move/from16 v8, p7

    move-object/from16 v17, v2

    move-object v2, v9

    .end local v2    # "appOpsManager":Landroid/app/AppOpsManager;
    .local v17, "appOpsManager":Landroid/app/AppOpsManager;
    move/from16 v9, p11

    move-object v12, v10

    move/from16 v10, p12

    move-object v1, v11

    move/from16 v11, p13

    :try_start_11e
    invoke-virtual/range {v3 .. v11}, Landroid/app/AppOpsManager;->startProxyOpNoThrow(Landroid/os/IBinder;ILandroid/content/AttributionSource;Ljava/lang/String;ZIII)I

    move-result v0
    :try_end_122
    .catch Ljava/lang/SecurityException; {:try_start_11e .. :try_end_122} :catch_128

    .line 1612
    .restart local v0    # "startedOpResult":I
    nop

    .line 1614
    :goto_123
    invoke-static {v13, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    return v1

    .line 1600
    .end local v0    # "startedOpResult":I
    :catch_128
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 1602
    .local v0, "e":Ljava/lang/SecurityException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1603
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getUid()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1604
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1605
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNextUid()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1606
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNextPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1607
    .local v2, "msg":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v3

    if-eqz v3, :cond_18c

    .line 1608
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v3

    .line 1609
    .local v3, "next":Landroid/content/AttributionSource;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/content/AttributionSource;->getNextPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/content/AttributionSource;->getNextUid()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1611
    .end local v3    # "next":Landroid/content/AttributionSource;
    :cond_18c
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1616
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v2    # "msg":Ljava/lang/String;
    .end local v13    # "checkedOpResult":I
    .end local v15    # "startedOp":I
    .end local v16    # "resolvedAttributionSource":Landroid/content/AttributionSource;
    .end local v17    # "appOpsManager":Landroid/app/AppOpsManager;
    .end local v23    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v10    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v11    # "appOpsManager":Landroid/app/AppOpsManager;
    :cond_1a8
    move-object v1, v3

    move-object v15, v7

    move-object v12, v8

    move-object v2, v9

    move-object/from16 v23, v10

    move-object v3, v11

    move-object/from16 v24, v5

    move-object v5, v4

    move-object v4, v6

    move-object/from16 v6, v24

    .end local v10    # "accessorSource":Landroid/content/AttributionSource;
    .end local v11    # "appOpsManager":Landroid/app/AppOpsManager;
    .local v3, "appOpsManager":Landroid/app/AppOpsManager;
    .restart local v23    # "accessorSource":Landroid/content/AttributionSource;
    move-object v8, v1

    move-object/from16 v7, v23

    move-object/from16 v1, p0

    .end local v23    # "accessorSource":Landroid/content/AttributionSource;
    .local v7, "accessorSource":Landroid/content/AttributionSource;
    invoke-static {v1, v7}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveAttributionSource(Landroid/content/Context;Landroid/content/AttributionSource;)Landroid/content/AttributionSource;

    move-result-object v9

    .line 1618
    .local v9, "resolvedAttributionSource":Landroid/content/AttributionSource;
    invoke-virtual {v9}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_1c6

    .line 1619
    const/4 v2, 0x2

    return v2

    .line 1621
    :cond_1c6
    move/from16 v10, p2

    .line 1622
    .local v10, "notedOp":I
    const/4 v11, 0x0

    .line 1629
    .local v11, "checkedOpResult":I
    move/from16 v13, p10

    if-eq v13, v0, :cond_1e2

    move-object v1, v4

    move/from16 v4, p2

    if-eq v13, v4, :cond_1df

    .line 1630
    invoke-virtual {v3, v4, v9}, Landroid/app/AppOpsManager;->checkOpNoThrow(ILandroid/content/AttributionSource;)I

    move-result v11

    .line 1631
    move-object/from16 v23, v7

    const/4 v7, 0x2

    .end local v7    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v23    # "accessorSource":Landroid/content/AttributionSource;
    if-ne v11, v7, :cond_1dc

    .line 1632
    return v11

    .line 1634
    :cond_1dc
    move/from16 v10, p10

    goto :goto_1e8

    .line 1629
    .end local v23    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v7    # "accessorSource":Landroid/content/AttributionSource;
    :cond_1df
    move-object/from16 v23, v7

    .end local v7    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v23    # "accessorSource":Landroid/content/AttributionSource;
    :goto_1e1
    goto :goto_1e8

    .end local v23    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v7    # "accessorSource":Landroid/content/AttributionSource;
    :cond_1e2
    move-object v1, v4

    move-object/from16 v23, v7

    move/from16 v4, p2

    goto :goto_1e1

    .line 1636
    .end local v7    # "accessorSource":Landroid/content/AttributionSource;
    .restart local v23    # "accessorSource":Landroid/content/AttributionSource;
    :goto_1e8
    if-eqz p8, :cond_227

    .line 1643
    move-object/from16 v7, p4

    :try_start_1ec
    invoke-virtual {v3, v10, v9, v7}, Landroid/app/AppOpsManager;->noteOpNoThrow(ILandroid/content/AttributionSource;Ljava/lang/String;)I

    move-result v0
    :try_end_1f0
    .catch Ljava/lang/SecurityException; {:try_start_1ec .. :try_end_1f0} :catch_1f5

    .line 1652
    .local v0, "notedOpResult":I
    move-object/from16 v5, p3

    move/from16 v1, p7

    goto :goto_234

    .line 1645
    .end local v0    # "notedOpResult":I
    :catch_1f5
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 1646
    .local v0, "e":Ljava/lang/SecurityException;
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p3

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1648
    invoke-static/range {p2 .. p2}, Landroid/app/AppOpsManager;->opToPermission(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1646
    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1650
    move/from16 v1, p7

    invoke-virtual {v3, v10, v5, v7, v1}, Landroid/app/AppOpsManager;->noteProxyOpNoThrow(ILandroid/content/AttributionSource;Ljava/lang/String;Z)I

    move-result v0

    .line 1652
    .local v0, "notedOpResult":I
    goto :goto_234

    .line 1655
    .end local v0    # "notedOpResult":I
    :cond_227
    move-object/from16 v5, p3

    move-object/from16 v7, p4

    move/from16 v1, p7

    move-object v6, v12

    move-object v12, v14

    :try_start_22f
    invoke-virtual {v3, v10, v9, v7, v1}, Landroid/app/AppOpsManager;->noteProxyOpNoThrow(ILandroid/content/AttributionSource;Ljava/lang/String;Z)I

    move-result v0
    :try_end_233
    .catch Ljava/lang/SecurityException; {:try_start_22f .. :try_end_233} :catch_289

    .line 1669
    .restart local v0    # "notedOpResult":I
    nop

    .line 1671
    :goto_234
    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1673
    .local v2, "result":I
    const/16 v6, 0x6f

    if-ne v4, v6, :cond_288

    const/4 v6, 0x2

    if-ne v2, v6, :cond_288

    .line 1674
    const-string v6, " returned MODE_ERRORED"

    const-string v8, " and op "

    if-ne v2, v11, :cond_267

    .line 1675
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "BLUETOOTH_CONNECT permission hard denied as checkOp for resolvedAttributionSource "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_288

    .line 1680
    :cond_267
    invoke-static {}, Lcom/android/server/pm/permission/PermissionManagerService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "BLUETOOTH_CONNECT permission hard denied as noteOp for resolvedAttributionSource "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1686
    :cond_288
    :goto_288
    return v2

    .line 1657
    .end local v0    # "notedOpResult":I
    .end local v2    # "result":I
    :catch_289
    move-exception v0

    move-object v14, v0

    move-object v0, v14

    .line 1659
    .local v0, "e":Ljava/lang/SecurityException;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1660
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getUid()I

    move-result v2

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1661
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1662
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNextUid()I

    move-result v2

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1663
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNextPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1664
    .local v2, "msg":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v6

    if-eqz v6, :cond_2ed

    .line 1665
    invoke-virtual/range {p3 .. p3}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v6

    .line 1666
    .restart local v6    # "next":Landroid/content/AttributionSource;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/content/AttributionSource;->getNextPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/content/AttributionSource;->getNextUid()I

    move-result v8

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1668
    .end local v6    # "next":Landroid/content/AttributionSource;
    :cond_2ed
    new-instance v6, Ljava/lang/SecurityException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method private static resolveAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZZ)I
    .registers 10
    .param p0, "attributionChain"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "current"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fromDatasource"    # Z
    .param p3, "startDataDelivery"    # Z
    .param p4, "selfAccess"    # Z
    .param p5, "isTrusted"    # Z
    .param p6, "flagsForProxy"    # Z

    .line 1415
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-nez p3, :cond_6

    :cond_5
    goto :goto_47

    .line 1418
    :cond_6
    if-eqz p5, :cond_b

    .line 1419
    const/16 v1, 0x8

    goto :goto_c

    :cond_b
    move v1, v0

    .line 1420
    .local v1, "trustedFlag":I
    :goto_c
    if-eqz p6, :cond_1e

    .line 1421
    if-eqz p4, :cond_13

    .line 1422
    or-int/lit8 v0, v1, 0x1

    return v0

    .line 1423
    :cond_13
    if-nez p2, :cond_3b

    invoke-virtual {p1, p0}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 1424
    or-int/lit8 v0, v1, 0x1

    return v0

    .line 1427
    :cond_1e
    if-eqz p4, :cond_23

    .line 1428
    or-int/lit8 v0, v1, 0x4

    return v0

    .line 1429
    :cond_23
    if-eqz p2, :cond_32

    invoke-virtual {p0}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 1430
    or-int/lit8 v0, v1, 0x1

    return v0

    .line 1431
    :cond_32
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object v2

    if-nez v2, :cond_3b

    .line 1432
    or-int/lit8 v0, v1, 0x4

    return v0

    .line 1435
    :cond_3b
    if-eqz p2, :cond_44

    invoke-virtual {p1, p0}, Landroid/content/AttributionSource;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 1436
    return v0

    .line 1438
    :cond_44
    or-int/lit8 v0, v1, 0x2

    return v0

    .line 1416
    .end local v1    # "trustedFlag":I
    :goto_47
    return v0
.end method

.method private static resolveAttributionSource(Landroid/content/Context;Landroid/content/AttributionSource;)Landroid/content/AttributionSource;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "attributionSource"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1724
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1725
    return-object p1

    .line 1727
    :cond_7
    invoke-static {p0, p1}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolvePackageName(Landroid/content/Context;Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/AttributionSource;->withPackageName(Ljava/lang/String;)Landroid/content/AttributionSource;

    move-result-object v0

    return-object v0
.end method

.method private static resolvePackageName(Landroid/content/Context;Landroid/content/AttributionSource;)Ljava/lang/String;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "attributionSource"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1707
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1708
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1710
    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1711
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v1

    .line 1710
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 1712
    .local v0, "packageNames":[Ljava/lang/String;
    if-eqz v0, :cond_1d

    .line 1715
    const/4 v1, 0x0

    aget-object v1, v0, v1

    return-object v1

    .line 1718
    :cond_1d
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v1

    .line 1719
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1718
    invoke-static {v1, v2}, Landroid/app/AppOpsManager;->resolvePackageName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static resolveProxiedAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZ)I
    .registers 13
    .param p0, "attributionChain"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "current"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fromDatasource"    # Z
    .param p3, "startDataDelivery"    # Z
    .param p4, "selfAccess"    # Z
    .param p5, "isTrusted"    # Z

    .line 1406
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZZ)I

    move-result v0

    return v0
.end method

.method private static resolveProxyAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZ)I
    .registers 13
    .param p0, "attributionChain"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "current"    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fromDatasource"    # Z
    .param p3, "startDataDelivery"    # Z
    .param p4, "selfAccess"    # Z
    .param p5, "isTrusted"    # Z

    .line 1398
    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->resolveAttributionFlags(Landroid/content/AttributionSource;Landroid/content/AttributionSource;ZZZZZ)I

    move-result v0

    return v0
.end method


# virtual methods
.method public checkOp(ILandroid/content/AttributionSourceState;Ljava/lang/String;ZZ)I
    .registers 13
    .param p1, "op"    # I
    .param p2, "attributionSource"    # Landroid/content/AttributionSourceState;
    .param p3, "message"    # Ljava/lang/String;
    .param p4, "forDataDelivery"    # Z
    .param p5, "startDataDelivery"    # Z

    .line 1114
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->mPermissionManagerServiceInternal:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    new-instance v3, Landroid/content/AttributionSource;

    invoke-direct {v3, p2}, Landroid/content/AttributionSource;-><init>(Landroid/content/AttributionSourceState;)V

    move v1, p1

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkOp(Landroid/content/Context;ILcom/android/server/pm/permission/PermissionManagerServiceInternal;Landroid/content/AttributionSource;Ljava/lang/String;ZZ)I

    move-result v0

    .line 1117
    .local v0, "result":I
    if-eqz v0, :cond_19

    if-eqz p5, :cond_19

    .line 1119
    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->finishDataDelivery(ILandroid/content/AttributionSourceState;Z)V

    .line 1121
    :cond_19
    return v0
.end method

.method public checkPermission(Ljava/lang/String;Landroid/content/AttributionSourceState;Ljava/lang/String;ZZZI)I
    .registers 21
    .param p1, "permission"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "attributionSourceState"    # Landroid/content/AttributionSourceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "forDataDelivery"    # Z
    .param p5, "startDataDelivery"    # Z
    .param p6, "fromDatasource"    # Z
    .param p7, "attributedOp"    # I

    .line 1009
    move-object v0, p0

    move/from16 v10, p6

    move/from16 v11, p7

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1011
    new-instance v4, Landroid/content/AttributionSource;

    move-object v12, p2

    invoke-direct {v4, p2}, Landroid/content/AttributionSource;-><init>(Landroid/content/AttributionSourceState;)V

    .line 1013
    .local v4, "attributionSource":Landroid/content/AttributionSource;
    iget-object v1, v0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->mContext:Landroid/content/Context;

    iget-object v2, v0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->mPermissionManagerServiceInternal:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    move-object v3, p1

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v1 .. v9}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->checkPermission(Landroid/content/Context;Lcom/android/server/pm/permission/PermissionManagerServiceInternal;Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;ZZZI)I

    move-result v1

    .line 1017
    .local v1, "result":I
    if-eqz p5, :cond_41

    if-eqz v1, :cond_41

    const/4 v2, 0x1

    if-eq v1, v2, :cond_41

    .line 1019
    const/4 v2, -0x1

    if-ne v11, v2, :cond_3a

    .line 1020
    invoke-static {p1}, Landroid/app/AppOpsManager;->permissionToOpCode(Ljava/lang/String;)I

    move-result v2

    .line 1021
    invoke-virtual {v4}, Landroid/content/AttributionSource;->asState()Landroid/content/AttributionSourceState;

    move-result-object v3

    .line 1020
    invoke-virtual {p0, v2, v3, v10}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->finishDataDelivery(ILandroid/content/AttributionSourceState;Z)V

    goto :goto_41

    .line 1023
    :cond_3a
    invoke-virtual {v4}, Landroid/content/AttributionSource;->asState()Landroid/content/AttributionSourceState;

    move-result-object v2

    invoke-virtual {p0, v11, v2, v10}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->finishDataDelivery(ILandroid/content/AttributionSourceState;Z)V

    .line 1026
    :cond_41
    :goto_41
    return v1
.end method

.method public finishDataDelivery(ILandroid/content/AttributionSourceState;Z)V
    .registers 5
    .param p1, "op"    # I
    .param p2, "attributionSourceState"    # Landroid/content/AttributionSourceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "fromDataSource"    # Z

    .line 1032
    iget-object v0, p0, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3}, Lcom/android/server/pm/permission/PermissionManagerService$PermissionCheckerService;->finishDataDelivery(Landroid/content/Context;ILandroid/content/AttributionSourceState;Z)V

    .line 1034
    return-void
.end method
