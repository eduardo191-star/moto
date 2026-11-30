.class public Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "NavigationModePolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "NavigationModePolicy"


# instance fields
.field private mOverlayManager:Landroid/content/om/IOverlayManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 47
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 48
    const-string p1, "overlay"

    .line 49
    invoke-static {p1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    .line 48
    invoke-static {p1}, Landroid/content/om/IOverlayManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/om/IOverlayManager;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->mOverlayManager:Landroid/content/om/IOverlayManager;

    return-void
.end method

.method private isValidNavigationMode(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_b

    const/4 v0, 0x3

    if-ne p1, v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :cond_b
    :goto_b
    return p0
.end method

.method private setEnabledExclusiveInCategory(Ljava/lang/String;)V
    .registers 5

    .line 79
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 81
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->mOverlayManager:Landroid/content/om/IOverlayManager;

    const/4 v2, -0x2

    invoke-interface {p0, p1, v2}, Landroid/content/om/IOverlayManager;->setEnabledExclusiveInCategory(Ljava/lang/String;I)Z
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_10
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 86
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_e
    move-exception p0

    goto :goto_16

    :catch_10
    move-exception p0

    .line 83
    :try_start_11
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_e

    .line 86
    :goto_16
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 87
    throw p0
.end method

.method private setNavigationModePolicy(I)V
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_d

    const/4 v0, 0x2

    if-eq p1, v0, :cond_7

    goto :goto_12

    .line 73
    :cond_7
    const-string p1, "com.android.internal.systemui.navbar.threebutton"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->setEnabledExclusiveInCategory(Ljava/lang/String;)V

    goto :goto_12

    .line 70
    :cond_d
    const-string p1, "com.android.internal.systemui.navbar.gestural"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->setEnabledExclusiveInCategory(Ljava/lang/String;)V

    :goto_12
    return-void
.end method


# virtual methods
.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 160
    const-string p0, "nmp"

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;
    .registers 2

    .line 54
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 30
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;
    .registers 2

    .line 107
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 30
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 182
    const-string p0, "Navigation mode"

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 3

    .line 170
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    .line 171
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    .line 172
    const-string p0, "Gesture navigation"

    return-object p0

    .line 173
    :cond_10
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_1a

    .line 174
    const-string p0, "Three button navigation"

    return-object p0

    .line 176
    :cond_1a
    const-string p0, "None"

    return-object p0
.end method

.method public getFields()Landroid/os/Bundle;
    .registers 3

    .line 144
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    .line 145
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 146
    const-string v1, "NavigationModePolicyType"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method protected getMinimumManagedMode()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method protected getPolicyCode()Ljava/lang/String;
    .registers 1

    .line 64
    const-string p0, "disallow_navigation_mode"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 165
    const-string p0, "Customization"

    return-object p0
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;)V
    .registers 6

    .line 118
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NavigationModePolicy.invokeApis: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 118
    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result p1

    .line 122
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->setNavigationModePolicy(I)V

    return-void
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 30
    check-cast p1, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->invokeApis(Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;)V

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 3

    .line 137
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    .line 138
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_16

    .line 139
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_15

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :cond_16
    :goto_16
    return v1
.end method

.method public resetExternalConfiguration()V
    .registers 1

    .line 0
    return-void
.end method

.method protected serialize(Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 127
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 30
    check-cast p1, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->serialize(Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x3

    .line 155
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected shouldNotifyChange()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;)Z
    .registers 4

    .line 92
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    if-eqz p1, :cond_1f

    .line 94
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result v1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result v0

    if-ne v1, v0, :cond_1f

    .line 95
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Value for Navigation Mode not changed"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_1f
    if-eqz p1, :cond_2d

    .line 99
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->getNavigationMode()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->isValidNavigationMode(I)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x1

    return p0

    .line 100
    :cond_2d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Navigation Mode value"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 30
    check-cast p1, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;)Z

    move-result p0

    return p0
.end method
