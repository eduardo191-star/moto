.class Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;
.super Ljava/lang/Object;
.source "ImsSwitchController.java"

# interfaces
.implements Lcom/mediatek/internal/telephony/IRadioPower;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/ImsSwitchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RadioPowerInterface"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/ImsSwitchController;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/ImsSwitchController;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/ImsSwitchController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;->this$0:Lcom/mediatek/internal/telephony/ImsSwitchController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist notifyRadioPowerChange(ZI)V
    .registers 6
    .param p1, "power"    # Z
    .param p2, "phoneId"    # I

    .line 85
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

    invoke-static {v0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 87
    invoke-static {}, Lcom/mediatek/ims/internal/MtkImsManager;->isSupportMims()Z

    move-result v0

    if-nez v0, :cond_32

    .line 88
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v0

    if-eq v0, p2, :cond_32

    .line 89
    const-string v0, "radio power change ignore due to phone id isn\'t LTE phone"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 90
    return-void

    .line 94
    :cond_32
    const-string v0, "ro.vendor.md_auto_setup_ims"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] Modem auto registration so that we don\'t triggerImsService updateRadioState"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 98
    return-void

    .line 101
    :cond_5d
    invoke-static {}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$sfgetmMtkImsService()Lcom/mediatek/ims/internal/IMtkImsService;

    move-result-object v0

    if-nez v0, :cond_68

    .line 102
    iget-object v0, p0, Lcom/mediatek/internal/telephony/ImsSwitchController$RadioPowerInterface;->this$0:Lcom/mediatek/internal/telephony/ImsSwitchController;

    invoke-static {v0, p2}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$mcheckAndBindImsService(Lcom/mediatek/internal/telephony/ImsSwitchController;I)Z

    .line 105
    :cond_68
    invoke-static {}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$sfgetmMtkImsService()Lcom/mediatek/ims/internal/IMtkImsService;

    move-result-object v0

    const-string v1, "ImsSwitchController"

    if-eqz v0, :cond_84

    .line 107
    if-eqz p1, :cond_74

    .line 108
    const/4 v0, 0x1

    goto :goto_75

    :cond_74
    const/4 v0, 0x0

    .line 109
    .local v0, "radioState":I
    :goto_75
    :try_start_75
    invoke-static {}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$sfgetmMtkImsService()Lcom/mediatek/ims/internal/IMtkImsService;

    move-result-object v2

    invoke-interface {v2, v0, p2}, Lcom/mediatek/ims/internal/IMtkImsService;->updateRadioState(II)V
    :try_end_7c
    .catch Landroid/os/RemoteException; {:try_start_75 .. :try_end_7c} :catch_7d

    .end local v0    # "radioState":I
    goto :goto_83

    .line 110
    :catch_7d
    move-exception v0

    .line 111
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "RemoteException can\'t notify power state change"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_83
    goto :goto_89

    .line 114
    :cond_84
    const-string v0, "notifyRadioPowerChange: ImsService not ready !!!"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :goto_89
    const-string v0, "radio power change processed"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 117
    return-void
.end method
