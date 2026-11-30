.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/CustomLogoInteractor;
.super Ljava/lang/Object;
.source "CustomLogoInteractor.java"


# instance fields
.field mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/CustomLogoInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    return-void
.end method


# virtual methods
.method public setCustomLogo(Landroid/net/Uri;I)Z
    .registers 3

    .line 19
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/CustomLogoInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->getCustomLogoGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/CustomLogoGateway;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/CustomLogoGateway;->setCustomLogo(Landroid/net/Uri;I)Z

    move-result p0

    return p0
.end method
