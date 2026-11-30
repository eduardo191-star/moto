.class public final synthetic Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda17;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda17;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isMediaProfileConnected()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
