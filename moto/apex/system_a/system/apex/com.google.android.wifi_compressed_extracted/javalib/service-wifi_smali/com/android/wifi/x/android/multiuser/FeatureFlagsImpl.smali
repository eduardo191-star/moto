.class public final Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/wifi/x/android/multiuser/FeatureFlags;


# static fields
.field private static addLauncherUserConfig:Z = false

.field private static enableBiometricsToUnlockPrivateSpace:Z = false

.field private static enableMovingContentIntoPrivateSpace:Z = false

.field private static enablePermissionToAccessHiddenProfiles:Z = false

.field private static enableSystemUserOnlyForServicesAndProviders:Z = false

.field private static volatile isCached:Z = false

.field private static supportCommunalProfile:Z = false

.field private static supportCommunalProfileNextgen:Z = false

.field private static userRemovalMinorApis2026:Z = false

.field private static userRestrictionConfigWifiSharedPrivate:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private init()V
    .registers 8

    .line 22
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.multiuser"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 23
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "enable_system_user_only_for_services_and_providers"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->enableSystemUserOnlyForServicesAndProviders:Z

    .line 24
    const-string v5, "support_communal_profile"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->supportCommunalProfile:Z

    .line 25
    const-string v5, "support_communal_profile_nextgen"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->supportCommunalProfileNextgen:Z

    .line 26
    const-string v5, "user_removal_minor_apis_2026"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->userRemovalMinorApis2026:Z

    .line 27
    const-string v5, "user_restriction_config_wifi_shared_private"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->userRestrictionConfigWifiSharedPrivate:Z

    const/16 v5, 0x24

    if-lt v2, v5, :cond_40

    move v6, v0

    goto :goto_46

    .line 28
    :cond_40
    const-string v6, "add_launcher_user_config"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_46
    sput-boolean v6, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->addLauncherUserConfig:Z

    if-lt v2, v3, :cond_4c

    move v6, v0

    goto :goto_52

    .line 29
    :cond_4c
    const-string v6, "enable_biometrics_to_unlock_private_space"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_52
    sput-boolean v6, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->enableBiometricsToUnlockPrivateSpace:Z

    if-lt v2, v5, :cond_65

    .line 30
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    const v6, 0x36ee81

    if-lt v5, v6, :cond_65

    move v5, v0

    goto :goto_6b

    :catch_61
    move-exception v1

    goto :goto_7a

    :catch_63
    move-exception v1

    goto :goto_82

    :cond_65
    const-string v5, "enable_moving_content_into_private_space"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_6b
    sput-boolean v5, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->enableMovingContentIntoPrivateSpace:Z

    if-lt v2, v3, :cond_71

    move v1, v0

    goto :goto_77

    .line 31
    :cond_71
    const-string v2, "enable_permission_to_access_hidden_profiles"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_77
    sput-boolean v1, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->enablePermissionToAccessHiddenProfiles:Z
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_79} :catch_63
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_79} :catch_61

    goto :goto_89

    .line 38
    :goto_7a
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_89

    .line 34
    :goto_82
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    :goto_89
    sput-boolean v0, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public userRestrictionConfigWifiSharedPrivate()Z
    .registers 2

    .line 109
    sget-boolean v0, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 110
    invoke-direct {p0}, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->init()V

    .line 112
    :cond_7
    sget-boolean p0, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;->userRestrictionConfigWifiSharedPrivate:Z

    return p0
.end method
