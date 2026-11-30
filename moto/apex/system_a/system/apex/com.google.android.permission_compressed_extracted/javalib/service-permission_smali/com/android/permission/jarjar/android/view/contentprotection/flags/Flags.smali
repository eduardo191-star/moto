.class public final Lcom/android/permission/jarjar/android/view/contentprotection/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags; = null

.field public static final FLAG_CREATE_ACCESSIBILITY_OVERLAY_APP_OP_ENABLED:Ljava/lang/String; = "android.view.contentprotection.flags.create_accessibility_overlay_app_op_enabled"

.field public static final FLAG_MANAGE_DEVICE_POLICY_ENABLED:Ljava/lang/String; = "android.view.contentprotection.flags.manage_device_policy_enabled"

.field public static final FLAG_RAPID_CLEAR_NOTIFICATIONS_BY_LISTENER_APP_OP_ENABLED:Ljava/lang/String; = "android.view.contentprotection.flags.rapid_clear_notifications_by_listener_app_op_enabled"

.field public static final FLAG_SET_CONTENT_PROTECTION_ALLOWLIST_ENABLED:Ljava/lang/String; = "android.view.contentprotection.flags.set_content_protection_allowlist_enabled"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createAccessibilityOverlayAppOpEnabled()Z
    .registers 2

    .line 17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 20
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;->createAccessibilityOverlayAppOpEnabled()Z

    move-result v0

    return v0
.end method

.method public static manageDevicePolicyEnabled()Z
    .registers 2

    .line 24
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 27
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;->manageDevicePolicyEnabled()Z

    move-result v0

    return v0
.end method

.method public static rapidClearNotificationsByListenerAppOpEnabled()Z
    .registers 2

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 34
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;->rapidClearNotificationsByListenerAppOpEnabled()Z

    move-result v0

    return v0
.end method

.method public static setContentProtectionAllowlistEnabled()Z
    .registers 1

    .line 38
    sget-object v0, Lcom/android/permission/jarjar/android/view/contentprotection/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/view/contentprotection/flags/FeatureFlags;->setContentProtectionAllowlistEnabled()Z

    move-result v0

    return v0
.end method
