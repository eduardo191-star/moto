.class public Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Landroid/permission/jarjar/android/permission/flags/FeatureFlags;


# instance fields
.field private blacklist mFinalizedFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/permission/jarjar/android/permission/flags/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/BiPredicate;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/permission/jarjar/android/permission/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 18
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Landroid/permission/jarjar/android/permission/flags/FeatureFlags;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 494
    new-instance v0, Ljava/util/HashSet;

    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    .line 495
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 500
    new-instance v0, Ljava/util/HashMap;

    const/16 v2, 0x22

    new-array v2, v2, [Ljava/util/Map$Entry;

    .line 502
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x24

    if-lt v3, v6, :cond_24

    move v3, v4

    goto :goto_25

    :cond_24
    move v3, v5

    :goto_25
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.permission.flags.allow_host_permission_dialogs_on_virtual_devices"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v5

    .line 503
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_37

    move v3, v4

    goto :goto_38

    :cond_37
    move v3, v5

    :goto_38
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.permission.flags.check_op_overload_api_enabled"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v4

    .line 504
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x23

    if-lt v3, v7, :cond_4c

    move v3, v4

    goto :goto_4d

    :cond_4c
    move v3, v5

    :goto_4d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.device_aware_permission_apis_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x2

    aput-object v3, v2, v8

    .line 505
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_60

    move v3, v4

    goto :goto_61

    :cond_60
    move v3, v5

    :goto_61
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.device_aware_permissions_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x3

    aput-object v3, v2, v8

    .line 506
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_74

    move v3, v4

    goto :goto_75

    :cond_74
    move v3, v5

    :goto_75
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.enable_otp_in_text_classifiers"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x4

    aput-object v3, v2, v8

    .line 507
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v8, 0x36ee81

    if-lt v3, v6, :cond_91

    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v8, :cond_91

    move v3, v4

    goto :goto_92

    :cond_91
    move v3, v5

    :goto_92
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.enable_system_supervision_role_behavior"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v9, 0x5

    aput-object v3, v2, v9

    .line 508
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_a5

    move v3, v4

    goto :goto_a6

    :cond_a5
    move v3, v5

    :goto_a6
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.enhanced_confirmation_in_call_apis_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v9, 0x6

    aput-object v3, v2, v9

    .line 509
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_b9

    move v3, v4

    goto :goto_ba

    :cond_b9
    move v3, v5

    :goto_ba
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.enhanced_confirmation_mode_apis_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v9, 0x7

    aput-object v3, v2, v9

    .line 510
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_cd

    move v3, v4

    goto :goto_ce

    :cond_cd
    move v3, v5

    :goto_ce
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.factory_reset_prep_permission_apis"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0x8

    aput-object v3, v2, v9

    .line 511
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_e8

    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v8, :cond_e8

    move v3, v4

    goto :goto_e9

    :cond_e8
    move v3, v5

    :goto_e9
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.fine_power_monitor_permission"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0x9

    aput-object v3, v2, v9

    .line 512
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_fd

    move v3, v4

    goto :goto_fe

    :cond_fd
    move v3, v5

    :goto_fe
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.get_emergency_role_holder_api_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0xa

    aput-object v3, v2, v9

    .line 513
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_112

    move v3, v4

    goto :goto_113

    :cond_112
    move v3, v5

    :goto_113
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.health_connect_backup_restore_permission_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0xb

    aput-object v3, v2, v9

    .line 514
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_127

    move v3, v4

    goto :goto_128

    :cond_127
    move v3, v5

    :goto_128
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.location_bypass_privacy_dashboard_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0xc

    aput-object v3, v2, v9

    .line 515
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_13c

    move v3, v4

    goto :goto_13d

    :cond_13c
    move v3, v5

    :goto_13d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.note_op_batching_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0xd

    aput-object v3, v2, v9

    .line 516
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_151

    move v3, v4

    goto :goto_152

    :cond_151
    move v3, v5

    :goto_152
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.op_enable_mobile_data_by_user"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0xe

    aput-object v3, v2, v9

    .line 517
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_166

    move v3, v4

    goto :goto_167

    :cond_166
    move v3, v5

    :goto_167
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.ranging_permission_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0xf

    aput-object v3, v2, v9

    .line 518
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_17b

    move v3, v4

    goto :goto_17c

    :cond_17b
    move v3, v5

    :goto_17c
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.replace_body_sensor_permission_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0x10

    aput-object v3, v2, v9

    .line 519
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_190

    move v3, v4

    goto :goto_191

    :cond_190
    move v3, v5

    :goto_191
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.retail_demo_role_enabled"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0x11

    aput-object v3, v2, v9

    .line 520
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_1a5

    move v3, v4

    goto :goto_1a6

    :cond_1a5
    move v3, v5

    :goto_1a6
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.sensitive_notification_app_protection"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0x12

    aput-object v3, v2, v9

    .line 521
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_1ba

    move v3, v4

    goto :goto_1bb

    :cond_1ba
    move v3, v5

    :goto_1bb
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.permission.flags.should_register_attribution_source"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0x13

    aput-object v3, v2, v9

    .line 522
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_1d5

    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v8, :cond_1d5

    move v3, v4

    goto :goto_1d6

    :cond_1d5
    move v3, v5

    :goto_1d6
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.supervision_role_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x14

    aput-object v3, v2, v8

    .line 523
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_1ea

    move v3, v4

    goto :goto_1eb

    :cond_1ea
    move v3, v5

    :goto_1eb
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.supervision_role_permission_update_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x15

    aput-object v3, v2, v8

    .line 524
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_1ff

    move v3, v4

    goto :goto_200

    :cond_1ff
    move v3, v5

    :goto_200
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.sync_on_op_noted_api"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x16

    aput-object v3, v2, v8

    .line 525
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_214

    move v3, v4

    goto :goto_215

    :cond_214
    move v3, v5

    :goto_215
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.system_server_role_controller_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x17

    aput-object v3, v2, v8

    .line 526
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_229

    move v3, v4

    goto :goto_22a

    :cond_229
    move v3, v5

    :goto_22a
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.system_vendor_intelligence_role_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x18

    aput-object v3, v2, v8

    .line 527
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_23e

    move v3, v4

    goto :goto_23f

    :cond_23e
    move v3, v5

    :goto_23f
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.text_classifier_choice_api_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x19

    aput-object v3, v2, v8

    .line 528
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_253

    move v3, v4

    goto :goto_254

    :cond_253
    move v3, v5

    :goto_254
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.unknown_call_package_install_blocking_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x1a

    aput-object v3, v2, v8

    .line 529
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_268

    move v3, v4

    goto :goto_269

    :cond_268
    move v3, v5

    :goto_269
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.unknown_call_setting_blocked_logging_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x1b

    aput-object v3, v2, v8

    .line 530
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_27d

    move v3, v4

    goto :goto_27e

    :cond_27d
    move v3, v5

    :goto_27e
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.updatable_text_classifier_for_otp_detection_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x1c

    aput-object v3, v2, v8

    .line 531
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_292

    move v3, v4

    goto :goto_293

    :cond_292
    move v3, v5

    :goto_293
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.use_profile_labels_for_default_app_section_titles"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x1d

    aput-object v3, v2, v8

    .line 532
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_2a7

    move v3, v4

    goto :goto_2a8

    :cond_2a7
    move v3, v5

    :goto_2a8
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.permission.flags.wallet_role_cross_user_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x1e

    aput-object v3, v2, v8

    .line 533
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_2bc

    move v3, v4

    goto :goto_2bd

    :cond_2bc
    move v3, v5

    :goto_2bd
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.permission.flags.wallet_role_enabled"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v7, 0x1f

    aput-object v3, v2, v7

    .line 534
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_2d0

    goto :goto_2d1

    :cond_2d0
    move v4, v5

    :goto_2d1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "android.permission.flags.wallet_role_icon_property_enabled"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v4, 0x20

    aput-object v3, v2, v4

    .line 535
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    const/16 v3, 0x21

    aput-object v1, v2, v3

    .line 501
    invoke-static {v2}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    .line 19
    iput-object p1, p0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 20
    return-void
.end method


# virtual methods
.method public blacklist accessLocalNetworkPermissionEnabled()Z
    .registers 3

    .line 24
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "android.permission.flags.access_local_network_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist activeWatchFaceRoleEnabled()Z
    .registers 3

    .line 30
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;-><init>()V

    const-string v1, "android.permission.flags.active_watch_face_role_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist allowHostPermissionDialogsOnVirtualDevices()Z
    .registers 3

    .line 36
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "android.permission.flags.allow_host_permission_dialogs_on_virtual_devices"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist allowlistServiceEnabled()Z
    .registers 3

    .line 42
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;-><init>()V

    const-string v1, "android.permission.flags.allowlist_service_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist appFunctionAccessApiEnabled()Z
    .registers 3

    .line 48
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "android.permission.flags.app_function_access_api_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist appFunctionAccessUiEnabled()Z
    .registers 3

    .line 54
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;-><init>()V

    const-string v1, "android.permission.flags.app_function_access_ui_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist assistSettingsPrivacyImprovementsEnabled()Z
    .registers 3

    .line 60
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;-><init>()V

    const-string v1, "android.permission.flags.assist_settings_privacy_improvements_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist checkOpOverloadApiEnabled()Z
    .registers 3

    .line 66
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;-><init>()V

    const-string v1, "android.permission.flags.check_op_overload_api_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist contentRestrictionRoleEnabled()Z
    .registers 3

    .line 72
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;-><init>()V

    const-string v1, "android.permission.flags.content_restriction_role_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deviceAwarePermissionApisEnabled()Z
    .registers 3

    .line 78
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;-><init>()V

    const-string v1, "android.permission.flags.device_aware_permission_apis_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deviceAwarePermissionsEnabled()Z
    .registers 3

    .line 84
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;-><init>()V

    const-string v1, "android.permission.flags.device_aware_permissions_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deviceIdInOpProxyInfoEnabled()Z
    .registers 3

    .line 90
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "android.permission.flags.device_id_in_op_proxy_info_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist devicePolicyManagementRoleSplitCreateManagedProfileEnabled()Z
    .registers 3

    .line 96
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "android.permission.flags.device_policy_management_role_split_create_managed_profile_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableAiaiProxiedTextClassifiers()Z
    .registers 3

    .line 102
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda66;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda66;-><init>()V

    const-string v1, "android.permission.flags.enable_aiai_proxied_text_classifiers"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableAllSqliteAppopsAccesses()Z
    .registers 3

    .line 108
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;-><init>()V

    const-string v1, "android.permission.flags.enable_all_sqlite_appops_accesses"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableOtpInTextClassifiers()Z
    .registers 3

    .line 114
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "android.permission.flags.enable_otp_in_text_classifiers"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableSqliteAppopsAccesses()Z
    .registers 3

    .line 120
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;-><init>()V

    const-string v1, "android.permission.flags.enable_sqlite_appops_accesses"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableSystemSupervisionRoleBehavior()Z
    .registers 3

    .line 126
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda65;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda65;-><init>()V

    const-string v1, "android.permission.flags.enable_system_supervision_role_behavior"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enhancedConfirmationInCallApisEnabled()Z
    .registers 3

    .line 132
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "android.permission.flags.enhanced_confirmation_in_call_apis_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enhancedConfirmationModeApisEnabled()Z
    .registers 3

    .line 138
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "android.permission.flags.enhanced_confirmation_mode_apis_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist factoryResetPrepPermissionApis()Z
    .registers 3

    .line 144
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "android.permission.flags.factory_reset_prep_permission_apis"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist finePowerMonitorPermission()Z
    .registers 3

    .line 150
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;-><init>()V

    const-string v1, "android.permission.flags.fine_power_monitor_permission"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getEmergencyRoleHolderApiEnabled()Z
    .registers 3

    .line 156
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;-><init>()V

    const-string v1, "android.permission.flags.get_emergency_role_holder_api_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 68
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 424
    const-string v65, "android.permission.flags.wallet_role_enabled"

    const-string v66, "android.permission.flags.wallet_role_icon_property_enabled"

    const-string v1, "android.permission.flags.access_local_network_permission_enabled"

    const-string v2, "android.permission.flags.active_watch_face_role_enabled"

    const-string v3, "android.permission.flags.allow_host_permission_dialogs_on_virtual_devices"

    const-string v4, "android.permission.flags.allowlist_service_enabled"

    const-string v5, "android.permission.flags.app_function_access_api_enabled"

    const-string v6, "android.permission.flags.app_function_access_ui_enabled"

    const-string v7, "android.permission.flags.assist_settings_privacy_improvements_enabled"

    const-string v8, "android.permission.flags.check_op_overload_api_enabled"

    const-string v9, "android.permission.flags.content_restriction_role_enabled"

    const-string v10, "android.permission.flags.device_aware_permission_apis_enabled"

    const-string v11, "android.permission.flags.device_aware_permissions_enabled"

    const-string v12, "android.permission.flags.device_id_in_op_proxy_info_enabled"

    const-string v13, "android.permission.flags.device_policy_management_role_split_create_managed_profile_enabled"

    const-string v14, "android.permission.flags.enable_aiai_proxied_text_classifiers"

    const-string v15, "android.permission.flags.enable_all_sqlite_appops_accesses"

    const-string v16, "android.permission.flags.enable_otp_in_text_classifiers"

    const-string v17, "android.permission.flags.enable_sqlite_appops_accesses"

    const-string v18, "android.permission.flags.enable_system_supervision_role_behavior"

    const-string v19, "android.permission.flags.enhanced_confirmation_in_call_apis_enabled"

    const-string v20, "android.permission.flags.enhanced_confirmation_mode_apis_enabled"

    const-string v21, "android.permission.flags.factory_reset_prep_permission_apis"

    const-string v22, "android.permission.flags.fine_power_monitor_permission"

    const-string v23, "android.permission.flags.get_emergency_role_holder_api_enabled"

    const-string v24, "android.permission.flags.grant_read_blocked_numbers_to_system_ui_intelligence"

    const-string v25, "android.permission.flags.granular_health_permissions_phase_two_enabled"

    const-string v26, "android.permission.flags.health_connect_backup_restore_permission_enabled"

    const-string v27, "android.permission.flags.health_connect_provide_device_data_permission_enabled"

    const-string v28, "android.permission.flags.interact_cellbroadcast_permission_enabled"

    const-string v29, "android.permission.flags.location_button_enabled"

    const-string v30, "android.permission.flags.location_bypass_privacy_dashboard_enabled"

    const-string v31, "android.permission.flags.location_permission_new_radio_buttons_enabled"

    const-string v32, "android.permission.flags.manage_default_notes_role_package_enabled"

    const-string v33, "android.permission.flags.new_default_app_confirmation_dialog_enabled"

    const-string v34, "android.permission.flags.note_op_batching_enabled"

    const-string v35, "android.permission.flags.op_enable_mobile_data_by_user"

    const-string v36, "android.permission.flags.open_safety_center_apis"

    const-string v37, "android.permission.flags.permission_request_short_circuit_enabled"

    const-string v38, "android.permission.flags.permission_tree_apis_deprecated"

    const-string v39, "android.permission.flags.ppd_manifest_enabled"

    const-string v40, "android.permission.flags.ppd_purpose_enabled"

    const-string v41, "android.permission.flags.ranging_permission_enabled"

    const-string v42, "android.permission.flags.rate_limit_batched_note_op_async_callbacks_enabled"

    const-string v43, "android.permission.flags.read_media_documents_permission_enabled"

    const-string v44, "android.permission.flags.replace_body_sensor_permission_enabled"

    const-string v45, "android.permission.flags.restrict_assist_structure_screen_content_enabled"

    const-string v46, "android.permission.flags.retail_demo_role_enabled"

    const-string v47, "android.permission.flags.sensitive_notification_app_protection"

    const-string v48, "android.permission.flags.set_next_attribution_source"

    const-string v49, "android.permission.flags.should_register_attribution_source"

    const-string v50, "android.permission.flags.should_show_permission_rationale_in_context_enabled"

    const-string v51, "android.permission.flags.skin_temp_oxygen_saturation_health_services_pregrant_enabled"

    const-string v52, "android.permission.flags.supervision_role_enabled"

    const-string v53, "android.permission.flags.supervision_role_permission_update_enabled"

    const-string v54, "android.permission.flags.sync_on_op_noted_api"

    const-string v55, "android.permission.flags.system_server_role_controller_enabled"

    const-string v56, "android.permission.flags.system_vendor_intelligence_role_enabled"

    const-string v57, "android.permission.flags.text_classifier_choice_api_enabled"

    const-string v58, "android.permission.flags.unknown_call_package_install_blocking_enabled"

    const-string v59, "android.permission.flags.unknown_call_setting_blocked_logging_enabled"

    const-string v60, "android.permission.flags.updatable_text_classifier_for_otp_detection_enabled"

    const-string v61, "android.permission.flags.use_loopback_interface_permission_enabled"

    const-string v62, "android.permission.flags.use_profile_labels_for_default_app_section_titles"

    const-string v63, "android.permission.flags.voice_activation_permission_apis"

    const-string v64, "android.permission.flags.wallet_role_cross_user_enabled"

    filled-new-array/range {v1 .. v66}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/permission/jarjar/android/permission/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 420
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/permission/jarjar/android/permission/flags/FeatureFlags;>;"
    iget-object v0, p0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist grantReadBlockedNumbersToSystemUiIntelligence()Z
    .registers 3

    .line 162
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;-><init>()V

    const-string v1, "android.permission.flags.grant_read_blocked_numbers_to_system_ui_intelligence"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist granularHealthPermissionsPhaseTwoEnabled()Z
    .registers 3

    .line 168
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;-><init>()V

    const-string v1, "android.permission.flags.granular_health_permissions_phase_two_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist healthConnectBackupRestorePermissionEnabled()Z
    .registers 3

    .line 174
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;-><init>()V

    const-string v1, "android.permission.flags.health_connect_backup_restore_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist healthConnectProvideDeviceDataPermissionEnabled()Z
    .registers 3

    .line 180
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;-><init>()V

    const-string v1, "android.permission.flags.health_connect_provide_device_data_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist interactCellbroadcastPermissionEnabled()Z
    .registers 3

    .line 186
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "android.permission.flags.interact_cellbroadcast_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagFinalized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 540
    iget-object v0, p0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 541
    const/4 v0, 0x0

    return v0

    .line 543
    :cond_a
    iget-object v0, p0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist locationButtonEnabled()Z
    .registers 3

    .line 192
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;-><init>()V

    const-string v1, "android.permission.flags.location_button_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist locationBypassPrivacyDashboardEnabled()Z
    .registers 3

    .line 198
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "android.permission.flags.location_bypass_privacy_dashboard_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist locationPermissionNewRadioButtonsEnabled()Z
    .registers 3

    .line 204
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "android.permission.flags.location_permission_new_radio_buttons_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist manageDefaultNotesRolePackageEnabled()Z
    .registers 3

    .line 210
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;-><init>()V

    const-string v1, "android.permission.flags.manage_default_notes_role_package_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist newDefaultAppConfirmationDialogEnabled()Z
    .registers 3

    .line 216
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;-><init>()V

    const-string v1, "android.permission.flags.new_default_app_confirmation_dialog_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist noteOpBatchingEnabled()Z
    .registers 3

    .line 222
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "android.permission.flags.note_op_batching_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist opEnableMobileDataByUser()Z
    .registers 3

    .line 228
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;-><init>()V

    const-string v1, "android.permission.flags.op_enable_mobile_data_by_user"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist openSafetyCenterApis()Z
    .registers 3

    .line 234
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;-><init>()V

    const-string v1, "android.permission.flags.open_safety_center_apis"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist permissionRequestShortCircuitEnabled()Z
    .registers 3

    .line 240
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "android.permission.flags.permission_request_short_circuit_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist permissionTreeApisDeprecated()Z
    .registers 3

    .line 246
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;-><init>()V

    const-string v1, "android.permission.flags.permission_tree_apis_deprecated"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist ppdManifestEnabled()Z
    .registers 3

    .line 252
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;-><init>()V

    const-string v1, "android.permission.flags.ppd_manifest_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist ppdPurposeEnabled()Z
    .registers 3

    .line 258
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;-><init>()V

    const-string v1, "android.permission.flags.ppd_purpose_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rangingPermissionEnabled()Z
    .registers 3

    .line 264
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;-><init>()V

    const-string v1, "android.permission.flags.ranging_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rateLimitBatchedNoteOpAsyncCallbacksEnabled()Z
    .registers 3

    .line 270
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "android.permission.flags.rate_limit_batched_note_op_async_callbacks_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist readMediaDocumentsPermissionEnabled()Z
    .registers 3

    .line 276
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "android.permission.flags.read_media_documents_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist replaceBodySensorPermissionEnabled()Z
    .registers 3

    .line 282
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;-><init>()V

    const-string v1, "android.permission.flags.replace_body_sensor_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist restrictAssistStructureScreenContentEnabled()Z
    .registers 3

    .line 288
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;-><init>()V

    const-string v1, "android.permission.flags.restrict_assist_structure_screen_content_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist retailDemoRoleEnabled()Z
    .registers 3

    .line 294
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "android.permission.flags.retail_demo_role_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist sensitiveNotificationAppProtection()Z
    .registers 3

    .line 300
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;-><init>()V

    const-string v1, "android.permission.flags.sensitive_notification_app_protection"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist setNextAttributionSource()Z
    .registers 3

    .line 306
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;-><init>()V

    const-string v1, "android.permission.flags.set_next_attribution_source"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist shouldRegisterAttributionSource()Z
    .registers 3

    .line 312
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "android.permission.flags.should_register_attribution_source"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist shouldShowPermissionRationaleInContextEnabled()Z
    .registers 3

    .line 318
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;-><init>()V

    const-string v1, "android.permission.flags.should_show_permission_rationale_in_context_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist skinTempOxygenSaturationHealthServicesPregrantEnabled()Z
    .registers 3

    .line 324
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;-><init>()V

    const-string v1, "android.permission.flags.skin_temp_oxygen_saturation_health_services_pregrant_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist supervisionRoleEnabled()Z
    .registers 3

    .line 330
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;-><init>()V

    const-string v1, "android.permission.flags.supervision_role_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist supervisionRolePermissionUpdateEnabled()Z
    .registers 3

    .line 336
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "android.permission.flags.supervision_role_permission_update_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist syncOnOpNotedApi()Z
    .registers 3

    .line 342
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;-><init>()V

    const-string v1, "android.permission.flags.sync_on_op_noted_api"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist systemServerRoleControllerEnabled()Z
    .registers 3

    .line 348
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;-><init>()V

    const-string v1, "android.permission.flags.system_server_role_controller_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist systemVendorIntelligenceRoleEnabled()Z
    .registers 3

    .line 354
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "android.permission.flags.system_vendor_intelligence_role_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist textClassifierChoiceApiEnabled()Z
    .registers 3

    .line 360
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "android.permission.flags.text_classifier_choice_api_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist unknownCallPackageInstallBlockingEnabled()Z
    .registers 3

    .line 366
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;-><init>()V

    const-string v1, "android.permission.flags.unknown_call_package_install_blocking_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist unknownCallSettingBlockedLoggingEnabled()Z
    .registers 3

    .line 372
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;-><init>()V

    const-string v1, "android.permission.flags.unknown_call_setting_blocked_logging_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist updatableTextClassifierForOtpDetectionEnabled()Z
    .registers 3

    .line 378
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "android.permission.flags.updatable_text_classifier_for_otp_detection_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist useLoopbackInterfacePermissionEnabled()Z
    .registers 3

    .line 384
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;-><init>()V

    const-string v1, "android.permission.flags.use_loopback_interface_permission_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist useProfileLabelsForDefaultAppSectionTitles()Z
    .registers 3

    .line 390
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;-><init>()V

    const-string v1, "android.permission.flags.use_profile_labels_for_default_app_section_titles"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist voiceActivationPermissionApis()Z
    .registers 3

    .line 396
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;-><init>()V

    const-string v1, "android.permission.flags.voice_activation_permission_apis"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist walletRoleCrossUserEnabled()Z
    .registers 3

    .line 402
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "android.permission.flags.wallet_role_cross_user_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist walletRoleEnabled()Z
    .registers 3

    .line 408
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;-><init>()V

    const-string v1, "android.permission.flags.wallet_role_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist walletRoleIconPropertyEnabled()Z
    .registers 3

    .line 414
    new-instance v0, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;

    invoke-direct {v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;-><init>()V

    const-string v1, "android.permission.flags.wallet_role_icon_property_enabled"

    invoke-virtual {p0, v1, v0}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
