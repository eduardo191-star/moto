.class Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;
.super Landroid/bluetooth/le/AdvertisingSetCallback;
.source "BleDiscoveryAdvertiseProvider.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;


# direct methods
.method public static synthetic $r8$lambda$uRUwkK7dj5JVJNBYcsvUaQ2UHcI(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;->lambda$onAdvertisingSetStarted$0(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;

    invoke-direct {p0}, Landroid/bluetooth/le/AdvertisingSetCallback;-><init>()V

    return-void
.end method

.method private synthetic lambda$onAdvertisingSetStarted$0(I)V
    .registers 2

    .line 62
    iget-object p0, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;

    invoke-static {p0, p1}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->-$$Nest$mprocessAdvertiseFailed(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;I)V

    return-void
.end method


# virtual methods
.method public onAdvertisingSetStarted(Landroid/bluetooth/le/AdvertisingSet;II)V
    .registers 5

    .line 56
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onAdvertisingSetStarted(): txPower:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " , status: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BleDiscoveryAdvertiseProvider"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-object p1, p0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;->this$0:Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;

    invoke-static {p1}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;->-$$Nest$fgetmExecutor(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;)Ljava/util/concurrent/Executor;

    move-result-object p1

    new-instance p2, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p3}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider$1;I)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
