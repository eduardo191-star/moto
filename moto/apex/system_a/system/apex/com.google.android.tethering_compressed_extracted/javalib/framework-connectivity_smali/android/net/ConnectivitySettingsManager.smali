.class public Landroid/net/ConnectivitySettingsManager;
.super Ljava/lang/Object;
.source "ConnectivitySettingsManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/ConnectivitySettingsManager$PrivateDnsMode;,
        Landroid/net/ConnectivitySettingsManager$L4sDeveloperOption;,
        Landroid/net/ConnectivitySettingsManager$NetworkAvoidBadWifi;,
        Landroid/net/ConnectivitySettingsManager$CaptivePortalMode;
    }
.end annotation


# static fields
.field public static final blacklist CAPTIVE_PORTAL_HTTP_URL:Ljava/lang/String; = "captive_portal_http_url"

.field public static final blacklist CAPTIVE_PORTAL_MODE:Ljava/lang/String; = "captive_portal_mode"

.field public static final blacklist CAPTIVE_PORTAL_MODE_AVOID:I = 0x2

.field public static final blacklist CAPTIVE_PORTAL_MODE_IGNORE:I = 0x0

.field public static final blacklist CAPTIVE_PORTAL_MODE_PROMPT:I = 0x1

.field public static final blacklist CONNECTIVITY_RELEASE_PENDING_INTENT_DELAY_MS:Ljava/lang/String; = "connectivity_release_pending_intent_delay_ms"

.field public static final blacklist DATA_ACTIVITY_TIMEOUT_MOBILE:Ljava/lang/String; = "data_activity_timeout_mobile"

.field public static final blacklist DATA_ACTIVITY_TIMEOUT_WIFI:Ljava/lang/String; = "data_activity_timeout_wifi"

.field private static final blacklist DEFAULT_AVOID_BAD_WIFI:Z = true

.field private static final blacklist DEFAULT_SHOULD_SHOW_AVOID_BAD_WIFI:Z = false

.field private static final blacklist DNS_RESOLVER_DEFAULT_MAX_SAMPLES:I = 0x40

.field private static final blacklist DNS_RESOLVER_DEFAULT_MIN_SAMPLES:I = 0x8

.field public static final blacklist DNS_RESOLVER_MAX_SAMPLES:Ljava/lang/String; = "dns_resolver_max_samples"

.field public static final blacklist DNS_RESOLVER_MIN_SAMPLES:Ljava/lang/String; = "dns_resolver_min_samples"

.field public static final blacklist DNS_RESOLVER_SAMPLE_VALIDITY_SECONDS:Ljava/lang/String; = "dns_resolver_sample_validity_seconds"

.field public static final blacklist DNS_RESOLVER_SUCCESS_THRESHOLD_PERCENT:Ljava/lang/String; = "dns_resolver_success_threshold_percent"

.field public static final blacklist GLOBAL_HTTP_PROXY_EXCLUSION_LIST:Ljava/lang/String; = "global_http_proxy_exclusion_list"

.field public static final blacklist GLOBAL_HTTP_PROXY_HOST:Ljava/lang/String; = "global_http_proxy_host"

.field public static final blacklist GLOBAL_HTTP_PROXY_PAC:Ljava/lang/String; = "global_proxy_pac_url"

.field public static final blacklist GLOBAL_HTTP_PROXY_PORT:Ljava/lang/String; = "global_http_proxy_port"

.field public static final blacklist INGRESS_RATE_LIMIT_BYTES_PER_SECOND:Ljava/lang/String; = "ingress_rate_limit_bytes_per_second"

.field public static final blacklist L4S_DEVELOPER_OPTION:Ljava/lang/String; = "l4s_developer_option"

.field public static final blacklist L4S_DEVELOPER_OPTION_AUTOMATIC:I = 0x2

.field public static final blacklist L4S_DEVELOPER_OPTION_DISABLED:I = 0x0

.field public static final blacklist L4S_DEVELOPER_OPTION_ENABLED:I = 0x1

.field public static final blacklist MOBILE_DATA_ALWAYS_ON:Ljava/lang/String; = "mobile_data_always_on"

.field public static final blacklist MOBILE_DATA_PREFERRED_UIDS:Ljava/lang/String; = "mobile_data_preferred_uids"

.field public static final blacklist NETWORK_AVOID_BAD_WIFI:Ljava/lang/String; = "network_avoid_bad_wifi"

.field public static final blacklist NETWORK_AVOID_BAD_WIFI_AVOID:I = 0x2

.field public static final blacklist NETWORK_AVOID_BAD_WIFI_IGNORE:I = 0x0

.field public static final blacklist NETWORK_AVOID_BAD_WIFI_PROMPT:I = 0x1

.field public static final blacklist NETWORK_CARRIER_AWARE_AVOID_BAD_WIFI:Ljava/lang/String; = "network_carrier_aware_avoid_bad_wifi"

.field public static final blacklist NETWORK_METERED_MULTIPATH_PREFERENCE:Ljava/lang/String; = "network_metered_multipath_preference"

.field public static final blacklist NETWORK_SWITCH_NOTIFICATION_DAILY_LIMIT:Ljava/lang/String; = "network_switch_notification_daily_limit"

.field public static final blacklist NETWORK_SWITCH_NOTIFICATION_RATE_LIMIT_MILLIS:Ljava/lang/String; = "network_switch_notification_rate_limit_millis"

.field public static final blacklist PRIVATE_DNS_DEFAULT_MODE:Ljava/lang/String; = "private_dns_default_mode"

.field public static final blacklist PRIVATE_DNS_MODE:Ljava/lang/String; = "private_dns_mode"

.field public static final blacklist PRIVATE_DNS_MODE_OFF:I = 0x1

.field public static final blacklist PRIVATE_DNS_MODE_OPPORTUNISTIC:I = 0x2

.field public static final blacklist PRIVATE_DNS_MODE_PROVIDER_HOSTNAME:I = 0x3

.field public static final blacklist PRIVATE_DNS_SPECIFIER:Ljava/lang/String; = "private_dns_specifier"

.field private static final blacklist TAG:Ljava/lang/String;

.field public static final blacklist UIDS_ALLOWED_ON_RESTRICTED_NETWORKS:Ljava/lang/String; = "uids_allowed_on_restricted_networks"

.field public static final blacklist WIFI_ALWAYS_REQUESTED:Ljava/lang/String; = "wifi_always_requested"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 69
    const-class v0, Landroid/net/ConnectivitySettingsManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/ConnectivitySettingsManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist clearGlobalProxy(Landroid/content/Context;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 855
    nop

    .line 856
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 855
    const-string v1, "global_http_proxy_host"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 857
    nop

    .line 858
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 857
    const-string v1, "global_http_proxy_port"

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 859
    nop

    .line 860
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 859
    const-string v1, "global_http_proxy_exclusion_list"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 861
    nop

    .line 862
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 861
    const-string v1, "global_proxy_pac_url"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 863
    return-void
.end method

.method public static blacklist getCaptivePortalHttpUrl(Landroid/content/Context;)Ljava/lang/String;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 723
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "captive_portal_http_url"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getCaptivePortalMode(Landroid/content/Context;I)I
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # I

    .line 751
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "captive_portal_mode"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static varargs blacklist getConfigForSubId(Landroid/telephony/CarrierConfigManager;I[Ljava/lang/String;)Landroid/os/PersistableBundle;
    .registers 7
    .param p0, "ccm"    # Landroid/telephony/CarrierConfigManager;
    .param p1, "subId"    # I
    .param p2, "keys"    # [Ljava/lang/String;

    .line 80
    const/4 v0, 0x0

    .line 82
    .local v0, "config":Landroid/os/PersistableBundle;
    :try_start_1
    invoke-virtual {p0, p1, p2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v1
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_5} :catch_7

    move-object v0, v1

    .line 85
    goto :goto_f

    .line 83
    :catch_7
    move-exception v1

    .line 84
    .local v1, "e":Ljava/lang/RuntimeException;
    sget-object v2, Landroid/net/ConnectivitySettingsManager;->TAG:Ljava/lang/String;

    const-string v3, "Failed to get config from carrier config"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_f
    invoke-static {v0}, Landroid/net/ConnectivitySettingsManager;->isCarrierConfigValid(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 90
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 93
    :cond_19
    return-object v0
.end method

.method public static blacklist getConnectivityKeepPendingIntentDuration(Landroid/content/Context;Ljava/time/Duration;)Ljava/time/Duration;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # Ljava/time/Duration;

    .line 947
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 948
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    long-to-int v1, v1

    .line 947
    const-string v2, "connectivity_release_pending_intent_delay_ms"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 949
    .local v0, "duration":I
    int-to-long v1, v0

    invoke-static {v1, v2}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getDnsResolverSampleRanges(Landroid/content/Context;)Landroid/util/Range;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 628
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "dns_resolver_min_samples"

    const/16 v2, 0x8

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 630
    .local v0, "minSamples":I
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "dns_resolver_max_samples"

    const/16 v3, 0x40

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 632
    .local v1, "maxSamples":I
    new-instance v2, Landroid/util/Range;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    return-object v2
.end method

.method public static blacklist getDnsResolverSampleValidityDuration(Landroid/content/Context;Ljava/time/Duration;)Ljava/time/Duration;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # Ljava/time/Duration;

    .line 569
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 570
    invoke-virtual {p1}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v1

    long-to-int v1, v1

    .line 569
    const-string v2, "dns_resolver_sample_validity_seconds"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 571
    .local v0, "duration":I
    int-to-long v1, v0

    invoke-static {v1, v2}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getDnsResolverSuccessThresholdPercent(Landroid/content/Context;I)I
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # I

    .line 599
    nop

    .line 600
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 599
    const-string v1, "dns_resolver_success_threshold_percent"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static blacklist getGlobalProxy(Landroid/content/Context;)Landroid/net/ProxyInfo;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;

    .line 777
    nop

    .line 778
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 777
    const-string v1, "global_http_proxy_host"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 779
    .local v0, "host":Ljava/lang/String;
    nop

    .line 780
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 779
    const-string v2, "global_http_proxy_port"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 781
    .local v1, "port":I
    nop

    .line 782
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 781
    const-string v3, "global_http_proxy_exclusion_list"

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 783
    .local v2, "exclusionList":Ljava/lang/String;
    nop

    .line 784
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 783
    const-string v4, "global_proxy_pac_url"

    invoke-static {v3, v4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 786
    .local v3, "pacFileUrl":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 787
    const/4 v4, 0x0

    return-object v4

    .line 790
    :cond_3b
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4b

    .line 791
    nop

    .line 792
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/ProxyUtils;->exclusionStringAsList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 791
    invoke-static {v0, v1, v4}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v4

    return-object v4

    .line 794
    :cond_4b
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v4}, Landroid/net/ProxyInfo;->buildPacProxy(Landroid/net/Uri;)Landroid/net/ProxyInfo;

    move-result-object v4

    return-object v4
.end method

.method public static blacklist getIngressRateLimitInBytesPerSecond(Landroid/content/Context;)J
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1327
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "ingress_rate_limit_bytes_per_second"

    const-wide/16 v2, -0x1

    invoke-static {v0, v1, v2, v3}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist getL4sDeveloperOption(Landroid/content/Context;)I
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 1380
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getL4sDeveloperOptionSetting(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public static blacklist getMobileDataActivityTimeout(Landroid/content/Context;Ljava/time/Duration;)Ljava/time/Duration;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # Ljava/time/Duration;

    .line 506
    nop

    .line 507
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p1}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v1

    long-to-int v1, v1

    .line 506
    const-string v2, "data_activity_timeout_mobile"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 508
    .local v0, "timeout":I
    int-to-long v1, v0

    invoke-static {v1, v2}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getMobileDataAlwaysOn(Landroid/content/Context;Z)Z
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # Z

    .line 979
    nop

    .line 980
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 979
    const-string v1, "mobile_data_always_on"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 981
    .local v0, "enable":I
    if-eqz v0, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    return v1
.end method

.method public static blacklist getMobileDataPreferredUids(Landroid/content/Context;)Ljava/util/Set;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1246
    nop

    .line 1247
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1246
    const-string v1, "mobile_data_preferred_uids"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1248
    .local v0, "uidList":Ljava/lang/String;
    invoke-static {v0}, Landroid/net/ConnectivitySettingsManager;->getUidSetFromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getNetworkAvoidBadWifi(Landroid/content/Context;)I
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1037
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getNetworkLegacyGlobalAvoidBadWifiSetting(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1038
    .local v0, "setting":Ljava/lang/String;
    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1039
    const/4 v1, 0x0

    return v1

    .line 1040
    :cond_e
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1041
    const/4 v1, 0x2

    return v1

    .line 1043
    :cond_18
    const/4 v1, 0x1

    return v1
.end method

.method public static blacklist getNetworkAvoidBadWifi(Landroid/content/Context;I)Z
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I

    .line 1110
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getNetworkAvoidBadWifiSetting(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 1112
    .local v0, "setting":Ljava/lang/String;
    const-string v1, "0"

    const/4 v2, 0x1

    if-eqz v0, :cond_f

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v2

    return v1

    .line 1115
    :cond_f
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getNetworkLegacyGlobalAvoidBadWifiSetting(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 1116
    .local v3, "oldSetting":Ljava/lang/String;
    if-eqz v3, :cond_1b

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v2

    return v1

    .line 1119
    :cond_1b
    const-class v1, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    .line 1120
    .local v1, "ccm":Landroid/telephony/CarrierConfigManager;
    if-nez v1, :cond_26

    return v2

    .line 1122
    :cond_26
    const-string v4, "avoid_bad_wifi_bool"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 1123
    invoke-static {v1, p1, v5}, Landroid/net/ConnectivitySettingsManager;->getConfigForSubId(Landroid/telephony/CarrierConfigManager;I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v5

    .line 1125
    .local v5, "config":Landroid/os/PersistableBundle;
    invoke-virtual {v5, v4, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    return v2
.end method

.method public static blacklist getNetworkMeteredMultipathPreference(Landroid/content/Context;)Ljava/lang/String;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 1191
    nop

    .line 1192
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1191
    const-string v1, "network_metered_multipath_preference"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getNetworkSwitchNotificationMaximumDailyCount(Landroid/content/Context;I)I
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # I

    .line 663
    nop

    .line 664
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 663
    const-string v1, "network_switch_notification_daily_limit"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static blacklist getNetworkSwitchNotificationRateDuration(Landroid/content/Context;Ljava/time/Duration;)Ljava/time/Duration;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # Ljava/time/Duration;

    .line 693
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 694
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    long-to-int v1, v1

    .line 693
    const-string v2, "network_switch_notification_rate_limit_millis"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 695
    .local v0, "duration":I
    int-to-long v1, v0

    invoke-static {v1, v2}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getPrivateDnsDefaultMode(Landroid/content/Context;)Ljava/lang/String;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 916
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "private_dns_default_mode"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getPrivateDnsHostname(Landroid/content/Context;)Ljava/lang/String;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 894
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getPrivateDnsHostname(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getPrivateDnsMode(Landroid/content/Context;)I
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 873
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getPrivateDnsMode(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method private static blacklist getUidSetFromString(Ljava/lang/String;)Ljava/util/Set;
    .registers 7
    .param p0, "uidList"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1215
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 1216
    .local v0, "uids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1217
    return-object v0

    .line 1219
    :cond_c
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v2, :cond_22

    aget-object v4, v1, v3

    .line 1220
    .local v4, "uid":Ljava/lang/String;
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1219
    .end local v4    # "uid":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 1222
    :cond_22
    return-object v0
.end method

.method private static blacklist getUidStringFromSet(Ljava/util/Set;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1226
    .local p0, "uidList":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, ";"

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 1227
    .local v0, "joiner":Ljava/util/StringJoiner;
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 1228
    .local v2, "uid":Ljava/lang/Integer;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ltz v3, :cond_31

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v3

    const/16 v4, 0x4e1f

    if-gt v3, v4, :cond_31

    .line 1231
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1232
    .end local v2    # "uid":Ljava/lang/Integer;
    goto :goto_b

    .line 1229
    .restart local v2    # "uid":Ljava/lang/Integer;
    :cond_31
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v3, "Invalid uid"

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1233
    .end local v2    # "uid":Ljava/lang/Integer;
    :cond_39
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getUidsAllowedOnRestrictedNetworks(Landroid/content/Context;)Ljava/util/Set;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1281
    nop

    .line 1282
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1281
    const-string v1, "uids_allowed_on_restricted_networks"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1283
    .local v0, "uidList":Ljava/lang/String;
    invoke-static {v0}, Landroid/net/ConnectivitySettingsManager;->getUidSetFromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getWifiAlwaysRequested(Landroid/content/Context;Z)Z
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # Z

    .line 1007
    nop

    .line 1008
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1007
    const-string v1, "wifi_always_requested"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 1009
    .local v0, "enable":I
    if-eqz v0, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    return v1
.end method

.method public static blacklist getWifiDataActivityTimeout(Landroid/content/Context;Ljava/time/Duration;)Ljava/time/Duration;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "def"    # Ljava/time/Duration;

    .line 537
    nop

    .line 538
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p1}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v1

    long-to-int v1, v1

    .line 537
    const-string v2, "data_activity_timeout_wifi"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 539
    .local v0, "timeout":I
    int-to-long v1, v0

    invoke-static {v1, v2}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist isCallingFromSystem()Z
    .registers 3

    .line 1287
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1288
    .local v0, "uid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 1289
    .local v1, "pid":I
    const/16 v2, 0x3e8

    if-ne v0, v2, :cond_14

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    if-ne v1, v2, :cond_14

    .line 1290
    const/4 v2, 0x1

    return v2

    .line 1292
    :cond_14
    const/4 v2, 0x0

    return v2
.end method

.method private static blacklist isCarrierConfigValid(Landroid/os/PersistableBundle;)Z
    .registers 2
    .param p0, "config"    # Landroid/os/PersistableBundle;

    .line 74
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    .line 75
    invoke-static {p0}, Landroid/telephony/CarrierConfigManager;->isConfigForIdentifiedCarrier(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 74
    :goto_11
    return v0
.end method

.method public static blacklist setCaptivePortalHttpUrl(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "url"    # Ljava/lang/String;

    .line 738
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "captive_portal_http_url"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 739
    return-void
.end method

.method public static blacklist setCaptivePortalMode(Landroid/content/Context;I)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mode"    # I

    .line 761
    if-eqz p1, :cond_11

    const/4 v0, 0x1

    if-eq p1, v0, :cond_11

    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    goto :goto_11

    .line 764
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid captive portal mode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 766
    :cond_11
    :goto_11
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "captive_portal_mode"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 767
    return-void
.end method

.method public static blacklist setConnectivityKeepPendingIntentDuration(Landroid/content/Context;Ljava/time/Duration;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "duration"    # Ljava/time/Duration;

    .line 961
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    long-to-int v0, v0

    .line 962
    .local v0, "time":I
    if-ltz v0, :cond_12

    .line 965
    nop

    .line 966
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 965
    const-string v2, "connectivity_release_pending_intent_delay_ms"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 967
    return-void

    .line 963
    :cond_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid duration."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist setDnsResolverSampleRanges(Landroid/content/Context;Landroid/util/Range;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 644
    .local p1, "range":Landroid/util/Range;, "Landroid/util/Range<Ljava/lang/Integer;>;"
    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_43

    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x40

    if-gt v0, v1, :cond_43

    .line 647
    nop

    .line 648
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 647
    const-string v2, "dns_resolver_min_samples"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 649
    nop

    .line 650
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 649
    const-string v2, "dns_resolver_max_samples"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 651
    return-void

    .line 645
    :cond_43
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Argument must be 0~64"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist setDnsResolverSampleValidityDuration(Landroid/content/Context;Ljava/time/Duration;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "duration"    # Ljava/time/Duration;

    .line 583
    invoke-virtual {p1}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v0

    long-to-int v0, v0

    .line 584
    .local v0, "time":I
    if-lez v0, :cond_12

    .line 587
    nop

    .line 588
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 587
    const-string v2, "dns_resolver_sample_validity_seconds"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 589
    return-void

    .line 585
    :cond_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid duration"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist setDnsResolverSuccessThresholdPercent(Landroid/content/Context;I)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "percent"    # I

    .line 612
    if-ltz p1, :cond_11

    const/16 v0, 0x64

    if-gt p1, v0, :cond_11

    .line 615
    nop

    .line 616
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 615
    const-string v1, "dns_resolver_success_threshold_percent"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 617
    return-void

    .line 613
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Percent must be 0~100"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist setGlobalProxy(Landroid/content/Context;Landroid/net/ProxyInfo;)V
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "proxyInfo"    # Landroid/net/ProxyInfo;

    .line 817
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 818
    .local v0, "host":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPort()I

    move-result v1

    .line 819
    .local v1, "port":I
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getExclusionListAsString()Ljava/lang/String;

    move-result-object v2

    .line 820
    .local v2, "exclusionList":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 823
    .local v3, "pacFileUrl":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2f

    .line 824
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 825
    .local v4, "pm":Landroid/content/pm/PackageManager;
    if-eqz v4, :cond_2f

    const-string v5, "android.software.webview"

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2f

    .line 826
    sget-object v5, Landroid/net/ConnectivitySettingsManager;->TAG:Ljava/lang/String;

    const-string v6, "PAC proxy can\'t be installed on a device without FEATURE_WEBVIEW"

    invoke-static {v5, v6}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    .end local v4    # "pm":Landroid/content/pm/PackageManager;
    :cond_2f
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "global_http_proxy_exclusion_list"

    const-string v6, "global_http_proxy_port"

    const-string v7, "global_http_proxy_host"

    const-string v8, "global_proxy_pac_url"

    const-string v9, ""

    if-eqz v4, :cond_5e

    .line 831
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v7, v0}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 832
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v6, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 833
    nop

    .line 834
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 833
    invoke-static {v4, v5, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 835
    nop

    .line 836
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 835
    invoke-static {v4, v8, v9}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_7f

    .line 838
    :cond_5e
    nop

    .line 839
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 838
    invoke-static {v4, v8, v3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 840
    nop

    .line 841
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 840
    invoke-static {v4, v7, v9}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 842
    nop

    .line 843
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 842
    const/4 v7, 0x0

    invoke-static {v4, v6, v7}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 844
    nop

    .line 845
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 844
    invoke-static {v4, v5, v9}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 847
    :goto_7f
    return-void
.end method

.method public static blacklist setIngressRateLimitInBytesPerSecond(Landroid/content/Context;J)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "rateLimitInBytesPerSec"    # J

    .line 1343
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-ltz v0, :cond_10

    .line 1347
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "ingress_rate_limit_bytes_per_second"

    invoke-static {v0, v1, p1, p2}, Landroid/provider/Settings$Global;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z

    .line 1350
    return-void

    .line 1344
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Rate limit must be within the range [-1, Integer.MAX_VALUE]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist setL4sDeveloperOption(Landroid/content/Context;I)V
    .registers 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "value"    # I

    .line 1366
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->setL4sDeveloperOptionSetting(Landroid/content/Context;I)V

    .line 1367
    return-void
.end method

.method public static blacklist setMobileDataActivityTimeout(Landroid/content/Context;Ljava/time/Duration;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "timeout"    # Ljava/time/Duration;

    .line 523
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 524
    invoke-virtual {p1}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v1

    long-to-int v1, v1

    .line 523
    const-string v2, "data_activity_timeout_mobile"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 525
    return-void
.end method

.method public static blacklist setMobileDataAlwaysOn(Landroid/content/Context;Z)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enable"    # Z

    .line 993
    nop

    .line 994
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 993
    const-string v1, "mobile_data_always_on"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 995
    return-void
.end method

.method public static blacklist setMobileDataPreferredUids(Landroid/content/Context;Ljava/util/Set;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1261
    .local p1, "uidList":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-static {p1}, Landroid/net/ConnectivitySettingsManager;->getUidStringFromSet(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    .line 1262
    .local v0, "uids":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "mobile_data_preferred_uids"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1263
    return-void
.end method

.method public static blacklist setNetworkAvoidBadWifi(Landroid/content/Context;I)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "value"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1060
    if-nez p1, :cond_5

    .line 1061
    const-string v0, "0"

    .local v0, "setting":Ljava/lang/String;
    goto :goto_f

    .line 1062
    .end local v0    # "setting":Ljava/lang/String;
    :cond_5
    const/4 v0, 0x2

    if-ne p1, v0, :cond_b

    .line 1063
    const-string v0, "1"

    .restart local v0    # "setting":Ljava/lang/String;
    goto :goto_f

    .line 1064
    .end local v0    # "setting":Ljava/lang/String;
    :cond_b
    const/4 v0, 0x1

    if-ne p1, v0, :cond_13

    .line 1065
    const/4 v0, 0x0

    .line 1069
    .restart local v0    # "setting":Ljava/lang/String;
    :goto_f
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->setNetworkLegacyGlobalAvoidBadWifiSetting(Landroid/content/Context;Ljava/lang/String;)V

    .line 1070
    return-void

    .line 1067
    .end local v0    # "setting":Ljava/lang/String;
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid avoid bad wifi setting"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist setNetworkAvoidBadWifi(Landroid/content/Context;II)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I
    .param p2, "value"    # I

    .line 1085
    if-nez p2, :cond_5

    .line 1086
    const-string v0, "0"

    .local v0, "config":Ljava/lang/String;
    goto :goto_f

    .line 1087
    .end local v0    # "config":Ljava/lang/String;
    :cond_5
    const/4 v0, 0x2

    if-ne p2, v0, :cond_b

    .line 1088
    const-string v0, "1"

    .restart local v0    # "config":Ljava/lang/String;
    goto :goto_f

    .line 1089
    .end local v0    # "config":Ljava/lang/String;
    :cond_b
    const/4 v0, 0x1

    if-ne p2, v0, :cond_16

    .line 1090
    const/4 v0, 0x0

    .line 1096
    .restart local v0    # "config":Ljava/lang/String;
    :goto_f
    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->setNetworkAvoidBadWifiSetting(Landroid/content/Context;ILjava/lang/String;)V

    .line 1097
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->setNetworkLegacyGlobalAvoidBadWifiSetting(Landroid/content/Context;Ljava/lang/String;)V

    .line 1098
    return-void

    .line 1092
    .end local v0    # "config":Ljava/lang/String;
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid avoid bad wifi setting"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist setNetworkMeteredMultipathPreference(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "preference"    # Ljava/lang/String;

    .line 1205
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2a

    .line 1206
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2a

    .line 1207
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_22

    goto :goto_2a

    .line 1208
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid private dns mode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1210
    :cond_2a
    :goto_2a
    nop

    .line 1211
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1210
    const-string v1, "network_metered_multipath_preference"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1212
    return-void
.end method

.method public static blacklist setNetworkSwitchNotificationMaximumDailyCount(Landroid/content/Context;I)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "count"    # I

    .line 676
    if-ltz p1, :cond_d

    .line 679
    nop

    .line 680
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 679
    const-string v1, "network_switch_notification_daily_limit"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 681
    return-void

    .line 677
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Count must be more than 0."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist setNetworkSwitchNotificationRateDuration(Landroid/content/Context;Ljava/time/Duration;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "duration"    # Ljava/time/Duration;

    .line 707
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    long-to-int v0, v0

    .line 708
    .local v0, "time":I
    if-ltz v0, :cond_11

    .line 711
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "network_switch_notification_rate_limit_millis"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 713
    return-void

    .line 709
    :cond_11
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid duration."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist setPrivateDnsDefaultMode(Landroid/content/Context;I)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mode"    # I

    .line 928
    const/4 v0, 0x1

    if-eq p1, v0, :cond_12

    const/4 v0, 0x2

    if-eq p1, v0, :cond_12

    const/4 v0, 0x3

    if-ne p1, v0, :cond_a

    goto :goto_12

    .line 931
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid private dns mode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 933
    :cond_12
    :goto_12
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 934
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getPrivateDnsModeAsString(I)Ljava/lang/String;

    move-result-object v1

    .line 933
    const-string v2, "private_dns_default_mode"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 935
    return-void
.end method

.method public static blacklist setPrivateDnsHostname(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "specifier"    # Ljava/lang/String;

    .line 904
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->setPrivateDnsHostname(Landroid/content/Context;Ljava/lang/String;)V

    .line 905
    return-void
.end method

.method public static blacklist setPrivateDnsMode(Landroid/content/Context;I)V
    .registers 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "mode"    # I

    .line 883
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->setPrivateDnsMode(Landroid/content/Context;I)V

    .line 884
    return-void
.end method

.method public static blacklist setUidsAllowedOnRestrictedNetworks(Landroid/content/Context;Ljava/util/Set;)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1303
    .local p1, "uidList":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-static {}, Landroid/net/ConnectivitySettingsManager;->isCallingFromSystem()Z

    move-result v0

    .line 1304
    .local v0, "calledFromSystem":Z
    if-nez v0, :cond_1c

    .line 1306
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 1309
    const-string v1, "android.permission.NETWORK_SETTINGS"

    const-string v2, "Requires NETWORK_SETTINGS permission"

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1c

    .line 1307
    :cond_14
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Only system can set this setting."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1312
    :cond_1c
    :goto_1c
    invoke-static {p1}, Landroid/net/ConnectivitySettingsManager;->getUidStringFromSet(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v1

    .line 1313
    .local v1, "uids":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "uids_allowed_on_restricted_networks"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1315
    return-void
.end method

.method public static blacklist setWifiAlwaysRequested(Landroid/content/Context;Z)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enable"    # Z

    .line 1021
    nop

    .line 1022
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1021
    const-string v1, "wifi_always_requested"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1023
    return-void
.end method

.method public static blacklist setWifiDataActivityTimeout(Landroid/content/Context;Ljava/time/Duration;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "timeout"    # Ljava/time/Duration;

    .line 554
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 555
    invoke-virtual {p1}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v1

    long-to-int v1, v1

    .line 554
    const-string v2, "data_activity_timeout_wifi"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 556
    return-void
.end method

.method public static blacklist shouldShowAvoidBadWifiToggle(Landroid/content/Context;I)Z
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I

    .line 1145
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getNetworkAvoidBadWifiSetting(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 1148
    .local v0, "setting":Ljava/lang/String;
    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 1151
    :cond_8
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/ConnectivitySettingsUtils;->getNetworkLegacyGlobalAvoidBadWifiSetting(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 1152
    .local v2, "legacySetting":Ljava/lang/String;
    if-eqz v2, :cond_f

    return v1

    .line 1155
    :cond_f
    const-class v3, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/CarrierConfigManager;

    .line 1156
    .local v3, "ccm":Landroid/telephony/CarrierConfigManager;
    const/4 v4, 0x0

    if-nez v3, :cond_1b

    return v4

    .line 1158
    :cond_1b
    const-string v5, "avoid_bad_wifi_bool"

    const-string v6, "show_avoid_bad_wifi_bool"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, p1, v7}, Landroid/net/ConnectivitySettingsManager;->getConfigForSubId(Landroid/telephony/CarrierConfigManager;I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v7

    .line 1165
    .local v7, "config":Landroid/os/PersistableBundle;
    invoke-virtual {v7, v5, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_2e

    .line 1171
    return v1

    .line 1174
    :cond_2e
    invoke-virtual {v7, v6, v4}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    return v1
.end method
