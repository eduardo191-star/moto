.class Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;)V
    .registers 2

    .line 7740
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/String;)V
    .registers 5

    .line 7754
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 7755
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Pre-evaluation for network "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " failed."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7757
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 7758
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    .line 7759
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const p1, 0x200a7

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    :cond_42
    return-void
.end method

.method public onPass(Ljava/lang/String;)V
    .registers 5

    .line 7743
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 7744
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Pre-evaluation for network "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " passed."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7746
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 7747
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    .line 7748
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;->this$1:Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const p1, 0x200a6

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    :cond_42
    return-void
.end method
