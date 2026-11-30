.class public final synthetic Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

.field public final synthetic f$1:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;->f$1:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;->f$1:Landroid/os/UserHandle;

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->$r8$lambda$ENqEAnIJJ7-6EQg8yR4w9Z9ExMM(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V

    return-void
.end method
