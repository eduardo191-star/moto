.class public final synthetic Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;

.field public final synthetic blacklist f$1:I

.field public final synthetic blacklist f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILjava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;->f$0:Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;

    iput p2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;->f$1:I

    iput-object p3, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;->f$0:Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;

    iget v1, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;->f$1:I

    iget-object v2, p0, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;->$r8$lambda$DE3PqpFx0TKQo4a4zG1FBVSvPAk(Lcom/mediatek/bt/BluetoothLeCallControl$CallbackWrapper;ILjava/util/List;)V

    return-void
.end method
