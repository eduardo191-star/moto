.class Lcom/android/server/wifi/WifiCarrierInfoManager$3;
.super Landroid/database/ContentObserver;
.source "WifiCarrierInfoManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field final synthetic val$context:Landroid/net/wifi/WifiContext;


# direct methods
.method public static synthetic $r8$lambda$9dniFYrEknrBVP8nobLYZqRUIOg(Lcom/android/server/wifi/WifiCarrierInfoManager$3;Landroid/net/wifi/WifiContext;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->lambda$onChange$0(Landroid/net/wifi/WifiContext;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/os/Handler;Landroid/net/wifi/WifiContext;)V
    .registers 4

    .line 684
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iput-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->val$context:Landroid/net/wifi/WifiContext;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method private synthetic lambda$onChange$0(Landroid/net/wifi/WifiContext;)V
    .registers 3

    .line 688
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$monCarrierConfigChanged(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/content/Context;)V

    .line 689
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->isOobPseudonymEnabled()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 690
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mtryResetAutoJoinOnOobPseudonymFlagChanged(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    :cond_17
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .line 687
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$3;->val$context:Landroid/net/wifi/WifiContext;

    new-instance v1, Lcom/android/server/wifi/WifiCarrierInfoManager$3$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager$3;Landroid/net/wifi/WifiContext;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
