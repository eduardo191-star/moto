.class public final Lcom/android/nfc/x/android/nfc/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags; = null

.field public static final blacklist FLAG_ENABLE_NFC_CHARGING:Ljava/lang/String; = "android.nfc.enable_nfc_charging"

.field public static final blacklist FLAG_ENABLE_NFC_MAINLINE:Ljava/lang/String; = "android.nfc.enable_nfc_mainline"

.field public static final blacklist FLAG_ENABLE_NFC_READER_OPTION:Ljava/lang/String; = "android.nfc.enable_nfc_reader_option"

.field public static final blacklist FLAG_ENABLE_NFC_SET_DISCOVERY_TECH:Ljava/lang/String; = "android.nfc.enable_nfc_set_discovery_tech"

.field public static final blacklist FLAG_ENABLE_NFC_USER_RESTRICTION:Ljava/lang/String; = "android.nfc.enable_nfc_user_restriction"

.field public static final blacklist FLAG_ENABLE_TAG_DETECTION_BROADCASTS:Ljava/lang/String; = "android.nfc.enable_tag_detection_broadcasts"

.field public static final blacklist FLAG_NFC_EVENT_LISTENER:Ljava/lang/String; = "android.nfc.nfc_event_listener"

.field public static final blacklist FLAG_NFC_OBSERVE_MODE:Ljava/lang/String; = "android.nfc.nfc_observe_mode"

.field public static final blacklist FLAG_NFC_OBSERVE_MODE_ST_SHIM:Ljava/lang/String; = "android.nfc.nfc_observe_mode_st_shim"

.field public static final blacklist FLAG_NFC_OEM_EXTENSION:Ljava/lang/String; = "android.nfc.nfc_oem_extension"

.field public static final blacklist FLAG_NFC_PERSIST_LOG:Ljava/lang/String; = "android.nfc.nfc_persist_log"

.field public static final blacklist FLAG_NFC_READ_POLLING_LOOP:Ljava/lang/String; = "android.nfc.nfc_read_polling_loop"

.field public static final blacklist FLAG_NFC_READ_POLLING_LOOP_ST_SHIM:Ljava/lang/String; = "android.nfc.nfc_read_polling_loop_st_shim"

.field public static final blacklist FLAG_NFC_SET_DEFAULT_DISC_TECH:Ljava/lang/String; = "android.nfc.nfc_set_default_disc_tech"

.field public static final blacklist FLAG_NFC_STATE_CHANGE:Ljava/lang/String; = "android.nfc.nfc_state_change"

.field public static final blacklist FLAG_NFC_VENDOR_CMD:Ljava/lang/String; = "android.nfc.nfc_vendor_cmd"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 135
    new-instance v0, Lcom/android/nfc/x/android/nfc/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist enableNfcCharging()Z
    .registers 1

    .line 42
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->enableNfcCharging()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableNfcMainline()Z
    .registers 1

    .line 48
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->enableNfcMainline()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableNfcReaderOption()Z
    .registers 1

    .line 54
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->enableNfcReaderOption()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableNfcSetDiscoveryTech()Z
    .registers 1

    .line 60
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->enableNfcSetDiscoveryTech()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableNfcUserRestriction()Z
    .registers 1

    .line 66
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->enableNfcUserRestriction()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableTagDetectionBroadcasts()Z
    .registers 1

    .line 72
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->enableTagDetectionBroadcasts()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcEventListener()Z
    .registers 1

    .line 78
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcEventListener()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcObserveMode()Z
    .registers 1

    .line 84
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcObserveMode()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcObserveModeStShim()Z
    .registers 1

    .line 90
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcObserveModeStShim()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcOemExtension()Z
    .registers 1

    .line 96
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcOemExtension()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcPersistLog()Z
    .registers 1

    .line 102
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcPersistLog()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcReadPollingLoop()Z
    .registers 1

    .line 108
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcReadPollingLoop()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcReadPollingLoopStShim()Z
    .registers 1

    .line 114
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcReadPollingLoopStShim()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcSetDefaultDiscTech()Z
    .registers 1

    .line 120
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcSetDefaultDiscTech()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcStateChange()Z
    .registers 1

    .line 126
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcStateChange()Z

    move-result v0

    return v0
.end method

.method public static blacklist nfcVendorCmd()Z
    .registers 1

    .line 132
    sget-object v0, Lcom/android/nfc/x/android/nfc/Flags;->FEATURE_FLAGS:Lcom/android/nfc/x/android/nfc/FeatureFlags;

    invoke-interface {v0}, Lcom/android/nfc/x/android/nfc/FeatureFlags;->nfcVendorCmd()Z

    move-result v0

    return v0
.end method
