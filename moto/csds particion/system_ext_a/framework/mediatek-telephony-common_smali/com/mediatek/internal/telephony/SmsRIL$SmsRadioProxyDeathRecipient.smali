.class final Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;
.super Ljava/lang/Object;
.source "SmsRIL.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/SmsRIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SmsRadioProxyDeathRecipient"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/SmsRIL;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/SmsRIL;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/SmsRIL;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 218
    iput-object p1, p0, Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist serviceDied(J)V
    .registers 7
    .param p1, "cookie"    # J

    .line 221
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$fgetmHandler(Lcom/mediatek/internal/telephony/SmsRIL;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL$SmsRadioProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$fgetmHandler(Lcom/mediatek/internal/telephony/SmsRIL;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 222
    return-void
.end method
