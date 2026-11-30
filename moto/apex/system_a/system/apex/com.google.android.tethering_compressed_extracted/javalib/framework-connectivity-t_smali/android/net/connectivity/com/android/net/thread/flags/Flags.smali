.class public final Landroid/net/connectivity/com/android/net/thread/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/net/connectivity/com/android/net/thread/flags/FeatureFlags; = null

.field public static final blacklist FLAG_CHANNEL_MAX_POWERS_ENABLED:Ljava/lang/String; = "com.android.net.thread.flags.channel_max_powers_enabled"

.field public static final blacklist FLAG_CONFIGURATION_ENABLED:Ljava/lang/String; = "com.android.net.thread.flags.configuration_enabled"

.field public static final blacklist FLAG_DNSSD_RDP_ENABLED:Ljava/lang/String; = "com.android.net.thread.flags.dnssd_rdp_enabled"

.field public static final blacklist FLAG_EPSKC_ENABLED:Ljava/lang/String; = "com.android.net.thread.flags.epskc_enabled"

.field public static final blacklist FLAG_SET_NAT64_CONFIGURATION_ENABLED:Ljava/lang/String; = "com.android.net.thread.flags.set_nat64_configuration_enabled"

.field public static final blacklist FLAG_THREAD_ENABLED:Ljava/lang/String; = "com.android.net.thread.flags.thread_enabled"

.field public static final blacklist FLAG_THREAD_MOBILE_ENABLED:Ljava/lang/String; = "com.android.net.thread.flags.thread_mobile_enabled"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/net/connectivity/com/android/net/thread/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/thread/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/net/thread/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/com/android/net/thread/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist channelMaxPowersEnabled()Z
    .registers 1

    .line 25
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist configurationEnabled()Z
    .registers 1

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist dnssdRdpEnabled()Z
    .registers 1

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist epskcEnabled()Z
    .registers 1

    .line 43
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist setNat64ConfigurationEnabled()Z
    .registers 1

    .line 49
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist threadEnabled()Z
    .registers 1

    .line 55
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist threadMobileEnabled()Z
    .registers 1

    .line 61
    const/4 v0, 0x1

    return v0
.end method
