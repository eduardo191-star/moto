.class public Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;
.super Ljava/lang/Object;
.source "OpTelephonyCustomizationFactoryBase.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist makeDataSubSelectorOPExt(Landroid/content/Context;)Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 83
    new-instance v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public blacklist makeDeviceRegisterExt(Landroid/content/Context;Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;)Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "controller"    # Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;

    .line 68
    new-instance v0, Lcom/mediatek/internal/telephony/devreg/DefaultDeviceRegisterExt;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/devreg/DefaultDeviceRegisterExt;-><init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;)V

    return-object v0
.end method

.method public blacklist makeSelfActivationInstance(I)Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;
    .registers 4
    .param p1, "phoneId"    # I

    .line 77
    const/4 v0, 0x0

    .line 78
    .local v0, "instance":Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;
    new-instance v1, Lcom/mediatek/internal/telephony/selfactivation/SelfActivationDefault;

    invoke-direct {v1, p1}, Lcom/mediatek/internal/telephony/selfactivation/SelfActivationDefault;-><init>(I)V

    move-object v0, v1

    .line 79
    return-object v0
.end method

.method public blacklist makeServiceStateTrackerExt(Landroid/content/Context;)Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 57
    new-instance v0, Lcom/mediatek/internal/telephony/ServiceStateTrackerExt;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/ServiceStateTrackerExt;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public blacklist makeSimSwitchForDSSOPExt(Landroid/content/Context;)Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 87
    new-instance v0, Lcom/mediatek/internal/telephony/datasub/SimSwitchForDSSExt;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/datasub/SimSwitchForDSSExt;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
