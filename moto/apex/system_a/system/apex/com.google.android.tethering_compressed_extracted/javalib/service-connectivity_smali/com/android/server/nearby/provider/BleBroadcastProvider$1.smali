.class Lcom/android/server/nearby/provider/BleBroadcastProvider$1;
.super Landroid/bluetooth/le/AdvertisingSetCallback;
.source "BleBroadcastProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/nearby/provider/BleBroadcastProvider;->getAdvertisingSetCallback()Landroid/bluetooth/le/AdvertisingSetCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/provider/BleBroadcastProvider;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/provider/BleBroadcastProvider;)V
    .registers 2

    .line 182
    iput-object p1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;->this$0:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-direct {p0}, Landroid/bluetooth/le/AdvertisingSetCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdvertisingSetStarted(Landroid/bluetooth/le/AdvertisingSet;II)V
    .registers 5

    const/4 p1, 0x1

    if-nez p3, :cond_1b

    .line 187
    iget-object p2, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;->this$0:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-static {p2}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->-$$Nest$fgetmBroadcastListener(Lcom/android/server/nearby/provider/BleBroadcastProvider;)Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    move-result-object p2

    if-eqz p2, :cond_15

    .line 188
    iget-object p2, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;->this$0:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-static {p2}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->-$$Nest$fgetmBroadcastListener(Lcom/android/server/nearby/provider/BleBroadcastProvider;)Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    move-result-object p2

    const/4 p3, 0x0

    invoke-interface {p2, p3}, Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;->onStatusChanged(I)V

    .line 190
    :cond_15
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;->this$0:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-static {p0, p1}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->-$$Nest$fputmIsAdvertising(Lcom/android/server/nearby/provider/BleBroadcastProvider;Z)V

    return-void

    .line 192
    :cond_1b
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Starts advertising failed in status "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "NearbyService"

    invoke-static {p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object p2, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;->this$0:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-static {p2}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->-$$Nest$fgetmBroadcastListener(Lcom/android/server/nearby/provider/BleBroadcastProvider;)Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    move-result-object p2

    if-eqz p2, :cond_3f

    .line 194
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;->this$0:Lcom/android/server/nearby/provider/BleBroadcastProvider;

    invoke-static {p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->-$$Nest$fgetmBroadcastListener(Lcom/android/server/nearby/provider/BleBroadcastProvider;)Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;->onStatusChanged(I)V

    :cond_3f
    return-void
.end method
