.class public Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;
.super Ljava/lang/Object;
.source "PreventUninstallGatewayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/PreventUninstallGateway;


# static fields
.field public static final DEBUG_LOG:Z

.field private static final LOG_TAG:Ljava/lang/String; = "PreventUninstallGatewayImpl"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

.field private mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->DEBUG_LOG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->mContext:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    .line 35
    iput-object p3, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    return-void
.end method


# virtual methods
.method public saveProtectedPackages([Landroid/os/Bundle;)Z
    .registers 9

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 42
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_2f

    aget-object v3, p1, v2

    .line 43
    const-string v4, "package_name"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2c

    .line 46
    sget-object v4, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Adding package to protected list: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 51
    :cond_2f
    iget-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    .line 52
    invoke-static {v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->setProtectedPackages(Ljava/lang/String;)V

    .line 53
    iget-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->mCustomizationDataDao:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/PreventUninstallGatewayImpl;->mCustomizationData:Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataDAO;->saveSettings(Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)Z

    move-result p0

    return p0
.end method
