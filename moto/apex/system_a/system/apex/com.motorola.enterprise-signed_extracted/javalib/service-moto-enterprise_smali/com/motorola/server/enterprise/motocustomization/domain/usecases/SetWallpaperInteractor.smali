.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWallpaperInteractor;
.super Ljava/lang/Object;
.source "SetWallpaperInteractor.java"


# instance fields
.field mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWallpaperInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    return-void
.end method


# virtual methods
.method public setWallpaper(Landroid/net/Uri;I)I
    .registers 3

    .line 22
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWallpaperInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->getSetWallpaperGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/SetWallpaperGateway;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/SetWallpaperGateway;->setWallpaper(Landroid/net/Uri;I)I

    move-result p0

    return p0
.end method
