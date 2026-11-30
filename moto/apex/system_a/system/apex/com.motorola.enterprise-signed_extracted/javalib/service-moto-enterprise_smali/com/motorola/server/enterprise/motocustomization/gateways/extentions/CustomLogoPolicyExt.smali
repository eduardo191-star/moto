.class public Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;
.super Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;
.source "CustomLogoPolicyExt.java"


# instance fields
.field mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

.field mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;)V
    .registers 4

    .line 21
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;-><init>(Landroid/content/Context;)V

    .line 22
    iput-object p2, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    .line 23
    iput-object p3, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    return-void
.end method


# virtual methods
.method protected postApply(Ljava/lang/Boolean;I)V
    .registers 3

    const/4 p1, 0x1

    if-ne p2, p1, :cond_8

    .line 39
    iget-object p2, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->setCustomShutdownLogoState(Z)V

    .line 41
    :cond_8
    iget-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->saveSettings(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)Z

    return-void
.end method

.method protected preApply()V
    .registers 1

    .line 0
    return-void
.end method
