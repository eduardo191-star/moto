.class Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;
.super Ljava/lang/Object;
.source "MtkRadioOnHelper.java"

# interfaces
.implements Lcom/mediatek/internal/telephony/IRadioPower;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RadioPowerInterface"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;->this$0:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist notifyRadioPowerChange(ZI)V
    .registers 7
    .param p1, "power"    # Z
    .param p2, "phoneId"    # I

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyRadioPowerChange, power:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phoneId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkRadioOnHelper"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const/4 v0, 0x1

    if-ne p1, v0, :cond_49

    .line 81
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v0

    .line 82
    .local v0, "mainPhoneId":I
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 83
    .local v1, "mainPhone":Lcom/android/internal/telephony/Phone;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;->this$0:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mCallback:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;

    if-eqz v2, :cond_3a

    .line 84
    iget-object v2, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;->this$0:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->mCallback:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;

    invoke-interface {v2, v1}, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$Callback;->onEnterMtkEmergencyMode(Lcom/android/internal/telephony/Phone;)V

    .line 87
    :cond_3a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;->this$0:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->-$$Nest$fgetmRadioPowerIf(Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;)Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->unregisterForRadioPowerChange(Lcom/mediatek/internal/telephony/IRadioPower;)V

    .line 88
    iget-object v2, p0, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;->this$0:Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;->-$$Nest$fputmRadioPowerIf(Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper;Lcom/mediatek/internal/telephony/emergency/MtkRadioOnHelper$RadioPowerInterface;)V

    .line 91
    .end local v0    # "mainPhoneId":I
    .end local v1    # "mainPhone":Lcom/android/internal/telephony/Phone;
    :cond_49
    return-void
.end method
