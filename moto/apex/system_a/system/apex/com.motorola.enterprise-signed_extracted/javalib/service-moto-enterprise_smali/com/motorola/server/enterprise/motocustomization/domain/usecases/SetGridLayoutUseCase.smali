.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetGridLayoutUseCase;
.super Ljava/lang/Object;
.source "SetGridLayoutUseCase.java"


# instance fields
.field private final mSetGridLayout:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;)V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetGridLayoutUseCase;->mSetGridLayout:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;

    return-void
.end method


# virtual methods
.method public setGridLayout(Ljava/lang/String;)V
    .registers 2

    .line 20
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetGridLayoutUseCase;->mSetGridLayout:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;->execute(Ljava/lang/String;)V

    return-void
.end method
