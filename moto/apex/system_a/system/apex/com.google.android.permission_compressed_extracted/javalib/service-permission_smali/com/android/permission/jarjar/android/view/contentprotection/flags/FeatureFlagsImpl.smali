.class public final Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;


# static fields
.field private static createAccessibilityOverlayAppOpEnabled:Z = false

.field private static volatile isCached:Z = false

.field private static manageDevicePolicyEnabled:Z = false

.field private static rapidClearNotificationsByListenerAppOpEnabled:Z = false

.field private static setContentProtectionAllowlistEnabled:Z = false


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
    .registers 7

    .line 17
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.view.contentprotection.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 18
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "create_accessibility_overlay_app_op_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->createAccessibilityOverlayAppOpEnabled:Z

    if-lt v2, v3, :cond_1e

    move v5, v0

    goto :goto_24

    .line 19
    :cond_1e
    const-string v5, "manage_device_policy_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_24
    sput-boolean v5, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->manageDevicePolicyEnabled:Z

    if-lt v2, v3, :cond_2a

    move v2, v0

    goto :goto_30

    .line 20
    :cond_2a
    const-string v2, "rapid_clear_notifications_by_listener_app_op_enabled"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    :goto_30
    sput-boolean v2, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->rapidClearNotificationsByListenerAppOpEnabled:Z

    .line 21
    const-string v2, "set_content_protection_allowlist_enabled"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->setContentProtectionAllowlistEnabled:Z
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3a} :catch_3d
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3a} :catch_3b

    goto :goto_4e

    :catch_3b
    move-exception v1

    goto :goto_3f

    :catch_3d
    move-exception v1

    goto :goto_47

    .line 28
    :goto_3f
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4e

    .line 24
    :goto_47
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    :goto_4e
    sput-boolean v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public createAccessibilityOverlayAppOpEnabled()Z
    .registers 2

    .line 35
    sget-boolean v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 36
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->init()V

    .line 38
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->createAccessibilityOverlayAppOpEnabled:Z

    return p0
.end method

.method public manageDevicePolicyEnabled()Z
    .registers 2

    .line 43
    sget-boolean v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 44
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->init()V

    .line 46
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->manageDevicePolicyEnabled:Z

    return p0
.end method

.method public rapidClearNotificationsByListenerAppOpEnabled()Z
    .registers 2

    .line 51
    sget-boolean v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 52
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->init()V

    .line 54
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->rapidClearNotificationsByListenerAppOpEnabled:Z

    return p0
.end method

.method public setContentProtectionAllowlistEnabled()Z
    .registers 2

    .line 59
    sget-boolean v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 60
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->init()V

    .line 62
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;->setContentProtectionAllowlistEnabled:Z

    return p0
.end method
