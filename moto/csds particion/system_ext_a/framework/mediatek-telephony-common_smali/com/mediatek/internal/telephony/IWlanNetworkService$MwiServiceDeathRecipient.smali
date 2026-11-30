.class Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;
.super Ljava/lang/Object;
.source "IWlanNetworkService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/IWlanNetworkService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MwiServiceDeathRecipient"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 383
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;-><init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V

    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 5

    .line 386
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    const-string v1, "binderDied"

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 388
    :try_start_7
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fgetmBinder(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 389
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fgetmBinder(Lcom/mediatek/internal/telephony/IWlanNetworkService;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_19} :catch_1a

    .line 393
    :cond_19
    goto :goto_33

    .line 391
    :catch_1a
    move-exception v0

    .line 392
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "binderDied: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 394
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_33
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fputsWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;Lcom/mediatek/wfo/IWifiOffloadService;)V

    .line 395
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$fputmBinder(Lcom/mediatek/internal/telephony/IWlanNetworkService;Landroid/os/IBinder;)V

    .line 396
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$MwiServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mbindAndRegisterWifiOffloadService(Lcom/mediatek/internal/telephony/IWlanNetworkService;)V

    .line 397
    return-void
.end method
