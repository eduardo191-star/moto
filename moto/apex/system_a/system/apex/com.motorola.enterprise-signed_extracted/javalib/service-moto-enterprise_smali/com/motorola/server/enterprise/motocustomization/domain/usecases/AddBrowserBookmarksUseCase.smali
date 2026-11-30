.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;
.super Ljava/lang/Object;
.source "AddBrowserBookmarksUseCase.java"


# instance fields
.field private final mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    return-void
.end method


# virtual methods
.method public execute(Landroid/os/Bundle;)V
    .registers 2

    .line 20
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->getAddBrowserBookmarksGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/AddBrowserBookmarksGateway;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/AddBrowserBookmarksGateway;->execute(Landroid/os/Bundle;)V

    return-void
.end method
