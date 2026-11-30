.class public final Lcom/android/permission/jarjar/android/companion/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags; = null

.field public static final FLAG_ASSOCIATION_DEVICE_ICON:Ljava/lang/String; = "android.companion.association_device_icon"

.field public static final FLAG_ASSOCIATION_FAILURE_CODE:Ljava/lang/String; = "android.companion.association_failure_code"

.field public static final FLAG_ASSOCIATION_TAG:Ljava/lang/String; = "android.companion.association_tag"

.field public static final FLAG_ASSOCIATION_VERIFICATION:Ljava/lang/String; = "android.companion.association_verification"

.field public static final FLAG_BAND_DEVICE_PROFILE:Ljava/lang/String; = "android.companion.band_device_profile"

.field public static final FLAG_DEVICE_PRESENCE:Ljava/lang/String; = "android.companion.device_presence"

.field public static final FLAG_ENABLE_DATA_SYNC:Ljava/lang/String; = "android.companion.enable_data_sync"

.field public static final FLAG_ENABLE_MEDICAL_PROFILE:Ljava/lang/String; = "android.companion.enable_medical_profile"

.field public static final FLAG_EXPAND_APP_STREAMING_ROLE_PERMISSIONS:Ljava/lang/String; = "android.companion.expand_app_streaming_role_permissions"

.field public static final FLAG_NEW_ASSOCIATION_BUILDER:Ljava/lang/String; = "android.companion.new_association_builder"

.field public static final FLAG_NOTIFY_ASSOCIATION_REMOVED:Ljava/lang/String; = "android.companion.notify_association_removed"

.field public static final FLAG_ONGOING_PERM_SYNC:Ljava/lang/String; = "android.companion.ongoing_perm_sync"

.field public static final FLAG_PERM_SYNC_USER_CONSENT:Ljava/lang/String; = "android.companion.perm_sync_user_consent"

.field public static final FLAG_TASK_CONTINUITY:Ljava/lang/String; = "android.companion.task_continuity"

.field public static final FLAG_TRUSTED_DEVICES:Ljava/lang/String; = "android.companion.trusted_devices"

.field public static final FLAG_UNPAIR_ASSOCIATED_DEVICE:Ljava/lang/String; = "android.companion.unpair_associated_device"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 131
    new-instance v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static associationDeviceIcon()Z
    .registers 2

    .line 41
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 44
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->associationDeviceIcon()Z

    move-result v0

    return v0
.end method

.method public static associationFailureCode()Z
    .registers 2

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 51
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->associationFailureCode()Z

    move-result v0

    return v0
.end method

.method public static associationTag()Z
    .registers 2

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 58
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->associationTag()Z

    move-result v0

    return v0
.end method

.method public static associationVerification()Z
    .registers 2

    .line 62
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 65
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->associationVerification()Z

    move-result v0

    return v0
.end method

.method public static bandDeviceProfile()Z
    .registers 1

    .line 69
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->bandDeviceProfile()Z

    move-result v0

    return v0
.end method

.method public static devicePresence()Z
    .registers 2

    .line 73
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 76
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->devicePresence()Z

    move-result v0

    return v0
.end method

.method public static enableDataSync()Z
    .registers 1

    .line 80
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->enableDataSync()Z

    move-result v0

    return v0
.end method

.method public static enableMedicalProfile()Z
    .registers 1

    .line 84
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->enableMedicalProfile()Z

    move-result v0

    return v0
.end method

.method public static expandAppStreamingRolePermissions()Z
    .registers 1

    .line 88
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->expandAppStreamingRolePermissions()Z

    move-result v0

    return v0
.end method

.method public static newAssociationBuilder()Z
    .registers 2

    .line 92
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 95
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->newAssociationBuilder()Z

    move-result v0

    return v0
.end method

.method public static notifyAssociationRemoved()Z
    .registers 2

    .line 99
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 102
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->notifyAssociationRemoved()Z

    move-result v0

    return v0
.end method

.method public static ongoingPermSync()Z
    .registers 1

    .line 106
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->ongoingPermSync()Z

    move-result v0

    return v0
.end method

.method public static permSyncUserConsent()Z
    .registers 2

    .line 110
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 113
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->permSyncUserConsent()Z

    move-result v0

    return v0
.end method

.method public static taskContinuity()Z
    .registers 1

    .line 117
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->taskContinuity()Z

    move-result v0

    return v0
.end method

.method public static trustedDevices()Z
    .registers 1

    .line 121
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->trustedDevices()Z

    move-result v0

    return v0
.end method

.method public static unpairAssociatedDevice()Z
    .registers 2

    .line 125
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 128
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/FeatureFlags;->unpairAssociatedDevice()Z

    move-result v0

    return v0
.end method
