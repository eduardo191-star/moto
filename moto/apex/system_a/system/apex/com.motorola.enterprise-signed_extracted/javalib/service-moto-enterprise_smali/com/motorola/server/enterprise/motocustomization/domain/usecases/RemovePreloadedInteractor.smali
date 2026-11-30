.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/RemovePreloadedInteractor;
.super Ljava/lang/Object;
.source "RemovePreloadedInteractor.java"


# instance fields
.field mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/RemovePreloadedInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    return-void
.end method


# virtual methods
.method public removePreloadedPackage(Ljava/lang/String;)Z
    .registers 2

    .line 19
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/RemovePreloadedInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->getRemovePreloadedGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/RemovePreloadedGateway;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/RemovePreloadedGateway;->removePreloadedPackage(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
