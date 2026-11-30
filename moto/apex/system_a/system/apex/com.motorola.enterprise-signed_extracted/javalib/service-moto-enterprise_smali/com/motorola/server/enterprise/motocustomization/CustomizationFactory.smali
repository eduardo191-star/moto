.class public Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;
.super Ljava/lang/Object;
.source "CustomizationFactory.java"


# instance fields
.field private mAddBrowserBookmarksGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/AddBrowserBookmarksGateway;

.field private mContext:Landroid/content/Context;

.field private mCustomLogoGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/CustomLogoGateway;

.field private mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

.field private mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

.field private mIsProtectedPackageGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/IsProtectedPackageGateway;

.field private mPreventUninstallGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/PreventUninstallGateway;

.field private mRemovePreloadedGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/RemovePreloadedGateway;

.field private mSetWallpaperGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/SetWallpaperGateway;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mContext:Landroid/content/Context;

    .line 44
    new-instance p1, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    invoke-direct {p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    .line 45
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->getUserData()Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    .line 46
    new-instance p1, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;

    iget-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    iget-object v2, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    invoke-direct {p1, v0, v1, v2}, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mPreventUninstallGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/PreventUninstallGateway;

    .line 47
    new-instance p1, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;

    iget-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mRemovePreloadedGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/RemovePreloadedGateway;

    .line 48
    new-instance p1, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;

    iget-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    invoke-direct {p1, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;-><init>(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mIsProtectedPackageGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/IsProtectedPackageGateway;

    .line 49
    new-instance p1, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;

    iget-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    iget-object v2, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    invoke-direct {p1, v0, v1, v2}, Lcom/motorola/server/enterprise/motocustomization/gateways/CustomLogoGatewayImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomLogoGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/CustomLogoGateway;

    .line 50
    new-instance p1, Lcom/motorola/server/enterprise/motocustomization/gateways/SetWallpaperGatewayImpl;

    iget-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/SetWallpaperGatewayImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mSetWallpaperGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/SetWallpaperGateway;

    .line 51
    new-instance p1, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;

    iget-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mAddBrowserBookmarksGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/AddBrowserBookmarksGateway;

    return-void
.end method


# virtual methods
.method public getAddBrowserBookmarksGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/AddBrowserBookmarksGateway;
    .registers 1

    .line 79
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mAddBrowserBookmarksGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/AddBrowserBookmarksGateway;

    return-object p0
.end method

.method public getCustomLogoGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/CustomLogoGateway;
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomLogoGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/CustomLogoGateway;

    return-object p0
.end method

.method public getCustomizationData()Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    return-object p0
.end method

.method public getIsProtecedPackageGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/IsProtectedPackageGateway;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mIsProtectedPackageGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/IsProtectedPackageGateway;

    return-object p0
.end method

.method public getPreventUninstallGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/PreventUninstallGateway;
    .registers 1

    .line 59
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mPreventUninstallGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/PreventUninstallGateway;

    return-object p0
.end method

.method public getRemovePreloadedGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/RemovePreloadedGateway;
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mRemovePreloadedGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/RemovePreloadedGateway;

    return-object p0
.end method

.method public getSetWallpaperGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/SetWallpaperGateway;
    .registers 1

    .line 75
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->mSetWallpaperGateway:Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/SetWallpaperGateway;

    return-object p0
.end method
