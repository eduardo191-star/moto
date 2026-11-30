.class public Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;
.super Ljava/lang/Object;
.source "SdkSandboxSettingsListener.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# static fields
.field private static final LOGGED_PROPERTIES:Ljava/util/Set;

.field static final PROPERTY_ENABLE_HSUM_SUPPORT_FOR_SDK_STORAGE:Ljava/lang/String; = "SdkSandbox__enable_hsum_support_for_sdk_storage"

.field static final PROPERTY_ENFORCE_RESTRICTIONS:Ljava/lang/String; = "sdksandbox_enforce_restrictions"

.field static final PROPERTY_FIX_STOP_SANDBOX_DEADLOCK:Ljava/lang/String; = "SdkSandbox__fix_deadlock_bug_398296192"

.field static final PROPERTY_VERIFY_DEX_FILES:Ljava/lang/String; = "SdkInstallChecks__verify_dex_files"


# instance fields
.field private mActivityAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

.field private mBroadcastReceiverAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

.field private mContentProviderAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

.field private final mContext:Landroid/content/Context;

.field private mEnableHsumSupportForSdkStorage:Z

.field private mEnforceRestrictions:Z

.field private mKillSwitchEnabled:Z

.field private final mLock:Ljava/lang/Object;

.field private mNextActivityAllowlist:Landroid/util/ArraySet;

.field private mNextBroadcastReceiverAllowlist:Landroid/util/ArraySet;

.field private mNextContentProviderAllowlist:Landroid/util/ArraySet;

.field private mNextServiceAllowlist:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

.field private mReconcileOnVolumeMount:Z

.field private mSdkSandboxApplyRestrictionsNext:Z

.field private final mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

.field private mServiceAllowlistPerTargetSdkVersion:Ljava/util/Map;

.field private mStopSandboxDeadlockFix:Z

.field private mVerifyDexFiles:Z


# direct methods
.method public static synthetic $r8$lambda$69oVyGvY56dMmVbJOPhLZW8I8Q0(Landroid/util/ArrayMap;Ljava/lang/Integer;Lcom/android/server/sdksandbox/proto/Activity$AllowedActivities;)V
    .registers 4

    .line 649
    new-instance v0, Landroid/util/ArraySet;

    .line 650
    invoke-virtual {p2}, Lcom/android/server/sdksandbox/proto/Activity$AllowedActivities;->getActionsList()Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 649
    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static synthetic $r8$lambda$QuDuqX7DDQofpLdx2LCptdfbky0(Landroid/util/ArrayMap;Ljava/lang/Integer;Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;)V
    .registers 4

    .line 612
    new-instance v0, Landroid/util/ArraySet;

    .line 613
    invoke-virtual {p2}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;->getIntentActionsList()Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 612
    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static synthetic $r8$lambda$ewJIJdsOpvza8U_iU6smTBT56oI(Landroid/util/ArrayMap;Ljava/lang/Integer;Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;)V
    .registers 4

    .line 573
    new-instance v0, Landroid/util/ArraySet;

    .line 574
    invoke-virtual {p2}, Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;->getAuthoritiesList()Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 573
    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 10

    .line 132
    const-string v8, "sdksandbox_activity_allowlist_per_targetSdkVersion"

    const-string v9, "sdksandbox_next_activity_allowlist"

    .line 133
    const-string v0, "disable_sdk_sandbox"

    const-string v1, "sdksandbox_enforce_restrictions"

    const-string v2, "sdksandbox_broadcastreceiver_allowlist_per_targetSdkVersion"

    const-string v3, "sdksandbox_next_broadcastreceiver_allowlist"

    const-string v4, "contentprovider_allowlist_per_targetSdkVersion"

    const-string v5, "sdksandbox_next_contentprovider_allowlist"

    const-string v6, "services_allowlist_per_targetSdkVersion"

    const-string v7, "sdksandbox_next_service_allowlist"

    invoke-static/range {v0 .. v9}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->LOGGED_PROPERTIES:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V
    .registers 7

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    .line 147
    const-string v0, "adservices"

    const-string v1, "disable_sdk_sandbox"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mKillSwitchEnabled:Z

    .line 152
    const-string v1, "sdksandbox_enforce_restrictions"

    .line 154
    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mEnforceRestrictions:Z

    .line 161
    const-string v1, "apply_sdk_sandbox_next_restrictions"

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mSdkSandboxApplyRestrictionsNext:Z

    .line 166
    const-string v1, "SdkSandboxStorage__reconcile_on_volume_mount"

    .line 168
    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mReconcileOnVolumeMount:Z

    .line 173
    const-string v1, "services_allowlist_per_targetSdkVersion"

    .line 176
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 175
    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getServicesAllowlist(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mServiceAllowlistPerTargetSdkVersion:Ljava/util/Map;

    .line 179
    const-string v1, "sdksandbox_next_service_allowlist"

    .line 182
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 181
    invoke-direct {p0, v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextServiceDeviceConfigAllowlist(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextServiceAllowlist:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    .line 185
    const-string v1, "contentprovider_allowlist_per_targetSdkVersion"

    .line 188
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 187
    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getContentProviderDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mContentProviderAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    .line 191
    const-string v1, "sdksandbox_next_contentprovider_allowlist"

    .line 194
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 193
    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextContentProviderDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextContentProviderAllowlist:Landroid/util/ArraySet;

    .line 198
    const-string v1, "sdksandbox_broadcastreceiver_allowlist_per_targetSdkVersion"

    .line 202
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 201
    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getBroadcastReceiverDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mBroadcastReceiverAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    .line 206
    const-string v1, "sdksandbox_next_broadcastreceiver_allowlist"

    .line 209
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 208
    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextBroadcastReceiverDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextBroadcastReceiverAllowlist:Landroid/util/ArraySet;

    .line 213
    const-string v1, "sdksandbox_activity_allowlist_per_targetSdkVersion"

    .line 217
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 216
    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getActivityDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mActivityAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    .line 220
    const-string v1, "sdksandbox_next_activity_allowlist"

    .line 224
    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 223
    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextActivityDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextActivityAllowlist:Landroid/util/ArraySet;

    .line 227
    const-string v1, "SdkSandbox__enable_hsum_support_for_sdk_storage"

    .line 229
    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mEnableHsumSupportForSdkStorage:Z

    .line 234
    const-string v1, "SdkSandbox__fix_deadlock_bug_398296192"

    .line 236
    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mStopSandboxDeadlockFix:Z

    .line 241
    const-string v1, "SdkInstallChecks__verify_dex_files"

    .line 243
    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mVerifyDexFiles:Z

    .line 249
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mContext:Landroid/content/Context;

    .line 250
    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 252
    invoke-virtual {p1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    .line 251
    invoke-static {v0, p1, p0}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    return-void
.end method

.method private static getActivityDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;
    .registers 3

    .line 637
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Activity$ActivityAllowlists;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    const-string v1, "sdksandbox_activity_allowlist_per_targetSdkVersion"

    .line 636
    invoke-static {v0, v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/Activity$ActivityAllowlists;

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 643
    :cond_10
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 646
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/Activity$ActivityAllowlists;->getAllowlistPerTargetSdkMap()Ljava/util/Map;

    move-result-object p0

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda0;-><init>(Landroid/util/ArrayMap;)V

    .line 647
    invoke-interface {p0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method private static getBroadcastReceiverDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;
    .registers 3

    .line 598
    invoke-static {}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    const-string v1, "sdksandbox_broadcastreceiver_allowlist_per_targetSdkVersion"

    .line 597
    invoke-static {v0, v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 606
    :cond_10
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 609
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;->getAllowlistPerTargetSdkMap()Ljava/util/Map;

    move-result-object p0

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda2;-><init>(Landroid/util/ArrayMap;)V

    .line 610
    invoke-interface {p0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method private static getContentProviderDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;
    .registers 3

    .line 558
    invoke-static {}, Lcom/android/server/sdksandbox/proto/ContentProvider$ContentProviderAllowlists;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    const-string v1, "contentprovider_allowlist_per_targetSdkVersion"

    .line 557
    invoke-static {v0, v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/ContentProvider$ContentProviderAllowlists;

    if-nez p0, :cond_14

    .line 564
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    return-object p0

    .line 567
    :cond_14
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 570
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/ContentProvider$ContentProviderAllowlists;->getAllowlistPerTargetSdkMap()Ljava/util/Map;

    move-result-object p0

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda1;-><init>(Landroid/util/ArrayMap;)V

    .line 571
    invoke-interface {p0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method private static getDecodedPropertyValue(Ljava/lang/String;Ljava/lang/String;)[B
    .registers 4

    const/4 v0, 0x3

    .line 508
    :try_start_1
    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_5} :catch_6

    return-object p0

    :catch_6
    move-exception p1

    .line 510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error while decoding "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " Error: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SdkSandboxManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 518
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "SdkSandboxManager"

    const/4 v2, 0x0

    if-eqz v0, :cond_23

    .line 519
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Property "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is empty."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 522
    :cond_23
    invoke-static {p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDecodedPropertyValue(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p2

    if-nez p2, :cond_2a

    return-object v2

    .line 529
    :cond_2a
    :try_start_2a
    invoke-interface {p0, p2}, Lcom/android/sdksandbox/protobuf/Parser;->parseFrom([B)Ljava/lang/Object;

    move-result-object p0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2e} :catch_2f

    return-object p0

    :catch_2f
    move-exception p0

    .line 531
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error while parsing "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Error: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2
.end method

.method private static getNextActivityDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 3

    .line 659
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Activity$AllowedActivities;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    const-string v1, "sdksandbox_next_activity_allowlist"

    .line 658
    invoke-static {v0, v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/Activity$AllowedActivities;

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 663
    :cond_10
    new-instance v0, Landroid/util/ArraySet;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/Activity$AllowedActivities;->getActionsList()Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static getNextBroadcastReceiverDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 3

    .line 623
    invoke-static {}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    const-string v1, "sdksandbox_next_broadcastreceiver_allowlist"

    .line 622
    invoke-static {v0, v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 629
    :cond_10
    new-instance v0, Landroid/util/ArraySet;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;->getIntentActionsList()Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static getNextContentProviderDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 3

    .line 584
    invoke-static {}, Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    const-string v1, "sdksandbox_next_contentprovider_allowlist"

    .line 583
    invoke-static {v0, v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 590
    :cond_10
    new-instance v0, Landroid/util/ArraySet;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;->getAuthoritiesList()Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private getNextServiceDeviceConfigAllowlist(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Services$AllowedServices;
    .registers 3

    .line 550
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object p0

    const-string v0, "sdksandbox_next_service_allowlist"

    .line 549
    invoke-static {p0, v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    return-object p0
.end method

.method private static getServicesAllowlist(Ljava/lang/String;)Ljava/util/Map;
    .registers 3

    .line 541
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Services$ServiceAllowlists;->parser()Lcom/android/sdksandbox/protobuf/Parser;

    move-result-object v0

    const-string v1, "services_allowlist_per_targetSdkVersion"

    .line 540
    invoke-static {v0, v1, p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getDeviceConfigProtoProperty(Lcom/android/sdksandbox/protobuf/Parser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/Services$ServiceAllowlists;

    if-nez p0, :cond_14

    .line 543
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    return-object p0

    .line 544
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/Services$ServiceAllowlists;->getAllowlistPerTargetSdkMap()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public applySdkSandboxRestrictionsNext()Z
    .registers 2

    .line 416
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 417
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mSdkSandboxApplyRestrictionsNext:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 418
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public areRestrictionsEnforced()Z
    .registers 2

    .line 410
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 411
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mEnforceRestrictions:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 412
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getActivityAllowlistPerTargetSdkVersion()Landroid/util/ArrayMap;
    .registers 2

    .line 467
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 468
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mActivityAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 469
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getBroadcastReceiverAllowlistPerTargetSdkVersion()Landroid/util/ArrayMap;
    .registers 2

    .line 453
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 454
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mBroadcastReceiverAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 455
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getContentProviderAllowlistPerTargetSdkVersion()Landroid/util/ArrayMap;
    .registers 2

    .line 440
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 441
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mContentProviderAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 442
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getEnableHsumSupportForSdkStorage()Z
    .registers 2

    .line 480
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 481
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mEnableHsumSupportForSdkStorage:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 482
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getNextActivityAllowlist()Landroid/util/ArraySet;
    .registers 2

    .line 474
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 475
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextActivityAllowlist:Landroid/util/ArraySet;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 476
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getNextBroadcastReceiverAllowlist()Landroid/util/ArraySet;
    .registers 2

    .line 460
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 461
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextBroadcastReceiverAllowlist:Landroid/util/ArraySet;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 462
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getNextContentProviderAllowlist()Landroid/util/ArraySet;
    .registers 2

    .line 446
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 447
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextContentProviderAllowlist:Landroid/util/ArraySet;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 448
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getNextServiceAllowlist()Lcom/android/server/sdksandbox/proto/Services$AllowedServices;
    .registers 2

    .line 434
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 435
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextServiceAllowlist:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 436
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getServiceAllowlistForTargetSdkVersion(I)Lcom/android/server/sdksandbox/proto/Services$AllowedServices;
    .registers 3

    .line 428
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 429
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mServiceAllowlistPerTargetSdkVersion:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    monitor-exit v0

    return-object p0

    :catchall_11
    move-exception p0

    .line 430
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p0
.end method

.method public getStopSandboxDeadlockFix()Z
    .registers 2

    .line 486
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 487
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mStopSandboxDeadlockFix:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 488
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public isKillSwitchEnabled()Z
    .registers 2

    .line 388
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 389
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mKillSwitchEnabled:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 390
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 10

    .line 257
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 258
    :try_start_3
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getNamespace()Ljava/lang/String;

    move-result-object v1

    const-string v2, "adservices"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    .line 259
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    goto/16 :goto_1cf

    .line 261
    :cond_14
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1c
    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1cd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_2b

    goto :goto_1c

    .line 266
    :cond_2b
    sget-object v3, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->LOGGED_PROPERTIES:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 268
    const-string v4, "SdkSandboxManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DeviceConfig property change received for name: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", to value: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ""

    .line 273
    invoke-virtual {p1, v2, v6}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 268
    invoke-static {v4, v5}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    :cond_57
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    sparse-switch v4, :sswitch_data_1d2

    goto/16 :goto_1b3

    :sswitch_63
    const-string v4, "SdkInstallChecks__verify_dex_files"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 374
    const-string v4, "SdkInstallChecks__verify_dex_files"

    .line 375
    invoke-virtual {p1, v4, v5}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mVerifyDexFiles:Z

    goto/16 :goto_1b3

    .line 276
    :sswitch_75
    const-string v4, "sdksandbox_next_broadcastreceiver_allowlist"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 330
    const-string v4, "sdksandbox_next_broadcastreceiver_allowlist"

    .line 332
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 331
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextBroadcastReceiverDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextBroadcastReceiverAllowlist:Landroid/util/ArraySet;

    goto/16 :goto_1b3

    .line 276
    :sswitch_8b
    const-string v4, "SdkSandboxStorage__reconcile_on_volume_mount"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 363
    iget-boolean v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mReconcileOnVolumeMount:Z

    .line 364
    const-string v6, "SdkSandboxStorage__reconcile_on_volume_mount"

    .line 365
    invoke-virtual {p1, v6, v5}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mReconcileOnVolumeMount:Z

    if-eq v5, v4, :cond_1b3

    .line 369
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 370
    invoke-virtual {v4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getCurrentUserId()I

    move-result v5

    .line 369
    invoke-virtual {v4, v5}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->onUserUnlocking(I)V

    goto/16 :goto_1b3

    .line 276
    :sswitch_aa
    const-string v4, "sdksandbox_enforce_restrictions"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 289
    const-string v4, "sdksandbox_enforce_restrictions"

    .line 290
    invoke-virtual {p1, v4, v6}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mEnforceRestrictions:Z

    goto/16 :goto_1b3

    .line 276
    :sswitch_bc
    const-string v4, "sdksandbox_next_contentprovider_allowlist"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 318
    const-string v4, "sdksandbox_next_contentprovider_allowlist"

    .line 320
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 319
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextContentProviderDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextContentProviderAllowlist:Landroid/util/ArraySet;

    goto/16 :goto_1b3

    .line 276
    :sswitch_d2
    const-string v4, "sdksandbox_next_service_allowlist"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 306
    const-string v4, "sdksandbox_next_service_allowlist"

    .line 308
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 307
    invoke-direct {p0, v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextServiceDeviceConfigAllowlist(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextServiceAllowlist:Lcom/android/server/sdksandbox/proto/Services$AllowedServices;

    goto/16 :goto_1b3

    .line 276
    :sswitch_e8
    const-string v4, "contentprovider_allowlist_per_targetSdkVersion"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 312
    const-string v4, "contentprovider_allowlist_per_targetSdkVersion"

    .line 314
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 313
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getContentProviderDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mContentProviderAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    goto/16 :goto_1b3

    .line 276
    :sswitch_fe
    const-string v4, "SdkSandbox__enable_hsum_support_for_sdk_storage"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 347
    iget-boolean v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mEnableHsumSupportForSdkStorage:Z

    .line 348
    const-string v5, "SdkSandbox__enable_hsum_support_for_sdk_storage"

    .line 349
    invoke-virtual {p1, v5, v6}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mEnableHsumSupportForSdkStorage:Z

    if-eq v5, v4, :cond_1b3

    .line 353
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {v4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerPackageUpdateBroadcastReceiver()V

    goto/16 :goto_1b3

    .line 276
    :sswitch_119
    const-string v4, "apply_sdk_sandbox_next_restrictions"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 295
    const-string v4, "apply_sdk_sandbox_next_restrictions"

    .line 296
    invoke-virtual {p1, v4, v5}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mSdkSandboxApplyRestrictionsNext:Z

    goto/16 :goto_1b3

    .line 276
    :sswitch_12b
    const-string v4, "services_allowlist_per_targetSdkVersion"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 301
    const-string v4, "services_allowlist_per_targetSdkVersion"

    .line 303
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 302
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getServicesAllowlist(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mServiceAllowlistPerTargetSdkVersion:Ljava/util/Map;

    goto/16 :goto_1b3

    .line 276
    :sswitch_141
    const-string v4, "sdksandbox_activity_allowlist_per_targetSdkVersion"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 336
    const-string v4, "sdksandbox_activity_allowlist_per_targetSdkVersion"

    .line 338
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 337
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getActivityDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mActivityAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    goto :goto_1b3

    .line 276
    :sswitch_156
    const-string v4, "sdksandbox_next_activity_allowlist"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 341
    const-string v4, "sdksandbox_next_activity_allowlist"

    .line 343
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 342
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getNextActivityDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mNextActivityAllowlist:Landroid/util/ArraySet;

    goto :goto_1b3

    .line 276
    :sswitch_16b
    const-string v4, "sdksandbox_broadcastreceiver_allowlist_per_targetSdkVersion"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 324
    const-string v4, "sdksandbox_broadcastreceiver_allowlist_per_targetSdkVersion"

    .line 326
    invoke-virtual {p1, v4, v7}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 325
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->getBroadcastReceiverDeviceConfigAllowlist(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mBroadcastReceiverAllowlistPerTargetSdkVersion:Landroid/util/ArrayMap;

    goto :goto_1b3

    .line 276
    :sswitch_180
    const-string v4, "SdkSandbox__fix_deadlock_bug_398296192"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 357
    const-string v4, "SdkSandbox__fix_deadlock_bug_398296192"

    .line 358
    invoke-virtual {p1, v4, v6}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mStopSandboxDeadlockFix:Z

    goto :goto_1b3

    .line 276
    :sswitch_191
    const-string v4, "disable_sdk_sandbox"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b3

    .line 278
    iget-boolean v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mKillSwitchEnabled:Z

    .line 279
    const-string v5, "disable_sdk_sandbox"

    .line 280
    invoke-virtual {p1, v5, v6}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mKillSwitchEnabled:Z

    if-eqz v5, :cond_1b3

    if-nez v4, :cond_1b3

    .line 284
    const-string v4, "SdkSandboxManager"

    const-string v5, "SDK sandbox killswitch has become enabled"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {v4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopAllSandboxes()V

    :cond_1b3
    :goto_1b3
    if-eqz v3, :cond_1c

    .line 381
    const-string v3, "SdkSandboxManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DeviceConfig property change applied for name: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1c

    .line 384
    :cond_1cd
    monitor-exit v0

    return-void

    :goto_1cf
    monitor-exit v0
    :try_end_1d0
    .catchall {:try_start_3 .. :try_end_1d0} :catchall_11

    throw p0

    nop

    :sswitch_data_1d2
    .sparse-switch
        -0x6d145315 -> :sswitch_191
        -0x645e6ab7 -> :sswitch_180
        -0x62dbee76 -> :sswitch_16b
        -0x5968fdef -> :sswitch_156
        -0x4405dd59 -> :sswitch_141
        -0x394de396 -> :sswitch_12b
        -0x1b6d945b -> :sswitch_119
        0x5b11563 -> :sswitch_fe
        0x105659de -> :sswitch_e8
        0x1a987343 -> :sswitch_d2
        0x251df9b8 -> :sswitch_bc
        0x3b27df16 -> :sswitch_aa
        0x55b23115 -> :sswitch_8b
        0x5a2b88fe -> :sswitch_75
        0x7f5d70d5 -> :sswitch_63
    .end sparse-switch
.end method

.method public reconcileOnVolumeMount()Z
    .registers 2

    .line 422
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 423
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mReconcileOnVolumeMount:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 424
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method setKillSwitchState(Z)V
    .registers 7

    .line 394
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 395
    :try_start_3
    const-string v1, "adservices"

    const-string v2, "disable_sdk_sandbox"

    .line 398
    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 395
    invoke-static {v1, v2, v3, v4}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 400
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mKillSwitchEnabled:Z

    .line 401
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method unregisterPropertiesListener()V
    .registers 1

    .line 406
    invoke-static {p0}, Landroid/provider/DeviceConfig;->removeOnPropertiesChangedListener(Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    return-void
.end method

.method public verifyDexFiles()Z
    .registers 2

    .line 493
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 494
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->mVerifyDexFiles:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 495
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method
