.class Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;
.super Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
.source "ConcreteClientModeManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V
    .registers 2

    .line 276
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-direct {p0}, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistered(I)V
    .registers 5

    .line 279
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "on IMS registered on type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->-$$Nest$fgetmIsDeferring(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)Z

    move-result v0

    if-nez v0, :cond_22

    goto :goto_2a

    :cond_22
    const/4 v0, 0x2

    if-eq p1, v0, :cond_2a

    .line 283
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->-$$Nest$mcontinueToStopWifi(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method public onUnregistered(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 3

    .line 289
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "on IMS unregistered"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->-$$Nest$fputmIsImsNetworkUnregistered(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;Z)V

    .line 291
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->-$$Nest$mcheckAndContinueToStopWifi(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V

    return-void
.end method
