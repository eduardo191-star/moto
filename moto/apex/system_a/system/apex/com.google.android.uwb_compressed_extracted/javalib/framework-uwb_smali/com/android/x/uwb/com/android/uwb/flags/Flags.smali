.class public final Lcom/android/x/uwb/com/android/uwb/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/x/uwb/com/android/uwb/flags/FeatureFlags; = null

.field public static final blacklist FLAG_DATA_TRANSFER_PHASE_CONFIG:Ljava/lang/String; = "com.android.x.uwb.com.android.uwb.flags.data_transfer_phase_config"

.field public static final blacklist FLAG_HW_STATE:Ljava/lang/String; = "com.android.x.uwb.com.android.uwb.flags.hw_state"

.field public static final blacklist FLAG_HYBRID_SESSION_SUPPORT:Ljava/lang/String; = "com.android.x.uwb.com.android.uwb.flags.hybrid_session_support"

.field public static final blacklist FLAG_QUERY_TIMESTAMP_MICROS:Ljava/lang/String; = "com.android.x.uwb.com.android.uwb.flags.query_timestamp_micros"

.field public static final blacklist FLAG_REASON_INBAND_SESSION_STOP:Ljava/lang/String; = "com.android.x.uwb.com.android.uwb.flags.reason_inband_session_stop"

.field public static final blacklist FLAG_USE_UWBS_UCI_VERSION:Ljava/lang/String; = "com.android.x.uwb.com.android.uwb.flags.use_uwbs_uci_version"

.field public static final blacklist FLAG_UWB_FIRA_3_0_25Q4:Ljava/lang/String; = "com.android.x.uwb.com.android.uwb.flags.uwb_fira_3_0_25q4"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Lcom/android/x/uwb/com/android/uwb/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/x/uwb/com/android/uwb/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/x/uwb/com/android/uwb/flags/Flags;->FEATURE_FLAGS:Lcom/android/x/uwb/com/android/uwb/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist dataTransferPhaseConfig()Z
    .registers 1

    .line 25
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist hwState()Z
    .registers 1

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist hybridSessionSupport()Z
    .registers 1

    .line 37
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist queryTimestampMicros()Z
    .registers 1

    .line 43
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist reasonInbandSessionStop()Z
    .registers 1

    .line 49
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist useUwbsUciVersion()Z
    .registers 1

    .line 55
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist uwbFira3025q4()Z
    .registers 1

    .line 61
    const/4 v0, 0x1

    return v0
.end method
