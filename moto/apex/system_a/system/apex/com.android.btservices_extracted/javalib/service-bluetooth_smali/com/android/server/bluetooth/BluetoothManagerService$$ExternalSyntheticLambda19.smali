.class public final synthetic Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->onSatelliteModeChanged(Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
