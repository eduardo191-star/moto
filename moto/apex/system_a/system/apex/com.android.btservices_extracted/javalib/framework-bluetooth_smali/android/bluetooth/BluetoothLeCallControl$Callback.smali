.class public abstract Landroid/bluetooth/BluetoothLeCallControl$Callback;
.super Ljava/lang/Object;
.source "BluetoothLeCallControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothLeCallControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Callback"
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothLeCallControl.Callback"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract blacklist onAcceptCall(ILjava/util/UUID;)V
.end method

.method public blacklist onHoldCall(ILjava/util/UUID;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "callId"    # Ljava/util/UUID;

    .line 238
    const-string v0, "BluetoothLeCallControl.Callback"

    const-string v1, "onHoldCall: unimplemented, however CAPABILITY_HOLD_CALL is set!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    return-void
.end method

.method public blacklist onJoinCalls(ILjava/util/List;)V
    .registers 5
    .param p1, "requestId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/util/UUID;",
            ">;)V"
        }
    .end annotation

    .line 279
    .local p2, "callIds":Ljava/util/List;, "Ljava/util/List<Ljava/util/UUID;>;"
    const-string v0, "BluetoothLeCallControl.Callback"

    const-string v1, "onJoinCalls: unimplemented, however CAPABILITY_JOIN_CALLS is set!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    return-void
.end method

.method public abstract blacklist onPlaceCall(ILjava/util/UUID;Ljava/lang/String;)V
.end method

.method public abstract blacklist onTerminateCall(ILjava/util/UUID;)V
.end method

.method public blacklist onUnholdCall(ILjava/util/UUID;)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "callId"    # Ljava/util/UUID;

    .line 252
    const-string v0, "BluetoothLeCallControl.Callback"

    const-string v1, "onUnholdCall: unimplemented, however CAPABILITY_HOLD_CALL is set!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    return-void
.end method
