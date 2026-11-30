.class public final synthetic Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->$r8$lambda$sQv2ro6jis_0iUgHEq_TwZDZCtE(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
