.class Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;
.super Landroid/telephony/PhoneStateListener;
.source "SarManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SarManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SarManager;Landroid/os/Looper;)V
    .registers 4

    .line 430
    iput-object p1, p0, Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/SarManager;

    .line 431
    new-instance p1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, v0}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-direct {p0, p1}, Landroid/telephony/PhoneStateListener;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .registers 4

    .line 442
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Received Phone State Change: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiSarManager"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    iget-object p2, p0, Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p2}, Lcom/android/server/wifi/SarManager;->-$$Nest$fgetmSupportSarTxPowerLimit(Lcom/android/server/wifi/SarManager;)Z

    move-result p2

    if-eqz p2, :cond_29

    iget-object p2, p0, Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p2}, Lcom/android/server/wifi/SarManager;->-$$Nest$fgetmSupportSarVoiceCall(Lcom/android/server/wifi/SarManager;)Z

    move-result p2

    if-nez p2, :cond_24

    goto :goto_29

    .line 448
    :cond_24
    iget-object p0, p0, Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/SarManager;->-$$Nest$monCellStateChangeEvent(Lcom/android/server/wifi/SarManager;I)V

    :cond_29
    :goto_29
    return-void
.end method
