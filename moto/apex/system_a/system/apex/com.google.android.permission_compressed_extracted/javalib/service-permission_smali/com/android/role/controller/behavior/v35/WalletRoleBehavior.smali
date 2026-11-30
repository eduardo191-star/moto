.class public Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;
.super Ljava/lang/Object;
.source "WalletRoleBehavior.java"

# interfaces
.implements Lcom/android/role/controller/model/RoleBehavior;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "WalletRoleBehavior"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getQualifyingApduServicesAsUser(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 159
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p2

    .line 160
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 161
    new-instance p3, Landroid/content/Intent;

    if-eqz p1, :cond_f

    .line 162
    const-string v0, "android.nfc.cardemulation.action.HOST_APDU_SERVICE"

    goto :goto_11

    :cond_f
    const-string v0, "android.nfc.cardemulation.action.OFF_HOST_APDU_SERVICE"

    :goto_11
    invoke-direct {p3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 163
    invoke-virtual {p3, p0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const p3, 0xc0080

    .line 164
    invoke-virtual {p2, p0, p3}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    .line 167
    new-instance p3, Landroid/util/ArraySet;

    invoke-direct {p3}, Landroid/util/ArraySet;-><init>()V

    .line 168
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_29
    if-ge v1, v0, :cond_64

    .line 170
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 171
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 172
    iget-boolean v3, v3, Landroid/content/pm/ServiceInfo;->exported:Z

    if-nez v3, :cond_38

    goto :goto_61

    .line 177
    :cond_38
    :try_start_38
    new-instance v3, Landroid/nfc/cardemulation/ApduServiceInfo;

    invoke-direct {v3, p2, v2, p1}, Landroid/nfc/cardemulation/ApduServiceInfo;-><init>(Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Z)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3d} :catch_4d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_38 .. :try_end_3d} :catch_4d

    .line 182
    const-string v4, "payment"

    invoke-virtual {v3, v4}, Landroid/nfc/cardemulation/ApduServiceInfo;->hasCategory(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_61

    .line 183
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-interface {p3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :catch_4d
    move-exception v3

    .line 179
    sget-object v4, Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unable to create ApduServiceInfo for "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_61
    :goto_61
    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_64
    return-object p3
.end method

.method private static getQualifyingPackageNamesInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 125
    const-string v0, "android.service.quickaccesswallet.QuickAccessWalletService"

    invoke-static {v0, p0, p1, p2}, Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;->resolvePackageNames(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 127
    invoke-static {p2}, Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;->isNfcHostCardEmulationSupported(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v1, 0x0

    .line 128
    invoke-static {p0, v1, p1, p2}, Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;->getQualifyingApduServicesAsUser(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const/4 v1, 0x1

    .line 130
    invoke-static {p0, v1, p1, p2}, Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;->getQualifyingApduServicesAsUser(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_1c
    return-object v0
.end method

.method private static isNfcHostCardEmulationSupported(Landroid/content/Context;)Z
    .registers 2

    .line 190
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.nfc.hce"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static resolvePackageNames(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 139
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 140
    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/high16 p3, 0xc0000

    .line 142
    invoke-virtual {p1, p0, p3, p2}, Landroid/content/pm/PackageManager;->queryIntentServicesAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;)Ljava/util/List;

    move-result-object p0

    .line 144
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 145
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    const/4 p3, 0x0

    :goto_1d
    if-ge p3, p2, :cond_34

    .line 147
    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 148
    iget-boolean v1, v0, Landroid/content/pm/ServiceInfo;->exported:Z

    if-nez v1, :cond_2c

    goto :goto_31

    .line 151
    :cond_2c
    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_31
    add-int/lit8 p3, p3, 0x1

    goto :goto_1d

    :cond_34
    return-object p1
.end method


# virtual methods
.method public getDefaultHoldersAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/role/controller/model/Role;",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 91
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 93
    invoke-static {p0}, Landroid/nfc/cardemulation/CardEmulation;->getPreferredPaymentService(Landroid/content/Context;)Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 95
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_13
    const/4 p0, 0x0

    return-object p0
.end method

.method public getExclusivity()Ljava/lang/Integer;
    .registers 1

    .line 80
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->walletRoleCrossUserEnabled()Z

    move-result p0

    if-eqz p0, :cond_12

    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x2

    .line 81
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_12
    const/4 p0, 0x1

    .line 84
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getFallbackHolderAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 105
    invoke-virtual {p1, p2, p3}, Lcom/android/role/controller/model/Role;->getDefaultHoldersAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/role/controller/util/CollectionUtils;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/role/controller/model/Role;",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 119
    new-instance p0, Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-static {p1, p2, p3}, Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;->getQualifyingPackageNamesInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public bridge synthetic grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public isAvailableAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 66
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p0

    if-eqz p0, :cond_25

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->walletRoleEnabled()Z

    move-result p0

    if-nez p0, :cond_d

    goto :goto_25

    .line 70
    :cond_d
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->walletRoleCrossUserEnabled()Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result p0

    if-eqz p0, :cond_20

    .line 71
    invoke-static {p2, p3}, Lcom/android/role/controller/util/UserUtils;->isPrivateProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    :goto_1d
    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 73
    :cond_20
    invoke-static {p2, p3}, Lcom/android/role/controller/util/UserUtils;->isProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    goto :goto_1d

    :cond_25
    :goto_25
    const/4 p0, 0x0

    return p0
.end method

.method public isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 5

    .line 112
    invoke-static {p2, p3, p4}, Lcom/android/role/controller/behavior/v35/WalletRoleBehavior;->getQualifyingPackageNamesInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic onHolderChangedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->onHolderChangedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic onHolderSelectedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->onHolderSelectedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-super {p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
