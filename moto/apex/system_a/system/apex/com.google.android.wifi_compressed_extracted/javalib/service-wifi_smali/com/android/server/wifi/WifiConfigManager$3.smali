.class Lcom/android/server/wifi/WifiConfigManager$3;
.super Ljava/lang/Object;
.source "WifiConfigManager.java"

# interfaces
.implements Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConfigManager;)V
    .registers 2

    .line 504
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigManager$3;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRestrictionStarted(I)V
    .registers 3

    .line 507
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager$3;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$fgetmOnRestrictAutoJoinToSubIdCallback(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 508
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager$3;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$fgetmOnRestrictAutoJoinToSubIdCallback(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;->onRestrictionStarted(I)V

    :cond_11
    return-void
.end method

.method public onRestrictionsStopped()V
    .registers 2

    .line 514
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager$3;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$fgetmOnRestrictAutoJoinToSubIdCallback(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 515
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager$3;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$fgetmOnRestrictAutoJoinToSubIdCallback(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;->onRestrictionsStopped()V

    :cond_11
    return-void
.end method
