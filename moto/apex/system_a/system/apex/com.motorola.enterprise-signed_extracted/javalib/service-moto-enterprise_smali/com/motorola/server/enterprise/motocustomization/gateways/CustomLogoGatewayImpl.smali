.class public Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;
.super Ljava/lang/Object;
.source "CustomLogoGatewayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/CustomLogoGateway;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

.field private mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;->mContext:Landroid/content/Context;

    .line 26
    iput-object p2, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    .line 27
    iput-object p3, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    return-void
.end method


# virtual methods
.method public setCustomLogo(Landroid/net/Uri;I)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p2, v0, :cond_c

    .line 33
    iget-object v1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->getUserData()Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->setCustomShutdownLogoState(Z)V

    .line 35
    :cond_c
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;

    iget-object v1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/CustomLogoPolicyExt;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;)V

    const/4 p0, 0x0

    .line 37
    invoke-virtual {v0, p1, p2, p0}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
