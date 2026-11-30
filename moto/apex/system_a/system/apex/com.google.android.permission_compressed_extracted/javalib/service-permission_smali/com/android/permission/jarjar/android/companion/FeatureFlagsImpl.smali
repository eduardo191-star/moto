.class public final Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/companion/FeatureFlags;


# static fields
.field private static associationDeviceIcon:Z = false

.field private static associationFailureCode:Z = false

.field private static associationTag:Z = false

.field private static associationVerification:Z = false

.field private static bandDeviceProfile:Z = false

.field private static devicePresence:Z = false

.field private static enableDataSync:Z = false

.field private static enableMedicalProfile:Z = false

.field private static expandAppStreamingRolePermissions:Z = false

.field private static volatile isCached:Z = false

.field private static newAssociationBuilder:Z = false

.field private static notifyAssociationRemoved:Z = false

.field private static ongoingPermSync:Z = false

.field private static permSyncUserConsent:Z = false

.field private static taskContinuity:Z = false

.field private static trustedDevices:Z = false

.field private static unpairAssociatedDevice:Z = false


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
    .registers 9

    .line 29
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.companion"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 30
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v3, 0x36ee81

    const/16 v4, 0x24

    const/4 v5, 0x0

    if-lt v2, v4, :cond_21

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v3, :cond_21

    move v6, v0

    goto :goto_27

    :catch_1b
    move-exception v1

    goto/16 :goto_d0

    :catch_1e
    move-exception v1

    goto/16 :goto_d8

    :cond_21
    const-string v6, "association_device_icon"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_27
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationDeviceIcon:Z

    if-lt v2, v4, :cond_2d

    move v6, v0

    goto :goto_33

    .line 31
    :cond_2d
    const-string v6, "association_failure_code"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_33
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationFailureCode:Z

    if-lt v2, v4, :cond_39

    move v6, v0

    goto :goto_3f

    .line 32
    :cond_39
    const-string v6, "association_tag"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_3f
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationTag:Z

    if-lt v2, v4, :cond_4b

    .line 33
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v3, :cond_4b

    move v6, v0

    goto :goto_51

    :cond_4b
    const-string v6, "association_verification"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_51
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationVerification:Z

    .line 34
    const-string v6, "band_device_profile"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->bandDeviceProfile:Z

    if-lt v2, v4, :cond_5f

    move v6, v0

    goto :goto_65

    .line 35
    :cond_5f
    const-string v6, "device_presence"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_65
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->devicePresence:Z

    .line 36
    const-string v6, "enable_data_sync"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->enableDataSync:Z

    .line 37
    const-string v6, "enable_medical_profile"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->enableMedicalProfile:Z

    .line 38
    const-string v6, "expand_app_streaming_role_permissions"

    invoke-virtual {v1, v6, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->expandAppStreamingRolePermissions:Z

    const/16 v6, 0x23

    if-lt v2, v6, :cond_85

    move v7, v0

    goto :goto_8b

    .line 39
    :cond_85
    const-string v7, "new_association_builder"

    invoke-virtual {v1, v7, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_8b
    sput-boolean v7, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->newAssociationBuilder:Z

    if-lt v2, v4, :cond_97

    .line 40
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v3, :cond_97

    move v3, v0

    goto :goto_9d

    :cond_97
    const-string v3, "notify_association_removed"

    invoke-virtual {v1, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_9d
    sput-boolean v3, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->notifyAssociationRemoved:Z

    .line 41
    const-string v3, "ongoing_perm_sync"

    invoke-virtual {v1, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->ongoingPermSync:Z

    if-lt v2, v6, :cond_ab

    move v3, v0

    goto :goto_b1

    .line 42
    :cond_ab
    const-string v3, "perm_sync_user_consent"

    invoke-virtual {v1, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_b1
    sput-boolean v3, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->permSyncUserConsent:Z

    .line 43
    const-string v3, "task_continuity"

    invoke-virtual {v1, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->taskContinuity:Z

    .line 44
    const-string v3, "trusted_devices"

    invoke-virtual {v1, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->trustedDevices:Z

    if-lt v2, v4, :cond_c7

    move v1, v0

    goto :goto_cd

    .line 45
    :cond_c7
    const-string v2, "unpair_associated_device"

    invoke-virtual {v1, v2, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_cd
    sput-boolean v1, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->unpairAssociatedDevice:Z
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_cf} :catch_1e
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_cf} :catch_1b

    goto :goto_df

    .line 52
    :goto_d0
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_df

    .line 48
    :goto_d8
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    :goto_df
    sput-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public associationDeviceIcon()Z
    .registers 2

    .line 59
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 60
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 62
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationDeviceIcon:Z

    return p0
.end method

.method public associationFailureCode()Z
    .registers 2

    .line 67
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 68
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 70
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationFailureCode:Z

    return p0
.end method

.method public associationTag()Z
    .registers 2

    .line 75
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 76
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 78
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationTag:Z

    return p0
.end method

.method public associationVerification()Z
    .registers 2

    .line 83
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 84
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 86
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->associationVerification:Z

    return p0
.end method

.method public bandDeviceProfile()Z
    .registers 2

    .line 91
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 92
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 94
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->bandDeviceProfile:Z

    return p0
.end method

.method public devicePresence()Z
    .registers 2

    .line 99
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 100
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 102
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->devicePresence:Z

    return p0
.end method

.method public enableDataSync()Z
    .registers 2

    .line 107
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 108
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 110
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->enableDataSync:Z

    return p0
.end method

.method public enableMedicalProfile()Z
    .registers 2

    .line 115
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 116
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 118
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->enableMedicalProfile:Z

    return p0
.end method

.method public expandAppStreamingRolePermissions()Z
    .registers 2

    .line 123
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 124
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 126
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->expandAppStreamingRolePermissions:Z

    return p0
.end method

.method public newAssociationBuilder()Z
    .registers 2

    .line 131
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 132
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 134
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->newAssociationBuilder:Z

    return p0
.end method

.method public notifyAssociationRemoved()Z
    .registers 2

    .line 139
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 140
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 142
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->notifyAssociationRemoved:Z

    return p0
.end method

.method public ongoingPermSync()Z
    .registers 2

    .line 147
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 148
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 150
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->ongoingPermSync:Z

    return p0
.end method

.method public permSyncUserConsent()Z
    .registers 2

    .line 155
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 156
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 158
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->permSyncUserConsent:Z

    return p0
.end method

.method public taskContinuity()Z
    .registers 2

    .line 163
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 164
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 166
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->taskContinuity:Z

    return p0
.end method

.method public trustedDevices()Z
    .registers 2

    .line 171
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 172
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 174
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->trustedDevices:Z

    return p0
.end method

.method public unpairAssociatedDevice()Z
    .registers 2

    .line 179
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 180
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->init()V

    .line 182
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/FeatureFlagsImpl;->unpairAssociatedDevice:Z

    return p0
.end method
