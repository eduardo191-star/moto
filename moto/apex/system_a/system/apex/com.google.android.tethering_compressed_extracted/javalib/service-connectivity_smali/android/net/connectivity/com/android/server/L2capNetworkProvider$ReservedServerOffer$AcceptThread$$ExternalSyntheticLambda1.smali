.class public final synthetic Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;

.field public final synthetic f$1:Landroid/bluetooth/BluetoothSocket;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;Landroid/bluetooth/BluetoothSocket;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda1;->f$1:Landroid/bluetooth/BluetoothSocket;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread$$ExternalSyntheticLambda1;->f$1:Landroid/bluetooth/BluetoothSocket;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;->$r8$lambda$Tnn_ExziBGEgMFXh4JbM4FIkMTw(Landroid/net/connectivity/com/android/server/L2capNetworkProvider$ReservedServerOffer$AcceptThread;Landroid/bluetooth/BluetoothSocket;)V

    return-void
.end method
