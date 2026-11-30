.class Lcom/mediatek/internal/telephony/IWlanNetworkService$1;
.super Ljava/lang/Object;
.source "IWlanNetworkService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/IWlanNetworkService;->bindAndRegisterWifiOffloadService()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/IWlanNetworkService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 404
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 407
    nop

    :goto_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fgetsWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Lcom/mediatek/wfo/IWifiOffloadService;

    move-result-object v0

    if-nez v0, :cond_58

    .line 408
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mcheckAndBindWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V

    .line 409
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fgetsWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Lcom/mediatek/wfo/IWifiOffloadService;

    move-result-object v0

    if-eqz v0, :cond_2f

    .line 411
    :try_start_16
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fgetsWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Lcom/mediatek/wfo/IWifiOffloadService;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    .line 412
    invoke-static {v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mcreateWifiOffloadListenerProxy(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Lcom/mediatek/internal/telephony/IWlanNetworkService$IWifiOffloadListenerProxy;

    move-result-object v1

    .line 411
    invoke-interface {v0, v1}, Lcom/mediatek/wfo/IWifiOffloadService;->registerForHandoverEvent(Lcom/mediatek/wfo/IWifiOffloadListener;)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_25} :catch_26

    goto :goto_2e

    .line 413
    :catch_26
    move-exception v0

    .line 414
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    const-string v2, "can\'t register handover event"

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 415
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2e
    goto :goto_40

    .line 417
    :cond_2f
    const-string v0, "persist.vendor.mtk_wfc_support"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_40

    .line 418
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    const-string v1, "can\'t get WifiOffloadService"

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 419
    goto :goto_58

    .line 423
    :cond_40
    :goto_40
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fgetsWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Lcom/mediatek/wfo/IWifiOffloadService;

    move-result-object v0

    if-eqz v0, :cond_49

    .line 424
    goto :goto_58

    .line 427
    :cond_49
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    const-string v1, "can\'t get WifiOffloadService, retry after 1s."

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 429
    const-wide/16 v0, 0x3e8

    :try_start_52
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_55
    .catch Ljava/lang/InterruptedException; {:try_start_52 .. :try_end_55} :catch_56

    .line 432
    :goto_55
    goto :goto_1

    .line 430
    :catch_56
    move-exception v0

    goto :goto_55

    .line 434
    :cond_58
    :goto_58
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$1;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$minitWfcState(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V

    .line 435
    return-void
.end method
