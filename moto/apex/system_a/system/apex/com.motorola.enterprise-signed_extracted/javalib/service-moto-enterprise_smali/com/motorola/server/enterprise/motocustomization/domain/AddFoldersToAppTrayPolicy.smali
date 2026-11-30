.class public Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;
.super Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;
.source "AddFoldersToAppTrayPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AddFoldersToAppTrayPolicy"


# instance fields
.field private final mAddFoldersToAppTray:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 4

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 30
    new-instance p2, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->mAddFoldersToAppTray:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;

    return-void
.end method

.method private isValidFolderData([Landroid/os/Bundle;)Z
    .registers 10

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_59

    aget-object v3, p1, v2

    .line 57
    const-string v4, "folder_name"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 58
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1f

    .line 59
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Folder name not found on Bundle"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 63
    :cond_1f
    const-string v4, "bundle_of_items"

    invoke-static {v3, v4}, Lcom/motorola/server/enterprise/utils/BundleUtils;->getBundleArrayFromBundle(Landroid/os/Bundle;Ljava/lang/String;)[Landroid/os/Bundle;

    move-result-object v3

    .line 64
    array-length v4, v3

    const/4 v5, 0x2

    if-ge v4, v5, :cond_35

    .line 65
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Invalid numer of apps to create a Folder"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 69
    :cond_35
    array-length v4, v3

    move v5, v1

    :goto_37
    if-ge v5, v4, :cond_56

    aget-object v6, v3, v5

    .line 70
    const-string v7, "package_name"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 71
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_53

    .line 72
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Package name not found on Bundle"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_53
    add-int/lit8 v5, v5, 0x1

    goto :goto_37

    :cond_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_59
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;
    .registers 2

    .line 52
    invoke-static {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 22
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;)V
    .registers 6

    .line 43
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/CustomizationBasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AddFoldersToAppTrayPolicy.invokeApis: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;->getFoldersBundle()[Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 43
    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddFoldersToAppTrayUseCase;

    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->mAddFoldersToAppTray:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddFoldersToAppTrayUseCase;-><init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;)V

    .line 47
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;->getFoldersBundle()[Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddFoldersToAppTrayUseCase;->addFoldersToAppTray([Landroid/os/Bundle;)V

    return-void
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 22
    check-cast p1, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->invokeApis(Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;)V

    return-void
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;)Z
    .registers 2

    if-eqz p1, :cond_e

    .line 35
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;->getFoldersBundle()[Landroid/os/Bundle;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->isValidFolderData([Landroid/os/Bundle;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    .line 36
    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Folder Data"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 22
    check-cast p1, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicyConfig;)Z

    move-result p0

    return p0
.end method
