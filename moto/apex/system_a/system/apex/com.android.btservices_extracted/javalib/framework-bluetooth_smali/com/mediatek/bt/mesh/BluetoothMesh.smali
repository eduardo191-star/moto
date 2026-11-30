.class public final Lcom/mediatek/bt/mesh/BluetoothMesh;
.super Ljava/lang/Object;
.source "BluetoothMesh.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile;


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothMesh"

.field private static final blacklist VDBG:Z = true

.field private static volatile blacklist sInstance:Lcom/mediatek/bt/mesh/BluetoothMesh;


# instance fields
.field private blacklist mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final blacklist mBluetoothMeshCallback:Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;

.field private blacklist mCallback:Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

.field private blacklist mModelMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/mediatek/bt/mesh/MeshModel;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mService:Lcom/mediatek/bt/mesh/IBluetoothMesh;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallback(Lcom/mediatek/bt/mesh/BluetoothMesh;)Lcom/mediatek/bt/mesh/BluetoothMeshCallback;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mCallback:Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmModelMap(Lcom/mediatek/bt/mesh/BluetoothMesh;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mModelMap:Ljava/util/Map;

    return-object p0
.end method

.method constructor blacklist <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listener"    # Landroid/bluetooth/BluetoothProfile$ServiceListener;

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mModelMap:Ljava/util/Map;

    .line 86
    new-instance v0, Lcom/mediatek/bt/mesh/BluetoothMesh$1;

    invoke-direct {v0, p0}, Lcom/mediatek/bt/mesh/BluetoothMesh$1;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V

    iput-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mBluetoothMeshCallback:Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;

    .line 250
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 251
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mService:Lcom/mediatek/bt/mesh/IBluetoothMesh;

    .line 252
    return-void
.end method

.method public static blacklist getDefaultMesh(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;)Lcom/mediatek/bt/mesh/BluetoothMesh;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "listener"    # Landroid/bluetooth/BluetoothProfile$ServiceListener;

    .line 264
    if-eqz p0, :cond_13

    if-nez p1, :cond_5

    goto :goto_13

    .line 265
    :cond_5
    sget-object v0, Lcom/mediatek/bt/mesh/BluetoothMesh;->sInstance:Lcom/mediatek/bt/mesh/BluetoothMesh;

    if-nez v0, :cond_10

    .line 266
    new-instance v0, Lcom/mediatek/bt/mesh/BluetoothMesh;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/bt/mesh/BluetoothMesh;-><init>(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;)V

    sput-object v0, Lcom/mediatek/bt/mesh/BluetoothMesh;->sInstance:Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 268
    :cond_10
    sget-object v0, Lcom/mediatek/bt/mesh/BluetoothMesh;->sInstance:Lcom/mediatek/bt/mesh/BluetoothMesh;

    return-object v0

    .line 264
    :cond_13
    :goto_13
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;
    .registers 2

    .line 278
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mService:Lcom/mediatek/bt/mesh/IBluetoothMesh;

    return-object v0
.end method

.method private blacklist isBluetoothEnabled()Z
    .registers 3

    .line 1445
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    .line 1446
    :cond_c
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist accessModelReply(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;)I
    .registers 9
    .param p1, "handle"    # I
    .param p2, "msg"    # Lcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;
    .param p3, "reply"    # Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;

    .line 1105
    const-string v0, "accessModelReply"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1107
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1108
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1109
    invoke-interface {v2, p1, p2, p3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->accessModelReply(ILcom/mediatek/bt/mesh/BluetoothMeshAccessRxMessage;Lcom/mediatek/bt/mesh/BluetoothMeshAccessTxMessage;)I

    move-result v0

    return v0

    .line 1111
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1112
    :cond_20
    return v0

    .line 1113
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1114
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1115
    return v0
.end method

.method public blacklist addDevKey(I[I[I)I
    .registers 9
    .param p1, "unicastAddr"    # I
    .param p2, "devicekey"    # [I
    .param p3, "uuid"    # [I

    .line 1015
    const-string v0, "addDevKey"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1017
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1018
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1019
    invoke-interface {v2, p1, p2, p3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->addDevKey(I[I[I)I

    move-result v0

    return v0

    .line 1021
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1022
    :cond_20
    return v0

    .line 1023
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1024
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1025
    return v0
.end method

.method public blacklist addElement(I)I
    .registers 7
    .param p1, "location"    # I

    .line 499
    const-string v0, "addElement"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 502
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 503
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->addElement(I)I

    move-result v0

    return v0

    .line 505
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 506
    :cond_20
    return v0

    .line 507
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 508
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    return v0
.end method

.method public blacklist addModel(Lcom/mediatek/bt/mesh/MeshModel;)I
    .registers 8
    .param p1, "model"    # Lcom/mediatek/bt/mesh/MeshModel;

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addModel modelopcode=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshModel;->getModelOpcode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",elementIndex=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 561
    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshModel;->getElementIndex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 560
    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 563
    const/4 v0, -0x1

    :try_start_33
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 564
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_69

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_69

    .line 565
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->addModel(Lcom/mediatek/bt/mesh/MeshModel;)I

    move-result v3

    .line 566
    .local v3, "modelHandle":I
    if-le v3, v0, :cond_4e

    .line 567
    iget-object v4, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mModelMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 569
    :cond_4e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "addModel modelHandle=0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    return v3

    .line 572
    .end local v3    # "modelHandle":I
    :cond_69
    if-nez v2, :cond_70

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_70
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_70} :catch_71

    .line 573
    :cond_70
    return v0

    .line 574
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_71
    move-exception v2

    .line 575
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    return v0
.end method

.method public blacklist bearerAdvSetParams(JIIIJII)I
    .registers 27
    .param p1, "advPeriod"    # J
    .param p3, "minInterval"    # I
    .param p4, "maxInterval"    # I
    .param p5, "resend"    # I
    .param p6, "scanPeriod"    # J
    .param p8, "scanInterval"    # I
    .param p9, "scanWindow"    # I

    .line 1295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bearerAdvSetParams:advPeriod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v11, p1

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p3

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v14, p4

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", resend="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v15, p5

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scanPeriod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v9, p6

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scanInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v7, p8

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scanWindow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v8, p9

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "BluetoothMesh"

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    const/16 v16, -0x1

    :try_start_64
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 1300
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_85

    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v1
    :try_end_6e
    .catch Landroid/os/RemoteException; {:try_start_64 .. :try_end_6e} :catch_91

    if-eqz v1, :cond_85

    .line 1301
    move-object v1, v0

    move-wide/from16 v2, p1

    move/from16 v4, p3

    move/from16 v5, p4

    move-object v11, v6

    move/from16 v6, p5

    move-wide/from16 v7, p6

    move/from16 v9, p8

    move/from16 v10, p9

    :try_start_80
    invoke-interface/range {v1 .. v10}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->bearerAdvSetParams(JIIIJII)I

    move-result v1

    return v1

    .line 1300
    :cond_85
    move-object v11, v6

    .line 1303
    if-nez v0, :cond_90

    const-string v1, "Proxy not attached to service"

    invoke-static {v11, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8d
    .catch Landroid/os/RemoteException; {:try_start_80 .. :try_end_8d} :catch_8e

    goto :goto_90

    .line 1305
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_8e
    move-exception v0

    goto :goto_93

    .line 1304
    .restart local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :cond_90
    :goto_90
    return v16

    .line 1305
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_91
    move-exception v0

    move-object v11, v6

    .line 1306
    .local v0, "e":Landroid/os/RemoteException;
    :goto_93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stack:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1307
    return v16
.end method

.method public blacklist close()V
    .registers 3

    .line 272
    const-string v0, "BluetoothMesh"

    const-string v1, "close()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(Landroid/bluetooth/BluetoothProfile;)V

    .line 274
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/bt/mesh/BluetoothMesh;->sInstance:Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 275
    return-void
.end method

.method public blacklist delDevKey(I)I
    .registers 7
    .param p1, "unicastAddr"    # I

    .line 1060
    const-string v0, "delDevKey"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1062
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1063
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1064
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->delDevKey(I)I

    move-result v0

    return v0

    .line 1066
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1067
    :cond_20
    return v0

    .line 1068
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1069
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    return v0
.end method

.method public blacklist disable()I
    .registers 6

    .line 447
    const-string v0, "disable"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 450
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 451
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->disable()I

    move-result v0

    return v0

    .line 453
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 454
    :cond_20
    return v0

    .line 455
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 456
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    return v0
.end method

.method public blacklist disableMeshFilter()I
    .registers 6

    .line 1424
    const-string v0, "disableMeshFilter"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1426
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1427
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1428
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->disableMeshFilter()I

    move-result v0

    return v0

    .line 1430
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1431
    :cond_20
    return v0

    .line 1432
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1433
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1434
    return v0
.end method

.method public blacklist enable(Lcom/mediatek/bt/mesh/MeshInitParams;)I
    .registers 7
    .param p1, "params"    # Lcom/mediatek/bt/mesh/MeshInitParams;

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enable, role="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mediatek/bt/mesh/MeshInitParams;->getRole()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    const/4 v0, -0x1

    :try_start_1d
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 430
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 431
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->enable(Lcom/mediatek/bt/mesh/MeshInitParams;)I

    move-result v0

    return v0

    .line 433
    :cond_2e
    if-nez v2, :cond_35

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_35} :catch_36

    .line 434
    :cond_35
    return v0

    .line 435
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_36
    move-exception v2

    .line 436
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    return v0
.end method

.method public blacklist enableMeshFilter(ZZZZ)I
    .registers 10
    .param p1, "pbAdv"    # Z
    .param p2, "meshMessage"    # Z
    .param p3, "unprovBeacon"    # Z
    .param p4, "secureBeacon"    # Z

    .line 1365
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableMeshFilter: pbAdv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", meshMessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", unprovBeacon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", secureBeacon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1368
    const/4 v0, -0x1

    :try_start_37
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1369
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_48

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_48

    .line 1370
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->enableMeshFilter(ZZZZ)I

    move-result v0

    return v0

    .line 1372
    :cond_48
    if-nez v2, :cond_4f

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_4f} :catch_50

    .line 1373
    :cond_4f
    return v0

    .line 1374
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_50
    move-exception v2

    .line 1375
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1376
    return v0
.end method

.method public blacklist enableMeshFilterWithNetwork(ZZ[IZZ[I)I
    .registers 23
    .param p1, "pbAdv"    # Z
    .param p2, "meshMessageWithNID"    # Z
    .param p3, "meshMessageNetIndex"    # [I
    .param p4, "unprovBeacon"    # Z
    .param p5, "secureBeaconWithNetworkID"    # Z
    .param p6, "secureBeaconNetIndex"    # [I

    .line 1394
    move-object/from16 v8, p3

    move-object/from16 v9, p6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableMeshFilterWithNetwork: pbAdv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v10, p1

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", meshMessageWithNID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v11, p2

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", meshMessageNetIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1395
    invoke-static/range {p3 .. p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", unprovBeacon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v12, p4

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", secureBeaconWithNetworkID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p5

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", secureBeaconNetIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1396
    invoke-static/range {p6 .. p6}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1394
    const-string v14, "BluetoothMesh"

    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1398
    const/4 v0, 0x4

    if-eqz v8, :cond_64

    array-length v1, v8

    if-gt v1, v0, :cond_69

    :cond_64
    if-eqz v9, :cond_70

    array-length v1, v9

    if-le v1, v0, :cond_70

    .line 1400
    :cond_69
    const-string v0, "enableMeshFilterWithNetwork exceed the supported max network number 4"

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1401
    const/4 v0, -0x2

    return v0

    .line 1405
    :cond_70
    const/4 v15, -0x1

    :try_start_71
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 1406
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_8f

    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 1407
    move-object v1, v0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->enableMeshFilterWithNetwork(ZZ[IZZ[I)I

    move-result v1

    return v1

    .line 1409
    :cond_8f
    if-nez v0, :cond_96

    const-string v1, "Proxy not attached to service"

    invoke-static {v14, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_96
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_96} :catch_97

    .line 1410
    :cond_96
    return v15

    .line 1411
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_97
    move-exception v0

    .line 1412
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stack:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    return v15
.end method

.method public blacklist gattConnect(Ljava/lang/String;II)I
    .registers 9
    .param p1, "address"    # Ljava/lang/String;
    .param p2, "addressType"    # I
    .param p3, "serviceType"    # I

    .line 1178
    const-string v0, "gattConnect"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1180
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1181
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1182
    invoke-interface {v2, p1, p2, p3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->gattConnect(Ljava/lang/String;II)I

    move-result v0

    return v0

    .line 1184
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1185
    :cond_20
    return v0

    .line 1186
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1187
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    return v0
.end method

.method public blacklist gattDisconnect()I
    .registers 6

    .line 1198
    const-string v0, "gattDisconnect"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1200
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1201
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1202
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->gattDisconnect()I

    move-result v0

    return v0

    .line 1204
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1205
    :cond_20
    return v0

    .line 1206
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1207
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1208
    return v0
.end method

.method public blacklist getAdapter()Landroid/bluetooth/BluetoothAdapter;
    .registers 2

    .line 362
    iget-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method public whitelist getConnectedDevices()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 337
    .local v0, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    return-object v0
.end method

.method public whitelist getConnectionState(Landroid/bluetooth/BluetoothDevice;)I
    .registers 3
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 354
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getDefaultTtl()I
    .registers 6

    .line 969
    const-string v0, "getDefaultTtl"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 971
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 972
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 973
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->getDefaultTtl()I

    move-result v0

    return v0

    .line 975
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 976
    :cond_20
    return v0

    .line 977
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 978
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 979
    return v0
.end method

.method public blacklist getDevKey(I)[I
    .registers 7
    .param p1, "unicastAddr"    # I

    .line 1038
    const-string v0, "getDevKey"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1041
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1042
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->getDevKey(I)[I

    move-result-object v0

    return-object v0

    .line 1044
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1045
    :cond_20
    return-object v0

    .line 1046
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1047
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1048
    return-object v0
.end method

.method public whitelist getDevicesMatchingConnectionStates([I)Ljava/util/List;
    .registers 3
    .param p1, "states"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation

    .line 345
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 346
    .local v0, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    return-object v0
.end method

.method public blacklist getElementAddr(I)I
    .registers 7
    .param p1, "elementIndex"    # I

    .line 930
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getElementAddr by elementIndex "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    const/4 v0, -0x1

    :try_start_19
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 933
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2a

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 934
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->getElementAddr(I)I

    move-result v0

    return v0

    .line 936
    :cond_2a
    if-nez v2, :cond_31

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_31} :catch_32

    .line 937
    :cond_31
    return v0

    .line 938
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_32
    move-exception v2

    .line 939
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    return v0
.end method

.method public blacklist getMeshRole()I
    .registers 7

    .line 382
    const-string v0, "getMeshRole"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 385
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2f

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 386
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->getMeshRole()I

    move-result v3

    .line 387
    .local v3, "role":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getMeshRole role="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    return v3

    .line 390
    .end local v3    # "role":I
    :cond_2f
    if-nez v2, :cond_36

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_36} :catch_37

    .line 391
    :cond_36
    return v0

    .line 392
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_37
    move-exception v2

    .line 393
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    return v0
.end method

.method public blacklist getMeshState()Z
    .registers 7

    .line 404
    const-string v0, "getMeshState"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 407
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2f

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 408
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->getMeshState()Z

    move-result v3

    .line 409
    .local v3, "state":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getMeshState state="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    return v3

    .line 412
    .end local v3    # "state":Z
    :cond_2f
    if-nez v2, :cond_36

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_36} :catch_37

    .line 413
    :cond_36
    return v0

    .line 414
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_37
    move-exception v2

    .line 415
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    return v0
.end method

.method public blacklist getModelHandle(JI)I
    .registers 9
    .param p1, "modelId"    # J
    .param p3, "elementIndex"    # I

    .line 1146
    const-string v0, "getModelHandle"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1148
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1149
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1150
    invoke-interface {v2, p1, p2, p3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->getModelHandle(JI)I

    move-result v0

    return v0

    .line 1152
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1153
    :cond_20
    return v0

    .line 1154
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1155
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    return v0
.end method

.method public blacklist getVersion()Ljava/lang/String;
    .registers 6

    .line 909
    const-string v0, "getVersion"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 912
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 913
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->getVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 915
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 916
    :cond_20
    return-object v0

    .line 917
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 918
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    return-object v0
.end method

.method public blacklist inviteProvisioning([II)I
    .registers 8
    .param p1, "UUID"    # [I
    .param p2, "attentionDuration"    # I

    .line 666
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "inviteProvisioning with UUID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    const/4 v0, -0x1

    :try_start_1d
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 669
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 670
    invoke-interface {v2, p1, p2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->inviteProvisioning([II)I

    move-result v0

    return v0

    .line 672
    :cond_2e
    if-nez v2, :cond_35

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_35} :catch_36

    .line 673
    :cond_35
    return v0

    .line 674
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_36
    move-exception v2

    .line 675
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    return v0
.end method

.method public blacklist modelAppBind(II)I
    .registers 8
    .param p1, "handle"    # I
    .param p2, "appIndex"    # I

    .line 1082
    const-string v0, "setModelAppBind"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1084
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1085
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1086
    invoke-interface {v2, p1, p2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->modelAppBind(II)I

    move-result v0

    return v0

    .line 1088
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1089
    :cond_20
    return v0

    .line 1090
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1091
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1092
    return v0
.end method

.method public blacklist onServiceConnected(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "service"    # Landroid/os/IBinder;

    .line 366
    invoke-static {p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mService:Lcom/mediatek/bt/mesh/IBluetoothMesh;

    .line 367
    return-void
.end method

.method public blacklist onServiceDisconnected()V
    .registers 2

    .line 369
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mService:Lcom/mediatek/bt/mesh/IBluetoothMesh;

    .line 370
    return-void
.end method

.method public blacklist otaGetClientModelHandle()[I
    .registers 6

    .line 1241
    const-string v0, "otaGetClientModelHandle"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1243
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1244
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1245
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->otaGetClientModelHandle()[I

    move-result-object v0

    return-object v0

    .line 1247
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1248
    :cond_20
    return-object v0

    .line 1249
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1250
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    return-object v0
.end method

.method public blacklist otaInitiatorOperation(Lcom/mediatek/bt/mesh/OtaOperationParams;)I
    .registers 7
    .param p1, "params"    # Lcom/mediatek/bt/mesh/OtaOperationParams;

    .line 1268
    const-string v0, "otaInitiatorOperation"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1270
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1271
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1272
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->otaInitiatorOperation(Lcom/mediatek/bt/mesh/OtaOperationParams;)I

    move-result v0

    return v0

    .line 1274
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1275
    :cond_20
    return v0

    .line 1276
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1277
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1278
    return v0
.end method

.method public blacklist publishModel(III[I)I
    .registers 10
    .param p1, "modelHandle"    # I
    .param p2, "opCode"    # I
    .param p3, "companyId"    # I
    .param p4, "buffer"    # [I

    .line 809
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "publishModel modelHandle=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    const/4 v0, -0x1

    :try_start_1d
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 812
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 813
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->publishModel(III[I)I

    move-result v0

    return v0

    .line 815
    :cond_2e
    if-nez v2, :cond_35

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_35} :catch_36

    .line 816
    :cond_35
    return v0

    .line 817
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_36
    move-exception v2

    .line 818
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 819
    return v0
.end method

.method public blacklist registerCallback(Lcom/mediatek/bt/mesh/BluetoothMeshCallback;)Z
    .registers 7
    .param p1, "callback"    # Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    .line 295
    const-string v0, "registerCallback()"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 297
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    const/4 v2, 0x0

    if-nez v0, :cond_f

    return v2

    .line 299
    :cond_f
    iput-object p1, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mCallback:Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    .line 302
    :try_start_11
    iget-object v3, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mBluetoothMeshCallback:Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;

    invoke-interface {v0, v3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->registerCallback(Lcom/mediatek/bt/mesh/IBluetoothMeshCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_16} :catch_19

    .line 306
    nop

    .line 308
    const/4 v1, 0x1

    return v1

    .line 303
    :catch_19
    move-exception v3

    .line 304
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, ""

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    return v2
.end method

.method public blacklist resetData(I)Z
    .registers 7
    .param p1, "sector"    # I

    .line 865
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resetData, sector=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    const/4 v0, 0x0

    :try_start_1d
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 868
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 869
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->resetData(I)Z

    move-result v0

    return v0

    .line 871
    :cond_2e
    if-nez v2, :cond_35

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_35} :catch_36

    .line 872
    :cond_35
    return v0

    .line 873
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_36
    move-exception v2

    .line 874
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 875
    return v0
.end method

.method public blacklist saveData()Z
    .registers 6

    .line 885
    const-string v0, "saveData"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 887
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 888
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 889
    invoke-interface {v2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->saveData()Z

    move-result v0

    return v0

    .line 891
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 892
    :cond_20
    return v0

    .line 893
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 894
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    return v0
.end method

.method public blacklist sendConfigMessage(IIIIILcom/mediatek/bt/mesh/ConfigMessageParams;)I
    .registers 17
    .param p1, "dst"    # I
    .param p2, "src"    # I
    .param p3, "ttl"    # I
    .param p4, "netKeyIndex"    # I
    .param p5, "opcode"    # I
    .param p6, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 758
    const-string v0, "sendConfigMessage"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    const/4 v2, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 761
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_21

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 762
    move-object v3, v0

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    move-object/from16 v9, p6

    invoke-interface/range {v3 .. v9}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->sendConfigMessage(IIIIILcom/mediatek/bt/mesh/ConfigMessageParams;)I

    move-result v1

    return v1

    .line 764
    :cond_21
    if-nez v0, :cond_28

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_28} :catch_29

    .line 765
    :cond_28
    return v2

    .line 766
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_29
    move-exception v0

    .line 767
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    return v2
.end method

.method public blacklist sendPacket(IIIII[I)I
    .registers 17
    .param p1, "dst"    # I
    .param p2, "src"    # I
    .param p3, "ttl"    # I
    .param p4, "netKeyIndex"    # I
    .param p5, "appKeyIndex"    # I
    .param p6, "payload"    # [I

    .line 785
    const-string v0, "sendPacket"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 787
    const/4 v2, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 788
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_21

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 789
    move-object v3, v0

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    move-object/from16 v9, p6

    invoke-interface/range {v3 .. v9}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->sendPacket(IIIII[I)I

    move-result v1

    return v1

    .line 791
    :cond_21
    if-nez v0, :cond_28

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_28} :catch_29

    .line 792
    :cond_28
    return v2

    .line 793
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_29
    move-exception v0

    .line 794
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 795
    return v2
.end method

.method public blacklist setAppkey(I[III)I
    .registers 10
    .param p1, "op"    # I
    .param p2, "key"    # [I
    .param p3, "netIndex"    # I
    .param p4, "appIndex"    # I

    .line 623
    const-string v0, "setAppkey"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 626
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 627
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setAppkey(I[III)I

    move-result v0

    return v0

    .line 629
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 630
    :cond_20
    return v0

    .line 631
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 632
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    return v0
.end method

.method public blacklist setCompositionDataHeader([I)Z
    .registers 7
    .param p1, "data"    # [I

    .line 468
    const-string v0, "setCompositionDataHeader"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 471
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 472
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setCompositionDataHeader([I)Z

    move-result v0

    return v0

    .line 474
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 475
    :cond_20
    return v0

    .line 476
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 477
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    return v0
.end method

.method public blacklist setData()V
    .registers 1

    .line 900
    return-void
.end method

.method public blacklist setDefaultTtl(I)V
    .registers 6
    .param p1, "ttl"    # I

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDefaultTtl ttl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 953
    :try_start_18
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 954
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_27

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v2

    if-eqz v2, :cond_27

    .line 955
    invoke-interface {v0, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setDefaultTtl(I)V

    .line 957
    :cond_27
    if-nez v0, :cond_2e

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2e} :catch_2f

    .line 960
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :cond_2e
    goto :goto_4f

    .line 958
    :catch_2f
    move-exception v0

    .line 959
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Stack:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4f
    return-void
.end method

.method public blacklist setElementAddr(I)Z
    .registers 7
    .param p1, "addr"    # I

    .line 520
    const-string v0, "setElementAddr"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 523
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 524
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setElementAddr(I)Z

    move-result v0

    return v0

    .line 526
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 527
    :cond_20
    return v0

    .line 528
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 529
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    return v0
.end method

.method public blacklist setHeartbeatPeriod(IJ)I
    .registers 9
    .param p1, "num"    # I
    .param p2, "hbTimeout"    # J

    .line 1220
    const-string v0, "setHeartbeatPeriod"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1222
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1223
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1224
    invoke-interface {v2, p1, p2, p3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setHeartbeatPeriod(IJ)I

    move-result v0

    return v0

    .line 1226
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 1227
    :cond_20
    return v0

    .line 1228
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1229
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1230
    return v0
.end method

.method public blacklist setIv(JI)I
    .registers 9
    .param p1, "ivIndex"    # J
    .param p3, "ivPhase"    # I

    .line 991
    const-string v0, "setIv"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 993
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 994
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 995
    invoke-interface {v2, p1, p2, p3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setIv(JI)I

    move-result v0

    return v0

    .line 997
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 998
    :cond_20
    return v0

    .line 999
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 1000
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1001
    return v0
.end method

.method public blacklist setLogLevel(J)V
    .registers 7
    .param p1, "level"    # J

    .line 1126
    const-string v0, "setLogLevel"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1128
    :try_start_7
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 1129
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_16

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1130
    invoke-interface {v0, p1, p2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setLogLevel(J)V

    .line 1132
    :cond_16
    if-nez v0, :cond_1d

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_1d} :catch_1e

    .line 1135
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :cond_1d
    goto :goto_3e

    .line 1133
    :catch_1e
    move-exception v0

    .line 1134
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Stack:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1136
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_3e
    return-void
.end method

.method public blacklist setMeshMode(I)I
    .registers 7
    .param p1, "mode"    # I

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setMeshMode mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    const/4 v0, -0x1

    :try_start_19
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 837
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2a

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 838
    invoke-interface {v2, p1}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setMeshMode(I)I

    move-result v0

    return v0

    .line 840
    :cond_2a
    if-nez v2, :cond_31

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_31} :catch_32

    .line 841
    :cond_31
    return v0

    .line 842
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_32
    move-exception v2

    .line 843
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    return v0
.end method

.method public blacklist setNetkey(I[II)I
    .registers 9
    .param p1, "op"    # I
    .param p2, "key"    # [I
    .param p3, "netIndex"    # I

    .line 594
    const-string v0, "setNetkey"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    const/4 v0, -0x1

    :try_start_8
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 597
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_19

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 598
    invoke-interface {v2, p1, p2, p3}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setNetkey(I[II)I

    move-result v0

    return v0

    .line 600
    :cond_19
    if-nez v2, :cond_20

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    .line 601
    :cond_20
    return v0

    .line 602
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_21
    move-exception v2

    .line 603
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    return v0
.end method

.method public blacklist setProvisionFactor(I[I)I
    .registers 8
    .param p1, "type"    # I
    .param p2, "buf"    # [I

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setProvisionFactor type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 732
    const/4 v0, -0x1

    :try_start_19
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 733
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_2a

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 734
    invoke-interface {v2, p1, p2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setProvisionFactor(I[I)I

    move-result v0

    return v0

    .line 736
    :cond_2a
    if-nez v2, :cond_31

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_31} :catch_32

    .line 737
    :cond_31
    return v0

    .line 738
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_32
    move-exception v2

    .line 739
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    return v0
.end method

.method public blacklist setScanParams(II)I
    .registers 8
    .param p1, "scanInterval"    # I
    .param p2, "scanWindow"    # I

    .line 1318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setScanParams: scanInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scanWindow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1320
    const/4 v0, -0x1

    :try_start_23
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1321
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_34

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_34

    .line 1322
    invoke-interface {v2, p1, p2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setScanParams(II)I

    move-result v0

    return v0

    .line 1324
    :cond_34
    if-nez v2, :cond_3b

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_3b} :catch_3c

    .line 1325
    :cond_3b
    return v0

    .line 1326
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_3c
    move-exception v2

    .line 1327
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1328
    return v0
.end method

.method public blacklist setSpecialPktParams(ZIII)I
    .registers 10
    .param p1, "isSnIncrease"    # Z
    .param p2, "snIncreaseInterval"    # I
    .param p3, "advInterval"    # I
    .param p4, "advPeriod"    # I

    .line 1340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSpecialPktParams: isSnIncrease="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", snIncreaseInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", advInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",advPeriod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    const/4 v0, -0x1

    :try_start_37
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v2

    .line 1344
    .local v2, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v2, :cond_48

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_48

    .line 1345
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->setSpecialPktParams(ZIII)I

    move-result v0

    return v0

    .line 1347
    :cond_48
    if-nez v2, :cond_4f

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_4f} :catch_50

    .line 1348
    :cond_4f
    return v0

    .line 1349
    .end local v2    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_50
    move-exception v2

    .line 1350
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1351
    return v0
.end method

.method public blacklist startProvisioning(IIIII[IIJIII)I
    .registers 29
    .param p1, "algorithm"    # I
    .param p2, "publicKey"    # I
    .param p3, "authMethod"    # I
    .param p4, "authAction"    # I
    .param p5, "authSize"    # I
    .param p6, "netkey"    # [I
    .param p7, "netkeyIndex"    # I
    .param p8, "ivIndex"    # J
    .param p10, "addr"    # I
    .param p11, "flags"    # I
    .param p12, "mode"    # I

    .line 698
    const-string v0, "startProvisioning"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    const/4 v2, -0x1

    :try_start_8
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 701
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_30

    invoke-direct/range {p0 .. p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v3

    if-eqz v3, :cond_30

    .line 702
    move-object v3, v0

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    move-wide/from16 v11, p8

    move/from16 v13, p10

    move/from16 v14, p11

    move/from16 v15, p12

    invoke-interface/range {v3 .. v15}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->startProvisioning(IIIII[IIJIII)I

    move-result v1

    return v1

    .line 705
    :cond_30
    if-nez v0, :cond_37

    const-string v3, "Proxy not attached to service"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_37} :catch_38

    .line 706
    :cond_37
    return v2

    .line 707
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :catch_38
    move-exception v0

    .line 708
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    return v2
.end method

.method public blacklist unProvisionScan(ZI)V
    .registers 7
    .param p1, "start"    # Z
    .param p2, "duration"    # I

    .line 645
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unProvisionScan start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    :try_start_18
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 648
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    if-eqz v0, :cond_28

    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->isBluetoothEnabled()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 649
    invoke-interface {v0, p1, p2}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->unProvisionScan(ZI)V

    .line 650
    return-void

    .line 652
    :cond_28
    if-nez v0, :cond_2f

    const-string v2, "Proxy not attached to service"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2f} :catch_30

    .line 655
    .end local v0    # "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    :cond_2f
    goto :goto_50

    .line 653
    :catch_30
    move-exception v0

    .line 654
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Stack:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_50
    return-void
.end method

.method public blacklist unregisterCallback()Z
    .registers 6

    .line 315
    const-string v0, "unregisterCallback()"

    const-string v1, "BluetoothMesh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    invoke-direct {p0}, Lcom/mediatek/bt/mesh/BluetoothMesh;->getService()Lcom/mediatek/bt/mesh/IBluetoothMesh;

    move-result-object v0

    .line 317
    .local v0, "service":Lcom/mediatek/bt/mesh/IBluetoothMesh;
    const/4 v2, 0x0

    if-nez v0, :cond_f

    return v2

    .line 319
    :cond_f
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/mediatek/bt/mesh/BluetoothMesh;->mCallback:Lcom/mediatek/bt/mesh/BluetoothMeshCallback;

    .line 322
    :try_start_12
    invoke-interface {v0}, Lcom/mediatek/bt/mesh/IBluetoothMesh;->unregisterCallback()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_18

    .line 326
    nop

    .line 328
    const/4 v1, 0x1

    return v1

    .line 323
    :catch_18
    move-exception v3

    .line 324
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, ""

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 325
    return v2
.end method
