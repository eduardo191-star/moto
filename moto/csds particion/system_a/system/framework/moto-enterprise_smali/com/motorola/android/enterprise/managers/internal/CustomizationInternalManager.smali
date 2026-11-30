.class public Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;
.super Lcom/motorola/android/enterprise/managers/BaseManager;
.source "CustomizationInternalManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method public static synthetic $r8$lambda$41lPcmFwEinPxut2_n1_DuJoEEQ(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$addFoldersToAppTray$10([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DpMKP3c-9g7NHBMO0KaMQFUaPz0(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$deleteLauncherItems$8([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NHX4G1rodQBsoFc8vzwlx0r8940(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$setProtectedPackages$3([Landroid/os/Bundle;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SYFXUjPHNhgAzF41IdotGbouVhk(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/net/Uri;I)Ljava/lang/Integer;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$setWallpaper$4(Landroid/net/Uri;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Spz8m_PAzx2zWGQ5H6EmVPlGTy4(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$setGridLayout$9(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TgB6ORxT1SnWaVGWIvpYD6a1_TE(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$setShortcuts$0([Landroid/os/Bundle;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$jgDDH40ecoRzIYhzSb07yniPl5E(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/os/Bundle;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$setBookmarks$7(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l_ARZZDi-wzKd3FUtcYaiMtisyY(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$removeShortcuts$1([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oyqsmg3nQS-uSnNmjRC406gb4hU(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$removePreloadedPackage$2(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sWe3zgUnyumpikP7xN8DGkbRgZg(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$setContacts$6([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ytTjyEhaWy80ZjnQzFK52f4EIms(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/net/Uri;I)Ljava/lang/Boolean;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->lambda$setCustomLogo$5(Landroid/net/Uri;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 39
    invoke-direct {p0, p1}, Lcom/motorola/android/enterprise/managers/BaseManager;-><init>(Landroid/content/Context;)V

    .line 40
    return-void
.end method

.method private synthetic lambda$addFoldersToAppTray$10([Landroid/os/Bundle;)V
    .registers 3
    .param p1, "foldersBundleArray"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 254
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 255
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->addFoldersToAppTray([Landroid/os/Bundle;)V

    .line 254
    return-void
.end method

.method private synthetic lambda$deleteLauncherItems$8([Landroid/os/Bundle;)V
    .registers 3
    .param p1, "launcherItems"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 220
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->deleteLauncherItemsByCustomization([Landroid/os/Bundle;)V

    .line 219
    return-void
.end method

.method private synthetic lambda$removePreloadedPackage$2(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 95
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->removePreloadedPackage(Ljava/lang/String;)Z

    move-result v0

    .line 94
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$removeShortcuts$1([Landroid/os/Bundle;)V
    .registers 3
    .param p1, "packages"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 80
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->removeShortcuts([Landroid/os/Bundle;)V

    .line 79
    return-void
.end method

.method private synthetic lambda$setBookmarks$7(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "bookmarks"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 201
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setBookmarks(Landroid/os/Bundle;)V

    .line 200
    return-void
.end method

.method private synthetic lambda$setContacts$6([Landroid/os/Bundle;)V
    .registers 3
    .param p1, "contacts"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 182
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setContactsByCustomization([Landroid/os/Bundle;)V

    .line 181
    return-void
.end method

.method private synthetic lambda$setCustomLogo$5(Landroid/net/Uri;I)Ljava/lang/Boolean;
    .registers 4
    .param p1, "customLogoImage"    # Landroid/net/Uri;
    .param p2, "logoType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 157
    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setCustomLogoByCustomization(Landroid/net/Uri;I)Z

    move-result v0

    .line 156
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$setGridLayout$9(Ljava/lang/String;)V
    .registers 3
    .param p1, "gridName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 235
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 236
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setGridLayout(Ljava/lang/String;)V

    .line 235
    return-void
.end method

.method private synthetic lambda$setProtectedPackages$3([Landroid/os/Bundle;)Ljava/lang/Boolean;
    .registers 3
    .param p1, "packages"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 110
    invoke-interface {v0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setProtectedPackages([Landroid/os/Bundle;)Z

    move-result v0

    .line 109
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$setShortcuts$0([Landroid/os/Bundle;I)V
    .registers 4
    .param p1, "shortcuts"    # [Landroid/os/Bundle;
    .param p2, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 62
    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setShortcutsByCustomization([Landroid/os/Bundle;I)V

    .line 61
    return-void
.end method

.method private synthetic lambda$setWallpaper$4(Landroid/net/Uri;I)Ljava/lang/Integer;
    .registers 4
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "which"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    .line 132
    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWallpaperByCustomization(Landroid/net/Uri;I)I

    move-result v0

    .line 131
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addFoldersToAppTray([Landroid/os/Bundle;)V
    .registers 5
    .param p1, "foldersBundleArray"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 251
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16e748

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 253
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 257
    return-void
.end method

.method public deleteLauncherItems([Landroid/os/Bundle;)V
    .registers 5
    .param p1, "launcherItems"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 216
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156c60

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 218
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 222
    return-void
.end method

.method public removePreloadedPackage(Ljava/lang/String;)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156490

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 93
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public removeShortcuts([Landroid/os/Bundle;)V
    .registers 5
    .param p1, "packages"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156490

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 78
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 82
    return-void
.end method

.method public setBookmarks(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "bookmarks"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 197
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156c60

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 199
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 203
    return-void
.end method

.method public setContacts([Landroid/os/Bundle;)V
    .registers 5
    .param p1, "contacts"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 178
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156c60

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 180
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 184
    return-void
.end method

.method public setCustomLogo(Landroid/net/Uri;I)Z
    .registers 6
    .param p1, "customLogoImage"    # Landroid/net/Uri;
    .param p2, "logoType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156c60

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 155
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/net/Uri;I)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setGridLayout(Ljava/lang/String;)V
    .registers 5
    .param p1, "gridName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 232
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x16e748

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 234
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 238
    return-void
.end method

.method public setProtectedPackages([Landroid/os/Bundle;)Z
    .registers 5
    .param p1, "packages"    # [Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156490

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 108
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setShortcuts([Landroid/os/Bundle;I)V
    .registers 6
    .param p1, "shortcuts"    # [Landroid/os/Bundle;
    .param p2, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156490

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 60
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;[Landroid/os/Bundle;I)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/CallableWithVoidReturn;)V

    .line 64
    return-void
.end method

.method public setWallpaper(Landroid/net/Uri;I)I
    .registers 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "which"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;->getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;

    move-result-object v0

    const-wide/32 v1, 0x156878

    invoke-virtual {v0, v1, v2}, Lcom/motorola/android/enterprise/authorizer/Authorizer;->checkMinimumVersion(J)V

    .line 130
    new-instance v0, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/android/enterprise/managers/internal/CustomizationInternalManager;Landroid/net/Uri;I)V

    invoke-static {v0}, Lcom/motorola/android/enterprise/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterprise/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
