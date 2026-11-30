.class public Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;
.super Ljava/lang/Object;
.source "IsProtectedPackageGatewayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/IsProtectedPackageGateway;


# static fields
.field public static final DEBUG_LOG:Z

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    const-class v0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->LOG_TAG:Ljava/lang/String;

    .line 25
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->DEBUG_LOG:Z

    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    return-void
.end method


# virtual methods
.method public getProtectedPackageList()Ljava/util/List;
    .registers 4

    .line 59
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->getProtectedPackages()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_27

    .line 61
    sget-boolean v0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->DEBUG_LOG:Z

    if-eqz v0, :cond_22

    .line 62
    sget-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "protectedPackages: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    :cond_22
    invoke-static {p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    goto :goto_28

    :cond_27
    const/4 p0, 0x0

    :goto_28
    return-object p0
.end method

.method public isProptectedPackage(Ljava/lang/String;)Z
    .registers 7

    .line 34
    sget-boolean v0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->DEBUG_LOG:Z

    if-eqz v0, :cond_1a

    .line 35
    sget-object v1, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Checking if package is in protected list: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    :cond_1a
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->getProtectedPackageList()Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    if-eqz p0, :cond_62

    .line 39
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_28

    goto :goto_62

    .line 45
    :cond_28
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 46
    sget-boolean v2, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->DEBUG_LOG:Z

    if-eqz v2, :cond_5a

    .line 47
    sget-object v2, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Comparing "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " with: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    :cond_5a
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/4 v1, 0x1

    :cond_61
    return v1

    :cond_62
    :goto_62
    if-eqz v0, :cond_6b

    .line 41
    sget-object p0, Lcom/motorola/server/enterprise/motocustomization/gateways/IsProtectedPackageGatewayImpl;->LOG_TAG:Ljava/lang/String;

    const-string p1, "protectedPackageList is null or empty."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6b
    return v1
.end method
