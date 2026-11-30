.class public Lcom/android/server/hdmi/HdmiCecConfig;
.super Ljava/lang/Object;
.source "HdmiCecConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;,
        Lcom/android/server/hdmi/HdmiCecConfig$Setting;,
        Lcom/android/server/hdmi/HdmiCecConfig$Value;,
        Lcom/android/server/hdmi/HdmiCecConfig$VerificationException;,
        Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;,
        Lcom/android/server/hdmi/HdmiCecConfig$ValueType;,
        Lcom/android/server/hdmi/HdmiCecConfig$Storage;
    }
.end annotation


# static fields
.field private static final CONFIG_FILE:Ljava/lang/String; = "cec_config.xml"

.field private static final ETC_DIR:Ljava/lang/String; = "etc"

.field private static final SHARED_PREFS_DIR:Ljava/lang/String; = "shared_prefs"

.field private static final SHARED_PREFS_NAME:Ljava/lang/String; = "cec_config.xml"

.field private static final STORAGE_GLOBAL_SETTINGS:I = 0x1

.field private static final STORAGE_SHARED_PREFS:I = 0x2

.field private static final STORAGE_SYSPROPS:I = 0x0

.field private static final TAG:Ljava/lang/String; = "HdmiCecConfig"

.field private static final VALUE_TYPE_INT:Ljava/lang/String; = "int"

.field private static final VALUE_TYPE_STRING:Ljava/lang/String; = "string"


# instance fields
.field private final mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mSettingChangeListeners:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/hdmi/HdmiCecConfig$Setting;",
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;",
            "Ljava/util/concurrent/Executor;",
            ">;>;"
        }
    .end annotation
.end field

.field private mSettings:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/hdmi/HdmiCecConfig$Setting;",
            ">;"
        }
    .end annotation
.end field

.field private final mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 693
    new-instance v0, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    invoke-direct {v0, p1}, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/hdmi/HdmiCecConfig;-><init>(Landroid/content/Context;Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;)V

    .line 694
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;)V
    .registers 40
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "storageAdapter"    # Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 282
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/android/server/hdmi/HdmiCecConfig;->mLock:Ljava/lang/Object;

    .line 86
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, v0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    .line 90
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, v0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettings:Ljava/util/LinkedHashMap;

    .line 283
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/android/server/hdmi/HdmiCecConfig;->mContext:Landroid/content/Context;

    .line 284
    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/android/server/hdmi/HdmiCecConfig;->mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    .line 291
    const-string/jumbo v3, "hdmi_cec_enabled"

    const v4, 0x1110078

    invoke-direct {v0, v3, v4}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v3

    .line 294
    .local v3, "hdmiCecEnabled":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v4, 0x1110076

    const v5, 0x1110077

    const/4 v6, 0x1

    invoke-virtual {v3, v6, v4, v5}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 297
    const v4, 0x1110074

    const v5, 0x1110075

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v4, v5}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 301
    const-string/jumbo v4, "hdmi_cec_version"

    const v5, 0x111007d

    invoke-direct {v0, v4, v5}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v4

    .line 304
    .local v4, "hdmiCecVersion":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v5, 0x1110079

    const v8, 0x111007a

    const/4 v9, 0x5

    invoke-virtual {v4, v9, v5, v8}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 307
    const v5, 0x111007b

    const v8, 0x111007c

    const/4 v9, 0x6

    invoke-virtual {v4, v9, v5, v8}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 311
    const-string/jumbo v5, "routing_control"

    const v8, 0x11100ff

    invoke-direct {v0, v5, v8}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v5

    .line 314
    .local v5, "routingControlControl":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v8, 0x11100fd

    const v10, 0x11100fe

    invoke-virtual {v5, v6, v8, v10}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 317
    const v8, 0x11100fb

    const v10, 0x11100fc

    invoke-virtual {v5, v7, v8, v10}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 321
    const-string/jumbo v8, "soundbar_mode"

    const v10, 0x1110109

    invoke-direct {v0, v8, v10}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v8

    .line 324
    .local v8, "soundbarMode":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v10, 0x1110107

    const v11, 0x1110108

    invoke-virtual {v8, v6, v10, v11}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 327
    const v10, 0x1110105

    const v11, 0x1110106

    invoke-virtual {v8, v7, v10, v11}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 331
    const-string/jumbo v10, "power_control_mode"

    const v11, 0x1110086

    invoke-direct {v0, v10, v11}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v10

    .line 334
    .local v10, "powerControlMode":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v11, 0x1110084

    const v12, 0x1110085

    const-string/jumbo v13, "to_tv"

    invoke-virtual {v10, v13, v11, v12}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(Ljava/lang/String;II)V

    .line 337
    const v11, 0x111007e

    const v12, 0x111007f

    const-string v13, "broadcast"

    invoke-virtual {v10, v13, v11, v12}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(Ljava/lang/String;II)V

    .line 340
    const v11, 0x1110080

    const v12, 0x1110081

    const-string/jumbo v13, "none"

    invoke-virtual {v10, v13, v11, v12}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(Ljava/lang/String;II)V

    .line 343
    const v11, 0x1110082

    const v12, 0x1110083

    const-string/jumbo v14, "to_tv_and_audio_system"

    invoke-virtual {v10, v14, v11, v12}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(Ljava/lang/String;II)V

    .line 347
    const-string/jumbo v11, "power_state_change_on_active_source_lost"

    const v12, 0x111008b

    invoke-direct {v0, v11, v12}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v11

    .line 350
    .local v11, "powerStateChangeOnActiveSourceLost":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v12, 0x1110087

    const v14, 0x1110088

    invoke-virtual {v11, v13, v12, v14}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(Ljava/lang/String;II)V

    .line 354
    const v12, 0x1110089

    const v13, 0x111008a

    const-string/jumbo v14, "standby_now"

    invoke-virtual {v11, v14, v12, v13}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(Ljava/lang/String;II)V

    .line 359
    const-string/jumbo v12, "system_audio_control"

    const v13, 0x111010e

    invoke-direct {v0, v12, v13}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v12

    .line 362
    .local v12, "systemAudioControl":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v13, 0x111010c

    const v14, 0x111010d

    invoke-virtual {v12, v6, v13, v14}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 365
    const v13, 0x111010a

    const v14, 0x111010b

    invoke-virtual {v12, v7, v13, v14}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 369
    const-string/jumbo v13, "system_audio_mode_muting"

    const v14, 0x1110113

    invoke-direct {v0, v13, v14}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v13

    .line 372
    .local v13, "systemAudioModeMuting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v14, 0x1110111

    const v15, 0x1110112

    invoke-virtual {v13, v6, v14, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 375
    const v14, 0x111010f

    const v15, 0x1110110

    invoke-virtual {v13, v7, v14, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 379
    const-string/jumbo v14, "volume_control_enabled"

    const v15, 0x1110122

    invoke-direct {v0, v14, v15}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v14

    .line 382
    .local v14, "volumeControlMode":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v15, 0x1110120

    const v9, 0x1110121

    invoke-virtual {v14, v6, v15, v9}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 385
    const v9, 0x111011e

    const v15, 0x111011f

    invoke-virtual {v14, v7, v9, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 389
    const-string/jumbo v9, "tv_wake_on_one_touch_play"

    const v15, 0x111011d

    invoke-direct {v0, v9, v15}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v9

    .line 392
    .local v9, "tvWakeOnOneTouchPlay":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v15, 0x111011b

    const v7, 0x111011c

    invoke-virtual {v9, v6, v15, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 395
    const v7, 0x1110119

    const v15, 0x111011a

    const/4 v6, 0x0

    invoke-virtual {v9, v6, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 399
    const-string/jumbo v6, "tv_send_standby_on_sleep"

    const v7, 0x1110118

    invoke-direct {v0, v6, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v6

    .line 402
    .local v6, "tvSendStandbyOnSleep":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x1110116

    const v15, 0x1110117

    const/4 v1, 0x1

    invoke-virtual {v6, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 405
    const v1, 0x1110114

    const v7, 0x1110115

    const/4 v15, 0x0

    invoke-virtual {v6, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 409
    const-string/jumbo v1, "set_menu_language"

    const v7, 0x1110104

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 412
    .local v1, "setMenuLanguage":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x1110102

    const v15, 0x1110103

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 415
    const v2, 0x1110100

    const v7, 0x1110101

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 419
    const-string/jumbo v2, "rc_profile_tv"

    const v7, 0x11100fa

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 422
    .local v2, "rcProfileTv":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100f2

    move-object/from16 v17, v1

    .end local v1    # "setMenuLanguage":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v17, "setMenuLanguage":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v1, 0x11100f3

    invoke-virtual {v2, v15, v7, v1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 425
    const v1, 0x11100f4

    const v7, 0x11100f5

    const/4 v15, 0x2

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 428
    const v1, 0x11100f8

    const v7, 0x11100f9

    const/4 v15, 0x6

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 431
    const v1, 0x11100f6

    const v7, 0x11100f7

    const/16 v15, 0xa

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 434
    const v1, 0x11100f0

    const v7, 0x11100f1

    const/16 v15, 0xe

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 438
    const-string/jumbo v1, "rc_profile_source_handles_root_menu"

    const v7, 0x11100e5

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 441
    .local v1, "rcProfileSourceRootMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100e1

    const v15, 0x11100e2

    move-object/from16 v16, v2

    const/4 v2, 0x1

    .end local v2    # "rcProfileTv":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v16, "rcProfileTv":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 445
    const v2, 0x11100e3

    const v7, 0x11100e4

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 450
    const-string/jumbo v2, "rc_profile_source_handles_setup_menu"

    const v7, 0x11100ea

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 453
    .local v2, "rcProfileSourceSetupMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100e6

    const v15, 0x11100e7

    move-object/from16 v18, v1

    const/4 v1, 0x1

    .end local v1    # "rcProfileSourceRootMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v18, "rcProfileSourceRootMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 457
    const v1, 0x11100e8

    const v7, 0x11100e9

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 462
    const-string/jumbo v1, "rc_profile_source_handles_contents_menu"

    const v7, 0x11100db

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 465
    .local v1, "rcProfileSourceContentsMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100d7

    const v15, 0x11100d8

    move-object/from16 v19, v2

    const/4 v2, 0x1

    .end local v2    # "rcProfileSourceSetupMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v19, "rcProfileSourceSetupMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 469
    const v2, 0x11100d9

    const v7, 0x11100da

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 474
    const-string/jumbo v2, "rc_profile_source_handles_top_menu"

    const v7, 0x11100ef

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 477
    .local v2, "rcProfileSourceTopMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100eb

    const v15, 0x11100ec

    move-object/from16 v20, v1

    const/4 v1, 0x1

    .end local v1    # "rcProfileSourceContentsMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v20, "rcProfileSourceContentsMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 481
    const v1, 0x11100ed

    const v7, 0x11100ee

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 486
    const-string/jumbo v1, "rc_profile_source_handles_media_context_sensitive_menu"

    const v7, 0x11100e0

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 490
    .local v1, "rcProfileSourceMediaContextSensitiveMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100dc

    const v15, 0x11100dd

    move-object/from16 v21, v2

    const/4 v2, 0x1

    .end local v2    # "rcProfileSourceTopMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v21, "rcProfileSourceTopMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 494
    const v2, 0x11100de

    const v7, 0x11100df

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 499
    const-string/jumbo v2, "query_sad_lpcm"

    const v7, 0x11100b3

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 502
    .local v2, "querySadLpcm":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100b1

    const v15, 0x11100b2

    move-object/from16 v22, v1

    const/4 v1, 0x1

    .end local v1    # "rcProfileSourceMediaContextSensitiveMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v22, "rcProfileSourceMediaContextSensitiveMenu":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 506
    const v1, 0x11100af

    const v7, 0x11100b0

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 511
    const-string/jumbo v1, "query_sad_dd"

    const v7, 0x111009a

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 514
    .local v1, "querySadDd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x1110098

    const v15, 0x1110099

    move-object/from16 v23, v2

    const/4 v2, 0x1

    .end local v2    # "querySadLpcm":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v23, "querySadLpcm":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 518
    const v2, 0x1110096

    const v7, 0x1110097

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 523
    const-string/jumbo v2, "query_sad_mpeg1"

    const v7, 0x11100c2

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 526
    .local v2, "querySadMpeg1":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100c0

    const v15, 0x11100c1

    move-object/from16 v24, v1

    const/4 v1, 0x1

    .end local v1    # "querySadDd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v24, "querySadDd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 530
    const v1, 0x11100be

    const v7, 0x11100bf

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 535
    const-string/jumbo v1, "query_sad_mp3"

    const v7, 0x11100bd

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 538
    .local v1, "querySadMp3":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100bb

    const v15, 0x11100bc

    move-object/from16 v25, v2

    const/4 v2, 0x1

    .end local v2    # "querySadMpeg1":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v25, "querySadMpeg1":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 542
    const v2, 0x11100b9

    const v7, 0x11100ba

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 547
    const-string/jumbo v2, "query_sad_mpeg2"

    const v7, 0x11100c7

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 550
    .local v2, "querySadMpeg2":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100c5

    const v15, 0x11100c6

    move-object/from16 v26, v1

    const/4 v1, 0x1

    .end local v1    # "querySadMp3":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v26, "querySadMp3":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 554
    const v1, 0x11100c3

    const v7, 0x11100c4

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 559
    const-string/jumbo v1, "query_sad_aac"

    const v7, 0x1110090

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 562
    .local v1, "querySadAac":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x111008e

    const v15, 0x111008f

    move-object/from16 v27, v2

    const/4 v2, 0x1

    .end local v2    # "querySadMpeg2":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v27, "querySadMpeg2":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 566
    const v2, 0x111008c

    const v7, 0x111008d

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 571
    const-string/jumbo v2, "query_sad_dts"

    const v7, 0x11100a9

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 574
    .local v2, "querySadDts":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100a7

    const v15, 0x11100a8

    move-object/from16 v28, v1

    const/4 v1, 0x1

    .end local v1    # "querySadAac":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v28, "querySadAac":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 578
    const v1, 0x11100a5

    const v7, 0x11100a6

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 583
    const-string/jumbo v1, "query_sad_atrac"

    const v7, 0x1110095

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 586
    .local v1, "querySadAtrac":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x1110093

    const v15, 0x1110094

    move-object/from16 v29, v2

    const/4 v2, 0x1

    .end local v2    # "querySadDts":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v29, "querySadDts":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 590
    const v2, 0x1110091

    const v7, 0x1110092

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 595
    const-string/jumbo v2, "query_sad_onebitaudio"

    const v7, 0x11100cc

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 598
    .local v2, "querySadOnebitaudio":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100ca

    const v15, 0x11100cb

    move-object/from16 v30, v1

    const/4 v1, 0x1

    .end local v1    # "querySadAtrac":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v30, "querySadAtrac":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 602
    const v1, 0x11100c8

    const v7, 0x11100c9

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 607
    const-string/jumbo v1, "query_sad_ddp"

    const v7, 0x111009f

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 610
    .local v1, "querySadDdp":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x111009d

    const v15, 0x111009e

    move-object/from16 v31, v2

    const/4 v2, 0x1

    .end local v2    # "querySadOnebitaudio":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v31, "querySadOnebitaudio":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 614
    const v2, 0x111009b

    const v7, 0x111009c

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 619
    const-string/jumbo v2, "query_sad_dtshd"

    const v7, 0x11100ae

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 622
    .local v2, "querySadDtshd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100ac

    const v15, 0x11100ad

    move-object/from16 v32, v1

    const/4 v1, 0x1

    .end local v1    # "querySadDdp":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v32, "querySadDdp":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 626
    const v1, 0x11100aa

    const v7, 0x11100ab

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 631
    const-string/jumbo v1, "query_sad_truehd"

    const v7, 0x11100d1

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 634
    .local v1, "querySadTruehd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100cf

    const v15, 0x11100d0

    move-object/from16 v33, v2

    const/4 v2, 0x1

    .end local v2    # "querySadDtshd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v33, "querySadDtshd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 638
    const v2, 0x11100cd

    const v7, 0x11100ce

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 643
    const-string/jumbo v2, "query_sad_dst"

    const v7, 0x11100a4

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 646
    .local v2, "querySadDst":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100a2

    const v15, 0x11100a3

    move-object/from16 v34, v1

    const/4 v1, 0x1

    .end local v1    # "querySadTruehd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v34, "querySadTruehd":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 650
    const v1, 0x11100a0

    const v7, 0x11100a1

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 655
    const-string/jumbo v1, "query_sad_wmapro"

    const v7, 0x11100d6

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 658
    .local v1, "querySadWmapro":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100d4

    const v15, 0x11100d5

    move-object/from16 v35, v2

    const/4 v2, 0x1

    .end local v2    # "querySadDst":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v35, "querySadDst":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1, v2, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 662
    const v2, 0x11100d2

    const v7, 0x11100d3

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 667
    const-string/jumbo v2, "query_sad_max"

    const v7, 0x11100b8

    invoke-direct {v0, v2, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v2

    .line 670
    .local v2, "querySadMax":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x11100b6

    const v15, 0x11100b7

    move-object/from16 v36, v1

    const/4 v1, 0x1

    .end local v1    # "querySadWmapro":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .local v36, "querySadWmapro":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2, v1, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 674
    const v1, 0x11100b4

    const v7, 0x11100b5

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 679
    const-string v1, "earc_enabled"

    const v7, 0x111015c

    invoke-direct {v0, v1, v7}, Lcom/android/server/hdmi/HdmiCecConfig;->registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    .line 682
    .local v1, "earcEnabled":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const v7, 0x111015f

    const v15, 0x1110160

    const/4 v0, 0x1

    invoke-virtual {v1, v0, v7, v15}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 685
    const v0, 0x111015d

    const v7, 0x111015e

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v0, v7}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->registerValue(III)V

    .line 689
    invoke-direct/range {p0 .. p0}, Lcom/android/server/hdmi/HdmiCecConfig;->verifySettings()V

    .line 690
    return-void
.end method

.method private getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 715
    iget-object v0, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettings:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettings:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return-object v0
.end method

.method private getStorage(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)I
    .registers 5
    .param p1, "setting"    # Lcom/android/server/hdmi/HdmiCecConfig$Setting;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/server/hdmi/HdmiCecConfig$Storage;
    .end annotation

    .line 720
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    sparse-switch v1, :sswitch_data_1fc

    :cond_c
    goto/16 :goto_1b6

    :sswitch_e
    const-string/jumbo v1, "system_audio_control"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x7

    goto/16 :goto_1b7

    :sswitch_1a
    const-string/jumbo v1, "tv_send_standby_on_sleep"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0xa

    goto/16 :goto_1b7

    :sswitch_27
    const-string/jumbo v1, "query_sad_mp3"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x15

    goto/16 :goto_1b7

    :sswitch_34
    const-string/jumbo v1, "query_sad_max"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x20

    goto/16 :goto_1b7

    :sswitch_41
    const-string/jumbo v1, "query_sad_dts"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x18

    goto/16 :goto_1b7

    :sswitch_4e
    const-string/jumbo v1, "query_sad_dst"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x1e

    goto/16 :goto_1b7

    :sswitch_5b
    const-string/jumbo v1, "query_sad_ddp"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x1b

    goto/16 :goto_1b7

    :sswitch_68
    const-string/jumbo v1, "query_sad_aac"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x17

    goto/16 :goto_1b7

    :sswitch_75
    const-string/jumbo v1, "tv_wake_on_one_touch_play"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x9

    goto/16 :goto_1b7

    :sswitch_82
    const-string/jumbo v1, "query_sad_dd"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x13

    goto/16 :goto_1b7

    :sswitch_8f
    const-string/jumbo v1, "query_sad_onebitaudio"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x1a

    goto/16 :goto_1b7

    :sswitch_9c
    const-string/jumbo v1, "rc_profile_tv"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0xc

    goto/16 :goto_1b7

    :sswitch_a9
    const-string/jumbo v1, "hdmi_cec_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    goto/16 :goto_1b7

    :sswitch_b5
    const-string/jumbo v1, "volume_control_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x5

    goto/16 :goto_1b7

    :sswitch_c1
    const-string/jumbo v1, "soundbar_mode"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x3

    goto/16 :goto_1b7

    :sswitch_cd
    const-string/jumbo v1, "power_control_mode"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x4

    goto/16 :goto_1b7

    :sswitch_d9
    const-string/jumbo v1, "power_state_change_on_active_source_lost"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x6

    goto/16 :goto_1b7

    :sswitch_e5
    const-string/jumbo v1, "rc_profile_source_handles_setup_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0xe

    goto/16 :goto_1b7

    :sswitch_f2
    const-string/jumbo v1, "query_sad_lpcm"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x12

    goto/16 :goto_1b7

    :sswitch_ff
    const-string/jumbo v1, "routing_control"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v2

    goto/16 :goto_1b7

    :sswitch_10b
    const-string/jumbo v1, "query_sad_wmapro"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x1f

    goto/16 :goto_1b7

    :sswitch_118
    const-string/jumbo v1, "rc_profile_source_handles_contents_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0xf

    goto/16 :goto_1b7

    :sswitch_125
    const-string/jumbo v1, "query_sad_truehd"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x1d

    goto/16 :goto_1b7

    :sswitch_132
    const-string v1, "earc_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x21

    goto/16 :goto_1b7

    :sswitch_13e
    const-string/jumbo v1, "query_sad_mpeg2"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x16

    goto/16 :goto_1b7

    :sswitch_14b
    const-string/jumbo v1, "query_sad_mpeg1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x14

    goto :goto_1b7

    :sswitch_157
    const-string/jumbo v1, "query_sad_dtshd"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x1c

    goto :goto_1b7

    :sswitch_163
    const-string/jumbo v1, "query_sad_atrac"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x19

    goto :goto_1b7

    :sswitch_16f
    const-string/jumbo v1, "rc_profile_source_handles_root_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0xd

    goto :goto_1b7

    :sswitch_17b
    const-string/jumbo v1, "rc_profile_source_handles_top_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x10

    goto :goto_1b7

    :sswitch_187
    const-string/jumbo v1, "rc_profile_source_handles_media_context_sensitive_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x11

    goto :goto_1b7

    :sswitch_193
    const-string/jumbo v1, "set_menu_language"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0xb

    goto :goto_1b7

    :sswitch_19f
    const-string/jumbo v1, "system_audio_mode_muting"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x8

    goto :goto_1b7

    :sswitch_1ab
    const-string/jumbo v1, "hdmi_cec_version"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_1b7

    :goto_1b6
    const/4 v0, -0x1

    :goto_1b7
    packed-switch v0, :pswitch_data_286

    .line 791
    new-instance v0, Lcom/android/server/hdmi/HdmiCecConfig$VerificationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid CEC setting \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' storage."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/hdmi/HdmiCecConfig$VerificationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 789
    :pswitch_1da
    return v2

    .line 787
    :pswitch_1db
    return v2

    .line 785
    :pswitch_1dc
    return v2

    .line 783
    :pswitch_1dd
    return v2

    .line 781
    :pswitch_1de
    return v2

    .line 779
    :pswitch_1df
    return v2

    .line 777
    :pswitch_1e0
    return v2

    .line 775
    :pswitch_1e1
    return v2

    .line 773
    :pswitch_1e2
    return v2

    .line 771
    :pswitch_1e3
    return v2

    .line 769
    :pswitch_1e4
    return v2

    .line 767
    :pswitch_1e5
    return v2

    .line 765
    :pswitch_1e6
    return v2

    .line 763
    :pswitch_1e7
    return v2

    .line 761
    :pswitch_1e8
    return v2

    .line 759
    :pswitch_1e9
    return v2

    .line 757
    :pswitch_1ea
    return v2

    .line 754
    :pswitch_1eb
    return v2

    .line 752
    :pswitch_1ec
    return v2

    .line 750
    :pswitch_1ed
    return v2

    .line 748
    :pswitch_1ee
    return v2

    .line 746
    :pswitch_1ef
    return v2

    .line 744
    :pswitch_1f0
    return v2

    .line 742
    :pswitch_1f1
    return v2

    .line 740
    :pswitch_1f2
    return v2

    .line 738
    :pswitch_1f3
    return v2

    .line 736
    :pswitch_1f4
    return v2

    .line 734
    :pswitch_1f5
    return v2

    .line 732
    :pswitch_1f6
    return v2

    .line 730
    :pswitch_1f7
    return v2

    .line 728
    :pswitch_1f8
    return v2

    .line 726
    :pswitch_1f9
    return v2

    .line 724
    :pswitch_1fa
    return v2

    .line 722
    :pswitch_1fb
    return v2

    :sswitch_data_1fc
    .sparse-switch
        -0x7b89074d -> :sswitch_1ab
        -0x6a9ec647 -> :sswitch_19f
        -0x607d7ae5 -> :sswitch_193
        -0x4c082dd9 -> :sswitch_187
        -0x4ab99283 -> :sswitch_17b
        -0x46d3da58 -> :sswitch_16f
        -0x44f9855f -> :sswitch_163
        -0x44cf3a41 -> :sswitch_157
        -0x44526d14 -> :sswitch_14b
        -0x44526d13 -> :sswitch_13e
        -0x40778731 -> :sswitch_132
        -0x39e5d496 -> :sswitch_125
        -0x36427790 -> :sswitch_118
        -0x3516ad1e -> :sswitch_10b
        -0x1893b91c -> :sswitch_ff
        -0x12b8cab2 -> :sswitch_f2
        -0x117d9fab -> :sswitch_e5
        -0xd196d78 -> :sswitch_d9
        -0x1832fc1 -> :sswitch_cd
        0x118545e -> :sswitch_c1
        0x45cb33a -> :sswitch_b5
        0xf91671c -> :sswitch_a9
        0x2f314ba6 -> :sswitch_9c
        0x2fa40eef -> :sswitch_8f
        0x5e0410e0 -> :sswitch_82
        0x611b5e8f -> :sswitch_75
        0x627dffe3 -> :sswitch_68
        0x627e0b90 -> :sswitch_5b
        0x627e0d65 -> :sswitch_4e
        0x627e0d83 -> :sswitch_41
        0x627e2d04 -> :sswitch_34
        0x627e2e90 -> :sswitch_27
        0x7a8663a3 -> :sswitch_1a
        0x7e41b7e4 -> :sswitch_e
    .end sparse-switch

    :pswitch_data_286
    .packed-switch 0x0
        :pswitch_1fb
        :pswitch_1fa
        :pswitch_1f9
        :pswitch_1f8
        :pswitch_1f7
        :pswitch_1f6
        :pswitch_1f5
        :pswitch_1f4
        :pswitch_1f3
        :pswitch_1f2
        :pswitch_1f1
        :pswitch_1f0
        :pswitch_1ef
        :pswitch_1ee
        :pswitch_1ed
        :pswitch_1ec
        :pswitch_1eb
        :pswitch_1ea
        :pswitch_1e9
        :pswitch_1e8
        :pswitch_1e7
        :pswitch_1e6
        :pswitch_1e5
        :pswitch_1e4
        :pswitch_1e3
        :pswitch_1e2
        :pswitch_1e1
        :pswitch_1e0
        :pswitch_1df
        :pswitch_1de
        :pswitch_1dd
        :pswitch_1dc
        :pswitch_1db
        :pswitch_1da
    .end packed-switch
.end method

.method private getStorageKey(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)Ljava/lang/String;
    .registers 5
    .param p1, "setting"    # Lcom/android/server/hdmi/HdmiCecConfig$Setting;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 797
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_284

    :cond_b
    goto/16 :goto_1b5

    :sswitch_d
    const-string/jumbo v1, "system_audio_control"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x7

    goto/16 :goto_1b6

    :sswitch_19
    const-string/jumbo v1, "tv_send_standby_on_sleep"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0xa

    goto/16 :goto_1b6

    :sswitch_26
    const-string/jumbo v1, "query_sad_mp3"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x15

    goto/16 :goto_1b6

    :sswitch_33
    const-string/jumbo v1, "query_sad_max"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x20

    goto/16 :goto_1b6

    :sswitch_40
    const-string/jumbo v1, "query_sad_dts"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x18

    goto/16 :goto_1b6

    :sswitch_4d
    const-string/jumbo v1, "query_sad_dst"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x1e

    goto/16 :goto_1b6

    :sswitch_5a
    const-string/jumbo v1, "query_sad_ddp"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x1b

    goto/16 :goto_1b6

    :sswitch_67
    const-string/jumbo v1, "query_sad_aac"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x17

    goto/16 :goto_1b6

    :sswitch_74
    const-string/jumbo v1, "tv_wake_on_one_touch_play"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x9

    goto/16 :goto_1b6

    :sswitch_81
    const-string/jumbo v1, "query_sad_dd"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x13

    goto/16 :goto_1b6

    :sswitch_8e
    const-string/jumbo v1, "query_sad_onebitaudio"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x1a

    goto/16 :goto_1b6

    :sswitch_9b
    const-string/jumbo v1, "rc_profile_tv"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0xc

    goto/16 :goto_1b6

    :sswitch_a8
    const-string/jumbo v1, "hdmi_cec_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    goto/16 :goto_1b6

    :sswitch_b4
    const-string/jumbo v1, "volume_control_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x5

    goto/16 :goto_1b6

    :sswitch_c0
    const-string/jumbo v1, "soundbar_mode"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x3

    goto/16 :goto_1b6

    :sswitch_cc
    const-string/jumbo v1, "power_control_mode"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x4

    goto/16 :goto_1b6

    :sswitch_d8
    const-string/jumbo v1, "power_state_change_on_active_source_lost"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x6

    goto/16 :goto_1b6

    :sswitch_e4
    const-string/jumbo v1, "rc_profile_source_handles_setup_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0xe

    goto/16 :goto_1b6

    :sswitch_f1
    const-string/jumbo v1, "query_sad_lpcm"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x12

    goto/16 :goto_1b6

    :sswitch_fe
    const-string/jumbo v1, "routing_control"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x2

    goto/16 :goto_1b6

    :sswitch_10a
    const-string/jumbo v1, "query_sad_wmapro"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x1f

    goto/16 :goto_1b6

    :sswitch_117
    const-string/jumbo v1, "rc_profile_source_handles_contents_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0xf

    goto/16 :goto_1b6

    :sswitch_124
    const-string/jumbo v1, "query_sad_truehd"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x1d

    goto/16 :goto_1b6

    :sswitch_131
    const-string v1, "earc_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x21

    goto/16 :goto_1b6

    :sswitch_13d
    const-string/jumbo v1, "query_sad_mpeg2"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x16

    goto/16 :goto_1b6

    :sswitch_14a
    const-string/jumbo v1, "query_sad_mpeg1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x14

    goto :goto_1b6

    :sswitch_156
    const-string/jumbo v1, "query_sad_dtshd"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x1c

    goto :goto_1b6

    :sswitch_162
    const-string/jumbo v1, "query_sad_atrac"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x19

    goto :goto_1b6

    :sswitch_16e
    const-string/jumbo v1, "rc_profile_source_handles_root_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0xd

    goto :goto_1b6

    :sswitch_17a
    const-string/jumbo v1, "rc_profile_source_handles_top_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x10

    goto :goto_1b6

    :sswitch_186
    const-string/jumbo v1, "rc_profile_source_handles_media_context_sensitive_menu"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x11

    goto :goto_1b6

    :sswitch_192
    const-string/jumbo v1, "set_menu_language"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0xb

    goto :goto_1b6

    :sswitch_19e
    const-string/jumbo v1, "system_audio_mode_muting"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x8

    goto :goto_1b6

    :sswitch_1aa
    const-string/jumbo v1, "hdmi_cec_version"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_1b6

    :goto_1b5
    const/4 v0, -0x1

    :goto_1b6
    packed-switch v0, :pswitch_data_30e

    .line 868
    new-instance v0, Lcom/android/server/hdmi/HdmiCecConfig$VerificationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid CEC setting \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' storage key."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/hdmi/HdmiCecConfig$VerificationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 866
    :pswitch_1d9
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 864
    :pswitch_1de
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 862
    :pswitch_1e3
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 860
    :pswitch_1e8
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 858
    :pswitch_1ed
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 856
    :pswitch_1f2
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 854
    :pswitch_1f7
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 852
    :pswitch_1fc
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 850
    :pswitch_201
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 848
    :pswitch_206
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 846
    :pswitch_20b
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 844
    :pswitch_210
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 842
    :pswitch_215
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 840
    :pswitch_21a
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 838
    :pswitch_21f
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 836
    :pswitch_224
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 834
    :pswitch_229
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 831
    :pswitch_22e
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 829
    :pswitch_233
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 827
    :pswitch_238
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 825
    :pswitch_23d
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 823
    :pswitch_242
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 821
    :pswitch_247
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 819
    :pswitch_24c
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 817
    :pswitch_251
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 815
    :pswitch_256
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 813
    :pswitch_25b
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 811
    :pswitch_260
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 809
    :pswitch_265
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 807
    :pswitch_26a
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 805
    :pswitch_26f
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 803
    :pswitch_274
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 801
    :pswitch_279
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 799
    :pswitch_27e
    invoke-virtual {p1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_284
    .sparse-switch
        -0x7b89074d -> :sswitch_1aa
        -0x6a9ec647 -> :sswitch_19e
        -0x607d7ae5 -> :sswitch_192
        -0x4c082dd9 -> :sswitch_186
        -0x4ab99283 -> :sswitch_17a
        -0x46d3da58 -> :sswitch_16e
        -0x44f9855f -> :sswitch_162
        -0x44cf3a41 -> :sswitch_156
        -0x44526d14 -> :sswitch_14a
        -0x44526d13 -> :sswitch_13d
        -0x40778731 -> :sswitch_131
        -0x39e5d496 -> :sswitch_124
        -0x36427790 -> :sswitch_117
        -0x3516ad1e -> :sswitch_10a
        -0x1893b91c -> :sswitch_fe
        -0x12b8cab2 -> :sswitch_f1
        -0x117d9fab -> :sswitch_e4
        -0xd196d78 -> :sswitch_d8
        -0x1832fc1 -> :sswitch_cc
        0x118545e -> :sswitch_c0
        0x45cb33a -> :sswitch_b4
        0xf91671c -> :sswitch_a8
        0x2f314ba6 -> :sswitch_9b
        0x2fa40eef -> :sswitch_8e
        0x5e0410e0 -> :sswitch_81
        0x611b5e8f -> :sswitch_74
        0x627dffe3 -> :sswitch_67
        0x627e0b90 -> :sswitch_5a
        0x627e0d65 -> :sswitch_4d
        0x627e0d83 -> :sswitch_40
        0x627e2d04 -> :sswitch_33
        0x627e2e90 -> :sswitch_26
        0x7a8663a3 -> :sswitch_19
        0x7e41b7e4 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_30e
    .packed-switch 0x0
        :pswitch_27e
        :pswitch_279
        :pswitch_274
        :pswitch_26f
        :pswitch_26a
        :pswitch_265
        :pswitch_260
        :pswitch_25b
        :pswitch_256
        :pswitch_251
        :pswitch_24c
        :pswitch_247
        :pswitch_242
        :pswitch_23d
        :pswitch_238
        :pswitch_233
        :pswitch_22e
        :pswitch_229
        :pswitch_224
        :pswitch_21f
        :pswitch_21a
        :pswitch_215
        :pswitch_210
        :pswitch_20b
        :pswitch_206
        :pswitch_201
        :pswitch_1fc
        :pswitch_1f7
        :pswitch_1f2
        :pswitch_1ed
        :pswitch_1e8
        :pswitch_1e3
        :pswitch_1de
        :pswitch_1d9
    .end packed-switch
.end method

.method private registerSetting(Ljava/lang/String;I)Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userConfResId"    # I

    .line 698
    new-instance v0, Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    iget-object v1, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;-><init>(Lcom/android/server/hdmi/HdmiCecConfig;Landroid/content/Context;Ljava/lang/String;I)V

    .line 699
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    iget-object v1, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettings:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 700
    return-object v0
.end method

.method private verifySettings()V
    .registers 3

    .line 704
    iget-object v0, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettings:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    .line 707
    .local v1, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getDefaultValue()Lcom/android/server/hdmi/HdmiCecConfig$Value;

    .line 708
    invoke-direct {p0, v1}, Lcom/android/server/hdmi/HdmiCecConfig;->getStorage(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)I

    .line 709
    invoke-direct {p0, v1}, Lcom/android/server/hdmi/HdmiCecConfig;->getStorageKey(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)Ljava/lang/String;

    .line 710
    .end local v1    # "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    goto :goto_a

    .line 711
    :cond_20
    return-void
.end method


# virtual methods
.method public getAllSettings()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 981
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettings:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getAllowedIntValues(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1044
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1045
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_51

    .line 1048
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "int"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 1052
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1053
    .local v1, "allowedValues":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getAllowedValues()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/hdmi/HdmiCecConfig$Value;

    .line 1054
    .local v3, "allowedValue":Lcom/android/server/hdmi/HdmiCecConfig$Value;
    invoke-virtual {v3}, Lcom/android/server/hdmi/HdmiCecConfig$Value;->getIntValue()Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1055
    .end local v3    # "allowedValue":Lcom/android/server/hdmi/HdmiCecConfig$Value;
    goto :goto_22

    .line 1056
    :cond_36
    return-object v1

    .line 1049
    .end local v1    # "allowedValues":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :cond_37
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a string-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1046
    :cond_51
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getAllowedStringValues(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1025
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1026
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_51

    .line 1029
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "string"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 1033
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1034
    .local v1, "allowedValues":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getAllowedValues()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/hdmi/HdmiCecConfig$Value;

    .line 1035
    .local v3, "allowedValue":Lcom/android/server/hdmi/HdmiCecConfig$Value;
    invoke-virtual {v3}, Lcom/android/server/hdmi/HdmiCecConfig$Value;->getStringValue()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1036
    .end local v3    # "allowedValue":Lcom/android/server/hdmi/HdmiCecConfig$Value;
    goto :goto_22

    .line 1037
    :cond_36
    return-object v1

    .line 1030
    .end local v1    # "allowedValues":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_37
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a string-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1027
    :cond_51
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getDefaultIntValue(Ljava/lang/String;)I
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1078
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1079
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_40

    .line 1082
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "int"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 1086
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getDefaultValue()Lcom/android/server/hdmi/HdmiCecConfig$Value;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Value;->getIntValue()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    .line 1083
    :cond_26
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a string-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1080
    :cond_40
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getDefaultStringValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1063
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1064
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_3c

    .line 1067
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "string"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 1071
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getDefaultValue()Lcom/android/server/hdmi/HdmiCecConfig$Value;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Value;->getStringValue()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1068
    :cond_22
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a string-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1065
    :cond_3c
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getIntValue(Ljava/lang/String;)I
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1109
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1110
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_64

    .line 1113
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "int"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 1117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Getting CEC setting value \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1118
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getDefaultValue()Lcom/android/server/hdmi/HdmiCecConfig$Value;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Value;->getIntValue()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1119
    .local v1, "defaultValue":Ljava/lang/String;
    invoke-virtual {p0, v0, v1}, Lcom/android/server/hdmi/HdmiCecConfig;->retrieveValue(Lcom/android/server/hdmi/HdmiCecConfig$Setting;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1120
    .local v2, "value":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    return v3

    .line 1114
    .end local v1    # "defaultValue":Ljava/lang/String;
    .end local v2    # "value":Ljava/lang/String;
    :cond_4a
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a int-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1111
    :cond_64
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getStringValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1093
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1094
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_58

    .line 1097
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "string"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 1101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Getting CEC setting value \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1102
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getDefaultValue()Lcom/android/server/hdmi/HdmiCecConfig$Value;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Value;->getStringValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/hdmi/HdmiCecConfig;->retrieveValue(Lcom/android/server/hdmi/HdmiCecConfig$Setting;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1098
    :cond_3e
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a string-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1095
    :cond_58
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getUserSettings()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 988
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 989
    .local v0, "settings":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettings:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    .line 990
    .local v2, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    invoke-virtual {v2}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getUserConfigurable()Z

    move-result v3

    if-eqz v3, :cond_28

    .line 991
    invoke-virtual {v2}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 993
    .end local v2    # "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    :cond_28
    goto :goto_f

    .line 994
    :cond_29
    return-object v0
.end method

.method public isIntValueType(Ljava/lang/String;)Z
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1014
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1015
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    if-eqz v0, :cond_16

    .line 1018
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "int"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 1016
    :cond_16
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' does not exist."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public isStringValueType(Ljava/lang/String;)Z
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1002
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1003
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    if-eqz v0, :cond_16

    .line 1006
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "string"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 1004
    :cond_16
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' does not exist."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method protected notifySettingChanged(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)V
    .registers 9
    .param p1, "setting"    # Lcom/android/server/hdmi/HdmiCecConfig$Setting;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 906
    iget-object v0, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 907
    :try_start_3
    iget-object v1, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    .line 908
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/ArrayMap;

    .line 909
    .local v1, "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    if-nez v1, :cond_11

    .line 910
    monitor-exit v0

    return-void

    .line 922
    .end local v1    # "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    :catchall_f
    move-exception v1

    goto :goto_3d

    .line 912
    .restart local v1    # "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    :cond_11
    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    nop

    if-eqz v3, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 913
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;

    .line 914
    .local v4, "listener":Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/concurrent/Executor;

    .line 915
    .local v5, "executor":Ljava/util/concurrent/Executor;
    new-instance v6, Lcom/android/server/hdmi/HdmiCecConfig$1;

    invoke-direct {v6, p0, v4, p1}, Lcom/android/server/hdmi/HdmiCecConfig$1;-><init>(Lcom/android/server/hdmi/HdmiCecConfig;Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Lcom/android/server/hdmi/HdmiCecConfig$Setting;)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 921
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    .end local v4    # "listener":Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;
    .end local v5    # "executor":Ljava/util/concurrent/Executor;
    goto :goto_19

    .line 922
    .end local v1    # "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    :cond_3b
    monitor-exit v0

    .line 923
    return-void

    .line 922
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_f

    throw v1
.end method

.method public registerChangeListener(Ljava/lang/String;Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "listener"    # Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;

    .line 930
    sget-object v0, Lcom/android/internal/util/ConcurrentUtils;->DIRECT_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/hdmi/HdmiCecConfig;->registerChangeListener(Ljava/lang/String;Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;)V

    .line 931
    return-void
.end method

.method public registerChangeListener(Ljava/lang/String;Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;)V
    .registers 9
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "listener"    # Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;

    .line 939
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 940
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    if-eqz v0, :cond_54

    .line 943
    invoke-direct {p0, v0}, Lcom/android/server/hdmi/HdmiCecConfig;->getStorage(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)I

    move-result v1

    .line 944
    .local v1, "storage":I
    const/4 v2, 0x1

    if-eq v1, v2, :cond_10

    const/4 v2, 0x2

    if-ne v1, v2, :cond_11

    :cond_10
    goto :goto_2d

    .line 945
    :cond_11
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Change listeners for setting \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\' not supported."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 948
    :goto_2d
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 949
    :try_start_30
    iget-object v3, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_45

    .line 950
    iget-object v3, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    invoke-virtual {v3, v0, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_45

    .line 953
    :catchall_43
    move-exception v3

    goto :goto_52

    .line 952
    :cond_45
    :goto_45
    iget-object v3, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/ArrayMap;

    invoke-virtual {v3, p2, p3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 953
    monitor-exit v2

    .line 954
    return-void

    .line 953
    :goto_52
    monitor-exit v2
    :try_end_53
    .catchall {:try_start_30 .. :try_end_53} :catchall_43

    throw v3

    .line 941
    .end local v1    # "storage":I
    :cond_54
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' does not exist."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public removeChangeListener(Ljava/lang/String;Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "listener"    # Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;

    .line 961
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 962
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    if-eqz v0, :cond_2e

    .line 965
    iget-object v1, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 966
    :try_start_9
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 967
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    .line 968
    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArrayMap;

    .line 969
    .local v2, "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    invoke-virtual {v2, p2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 970
    invoke-virtual {v2}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 971
    iget-object v3, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mSettingChangeListeners:Landroid/util/ArrayMap;

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2a

    .line 974
    .end local v2    # "listeners":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/hdmi/HdmiCecConfig$SettingChangeListener;Ljava/util/concurrent/Executor;>;"
    :catchall_28
    move-exception v2

    goto :goto_2c

    :cond_2a
    :goto_2a
    monitor-exit v1

    .line 975
    return-void

    .line 974
    :goto_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_9 .. :try_end_2d} :catchall_28

    throw v2

    .line 963
    :cond_2e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' does not exist."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method protected retrieveValue(Lcom/android/server/hdmi/HdmiCecConfig$Setting;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p1, "setting"    # Lcom/android/server/hdmi/HdmiCecConfig$Setting;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "defaultValue"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 874
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getStorage(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)I

    move-result v0

    .line 875
    .local v0, "storage":I
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getStorageKey(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)Ljava/lang/String;

    move-result-object v1

    .line 876
    .local v1, "storageKey":Ljava/lang/String;
    const/4 v2, 0x0

    const-string v3, "Reading \'"

    if-nez v0, :cond_2d

    .line 877
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' sysprop."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 878
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    invoke-virtual {v2, v1, p2}, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;->retrieveSystemProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 879
    :cond_2d
    const/4 v4, 0x1

    if-ne v0, v4, :cond_50

    .line 880
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' global setting."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 881
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    invoke-virtual {v2, v1, p2}, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;->retrieveGlobalSetting(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 882
    :cond_50
    const/4 v4, 0x2

    if-ne v0, v4, :cond_73

    .line 883
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' shared preference."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 884
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    invoke-virtual {v2, v1, p2}, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;->retrieveSharedPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 886
    :cond_73
    const/4 v2, 0x0

    return-object v2
.end method

.method public setIntValue(Ljava/lang/String;I)V
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "value"    # I

    .line 1150
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1151
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_ab

    .line 1154
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getUserConfigurable()Z

    move-result v2

    const-string v3, "Updating CEC setting \'"

    if-eqz v2, :cond_91

    .line 1157
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v4, "int"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_77

    .line 1161
    invoke-virtual {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getAllowedIntValues(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "\'."

    if-eqz v1, :cond_55

    .line 1165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' to \'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1166
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/hdmi/HdmiCecConfig;->storeValue(Lcom/android/server/hdmi/HdmiCecConfig$Setting;Ljava/lang/String;)V

    .line 1167
    return-void

    .line 1162
    :cond_55
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid CEC setting \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\' value: \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1158
    :cond_77
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a int-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1155
    :cond_91
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' prohibited."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1152
    :cond_ab
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public setStringValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "value"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1127
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getSetting(Ljava/lang/String;)Lcom/android/server/hdmi/HdmiCecConfig$Setting;

    move-result-object v0

    .line 1128
    .local v0, "setting":Lcom/android/server/hdmi/HdmiCecConfig$Setting;
    const-string v1, "Setting \'"

    if-eqz v0, :cond_a3

    .line 1131
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getUserConfigurable()Z

    move-result v2

    const-string v3, "Updating CEC setting \'"

    if-eqz v2, :cond_89

    .line 1134
    invoke-virtual {v0}, Lcom/android/server/hdmi/HdmiCecConfig$Setting;->getValueType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v4, "string"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 1138
    invoke-virtual {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getAllowedStringValues(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "\'."

    if-eqz v1, :cond_4d

    .line 1142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' to \'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1143
    invoke-virtual {p0, v0, p2}, Lcom/android/server/hdmi/HdmiCecConfig;->storeValue(Lcom/android/server/hdmi/HdmiCecConfig$Setting;Ljava/lang/String;)V

    .line 1144
    return-void

    .line 1139
    :cond_4d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid CEC setting \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\' value: \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1135
    :cond_6f
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not a string-type setting."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1132
    :cond_89
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' prohibited."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1129
    :cond_a3
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not exist."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method protected storeValue(Lcom/android/server/hdmi/HdmiCecConfig$Setting;Ljava/lang/String;)V
    .registers 8
    .param p1, "setting"    # Lcom/android/server/hdmi/HdmiCecConfig$Setting;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "value"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 890
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getStorage(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)I

    move-result v0

    .line 891
    .local v0, "storage":I
    invoke-direct {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->getStorageKey(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)Ljava/lang/String;

    move-result-object v1

    .line 892
    .local v1, "storageKey":Ljava/lang/String;
    const/4 v2, 0x0

    const-string v3, "Setting \'"

    if-nez v0, :cond_2c

    .line 893
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' sysprop."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 894
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    invoke-virtual {v2, v1, p2}, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;->storeSystemProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_72

    .line 895
    :cond_2c
    const/4 v4, 0x1

    if-ne v0, v4, :cond_4e

    .line 896
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' global setting."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 897
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    invoke-virtual {v2, v1, p2}, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;->storeGlobalSetting(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_72

    .line 898
    :cond_4e
    const/4 v4, 0x2

    if-ne v0, v4, :cond_72

    .line 899
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' shared pref."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v2}, Lcom/android/server/hdmi/HdmiLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 900
    iget-object v2, p0, Lcom/android/server/hdmi/HdmiCecConfig;->mStorageAdapter:Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;

    invoke-virtual {v2, v1, p2}, Lcom/android/server/hdmi/HdmiCecConfig$StorageAdapter;->storeSharedPref(Ljava/lang/String;Ljava/lang/String;)V

    .line 901
    invoke-virtual {p0, p1}, Lcom/android/server/hdmi/HdmiCecConfig;->notifySettingChanged(Lcom/android/server/hdmi/HdmiCecConfig$Setting;)V

    .line 903
    :cond_72
    :goto_72
    return-void
.end method
