.class Lcom/android/server/nearby/NearbyService$1;
.super Landroid/content/BroadcastReceiver;
.source "NearbyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/NearbyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/NearbyService;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/NearbyService;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/android/server/nearby/NearbyService$1;->this$0:Lcom/android/server/nearby/NearbyService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 71
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/high16 v0, -0x80000000

    .line 72
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0xc

    if-ne p1, p2, :cond_30

    .line 75
    iget-object p1, p0, Lcom/android/server/nearby/NearbyService$1;->this$0:Lcom/android/server/nearby/NearbyService;

    invoke-static {p1}, Lcom/android/server/nearby/NearbyService;->-$$Nest$fgetmInjector(Lcom/android/server/nearby/NearbyService;)Lcom/android/server/nearby/injector/Injector;

    move-result-object p1

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/android/server/nearby/NearbyService$1;->this$0:Lcom/android/server/nearby/NearbyService;

    invoke-static {p1}, Lcom/android/server/nearby/NearbyService;->-$$Nest$fgetmInjector(Lcom/android/server/nearby/NearbyService;)Lcom/android/server/nearby/injector/Injector;

    move-result-object p1

    instance-of p1, p1, Lcom/android/server/nearby/NearbyService$SystemInjector;

    if-eqz p1, :cond_30

    .line 78
    const-string p1, "NearbyService"

    const-string p2, "Initiating BluetoothAdapter when Bluetooth is turned on."

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService$1;->this$0:Lcom/android/server/nearby/NearbyService;

    invoke-static {p0}, Lcom/android/server/nearby/NearbyService;->-$$Nest$fgetmInjector(Lcom/android/server/nearby/NearbyService;)Lcom/android/server/nearby/injector/Injector;

    move-result-object p0

    check-cast p0, Lcom/android/server/nearby/NearbyService$SystemInjector;

    invoke-virtual {p0}, Lcom/android/server/nearby/NearbyService$SystemInjector;->initializeBluetoothAdapter()V

    :cond_30
    return-void
.end method
