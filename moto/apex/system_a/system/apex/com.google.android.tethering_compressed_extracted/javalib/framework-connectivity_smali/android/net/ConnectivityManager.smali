.class public Landroid/net/ConnectivityManager;
.super Ljava/lang/Object;
.source "ConnectivityManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/ConnectivityManager$LegacyRequest;,
        Landroid/net/ConnectivityManager$NetworkCallback;,
        Landroid/net/ConnectivityManager$CallbackHandler;,
        Landroid/net/ConnectivityManager$PacketKeepalive;,
        Landroid/net/ConnectivityManager$PacketKeepaliveCallback;,
        Landroid/net/ConnectivityManager$OnNetworkActiveListener;,
        Landroid/net/ConnectivityManager$OnStartTetheringCallback;,
        Landroid/net/ConnectivityManager$OnTetheringEventCallback;,
        Landroid/net/ConnectivityManager$OnTetheringEntitlementResultListener;,
        Landroid/net/ConnectivityManager$TooManyRequestsException;,
        Landroid/net/ConnectivityManager$NetworkCallbackMethodsHolder;,
        Landroid/net/ConnectivityManager$NetworkCallbackMethod;,
        Landroid/net/ConnectivityManager$RestrictBackgroundStatus;,
        Landroid/net/ConnectivityManager$MultipathPreference;,
        Landroid/net/ConnectivityManager$Errors;,
        Landroid/net/ConnectivityManager$EntitlementResultCode;,
        Landroid/net/ConnectivityManager$ProfileNetworkPreferencePolicy;,
        Landroid/net/ConnectivityManager$MockHelpers;,
        Landroid/net/ConnectivityManager$ConnectivityManagerFeature;,
        Landroid/net/ConnectivityManager$FirewallRule;,
        Landroid/net/ConnectivityManager$FirewallChain;,
        Landroid/net/ConnectivityManager$BlockedReason;,
        Landroid/net/ConnectivityManager$LegacyNetworkType;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_BACKGROUND_DATA_SETTING_CHANGED:Ljava/lang/String; = "android.net.conn.BACKGROUND_DATA_SETTING_CHANGED"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist ACTION_CAPTIVE_PORTAL_SIGN_IN:Ljava/lang/String; = "android.net.conn.CAPTIVE_PORTAL"

.field public static final greylist-max-o ACTION_CAPTIVE_PORTAL_TEST_COMPLETED:Ljava/lang/String; = "android.net.conn.CAPTIVE_PORTAL_TEST_COMPLETED"

.field public static final blacklist ACTION_CLEAR_DNS_CACHE:Ljava/lang/String; = "android.net.action.CLEAR_DNS_CACHE"
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final greylist-max-o ACTION_DATA_ACTIVITY_CHANGE:Ljava/lang/String; = "android.net.conn.DATA_ACTIVITY_CHANGE"

.field public static final greylist-max-o ACTION_PROMPT_LOST_VALIDATION:Ljava/lang/String; = "android.net.action.PROMPT_LOST_VALIDATION"
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist ACTION_PROMPT_PARTIAL_CONNECTIVITY:Ljava/lang/String; = "android.net.action.PROMPT_PARTIAL_CONNECTIVITY"
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final greylist-max-o ACTION_PROMPT_UNVALIDATED:Ljava/lang/String; = "android.net.action.PROMPT_UNVALIDATED"
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final whitelist ACTION_RESTRICT_BACKGROUND_CHANGED:Ljava/lang/String; = "android.net.conn.RESTRICT_BACKGROUND_CHANGED"

.field public static final greylist-max-r ACTION_TETHER_STATE_CHANGED:Ljava/lang/String; = "android.net.conn.TETHER_STATE_CHANGED"

.field private static final greylist-max-o ALREADY_UNREGISTERED:Landroid/net/NetworkRequest;

.field public static final blacklist BLOCKED_METERED_REASON_ADMIN_DISABLED:I = 0x40000
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_METERED_REASON_DATA_SAVER:I = 0x10000
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_METERED_REASON_MASK:I = -0x10000
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_METERED_REASON_USER_RESTRICTED:I = 0x20000
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_APP_BACKGROUND:I = 0x40
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_APP_STANDBY:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_BATTERY_SAVER:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_DOZE:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_LOCKDOWN_VPN:I = 0x10
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_LOW_POWER_STANDBY:I = 0x20
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_NETWORK_RESTRICTED:I = 0x100
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_NONE:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_OEM_DENY:I = 0x80
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist BLOCKED_REASON_RESTRICTED_MODE:I = 0x8
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final greylist-max-o CALLBACK_AVAILABLE:I = 0x2

.field public static final blacklist CALLBACK_BLK_CHANGED:I = 0xb

.field public static final greylist-max-o CALLBACK_CAP_CHANGED:I = 0x6

.field public static final greylist-max-o CALLBACK_IP_CHANGED:I = 0x7

.field public static final blacklist CALLBACK_LOCAL_NETWORK_INFO_CHANGED:I = 0xc

.field public static final greylist-max-o CALLBACK_LOSING:I = 0x3

.field public static final greylist-max-o CALLBACK_LOST:I = 0x4

.field public static final greylist-max-o CALLBACK_PRECHECK:I = 0x1

.field public static final blacklist CALLBACK_RESERVED:I = 0xd

.field public static final greylist-max-o CALLBACK_RESUMED:I = 0xa

.field public static final greylist-max-o CALLBACK_SUSPENDED:I = 0x9

.field private static final blacklist CALLBACK_TRANSITIVE_CALLS_ONLY:I = 0x0

.field public static final greylist-max-o CALLBACK_UNAVAIL:I = 0x5

.field public static final whitelist CONNECTIVITY_ACTION:Ljava/lang/String; = "android.net.conn.CONNECTIVITY_CHANGE"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final blacklist DEBUG:Z

.field public static final whitelist DEFAULT_NETWORK_PREFERENCE:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final blacklist DEPRECATED_PHONE_CONSTANT_APN_ALREADY_ACTIVE:I = 0x0

.field private static final blacklist DEPRECATED_PHONE_CONSTANT_APN_REQUEST_FAILED:I = 0x3

.field private static final blacklist DEPRECATED_PHONE_CONSTANT_APN_REQUEST_STARTED:I = 0x1

.field private static final greylist-max-o EXPIRE_LEGACY_REQUEST:I = 0x8

.field public static final greylist-max-o EXTRA_ACTIVE_LOCAL_ONLY:Ljava/lang/String; = "android.net.extra.ACTIVE_LOCAL_ONLY"

.field public static final greylist-max-r EXTRA_ACTIVE_TETHER:Ljava/lang/String; = "tetherArray"

.field public static final greylist-max-o EXTRA_ADD_TETHER_TYPE:Ljava/lang/String; = "extraAddTetherType"

.field public static final greylist-max-r EXTRA_AVAILABLE_TETHER:Ljava/lang/String; = "availableArray"

.field public static final whitelist EXTRA_CAPTIVE_PORTAL:Ljava/lang/String; = "android.net.extra.CAPTIVE_PORTAL"

.field public static final whitelist EXTRA_CAPTIVE_PORTAL_PROBE_SPEC:Ljava/lang/String; = "android.net.extra.CAPTIVE_PORTAL_PROBE_SPEC"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_CAPTIVE_PORTAL_URL:Ljava/lang/String; = "android.net.extra.CAPTIVE_PORTAL_URL"

.field public static final whitelist EXTRA_CAPTIVE_PORTAL_USER_AGENT:Ljava/lang/String; = "android.net.extra.CAPTIVE_PORTAL_USER_AGENT"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final greylist-max-o EXTRA_DEVICE_TYPE:Ljava/lang/String; = "deviceType"

.field public static final greylist-max-r EXTRA_ERRORED_TETHER:Ljava/lang/String; = "erroredArray"

.field public static final whitelist EXTRA_EXTRA_INFO:Ljava/lang/String; = "extraInfo"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o EXTRA_INET_CONDITION:Ljava/lang/String; = "inetCondition"

.field public static final greylist-max-o EXTRA_IS_ACTIVE:Ljava/lang/String; = "isActive"

.field public static final greylist-max-o EXTRA_IS_CAPTIVE_PORTAL:Ljava/lang/String; = "captivePortal"

.field public static final whitelist EXTRA_IS_FAILOVER:Ljava/lang/String; = "isFailover"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_NETWORK:Ljava/lang/String; = "android.net.extra.NETWORK"

.field public static final whitelist EXTRA_NETWORK_INFO:Ljava/lang/String; = "networkInfo"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_NETWORK_REQUEST:Ljava/lang/String; = "android.net.extra.NETWORK_REQUEST"

.field public static final whitelist EXTRA_NETWORK_TYPE:Ljava/lang/String; = "networkType"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_NO_CONNECTIVITY:Ljava/lang/String; = "noConnectivity"

.field public static final whitelist EXTRA_OTHER_NETWORK_INFO:Ljava/lang/String; = "otherNetwork"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o EXTRA_PROVISION_CALLBACK:Ljava/lang/String; = "extraProvisionCallback"

.field public static final greylist-max-o EXTRA_REALTIME_NS:Ljava/lang/String; = "tsNanos"

.field public static final whitelist EXTRA_REASON:Ljava/lang/String; = "reason"

.field public static final greylist-max-o EXTRA_REM_TETHER_TYPE:Ljava/lang/String; = "extraRemTetherType"

.field public static final greylist-max-o EXTRA_RUN_PROVISION:Ljava/lang/String; = "extraRunProvision"

.field public static final greylist-max-o EXTRA_SET_ALARM:Ljava/lang/String; = "extraSetAlarm"

.field public static final blacklist FEATURE_OTT_NETWORK_SLICING:J = 0x4L

.field public static final blacklist FEATURE_QUEUE_NETWORK_AGENT_EVENTS_IN_SYSTEM_SERVER:J = 0x2L

.field public static final blacklist FEATURE_USE_DECLARED_METHODS_FOR_CALLBACKS:J = 0x1L

.field public static final blacklist FIREWALL_CHAIN_BACKGROUND:I = 0x6
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_DOZABLE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_LOW_POWER_STANDBY:I = 0x5
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_METERED_ALLOW:I = 0xa
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_METERED_DENY_ADMIN:I = 0xc
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_METERED_DENY_USER:I = 0xb
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_OEM_DENY_1:I = 0x7
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_OEM_DENY_2:I = 0x8
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_OEM_DENY_3:I = 0x9
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_POWERSAVE:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_RESTRICTED:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_CHAIN_STANDBY:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_RULE_ALLOW:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_RULE_DEFAULT:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist FIREWALL_RULE_DENY:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final greylist INET_CONDITION_ACTION:Ljava/lang/String; = "android.net.conn.INET_CONDITION_ACTION"

.field public static final greylist-max-o MAX_NETWORK_TYPE:I = 0x12

.field public static final greylist-max-o MAX_RADIO_TYPE:I = 0x12

.field private static final greylist-max-o MIN_NETWORK_TYPE:I = 0x0

.field public static final whitelist MULTIPATH_PREFERENCE_HANDOVER:I = 0x1

.field public static final whitelist MULTIPATH_PREFERENCE_PERFORMANCE:I = 0x4

.field public static final whitelist MULTIPATH_PREFERENCE_RELIABILITY:I = 0x2

.field public static final greylist-max-o MULTIPATH_PREFERENCE_UNMETERED:I = 0x7

.field public static final greylist-max-o NETID_UNSET:I = 0x0

.field public static final blacklist PROFILE_NETWORK_PREFERENCE_DEFAULT:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist PROFILE_NETWORK_PREFERENCE_ENTERPRISE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist PROFILE_NETWORK_PREFERENCE_ENTERPRISE_BLOCKING:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist PROFILE_NETWORK_PREFERENCE_ENTERPRISE_NO_FALLBACK:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final greylist-max-o REQUEST_ID_UNSET:I = 0x0

.field public static final whitelist RESTRICT_BACKGROUND_STATUS_DISABLED:I = 0x1

.field public static final whitelist RESTRICT_BACKGROUND_STATUS_ENABLED:I = 0x3

.field public static final whitelist RESTRICT_BACKGROUND_STATUS_WHITELISTED:I = 0x2

.field private static final greylist-max-o TAG:Ljava/lang/String; = "ConnectivityManager"

.field public static final whitelist TETHERING_BLUETOOTH:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final greylist-max-o TETHERING_INVALID:I = -0x1

.field public static final whitelist TETHERING_USB:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TETHERING_WIFI:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist TETHERING_WIFI_P2P:I = 0x3

.field public static final blacklist TETHER_ERROR_DHCPSERVER_ERROR:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_DISABLE_NAT_ERROR:I = 0x9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_ENABLE_NAT_ERROR:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TETHER_ERROR_ENTITLEMENT_UNKONWN:I = 0xd
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_IFACE_CFG_ERROR:I = 0xa
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_MASTER_ERROR:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TETHER_ERROR_NO_ERROR:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TETHER_ERROR_PROVISION_FAILED:I = 0xb
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_SERVICE_UNAVAIL:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_TETHER_IFACE_ERROR:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_UNAVAIL_IFACE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_UNKNOWN_IFACE:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_UNSUPPORTED:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o TETHER_ERROR_UNTETHER_IFACE_ERROR:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final blacklist TUN_INTF_NETID_RANGE:I = 0x400

.field private static final blacklist TUN_INTF_NETID_START:I = 0xfc00

.field public static final whitelist TYPE_BLUETOOTH:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_DUMMY:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_ETHERNET:I = 0x9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_MOBILE:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-p TYPE_MOBILE_CBS:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_MOBILE_DUN:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-p TYPE_MOBILE_EMERGENCY:I = 0xf
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-p TYPE_MOBILE_FOTA:I = 0xa
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_MOBILE_HIPRI:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist TYPE_MOBILE_IA:I = 0xe
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist TYPE_MOBILE_IMS:I = 0xb
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_MOBILE_MMS:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_MOBILE_SUPL:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_NONE:I = -0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TYPE_PROXY:I = 0x10
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final blacklist TYPE_TEST:I = 0x12
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_VPN:I = 0x11
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_WIFI:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_WIFI_P2P:I = 0xd
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist TYPE_WIMAX:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static greylist-max-o sCallbackHandler:Landroid/net/ConnectivityManager$CallbackHandler;

.field private static final greylist-max-o sCallbacks:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/net/NetworkRequest;",
            "Landroid/net/ConnectivityManager$NetworkCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static greylist-max-o sInstance:Landroid/net/ConnectivityManager;

.field private static final greylist-max-r sLegacyRequests:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/net/NetworkCapabilities;",
            "Landroid/net/ConnectivityManager$LegacyRequest;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o sLegacyTypeToCapability:Landroid/util/SparseIntArray;

.field private static final greylist-max-o sLegacyTypeToTransport:Landroid/util/SparseIntArray;

.field private static final blacklist sMethodFlagsCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/ConnectivityManager$NetworkCallback;",
            ">;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final greylist-max-o mContext:Landroid/content/Context;

.field private blacklist mEnabledConnectivityManagerFeatures:Ljava/lang/Long;

.field private final blacklist mEnabledConnectivityManagerFeaturesLock:Ljava/lang/Object;

.field private final greylist-max-o mNetworkActivityListeners:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/net/ConnectivityManager$OnNetworkActiveListener;",
            "Landroid/net/connectivity/android/net/INetworkActivityListener;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mQosCallbackConnections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/connectivity/android/net/QosCallbackConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final greylist-max-p mService:Landroid/net/IConnectivityManager;

.field private final blacklist mTetheringEventCallbacks:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/net/ConnectivityManager$OnTetheringEventCallback;",
            "Landroid/net/TetheringManager$TetheringEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mTetheringManager:Landroid/net/TetheringManager;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmService(Landroid/net/ConnectivityManager;)Landroid/net/IConnectivityManager;
    .registers 1

    iget-object p0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mexpireRequest(Landroid/net/ConnectivityManager;Landroid/net/NetworkCapabilities;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/ConnectivityManager;->expireRequest(Landroid/net/NetworkCapabilities;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetALREADY_UNREGISTERED()Landroid/net/NetworkRequest;
    .registers 1

    sget-object v0, Landroid/net/ConnectivityManager;->ALREADY_UNREGISTERED:Landroid/net/NetworkRequest;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsCallbacks()Ljava/util/HashMap;
    .registers 1

    sget-object v0, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsInstance()Landroid/net/ConnectivityManager;
    .registers 1

    sget-object v0, Landroid/net/ConnectivityManager;->sInstance:Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 12

    .line 128
    const-string v0, "ConnectivityManager"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/ConnectivityManager;->DEBUG:Z

    .line 825
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 826
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    sput-object v0, Landroid/net/ConnectivityManager;->ALREADY_UNREGISTERED:Landroid/net/NetworkRequest;

    .line 1239
    new-instance v0, Landroid/util/LruCache;

    const/16 v2, 0x64

    invoke-direct {v0, v2}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Landroid/net/ConnectivityManager;->sMethodFlagsCache:Landroid/util/LruCache;

    .line 2271
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    .line 2341
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    .line 2343
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2344
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/16 v3, 0xc

    invoke-virtual {v0, v3, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2345
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/4 v4, 0x4

    invoke-virtual {v0, v4, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2346
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/16 v5, 0xa

    invoke-virtual {v0, v5, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2347
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/4 v6, 0x5

    invoke-virtual {v0, v6, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2348
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/16 v7, 0xb

    invoke-virtual {v0, v7, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2349
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/4 v8, 0x2

    invoke-virtual {v0, v8, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2350
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2351
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/4 v9, 0x1

    invoke-virtual {v0, v9, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 2352
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/16 v10, 0xd

    invoke-virtual {v0, v10, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 2353
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/4 v11, 0x7

    invoke-virtual {v0, v11, v8}, Landroid/util/SparseIntArray;->put(II)V

    .line 2354
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/16 v11, 0x9

    invoke-virtual {v0, v11, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 2357
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    .line 2359
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v3, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 2360
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v4, v8}, Landroid/util/SparseIntArray;->put(II)V

    .line 2361
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v5, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 2362
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v7, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 2363
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v8, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2364
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v1, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 2365
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    const/4 v1, 0x6

    invoke-virtual {v0, v10, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 4734
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    return-void
.end method

.method public constructor greylist-max-o <init>(Landroid/content/Context;Landroid/net/IConnectivityManager;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/IConnectivityManager;

    .line 2937
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroid/net/ConnectivityManager;-><init>(Landroid/content/Context;Landroid/net/IConnectivityManager;Z)V

    .line 2938
    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;Landroid/net/IConnectivityManager;Z)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/IConnectivityManager;
    .param p3, "newStatic"    # Z

    .line 2940
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1242
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/ConnectivityManager;->mEnabledConnectivityManagerFeaturesLock:Ljava/lang/Object;

    .line 1246
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/ConnectivityManager;->mEnabledConnectivityManagerFeatures:Ljava/lang/Long;

    .line 2862
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/ConnectivityManager;->mNetworkActivityListeners:Landroid/util/ArrayMap;

    .line 3292
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/ConnectivityManager;->mTetheringEventCallbacks:Landroid/util/ArrayMap;

    .line 6171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/ConnectivityManager;->mQosCallbackConnections:Ljava/util/List;

    .line 2941
    const-string v0, "missing context"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iput-object v0, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 2942
    const-string v0, "missing IConnectivityManager"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/IConnectivityManager;

    iput-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    .line 2945
    sget-object v0, Landroid/net/ConnectivityManager;->sInstance:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_4f

    if-eqz p3, :cond_4f

    .line 2946
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2952
    .local v0, "appContext":Landroid/content/Context;
    new-instance v1, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_48

    move-object v2, v0

    goto :goto_49

    :cond_48
    move-object v2, p1

    :goto_49
    const/4 v3, 0x0

    invoke-direct {v1, v2, p2, v3}, Landroid/net/ConnectivityManager;-><init>(Landroid/content/Context;Landroid/net/IConnectivityManager;Z)V

    sput-object v1, Landroid/net/ConnectivityManager;->sInstance:Landroid/net/ConnectivityManager;

    .line 2955
    .end local v0    # "appContext":Landroid/content/Context;
    :cond_4f
    return-void
.end method

.method private static blacklist checkAndNoteWriteSettingsOperation(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Z)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uid"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "callingAttributionTag"    # Ljava/lang/String;
    .param p4, "throwException"    # Z

    .line 2983
    invoke-static {p0, p1, p2, p3, p4}, Landroid/provider/Settings;->checkAndNoteWriteSettingsOperation(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static greylist-max-o checkCallbackNotNull(Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 2
    .param p0, "callback"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 5262
    const-string v0, "null NetworkCallback"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5263
    return-void
.end method

.method private greylist-max-o checkLegacyRoutingApiAccess()V
    .registers 2

    .line 5988
    const/16 v0, 0x17

    invoke-direct {p0, v0}, Landroid/net/ConnectivityManager;->unsupportedStartingFrom(I)V

    .line 5989
    return-void
.end method

.method private static greylist-max-o checkPendingIntentNotNull(Landroid/app/PendingIntent;)V
    .registers 2
    .param p0, "intent"    # Landroid/app/PendingIntent;

    .line 5258
    const-string v0, "PendingIntent cannot be null."

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5259
    return-void
.end method

.method private static greylist-max-o checkTimeout(I)V
    .registers 3
    .param p0, "timeoutMs"    # I

    .line 5266
    if-lez p0, :cond_3

    .line 5269
    return-void

    .line 5267
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "timeoutMs must be strictly positive."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static greylist-max-o convertServiceException(Landroid/os/ServiceSpecificException;)Ljava/lang/RuntimeException;
    .registers 3
    .param p0, "e"    # Landroid/os/ServiceSpecificException;

    .line 4497
    iget v0, p0, Landroid/os/ServiceSpecificException;->errorCode:I

    packed-switch v0, :pswitch_data_2c

    .line 4501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown service error code "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/os/ServiceSpecificException;->errorCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConnectivityManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4502
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    return-object v0

    .line 4499
    :pswitch_25
    new-instance v0, Landroid/net/ConnectivityManager$TooManyRequestsException;

    invoke-direct {v0}, Landroid/net/ConnectivityManager$TooManyRequestsException;-><init>()V

    return-object v0

    nop

    :pswitch_data_2c
    .packed-switch 0x1
        :pswitch_25
    .end packed-switch
.end method

.method private blacklist createInvalidFd()Landroid/os/ParcelFileDescriptor;
    .registers 3

    .line 2592
    const/4 v0, -0x1

    .line 2593
    .local v0, "invalidFd":I
    const/4 v1, -0x1

    invoke-static {v1}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    return-object v1
.end method

.method private greylist-max-o expireRequest(Landroid/net/NetworkCapabilities;I)V
    .registers 7
    .param p1, "netCap"    # Landroid/net/NetworkCapabilities;
    .param p2, "sequenceNum"    # I

    .line 2289
    const/4 v0, -0x1

    .line 2290
    .local v0, "ourSeqNum":I
    sget-object v1, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    monitor-enter v1

    .line 2291
    :try_start_4
    sget-object v2, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager$LegacyRequest;

    .line 2292
    .local v2, "l":Landroid/net/ConnectivityManager$LegacyRequest;
    if-nez v2, :cond_10

    monitor-exit v1

    return-void

    .line 2293
    :cond_10
    iget v3, v2, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    move v0, v3

    .line 2294
    iget v3, v2, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    if-ne v3, p2, :cond_1a

    invoke-direct {p0, p1}, Landroid/net/ConnectivityManager;->removeRequestForFeature(Landroid/net/NetworkCapabilities;)Z

    .line 2295
    .end local v2    # "l":Landroid/net/ConnectivityManager$LegacyRequest;
    :cond_1a
    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_3e

    .line 2296
    const-string v1, "ConnectivityManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expireRequest with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2297
    return-void

    .line 2295
    :catchall_3e
    move-exception v2

    :try_start_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw v2
.end method

.method private greylist-max-o findRequestForFeature(Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest;
    .registers 5
    .param p1, "netCap"    # Landroid/net/NetworkCapabilities;

    .line 2275
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    monitor-enter v0

    .line 2276
    :try_start_3
    sget-object v1, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager$LegacyRequest;

    .line 2277
    .local v1, "l":Landroid/net/ConnectivityManager$LegacyRequest;
    if-eqz v1, :cond_11

    iget-object v2, v1, Landroid/net/ConnectivityManager$LegacyRequest;->networkRequest:Landroid/net/NetworkRequest;

    monitor-exit v0

    return-object v2

    .line 2278
    .end local v1    # "l":Landroid/net/ConnectivityManager$LegacyRequest;
    :cond_11
    monitor-exit v0

    .line 2279
    const/4 v0, 0x0

    return-object v0

    .line 2278
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public static greylist from(Landroid/content/Context;)Landroid/net/ConnectivityManager;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 2960
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method private static blacklist getCallbackIdsCallingThisMethod(Ljava/lang/reflect/Method;)I
    .registers 8
    .param p0, "method"    # Ljava/lang/reflect/Method;

    .line 4868
    sget-object v0, Landroid/net/ConnectivityManager$NetworkCallbackMethodsHolder;->NETWORK_CB_METHODS:[Landroid/net/ConnectivityManager$NetworkCallbackMethod;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_28

    aget-object v4, v0, v3

    .line 4869
    .local v4, "baseMethod":Landroid/net/ConnectivityManager$NetworkCallbackMethod;
    iget-object v5, v4, Landroid/net/ConnectivityManager$NetworkCallbackMethod;->mName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16

    .line 4870
    goto :goto_25

    .line 4872
    :cond_16
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 4884
    .local v5, "methodParams":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    iget-object v6, v4, Landroid/net/ConnectivityManager$NetworkCallbackMethod;->mParameterTypes:[Ljava/lang/Class;

    invoke-static {v6, v5}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_25

    .line 4885
    iget v0, v4, Landroid/net/ConnectivityManager$NetworkCallbackMethod;->mCallbacksCallingThisMethod:I

    return v0

    .line 4868
    .end local v4    # "baseMethod":Landroid/net/ConnectivityManager$NetworkCallbackMethod;
    .end local v5    # "methodParams":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_25
    :goto_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 4888
    :cond_28
    return v2
.end method

.method public static greylist-max-o getCallbackName(I)Ljava/lang/String;
    .registers 2
    .param p0, "whichCallback"    # I

    .line 4538
    packed-switch p0, :pswitch_data_32

    .line 4554
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 4552
    :pswitch_8
    const-string v0, "CALLBACK_RESERVED"

    return-object v0

    .line 4551
    :pswitch_b
    const-string v0, "CALLBACK_LOCAL_NETWORK_INFO_CHANGED"

    return-object v0

    .line 4550
    :pswitch_e
    const-string v0, "CALLBACK_BLK_CHANGED"

    return-object v0

    .line 4549
    :pswitch_11
    const-string v0, "CALLBACK_RESUMED"

    return-object v0

    .line 4548
    :pswitch_14
    const-string v0, "CALLBACK_SUSPENDED"

    return-object v0

    .line 4547
    :pswitch_17
    const-string v0, "EXPIRE_LEGACY_REQUEST"

    return-object v0

    .line 4546
    :pswitch_1a
    const-string v0, "CALLBACK_IP_CHANGED"

    return-object v0

    .line 4545
    :pswitch_1d
    const-string v0, "CALLBACK_CAP_CHANGED"

    return-object v0

    .line 4544
    :pswitch_20
    const-string v0, "CALLBACK_UNAVAIL"

    return-object v0

    .line 4543
    :pswitch_23
    const-string v0, "CALLBACK_LOST"

    return-object v0

    .line 4542
    :pswitch_26
    const-string v0, "CALLBACK_LOSING"

    return-object v0

    .line 4541
    :pswitch_29
    const-string v0, "CALLBACK_AVAILABLE"

    return-object v0

    .line 4540
    :pswitch_2c
    const-string v0, "CALLBACK_PRECHECK"

    return-object v0

    .line 4539
    :pswitch_2f
    const-string v0, "CALLBACK_TRANSITIVE_CALLS_ONLY"

    return-object v0

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private static blacklist getDeclaredMethodsFlag(Ljava/lang/Class;)I
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/net/ConnectivityManager$NetworkCallback;",
            ">;)I"
        }
    .end annotation

    .line 4816
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/net/ConnectivityManager$NetworkCallback;>;"
    sget-object v0, Landroid/net/ConnectivityManager;->sMethodFlagsCache:Landroid/util/LruCache;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 4819
    .local v0, "cachedFlags":Ljava/lang/Integer;
    if-eqz v0, :cond_f

    .line 4820
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    .line 4823
    :cond_f
    const/4 v1, 0x0

    .line 4826
    .local v1, "flag":I
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v3, :cond_30

    aget-object v5, v2, v4

    .line 4827
    .local v5, "classMethod":Ljava/lang/reflect/Method;
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v6

    .line 4828
    .local v6, "declaringClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v7, Landroid/net/ConnectivityManager$NetworkCallback;

    if-ne v6, v7, :cond_23

    .line 4830
    goto :goto_2d

    .line 4832
    :cond_23
    const-class v7, Ljava/lang/Object;

    if-ne v6, v7, :cond_28

    .line 4834
    goto :goto_2d

    .line 4836
    :cond_28
    invoke-static {v5}, Landroid/net/ConnectivityManager;->getCallbackIdsCallingThisMethod(Ljava/lang/reflect/Method;)I

    move-result v7

    or-int/2addr v1, v7

    .line 4826
    .end local v5    # "classMethod":Ljava/lang/reflect/Method;
    .end local v6    # "declaringClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2d
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 4839
    :cond_30
    if-nez v1, :cond_33

    .line 4855
    const/4 v1, -0x1

    .line 4857
    :cond_33
    sget-object v2, Landroid/net/ConnectivityManager;->sMethodFlagsCache:Landroid/util/LruCache;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4858
    return v1
.end method

.method private greylist-max-o getDefaultHandler()Landroid/net/ConnectivityManager$CallbackHandler;
    .registers 4

    .line 4726
    sget-object v0, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    monitor-enter v0

    .line 4727
    :try_start_3
    sget-object v1, Landroid/net/ConnectivityManager;->sCallbackHandler:Landroid/net/ConnectivityManager$CallbackHandler;

    if-nez v1, :cond_12

    .line 4728
    new-instance v1, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-static {}, Landroid/net/ConnectivityThread;->getInstanceLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Landroid/net/ConnectivityManager;->sCallbackHandler:Landroid/net/ConnectivityManager$CallbackHandler;

    .line 4730
    :cond_12
    sget-object v1, Landroid/net/ConnectivityManager;->sCallbackHandler:Landroid/net/ConnectivityManager$CallbackHandler;

    monitor-exit v0

    return-object v1

    .line 4731
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw v1
.end method

.method private static greylist getInstance()Landroid/net/ConnectivityManager;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3005
    invoke-static {}, Landroid/net/ConnectivityManager;->getInstanceOrNull()Landroid/net/ConnectivityManager;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 3008
    invoke-static {}, Landroid/net/ConnectivityManager;->getInstanceOrNull()Landroid/net/ConnectivityManager;

    move-result-object v0

    return-object v0

    .line 3006
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No ConnectivityManager yet constructed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static greylist-max-o getInstanceOrNull()Landroid/net/ConnectivityManager;
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2994
    sget-object v0, Landroid/net/ConnectivityManager;->sInstance:Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method public static blacklist getIpSecNetIdRange()Landroid/util/Range;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 6519
    new-instance v0, Landroid/util/Range;

    const v1, 0xfc00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0xffff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    return-object v0
.end method

.method public static greylist-max-r getNetworkTypeName(I)Ljava/lang/String;
    .registers 2
    .param p0, "type"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1303
    packed-switch p0, :pswitch_data_44

    .line 1345
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1343
    :pswitch_8
    const-string v0, "TEST"

    return-object v0

    .line 1341
    :pswitch_b
    const-string v0, "VPN"

    return-object v0

    .line 1339
    :pswitch_e
    const-string v0, "PROXY"

    return-object v0

    .line 1337
    :pswitch_11
    const-string v0, "MOBILE_EMERGENCY"

    return-object v0

    .line 1335
    :pswitch_14
    const-string v0, "MOBILE_IA"

    return-object v0

    .line 1333
    :pswitch_17
    const-string v0, "WIFI_P2P"

    return-object v0

    .line 1331
    :pswitch_1a
    const-string v0, "MOBILE_CBS"

    return-object v0

    .line 1329
    :pswitch_1d
    const-string v0, "MOBILE_IMS"

    return-object v0

    .line 1327
    :pswitch_20
    const-string v0, "MOBILE_FOTA"

    return-object v0

    .line 1325
    :pswitch_23
    const-string v0, "ETHERNET"

    return-object v0

    .line 1323
    :pswitch_26
    const-string v0, "DUMMY"

    return-object v0

    .line 1321
    :pswitch_29
    const-string v0, "BLUETOOTH"

    return-object v0

    .line 1319
    :pswitch_2c
    const-string v0, "WIMAX"

    return-object v0

    .line 1317
    :pswitch_2f
    const-string v0, "MOBILE_HIPRI"

    return-object v0

    .line 1315
    :pswitch_32
    const-string v0, "MOBILE_DUN"

    return-object v0

    .line 1313
    :pswitch_35
    const-string v0, "MOBILE_SUPL"

    return-object v0

    .line 1311
    :pswitch_38
    const-string v0, "MOBILE_MMS"

    return-object v0

    .line 1309
    :pswitch_3b
    const-string v0, "WIFI"

    return-object v0

    .line 1307
    :pswitch_3e
    const-string v0, "MOBILE"

    return-object v0

    .line 1305
    :pswitch_41
    const-string v0, "NONE"

    return-object v0

    :pswitch_data_44
    .packed-switch -0x1
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method public static whitelist getProcessDefaultNetwork()Landroid/net/Network;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5962
    invoke-static {}, Landroid/net/NetworkUtils;->getBoundNetworkForProcess()I

    move-result v0

    .line 5963
    .local v0, "netId":I
    if-nez v0, :cond_8

    const/4 v1, 0x0

    return-object v1

    .line 5964
    :cond_8
    new-instance v1, Landroid/net/Network;

    invoke-direct {v1, v0}, Landroid/net/Network;-><init>(I)V

    return-object v1
.end method

.method private blacklist getQosCallbackConnection(Landroid/net/QosCallback;)Landroid/net/connectivity/android/net/QosCallbackConnection;
    .registers 5
    .param p1, "callback"    # Landroid/net/QosCallback;

    .line 6276
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mQosCallbackConnections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/QosCallbackConnection;

    .line 6278
    .local v1, "connection":Landroid/net/connectivity/android/net/QosCallbackConnection;
    invoke-virtual {v1}, Landroid/net/connectivity/android/net/QosCallbackConnection;->getCallback()Landroid/net/QosCallback;

    move-result-object v2

    if-ne v2, p1, :cond_19

    .line 6279
    return-object v1

    .line 6281
    .end local v1    # "connection":Landroid/net/connectivity/android/net/QosCallbackConnection;
    :cond_19
    goto :goto_6

    .line 6282
    :cond_1a
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist getTetheringManager()Landroid/net/TetheringManager;
    .registers 4

    .line 1271
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mTetheringEventCallbacks:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 1272
    :try_start_3
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mTetheringManager:Landroid/net/TetheringManager;

    if-nez v1, :cond_13

    .line 1273
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    const-class v2, Landroid/net/TetheringManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/TetheringManager;

    iput-object v1, p0, Landroid/net/ConnectivityManager;->mTetheringManager:Landroid/net/TetheringManager;

    .line 1275
    :cond_13
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mTetheringManager:Landroid/net/TetheringManager;

    monitor-exit v0

    return-object v1

    .line 1276
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method private static blacklist getUidRangeArray(Ljava/util/Collection;)[Landroid/net/UidRange;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;)[",
            "Landroid/net/UidRange;"
        }
    .end annotation

    .line 1579
    .local p0, "ranges":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/util/Range<Ljava/lang/Integer;>;>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1580
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Landroid/net/UidRange;

    .line 1581
    .local v0, "rangesArray":[Landroid/net/UidRange;
    const/4 v1, 0x0

    .line 1582
    .local v1, "index":I
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Range;

    .line 1583
    .local v3, "range":Landroid/util/Range;, "Landroid/util/Range<Ljava/lang/Integer;>;"
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "index":I
    .local v4, "index":I
    new-instance v5, Landroid/net/UidRange;

    invoke-virtual {v3}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v3}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/net/UidRange;-><init>(II)V

    aput-object v5, v0, v1

    .line 1584
    .end local v3    # "range":Landroid/util/Range;, "Landroid/util/Range<Ljava/lang/Integer;>;"
    move v1, v4

    goto :goto_e

    .line 1586
    .end local v4    # "index":I
    .restart local v1    # "index":I
    :cond_39
    return-object v0
.end method

.method public static greylist-max-p isNetworkTypeMobile(I)Z
    .registers 2
    .param p0, "networkType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1372
    packed-switch p0, :pswitch_data_8

    .line 1385
    :pswitch_3
    const/4 v0, 0x0

    return v0

    .line 1383
    :pswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_8
    .packed-switch 0x0
        :pswitch_5
        :pswitch_3
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method public static whitelist isNetworkTypeValid(I)Z
    .registers 2
    .param p0, "networkType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1288
    if-ltz p0, :cond_8

    const/16 v0, 0x12

    if-gt p0, v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static greylist-max-o isNetworkTypeWifi(I)Z
    .registers 2
    .param p0, "networkType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1397
    sparse-switch p0, :sswitch_data_8

    .line 1402
    const/4 v0, 0x0

    return v0

    .line 1400
    :sswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_8
    .sparse-switch
        0x1 -> :sswitch_5
        0xd -> :sswitch_5
    .end sparse-switch
.end method

.method private greylist-max-o legacyTypeForNetworkCapabilities(Landroid/net/NetworkCapabilities;)I
    .registers 9
    .param p1, "netCap"    # Landroid/net/NetworkCapabilities;

    .line 2213
    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    .line 2214
    :cond_4
    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    const/16 v3, 0xc

    if-eqz v2, :cond_e

    .line 2215
    return v3

    .line 2217
    :cond_e
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 2218
    const/16 v0, 0xb

    return v0

    .line 2220
    :cond_18
    const/4 v4, 0x3

    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v5

    if-eqz v5, :cond_22

    .line 2221
    const/16 v0, 0xa

    return v0

    .line 2223
    :cond_22
    const/4 v5, 0x2

    invoke-virtual {p1, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_2a

    .line 2224
    return v2

    .line 2226
    :cond_2a
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 2227
    return v4

    .line 2229
    :cond_32
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 2230
    return v5

    .line 2232
    :cond_3a
    invoke-virtual {p1, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 2233
    return v1

    .line 2235
    :cond_41
    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 2236
    const/16 v0, 0xd

    return v0

    .line 2238
    :cond_4b
    return v0
.end method

.method private greylist-max-r networkCapabilitiesForFeature(ILjava/lang/String;)Landroid/net/NetworkCapabilities;
    .registers 10
    .param p1, "networkType"    # I
    .param p2, "feature"    # Ljava/lang/String;

    .line 2186
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_8d

    .line 2187
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x5

    const/4 v6, 0x4

    sparse-switch v2, :sswitch_data_a0

    :cond_f
    goto :goto_5f

    :sswitch_10
    const-string v1, "enableDUNAlways"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    move v1, v4

    goto :goto_60

    :sswitch_1a
    const-string v1, "enableSUPL"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x7

    goto :goto_60

    :sswitch_24
    const-string v1, "enableFOTA"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    move v1, v3

    goto :goto_60

    :sswitch_2e
    const-string v1, "enableMMS"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x6

    goto :goto_60

    :sswitch_38
    const-string v1, "enableIMS"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    move v1, v5

    goto :goto_60

    :sswitch_42
    const-string v2, "enableDUN"

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_60

    :sswitch_4b
    const-string v1, "enableCBS"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x0

    goto :goto_60

    :sswitch_55
    const-string v1, "enableHIPRI"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    move v1, v6

    goto :goto_60

    :goto_5f
    const/4 v1, -0x1

    :goto_60
    packed-switch v1, :pswitch_data_c2

    .line 2204
    return-object v0

    .line 2202
    :pswitch_64
    invoke-static {v3}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2200
    :pswitch_69
    invoke-static {v4}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2198
    :pswitch_6e
    const/16 v0, 0xb

    invoke-static {v0}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2196
    :pswitch_75
    invoke-static {v5}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2194
    :pswitch_7a
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2192
    :pswitch_81
    invoke-static {v6}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2189
    :pswitch_86
    const/16 v0, 0xc

    invoke-static {v0}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2206
    :cond_8d
    if-ne p1, v1, :cond_9e

    const-string v1, "p2p"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9e

    .line 2207
    const/16 v0, 0xd

    invoke-static {v0}, Landroid/net/ConnectivityManager;->networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0

    .line 2209
    :cond_9e
    return-object v0

    nop

    :sswitch_data_a0
    .sparse-switch
        -0x568229bd -> :sswitch_55
        -0x25a6b48f -> :sswitch_4b
        -0x25a6ae86 -> :sswitch_42
        -0x25a69cb4 -> :sswitch_38
        -0x25a68db0 -> :sswitch_2e
        0x70d1b0f9 -> :sswitch_24
        0x70d7afe1 -> :sswitch_1a
        0x77254c29 -> :sswitch_10
    .end sparse-switch

    :pswitch_data_c2
    .packed-switch 0x0
        :pswitch_86
        :pswitch_81
        :pswitch_81
        :pswitch_7a
        :pswitch_75
        :pswitch_6e
        :pswitch_69
        :pswitch_64
    .end packed-switch
.end method

.method public static greylist-max-o networkCapabilitiesForType(I)Landroid/net/NetworkCapabilities;
    .registers 7
    .param p0, "type"    # I

    .line 2379
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities;-><init>()V

    .line 2382
    .local v0, "nc":Landroid/net/NetworkCapabilities;
    const/4 v1, -0x1

    .line 2383
    .local v1, "NOT_FOUND":I
    sget-object v2, Landroid/net/ConnectivityManager;->sLegacyTypeToTransport:Landroid/util/SparseIntArray;

    const/4 v3, -0x1

    invoke-virtual {v2, p0, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 2384
    .local v2, "transport":I
    if-eq v2, v3, :cond_21

    .line 2387
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities;->addTransportType(I)Landroid/net/NetworkCapabilities;

    .line 2390
    sget-object v3, Landroid/net/ConnectivityManager;->sLegacyTypeToCapability:Landroid/util/SparseIntArray;

    const/16 v4, 0xc

    invoke-virtual {v3, p0, v4}, Landroid/util/SparseIntArray;->get(II)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    .line 2392
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->maybeMarkCapabilitiesRestricted()V

    .line 2393
    return-object v0

    .line 2385
    :cond_21
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "unknown legacy type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private blacklist printStackTrace()V
    .registers 7

    .line 6111
    sget-boolean v0, Landroid/net/ConnectivityManager;->DEBUG:Z

    if-eqz v0, :cond_54

    .line 6112
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 6113
    .local v0, "callStack":[Ljava/lang/StackTraceElement;
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 6114
    .local v1, "sb":Ljava/lang/StringBuffer;
    const/4 v2, 0x3

    .local v2, "i":I
    :goto_12
    array-length v3, v0

    if-ge v2, v3, :cond_38

    .line 6115
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 6116
    .local v3, "stackTrace":Ljava/lang/String;
    if-eqz v3, :cond_38

    const-string v4, "android.os"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_26

    .line 6117
    goto :goto_38

    .line 6119
    :cond_26
    const-string v4, " ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 6114
    .end local v3    # "stackTrace":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 6121
    .end local v2    # "i":I
    :cond_38
    :goto_38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "StackLog:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ConnectivityManager"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6123
    .end local v0    # "callStack":[Ljava/lang/StackTraceElement;
    .end local v1    # "sb":Ljava/lang/StringBuffer;
    :cond_54
    return-void
.end method

.method private greylist-max-r removeRequestForFeature(Landroid/net/NetworkCapabilities;)Z
    .registers 4
    .param p1, "netCap"    # Landroid/net/NetworkCapabilities;

    .line 2332
    sget-object v0, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    monitor-enter v0

    .line 2333
    :try_start_3
    sget-object v1, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager$LegacyRequest;

    .line 2334
    .local v1, "l":Landroid/net/ConnectivityManager$LegacyRequest;
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_1a

    .line 2335
    if-nez v1, :cond_10

    const/4 v0, 0x0

    return v0

    .line 2336
    :cond_10
    iget-object v0, v1, Landroid/net/ConnectivityManager$LegacyRequest;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 2337
    invoke-static {v1}, Landroid/net/ConnectivityManager$LegacyRequest;->-$$Nest$mclearDnsBinding(Landroid/net/ConnectivityManager$LegacyRequest;)V

    .line 2338
    const/4 v0, 0x1

    return v0

    .line 2334
    .end local v1    # "l":Landroid/net/ConnectivityManager$LegacyRequest;
    :catchall_1a
    move-exception v1

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method private greylist-max-o renewRequestLocked(Landroid/net/ConnectivityManager$LegacyRequest;)V
    .registers 5
    .param p1, "l"    # Landroid/net/ConnectivityManager$LegacyRequest;

    .line 2283
    iget v0, p1, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    .line 2284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "renewing request to seqNum "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConnectivityManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2285
    iget-object v0, p1, Landroid/net/ConnectivityManager$LegacyRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iget v1, p1, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    iget v2, p1, Landroid/net/ConnectivityManager$LegacyRequest;->delay:I

    invoke-direct {p0, v0, v1, v2}, Landroid/net/ConnectivityManager;->sendExpireMsgForFeature(Landroid/net/NetworkCapabilities;II)V

    .line 2286
    return-void
.end method

.method private greylist-max-r requestNetworkForFeatureLocked(Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest;
    .registers 12
    .param p1, "netCap"    # Landroid/net/NetworkCapabilities;

    .line 2301
    const/4 v1, -0x1

    .line 2302
    .local v1, "delay":I
    invoke-direct {p0, p1}, Landroid/net/ConnectivityManager;->legacyTypeForNetworkCapabilities(Landroid/net/NetworkCapabilities;)I

    move-result v7

    .line 2304
    .local v7, "type":I
    :try_start_5
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, v7}, Landroid/net/IConnectivityManager;->getRestoreDefaultNetworkDelay(I)I

    move-result v0
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_b} :catch_3c

    .line 2307
    .end local v1    # "delay":I
    .local v0, "delay":I
    nop

    .line 2308
    new-instance v1, Landroid/net/ConnectivityManager$LegacyRequest;

    const/4 v9, 0x0

    invoke-direct {v1, v9}, Landroid/net/ConnectivityManager$LegacyRequest;-><init>(Landroid/net/ConnectivityManager-IA;)V

    .line 2309
    .local v1, "l":Landroid/net/ConnectivityManager$LegacyRequest;
    iput-object p1, v1, Landroid/net/ConnectivityManager$LegacyRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 2310
    iput v0, v1, Landroid/net/ConnectivityManager$LegacyRequest;->delay:I

    .line 2311
    const/4 v2, 0x0

    iput v2, v1, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    .line 2312
    iget-object v4, v1, Landroid/net/ConnectivityManager$LegacyRequest;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    sget-object v6, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    .line 2313
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getDefaultHandler()Landroid/net/ConnectivityManager$CallbackHandler;

    move-result-object v8

    .line 2312
    const/4 v5, 0x0

    move-object v2, p0

    move-object v3, p1

    .end local p1    # "netCap":Landroid/net/NetworkCapabilities;
    .local v3, "netCap":Landroid/net/NetworkCapabilities;
    invoke-direct/range {v2 .. v8}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    move-result-object p1

    iput-object p1, v1, Landroid/net/ConnectivityManager$LegacyRequest;->networkRequest:Landroid/net/NetworkRequest;

    .line 2314
    iget-object p1, v1, Landroid/net/ConnectivityManager$LegacyRequest;->networkRequest:Landroid/net/NetworkRequest;

    if-nez p1, :cond_2f

    return-object v9

    .line 2315
    :cond_2f
    sget-object p1, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    invoke-virtual {p1, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2316
    iget p1, v1, Landroid/net/ConnectivityManager$LegacyRequest;->expireSequenceNumber:I

    invoke-direct {p0, v3, p1, v0}, Landroid/net/ConnectivityManager;->sendExpireMsgForFeature(Landroid/net/NetworkCapabilities;II)V

    .line 2317
    iget-object p1, v1, Landroid/net/ConnectivityManager$LegacyRequest;->networkRequest:Landroid/net/NetworkRequest;

    return-object p1

    .line 2305
    .end local v0    # "delay":I
    .end local v3    # "netCap":Landroid/net/NetworkCapabilities;
    .local v1, "delay":I
    .restart local p1    # "netCap":Landroid/net/NetworkCapabilities;
    :catch_3c
    move-exception v0

    move-object v3, p1

    move-object p1, v0

    .line 2306
    .restart local v3    # "netCap":Landroid/net/NetworkCapabilities;
    .local p1, "e":Landroid/os/RemoteException;
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private greylist-max-o sendExpireMsgForFeature(Landroid/net/NetworkCapabilities;II)V
    .registers 8
    .param p1, "netCap"    # Landroid/net/NetworkCapabilities;
    .param p2, "seqNum"    # I
    .param p3, "delay"    # I

    .line 2321
    if-ltz p3, :cond_33

    .line 2322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sending expire msg with seqNum "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " and delay "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConnectivityManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2323
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getDefaultHandler()Landroid/net/ConnectivityManager$CallbackHandler;

    move-result-object v0

    .line 2324
    .local v0, "handler":Landroid/net/ConnectivityManager$CallbackHandler;
    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p1}, Landroid/net/ConnectivityManager$CallbackHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 2325
    .local v1, "msg":Landroid/os/Message;
    int-to-long v2, p3

    invoke-virtual {v0, v1, v2, v3}, Landroid/net/ConnectivityManager$CallbackHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2327
    .end local v0    # "handler":Landroid/net/ConnectivityManager$CallbackHandler;
    .end local v1    # "msg":Landroid/os/Message;
    :cond_33
    return-void
.end method

.method private blacklist sendRequestForNetwork(ILandroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;
    .registers 26
    .param p1, "asUid"    # I
    .param p2, "need"    # Landroid/net/NetworkCapabilities;
    .param p3, "callback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p4, "timeoutMs"    # I
    .param p5, "reqType"    # Landroid/net/NetworkRequest$Type;
    .param p6, "legacyType"    # I
    .param p7, "handler"    # Landroid/net/ConnectivityManager$CallbackHandler;

    .line 4740
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    invoke-direct {v1}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 4741
    invoke-static {v2}, Landroid/net/ConnectivityManager;->checkCallbackNotNull(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 4742
    sget-object v0, Landroid/net/NetworkRequest$Type;->TRACK_DEFAULT:Landroid/net/NetworkRequest$Type;

    if-eq v3, v0, :cond_1f

    sget-object v0, Landroid/net/NetworkRequest$Type;->TRACK_SYSTEM_DEFAULT:Landroid/net/NetworkRequest$Type;

    if-eq v3, v0, :cond_1f

    if-eqz p2, :cond_17

    goto :goto_1f

    .line 4743
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v4, "null NetworkCapabilities"

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4747
    :cond_1f
    :goto_1f
    const-wide/16 v4, 0x1

    invoke-virtual {v1, v4, v5}, Landroid/net/ConnectivityManager;->isFeatureEnabled(J)Z

    move-result v4

    .line 4750
    .local v4, "useDeclaredMethods":Z
    if-eqz v4, :cond_2c

    .line 4751
    invoke-direct {v1, v2}, Landroid/net/ConnectivityManager;->tryGetDeclaredMethodsFlag(Landroid/net/ConnectivityManager$NetworkCallback;)I

    move-result v0

    goto :goto_2d

    .line 4752
    :cond_2c
    const/4 v0, -0x1

    :goto_2d
    move v12, v0

    .line 4754
    .local v12, "declaredMethodsFlag":I
    iget-object v0, v1, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v10

    .line 4756
    .local v10, "callingPackageName":Ljava/lang/String;
    :try_start_34
    sget-object v17, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    monitor-enter v17
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_37} :catch_af
    .catch Landroid/os/ServiceSpecificException; {:try_start_34 .. :try_end_37} :catch_a9

    .line 4757
    :try_start_37
    invoke-static {v2}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fgetnetworkRequest(Landroid/net/ConnectivityManager$NetworkCallback;)Landroid/net/NetworkRequest;

    move-result-object v0

    if-eqz v0, :cond_4c

    invoke-static {v2}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fgetnetworkRequest(Landroid/net/ConnectivityManager$NetworkCallback;)Landroid/net/NetworkRequest;

    move-result-object v0

    sget-object v5, Landroid/net/ConnectivityManager;->ALREADY_UNREGISTERED:Landroid/net/NetworkRequest;

    if-eq v0, v5, :cond_4c

    .line 4761
    const-string v0, "ConnectivityManager"

    const-string v5, "NetworkCallback was already registered"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4763
    :cond_4c
    new-instance v9, Landroid/os/Messenger;

    move-object/from16 v13, p7

    invoke-direct {v9, v13}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    .line 4764
    .local v9, "messenger":Landroid/os/Messenger;
    new-instance v8, Landroid/os/Binder;

    invoke-direct {v8}, Landroid/os/Binder;-><init>()V

    .line 4765
    .local v8, "binder":Landroid/os/Binder;
    invoke-static {v2}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fgetmFlags(Landroid/net/ConnectivityManager$NetworkCallback;)I

    move-result v0

    .line 4766
    .local v0, "callbackFlags":I
    sget-object v5, Landroid/net/NetworkRequest$Type;->LISTEN:Landroid/net/NetworkRequest$Type;
    :try_end_5e
    .catchall {:try_start_37 .. :try_end_5e} :catchall_a6

    .line 4771
    iget-object v6, v1, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    .line 4766
    if-ne v3, v5, :cond_74

    .line 4767
    :try_start_62
    iget-object v5, v1, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 4769
    invoke-virtual {v5}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v11

    .line 4767
    move-object v5, v6

    move-object v7, v9

    move-object/from16 v6, p2

    move v9, v0

    .end local v0    # "callbackFlags":I
    .local v7, "messenger":Landroid/os/Messenger;
    .local v9, "callbackFlags":I
    invoke-interface/range {v5 .. v12}, Landroid/net/IConnectivityManager;->listenForNetwork(Landroid/net/NetworkCapabilities;Landroid/os/Messenger;Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;I)Landroid/net/NetworkRequest;

    move-result-object v0

    move v13, v9

    move-object v9, v7

    .end local v7    # "messenger":Landroid/os/Messenger;
    .local v0, "request":Landroid/net/NetworkRequest;
    .local v9, "messenger":Landroid/os/Messenger;
    .local v13, "callbackFlags":I
    goto :goto_94

    .line 4771
    .end local v13    # "callbackFlags":I
    .local v0, "callbackFlags":I
    :cond_74
    move v13, v0

    move-object v5, v6

    .line 4772
    .end local v0    # "callbackFlags":I
    .restart local v13    # "callbackFlags":I
    move-object v11, v8

    .end local v8    # "binder":Landroid/os/Binder;
    .local v11, "binder":Landroid/os/Binder;
    invoke-virtual {v3}, Landroid/net/NetworkRequest$Type;->ordinal()I

    move-result v8

    iget-object v0, v1, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 4774
    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v15
    :try_end_81
    .catchall {:try_start_62 .. :try_end_81} :catchall_a6

    .line 4771
    move/from16 v6, p1

    move-object/from16 v7, p2

    move-object v14, v10

    move/from16 v16, v12

    move/from16 v10, p4

    move/from16 v12, p6

    .end local v10    # "callingPackageName":Ljava/lang/String;
    .end local v12    # "declaredMethodsFlag":I
    .local v14, "callingPackageName":Ljava/lang/String;
    .local v16, "declaredMethodsFlag":I
    :try_start_8c
    invoke-interface/range {v5 .. v16}, Landroid/net/IConnectivityManager;->requestNetwork(ILandroid/net/NetworkCapabilities;ILandroid/os/Messenger;ILandroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;I)Landroid/net/NetworkRequest;

    move-result-object v0
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_a1

    move-object v8, v11

    move-object v10, v14

    move/from16 v12, v16

    .line 4776
    .end local v11    # "binder":Landroid/os/Binder;
    .end local v14    # "callingPackageName":Ljava/lang/String;
    .end local v16    # "declaredMethodsFlag":I
    .local v0, "request":Landroid/net/NetworkRequest;
    .restart local v8    # "binder":Landroid/os/Binder;
    .restart local v10    # "callingPackageName":Ljava/lang/String;
    .restart local v12    # "declaredMethodsFlag":I
    :goto_94
    if-eqz v0, :cond_9b

    .line 4777
    :try_start_96
    sget-object v5, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    invoke-virtual {v5, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4779
    :cond_9b
    invoke-static {v2, v0}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fputnetworkRequest(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/net/NetworkRequest;)V

    .line 4780
    .end local v8    # "binder":Landroid/os/Binder;
    .end local v9    # "messenger":Landroid/os/Messenger;
    .end local v13    # "callbackFlags":I
    monitor-exit v17

    .line 4785
    nop

    .line 4786
    return-object v0

    .line 4780
    .end local v0    # "request":Landroid/net/NetworkRequest;
    .end local v10    # "callingPackageName":Ljava/lang/String;
    .end local v12    # "declaredMethodsFlag":I
    .restart local v14    # "callingPackageName":Ljava/lang/String;
    .restart local v16    # "declaredMethodsFlag":I
    :catchall_a1
    move-exception v0

    move-object v10, v14

    move/from16 v12, v16

    .end local v14    # "callingPackageName":Ljava/lang/String;
    .end local v16    # "declaredMethodsFlag":I
    .restart local v10    # "callingPackageName":Ljava/lang/String;
    .restart local v12    # "declaredMethodsFlag":I
    goto :goto_a7

    :catchall_a6
    move-exception v0

    :goto_a7
    monitor-exit v17
    :try_end_a8
    .catchall {:try_start_96 .. :try_end_a8} :catchall_a6

    .end local v4    # "useDeclaredMethods":Z
    .end local v10    # "callingPackageName":Ljava/lang/String;
    .end local v12    # "declaredMethodsFlag":I
    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "asUid":I
    .end local p2    # "need":Landroid/net/NetworkCapabilities;
    .end local p3    # "callback":Landroid/net/ConnectivityManager$NetworkCallback;
    .end local p4    # "timeoutMs":I
    .end local p5    # "reqType":Landroid/net/NetworkRequest$Type;
    .end local p6    # "legacyType":I
    .end local p7    # "handler":Landroid/net/ConnectivityManager$CallbackHandler;
    :try_start_a8
    throw v0
    :try_end_a9
    .catch Landroid/os/RemoteException; {:try_start_a8 .. :try_end_a9} :catch_af
    .catch Landroid/os/ServiceSpecificException; {:try_start_a8 .. :try_end_a9} :catch_a9

    .line 4783
    .restart local v4    # "useDeclaredMethods":Z
    .restart local v10    # "callingPackageName":Ljava/lang/String;
    .restart local v12    # "declaredMethodsFlag":I
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "asUid":I
    .restart local p2    # "need":Landroid/net/NetworkCapabilities;
    .restart local p3    # "callback":Landroid/net/ConnectivityManager$NetworkCallback;
    .restart local p4    # "timeoutMs":I
    .restart local p5    # "reqType":Landroid/net/NetworkRequest$Type;
    .restart local p6    # "legacyType":I
    .restart local p7    # "handler":Landroid/net/ConnectivityManager$CallbackHandler;
    :catch_a9
    move-exception v0

    .line 4784
    .local v0, "e":Landroid/os/ServiceSpecificException;
    invoke-static {v0}, Landroid/net/ConnectivityManager;->convertServiceException(Landroid/os/ServiceSpecificException;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 4781
    .end local v0    # "e":Landroid/os/ServiceSpecificException;
    :catch_af
    move-exception v0

    .line 4782
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5
.end method

.method private blacklist sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;
    .registers 15
    .param p1, "need"    # Landroid/net/NetworkCapabilities;
    .param p2, "callback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "timeoutMs"    # I
    .param p4, "reqType"    # Landroid/net/NetworkRequest$Type;
    .param p5, "legacyType"    # I
    .param p6, "handler"    # Landroid/net/ConnectivityManager$CallbackHandler;

    .line 4908
    const/4 v1, -0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    .end local p1    # "need":Landroid/net/NetworkCapabilities;
    .end local p2    # "callback":Landroid/net/ConnectivityManager$NetworkCallback;
    .end local p3    # "timeoutMs":I
    .end local p4    # "reqType":Landroid/net/NetworkRequest$Type;
    .end local p5    # "legacyType":I
    .end local p6    # "handler":Landroid/net/ConnectivityManager$CallbackHandler;
    .local v2, "need":Landroid/net/NetworkCapabilities;
    .local v3, "callback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v4, "timeoutMs":I
    .local v5, "reqType":Landroid/net/NetworkRequest$Type;
    .local v6, "legacyType":I
    .local v7, "handler":Landroid/net/ConnectivityManager$CallbackHandler;
    invoke-direct/range {v0 .. v7}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(ILandroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    move-result-object p1

    return-object p1
.end method

.method public static whitelist setProcessDefaultNetwork(Landroid/net/Network;)Z
    .registers 7
    .param p0, "network"    # Landroid/net/Network;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5907
    const/4 v0, 0x0

    if-nez p0, :cond_5

    move v1, v0

    goto :goto_7

    :cond_5
    iget v1, p0, Landroid/net/Network;->netId:I

    .line 5908
    .local v1, "netId":I
    :goto_7
    invoke-static {}, Landroid/net/NetworkUtils;->getBoundNetworkForProcess()I

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_10

    move v2, v3

    goto :goto_11

    :cond_10
    move v2, v0

    .line 5910
    .local v2, "isSameNetId":Z
    :goto_11
    if-eqz v1, :cond_17

    .line 5911
    invoke-virtual {p0}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v1

    .line 5914
    :cond_17
    invoke-static {v1}, Landroid/net/NetworkUtils;->bindProcessToNetwork(I)Z

    move-result v4

    if-nez v4, :cond_1e

    .line 5915
    return v0

    .line 5918
    :cond_1e
    if-nez v2, :cond_3e

    .line 5922
    :try_start_20
    invoke-static {}, Landroid/net/ConnectivityManager;->getInstance()Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Proxy;->setHttpProxyConfiguration(Landroid/net/ProxyInfo;)V
    :try_end_2b
    .catch Ljava/lang/SecurityException; {:try_start_20 .. :try_end_2b} :catch_2c

    .line 5926
    goto :goto_34

    .line 5923
    :catch_2c
    move-exception v0

    .line 5925
    .local v0, "e":Ljava/lang/SecurityException;
    const-string v4, "ConnectivityManager"

    const-string v5, "Can\'t set proxy properties"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5928
    .end local v0    # "e":Ljava/lang/SecurityException;
    :goto_34
    invoke-static {}, Ljava/net/InetAddress;->clearDnsCache()V

    .line 5931
    invoke-static {}, Llibcore/net/event/NetworkEventDispatcher;->getInstance()Llibcore/net/event/NetworkEventDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Llibcore/net/event/NetworkEventDispatcher;->dispatchNetworkConfigurationChange()V

    .line 5934
    :cond_3e
    return v3
.end method

.method public static greylist-max-r setProcessDefaultNetworkForHostResolution(Landroid/net/Network;)Z
    .registers 2
    .param p0, "network"    # Landroid/net/Network;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 6005
    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p0}, Landroid/net/Network;->getNetIdForResolv()I

    move-result v0

    .line 6004
    :goto_8
    invoke-static {v0}, Landroid/net/NetworkUtils;->bindProcessToNetworkForHostResolution(I)Z

    move-result v0

    return v0
.end method

.method private blacklist tryGetDeclaredMethodsFlag(Landroid/net/ConnectivityManager$NetworkCallback;)I
    .registers 6
    .param p1, "cb"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 4790
    const-string v0, "ConnectivityManager"

    invoke-static {p1}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fgetmConstructorWasCalled(Landroid/net/ConnectivityManager$NetworkCallback;)Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_a

    .line 4796
    return v2

    .line 4799
    :cond_a
    :try_start_a
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Landroid/net/ConnectivityManager;->getDeclaredMethodsFlag(Ljava/lang/Class;)I

    move-result v0
    :try_end_12
    .catch Ljava/lang/LinkageError; {:try_start_a .. :try_end_12} :catch_1a
    .catchall {:try_start_a .. :try_end_12} :catchall_13

    return v0

    .line 4805
    :catchall_13
    move-exception v1

    .line 4809
    .local v1, "e":Ljava/lang/Throwable;
    const-string v3, "Unexpected error while getting methods from NetworkCallback class"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_21

    .line 4800
    .end local v1    # "e":Ljava/lang/Throwable;
    :catch_1a
    move-exception v1

    .line 4803
    .local v1, "e":Ljava/lang/LinkageError;
    const-string v3, "Could not get methods from NetworkCallback class"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4811
    .end local v1    # "e":Ljava/lang/LinkageError;
    nop

    .line 4812
    :goto_21
    return v2
.end method

.method private greylist-max-o unsupportedStartingFrom(I)V
    .registers 5
    .param p1, "version"    # I

    .line 5968
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_9

    .line 5972
    return-void

    .line 5975
    :cond_9
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-ge v0, p1, :cond_14

    .line 5979
    return-void

    .line 5976
    :cond_14
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "This method is not supported in target SDK version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " and above"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist addDefaultNetworkActiveListener(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V
    .registers 6
    .param p1, "l"    # Landroid/net/ConnectivityManager$OnNetworkActiveListener;

    .line 2879
    new-instance v0, Landroid/net/ConnectivityManager$1;

    invoke-direct {v0, p0, p1}, Landroid/net/ConnectivityManager$1;-><init>(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V

    .line 2886
    .local v0, "rl":Landroid/net/connectivity/android/net/INetworkActivityListener;
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mNetworkActivityListeners:Landroid/util/ArrayMap;

    monitor-enter v1

    .line 2888
    :try_start_8
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v2, v0}, Landroid/net/IConnectivityManager;->registerNetworkActivityListener(Landroid/net/connectivity/android/net/INetworkActivityListener;)V

    .line 2889
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mNetworkActivityListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_12} :catch_17
    .catchall {:try_start_8 .. :try_end_12} :catchall_15

    .line 2892
    nop

    .line 2893
    :try_start_13
    monitor-exit v1

    .line 2894
    return-void

    .line 2893
    :catchall_15
    move-exception v2

    goto :goto_1d

    .line 2890
    :catch_17
    move-exception v2

    .line 2891
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "rl":Landroid/net/connectivity/android/net/INetworkActivityListener;
    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "l":Landroid/net/ConnectivityManager$OnNetworkActiveListener;
    throw v3

    .line 2893
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "rl":Landroid/net/connectivity/android/net/INetworkActivityListener;
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "l":Landroid/net/ConnectivityManager$OnNetworkActiveListener;
    :goto_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_13 .. :try_end_1e} :catchall_15

    throw v2
.end method

.method public blacklist addUidToMeteredNetworkAllowList(I)V
    .registers 5
    .param p1, "uid"    # I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6567
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const/16 v1, 0xa

    const/4 v2, 0x1

    invoke-interface {v0, v1, p1, v2}, Landroid/net/IConnectivityManager;->setUidFirewallRule(III)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_a

    .line 6570
    nop

    .line 6571
    return-void

    .line 6568
    :catch_a
    move-exception v0

    .line 6569
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist addUidToMeteredNetworkDenyList(I)V
    .registers 5
    .param p1, "uid"    # I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6619
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const/16 v1, 0xb

    const/4 v2, 0x2

    invoke-interface {v0, v1, p1, v2}, Landroid/net/IConnectivityManager;->setUidFirewallRule(III)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_a

    .line 6622
    nop

    .line 6623
    return-void

    .line 6620
    :catch_a
    move-exception v0

    .line 6621
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist bindProcessToNetwork(Landroid/net/Network;)Z
    .registers 3
    .param p1, "network"    # Landroid/net/Network;

    .line 5881
    invoke-static {p1}, Landroid/net/ConnectivityManager;->setProcessDefaultNetwork(Landroid/net/Network;)Z

    move-result v0

    return v0
.end method

.method public blacklist createDiagnosticsManager()Landroid/net/ConnectivityDiagnosticsManager;
    .registers 4

    .line 6139
    new-instance v0, Landroid/net/ConnectivityDiagnosticsManager;

    iget-object v1, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-direct {v0, v1, v2}, Landroid/net/ConnectivityDiagnosticsManager;-><init>(Landroid/content/Context;Landroid/net/IConnectivityManager;)V

    return-object v0
.end method

.method public whitelist createNattKeepalive(Landroid/net/Network;Landroid/os/ParcelFileDescriptor;Ljava/net/InetAddress;Ljava/net/InetAddress;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)Landroid/net/SocketKeepalive;
    .registers 18
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "pfd"    # Landroid/os/ParcelFileDescriptor;
    .param p3, "source"    # Ljava/net/InetAddress;
    .param p4, "destination"    # Ljava/net/InetAddress;
    .param p5, "executor"    # Ljava/util/concurrent/Executor;
    .param p6, "callback"    # Landroid/net/SocketKeepalive$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2664
    :try_start_0
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_6

    .line 2669
    .local v0, "dup":Landroid/os/ParcelFileDescriptor;
    move-object v5, v0

    goto :goto_c

    .line 2665
    .end local v0    # "dup":Landroid/os/ParcelFileDescriptor;
    :catch_6
    move-exception v0

    .line 2668
    .local v0, "ignored":Ljava/io/IOException;
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->createInvalidFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    move-object v5, v1

    .line 2670
    .end local v0    # "ignored":Ljava/io/IOException;
    .local v5, "dup":Landroid/os/ParcelFileDescriptor;
    :goto_c
    new-instance v2, Landroid/net/connectivity/android/net/NattSocketKeepalive;

    iget-object v3, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const/4 v6, -0x1

    move-object v4, p1

    move-object v7, p3

    move-object v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-direct/range {v2 .. v10}, Landroid/net/connectivity/android/net/NattSocketKeepalive;-><init>(Landroid/net/IConnectivityManager;Landroid/net/Network;Landroid/os/ParcelFileDescriptor;ILjava/net/InetAddress;Ljava/net/InetAddress;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)V

    return-object v2
.end method

.method public whitelist createSocketKeepalive(Landroid/net/Network;Landroid/net/IpSecManager$UdpEncapsulationSocket;Ljava/net/InetAddress;Ljava/net/InetAddress;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)Landroid/net/SocketKeepalive;
    .registers 18
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "socket"    # Landroid/net/IpSecManager$UdpEncapsulationSocket;
    .param p3, "source"    # Ljava/net/InetAddress;
    .param p4, "destination"    # Ljava/net/InetAddress;
    .param p5, "executor"    # Ljava/util/concurrent/Executor;
    .param p6, "callback"    # Landroid/net/SocketKeepalive$Callback;

    .line 2622
    :try_start_0
    invoke-virtual {p2}, Landroid/net/IpSecManager$UdpEncapsulationSocket;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-static {v0}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_a

    .line 2627
    .local v0, "dup":Landroid/os/ParcelFileDescriptor;
    move-object v5, v0

    goto :goto_10

    .line 2623
    .end local v0    # "dup":Landroid/os/ParcelFileDescriptor;
    :catch_a
    move-exception v0

    .line 2626
    .local v0, "ignored":Ljava/io/IOException;
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->createInvalidFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    move-object v5, v1

    .line 2628
    .end local v0    # "ignored":Ljava/io/IOException;
    .local v5, "dup":Landroid/os/ParcelFileDescriptor;
    :goto_10
    new-instance v2, Landroid/net/connectivity/android/net/NattSocketKeepalive;

    iget-object v3, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-virtual {p2}, Landroid/net/IpSecManager$UdpEncapsulationSocket;->getResourceId()I

    move-result v6

    move-object v4, p1

    move-object v7, p3

    move-object v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-direct/range {v2 .. v10}, Landroid/net/connectivity/android/net/NattSocketKeepalive;-><init>(Landroid/net/IConnectivityManager;Landroid/net/Network;Landroid/os/ParcelFileDescriptor;ILjava/net/InetAddress;Ljava/net/InetAddress;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)V

    return-object v2
.end method

.method public whitelist createSocketKeepalive(Landroid/net/Network;Ljava/net/Socket;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)Landroid/net/SocketKeepalive;
    .registers 13
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "socket"    # Ljava/net/Socket;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "callback"    # Landroid/net/SocketKeepalive$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2700
    :try_start_0
    invoke-static {p2}, Landroid/os/ParcelFileDescriptor;->fromSocket(Ljava/net/Socket;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/UncheckedIOException; {:try_start_0 .. :try_end_4} :catch_6

    .line 2705
    .local v0, "dup":Landroid/os/ParcelFileDescriptor;
    move-object v5, v0

    goto :goto_c

    .line 2701
    .end local v0    # "dup":Landroid/os/ParcelFileDescriptor;
    :catch_6
    move-exception v0

    .line 2704
    .local v0, "ignored":Ljava/io/UncheckedIOException;
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->createInvalidFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    move-object v5, v1

    .line 2706
    .end local v0    # "ignored":Ljava/io/UncheckedIOException;
    .local v5, "dup":Landroid/os/ParcelFileDescriptor;
    :goto_c
    new-instance v2, Landroid/net/connectivity/android/net/TcpSocketKeepalive;

    iget-object v3, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    move-object v4, p1

    move-object v6, p3

    move-object v7, p4

    .end local p1    # "network":Landroid/net/Network;
    .end local p3    # "executor":Ljava/util/concurrent/Executor;
    .end local p4    # "callback":Landroid/net/SocketKeepalive$Callback;
    .local v4, "network":Landroid/net/Network;
    .local v6, "executor":Ljava/util/concurrent/Executor;
    .local v7, "callback":Landroid/net/SocketKeepalive$Callback;
    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/android/net/TcpSocketKeepalive;-><init>(Landroid/net/IConnectivityManager;Landroid/net/Network;Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)V

    return-object v2
.end method

.method public blacklist declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V
    .registers 4
    .param p1, "request"    # Landroid/net/NetworkRequest;

    .line 3966
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->declareNetworkRequestUnfulfillable(Landroid/net/NetworkRequest;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3969
    nop

    .line 3970
    return-void

    .line 3967
    :catch_7
    move-exception v0

    .line 3968
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o factoryReset()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 5853
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->factoryReset()V

    .line 5854
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->stopAllTethering()V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_e

    .line 5857
    nop

    .line 5858
    return-void

    .line 5855
    :catch_e
    move-exception v0

    .line 5856
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-p getActiveLinkProperties()Landroid/net/LinkProperties;
    .registers 3

    .line 1925
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getActiveLinkProperties()Landroid/net/LinkProperties;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1926
    :catch_7
    move-exception v0

    .line 1927
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getActiveNetwork()Landroid/net/Network;
    .registers 3

    .line 1545
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1546
    :catch_7
    move-exception v0

    .line 1547
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o getActiveNetworkForUid(I)Landroid/net/Network;
    .registers 3
    .param p1, "uid"    # I

    .line 1566
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/ConnectivityManager;->getActiveNetworkForUid(IZ)Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o getActiveNetworkForUid(IZ)Landroid/net/Network;
    .registers 5
    .param p1, "uid"    # I
    .param p2, "ignoreBlocked"    # Z

    .line 1572
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->getActiveNetworkForUid(IZ)Landroid/net/Network;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1573
    :catch_7
    move-exception v0

    .line 1574
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getActiveNetworkInfo()Landroid/net/NetworkInfo;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1524
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1525
    :catch_7
    move-exception v0

    .line 1526
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-r getActiveNetworkInfoForUid(I)Landroid/net/NetworkInfo;
    .registers 3
    .param p1, "uid"    # I

    .line 1744
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfoForUid(IZ)Landroid/net/NetworkInfo;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o getActiveNetworkInfoForUid(IZ)Landroid/net/NetworkInfo;
    .registers 5
    .param p1, "uid"    # I
    .param p2, "ignoreBlocked"    # Z

    .line 1750
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->getActiveNetworkInfoForUid(IZ)Landroid/net/NetworkInfo;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1751
    :catch_7
    move-exception v0

    .line 1752
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getAllNetworkInfo()[Landroid/net/NetworkInfo;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1825
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getAllNetworkInfo()[Landroid/net/NetworkInfo;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1826
    :catch_7
    move-exception v0

    .line 1827
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getAllNetworkStateSnapshots()Ljava/util/List;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/NetworkStateSnapshot;",
            ">;"
        }
    .end annotation

    .line 1844
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getAllNetworkStateSnapshots()Ljava/util/List;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1845
    :catch_7
    move-exception v0

    .line 1846
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getAllNetworks()[Landroid/net/Network;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1887
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1888
    :catch_7
    move-exception v0

    .line 1889
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getBackgroundDataSetting()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2807
    const/4 v0, 0x1

    return v0
.end method

.method public whitelist getBoundNetworkForProcess()Landroid/net/Network;
    .registers 2

    .line 5947
    invoke-static {}, Landroid/net/ConnectivityManager;->getProcessDefaultNetwork()Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getCaptivePortalServerUrl()Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2082
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getCaptivePortalServerUrl()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 2083
    :catch_7
    move-exception v0

    .line 2084
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getCompanionDeviceManagerProxyService()Landroid/os/IBinder;
    .registers 3

    .line 6819
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getCompanionDeviceManagerProxyService()Landroid/os/IBinder;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 6820
    :catch_7
    move-exception v0

    .line 6821
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getConnectionOwnerUid(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)I
    .registers 7
    .param p1, "protocol"    # I
    .param p2, "local"    # Ljava/net/InetSocketAddress;
    .param p3, "remote"    # Ljava/net/InetSocketAddress;

    .line 6102
    new-instance v0, Landroid/net/connectivity/android/net/ConnectionInfo;

    invoke-direct {v0, p1, p2, p3}, Landroid/net/connectivity/android/net/ConnectionInfo;-><init>(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)V

    .line 6104
    .local v0, "connectionInfo":Landroid/net/connectivity/android/net/ConnectionInfo;
    :try_start_5
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v1, v0}, Landroid/net/IConnectivityManager;->getConnectionOwnerUid(Landroid/net/connectivity/android/net/ConnectionInfo;)I

    move-result v1
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_b} :catch_c

    return v1

    .line 6105
    :catch_c
    move-exception v1

    .line 6106
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public greylist getDefaultNetworkCapabilitiesForUser(I)[Landroid/net/NetworkCapabilities;
    .registers 5
    .param p1, "userId"    # I

    .line 1901
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    iget-object v1, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 1902
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 1901
    invoke-interface {v0, p1, v1, v2}, Landroid/net/IConnectivityManager;->getDefaultNetworkCapabilitiesForUser(ILjava/lang/String;Ljava/lang/String;)[Landroid/net/NetworkCapabilities;

    move-result-object v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    return-object v0

    .line 1903
    :catch_13
    move-exception v0

    .line 1904
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getDefaultProxy()Landroid/net/ProxyInfo;
    .registers 2

    .line 3774
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getBoundNetworkForProcess()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getProxyForNetwork(Landroid/net/Network;)Landroid/net/ProxyInfo;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getDefaultRequest()Landroid/net/NetworkRequest;
    .registers 3

    .line 2967
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getDefaultRequest()Landroid/net/NetworkRequest;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 2968
    :catch_7
    move-exception v0

    .line 2969
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getFirewallChainEnabled(I)Z
    .registers 4
    .param p1, "chain"    # I

    .line 6748
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->getFirewallChainEnabled(I)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 6749
    :catch_7
    move-exception v0

    .line 6750
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o getGlobalProxy()Landroid/net/ProxyInfo;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 3735
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getGlobalProxy()Landroid/net/ProxyInfo;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 3736
    :catch_7
    move-exception v0

    .line 3737
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-r getLastTetherError(Ljava/lang/String;)I
    .registers 4
    .param p1, "iface"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3545
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/TetheringManager;->getLastTetherError(Ljava/lang/String;)I

    move-result v0

    .line 3546
    .local v0, "error":I
    const/16 v1, 0x10

    if-ne v0, v1, :cond_d

    .line 3550
    const/4 v0, 0x1

    .line 3552
    :cond_d
    return v0
.end method

.method public whitelist getLatestTetheringEntitlementResult(IZLjava/util/concurrent/Executor;Landroid/net/ConnectivityManager$OnTetheringEntitlementResultListener;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "showEntitlementUi"    # Z
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "listener"    # Landroid/net/ConnectivityManager$OnTetheringEntitlementResultListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3612
    const-string v0, "TetheringEntitlementResultListener cannot be null."

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3613
    new-instance v0, Landroid/net/ConnectivityManager$5;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p3, p4}, Landroid/net/ConnectivityManager$5;-><init>(Landroid/net/ConnectivityManager;Landroid/os/Handler;Ljava/util/concurrent/Executor;Landroid/net/ConnectivityManager$OnTetheringEntitlementResultListener;)V

    .line 3627
    .local v0, "wrappedListener":Landroid/os/ResultReceiver;
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0, p2}, Landroid/net/TetheringManager;->requestLatestTetheringEntitlementResult(ILandroid/os/ResultReceiver;Z)V

    .line 3629
    return-void
.end method

.method public greylist-max-p getLinkProperties(I)Landroid/net/LinkProperties;
    .registers 4
    .param p1, "networkType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1950
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->getLinkPropertiesForType(I)Landroid/net/LinkProperties;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1951
    :catch_7
    move-exception v0

    .line 1952
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;
    .registers 4
    .param p1, "network"    # Landroid/net/Network;

    .line 1967
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1968
    :catch_7
    move-exception v0

    .line 1969
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getMobileDataEnabled()Z
    .registers 7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2833
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 2834
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    const-string v1, "ConnectivityManager"

    if-eqz v0, :cond_51

    .line 2835
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v2

    .line 2836
    .local v2, "subId":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMobileDataEnabled()+ subId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2837
    invoke-virtual {v0, v2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->isDataEnabled()Z

    move-result v3

    .line 2838
    .local v3, "retVal":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getMobileDataEnabled()- subId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " retVal="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2840
    return v3

    .line 2842
    .end local v2    # "subId":I
    .end local v3    # "retVal":Z
    :cond_51
    const-string v2, "getMobileDataEnabled()- remote exception retVal=false"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2843
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist getMultipathPreference(Landroid/net/Network;)I
    .registers 4
    .param p1, "network"    # Landroid/net/Network;

    .line 5837
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->getMultipathPreference(Landroid/net/Network;)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 5838
    :catch_7
    move-exception v0

    .line 5839
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    .registers 5
    .param p1, "network"    # Landroid/net/Network;

    .line 2021
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    iget-object v1, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 2022
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 2021
    invoke-interface {v0, p1, v1, v2}, Landroid/net/IConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;Ljava/lang/String;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    return-object v0

    .line 2023
    :catch_13
    move-exception v0

    .line 2024
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getNetworkForType(I)Landroid/net/Network;
    .registers 4
    .param p1, "networkType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1864
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->getNetworkForType(I)Landroid/net/Network;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1865
    :catch_7
    move-exception v0

    .line 1866
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getNetworkInfo(I)Landroid/net/NetworkInfo;
    .registers 4
    .param p1, "networkType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1778
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1779
    :catch_7
    move-exception v0

    .line 1780
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;
    .registers 4
    .param p1, "network"    # Landroid/net/Network;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1798
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/ConnectivityManager;->getNetworkInfoForUid(Landroid/net/Network;IZ)Landroid/net/NetworkInfo;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o getNetworkInfoForUid(Landroid/net/Network;IZ)Landroid/net/NetworkInfo;
    .registers 6
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "uid"    # I
    .param p3, "ignoreBlocked"    # Z

    .line 1804
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/IConnectivityManager;->getNetworkInfoForUid(Landroid/net/Network;IZ)Landroid/net/NetworkInfo;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 1805
    :catch_7
    move-exception v0

    .line 1806
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getNetworkPreference()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1501
    const/4 v0, -0x1

    return v0
.end method

.method public whitelist getNetworkWatchlistConfigHash()[B
    .registers 4

    .line 6079
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getNetworkWatchlistConfigHash()[B

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 6080
    :catch_7
    move-exception v0

    .line 6081
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "ConnectivityManager"

    const-string v2, "Unable to get watchlist config hash"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6082
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o getProxyForNetwork(Landroid/net/Network;)Landroid/net/ProxyInfo;
    .registers 4
    .param p1, "network"    # Landroid/net/Network;

    .line 3757
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->getProxyForNetwork(Landroid/net/Network;)Landroid/net/ProxyInfo;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 3758
    :catch_7
    move-exception v0

    .line 3759
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getRedactedLinkPropertiesForPackage(Landroid/net/LinkProperties;ILjava/lang/String;)Landroid/net/LinkProperties;
    .registers 6
    .param p1, "lp"    # Landroid/net/LinkProperties;
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 1995
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    iget-object v1, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 1996
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v1

    .line 1995
    invoke-interface {v0, p1, p2, p3, v1}, Landroid/net/IConnectivityManager;->getRedactedLinkPropertiesForPackage(Landroid/net/LinkProperties;ILjava/lang/String;Ljava/lang/String;)Landroid/net/LinkProperties;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 1997
    :catch_d
    move-exception v0

    .line 1998
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getRedactedNetworkCapabilitiesForPackage(Landroid/net/NetworkCapabilities;ILjava/lang/String;)Landroid/net/NetworkCapabilities;
    .registers 6
    .param p1, "nc"    # Landroid/net/NetworkCapabilities;
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 2055
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    iget-object v1, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 2056
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v1

    .line 2055
    invoke-interface {v0, p1, p2, p3, v1}, Landroid/net/IConnectivityManager;->getRedactedNetworkCapabilitiesForPackage(Landroid/net/NetworkCapabilities;ILjava/lang/String;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 2057
    :catch_d
    move-exception v0

    .line 2058
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getRestrictBackgroundStatus()I
    .registers 3

    .line 6063
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getRestrictBackgroundStatusByCaller()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 6064
    :catch_7
    move-exception v0

    .line 6065
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getRoutingCoordinatorService()Landroid/os/IBinder;
    .registers 3

    .line 6829
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getRoutingCoordinatorService()Landroid/os/IBinder;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 6830
    :catch_7
    move-exception v0

    .line 6831
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getSupportedKeepalives()[I
    .registers 3

    .line 2723
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->getSupportedKeepalives()[I

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 2724
    :catch_7
    move-exception v0

    .line 2725
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getTetherableBluetoothRegexs()[Ljava/lang/String;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3405
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->getTetherableBluetoothRegexs()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public greylist getTetherableIfaces()[Ljava/lang/String;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3024
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->getTetherableIfaces()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public greylist getTetherableUsbRegexs()[Ljava/lang/String;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3368
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->getTetherableUsbRegexs()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public greylist getTetherableWifiRegexs()[Ljava/lang/String;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3386
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->getTetherableWifiRegexs()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o getTetheredDhcpRanges()[Ljava/lang/String;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3073
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getTetheredDhcpRanges is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist getTetheredIfaces()[Ljava/lang/String;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3039
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->getTetheredIfaces()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public greylist getTetheringErroredIfaces()[Ljava/lang/String;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3060
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->getTetheringErroredIfaces()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUidFirewallRule(II)I
    .registers 5
    .param p1, "chain"    # I
    .param p2, "uid"    # I

    .line 6698
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->getUidFirewallRule(II)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 6699
    :catch_7
    move-exception v0

    .line 6700
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isActiveNetworkMetered()Z
    .registers 3

    .line 3814
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->isActiveNetworkMetered()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 3815
    :catch_7
    move-exception v0

    .line 3816
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist isConnectivityServiceFeatureEnabledForTesting(Ljava/lang/String;)Z
    .registers 4
    .param p1, "featureFlag"    # Ljava/lang/String;

    .line 6858
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->isConnectivityServiceFeatureEnabledForTesting(Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 6859
    :catch_7
    move-exception v0

    .line 6860
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isDefaultNetworkActive()Z
    .registers 3

    .line 2927
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->isDefaultNetworkActive()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 2928
    :catch_7
    move-exception v0

    .line 2929
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist isFeatureEnabled(J)Z
    .registers 8
    .param p1, "connectivityManagerFeature"    # J

    .line 4893
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mEnabledConnectivityManagerFeaturesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4894
    :try_start_3
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mEnabledConnectivityManagerFeatures:Ljava/lang/Long;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_2a

    if-nez v1, :cond_18

    .line 4896
    :try_start_7
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    .line 4897
    invoke-interface {v1}, Landroid/net/IConnectivityManager;->getEnabledConnectivityManagerFeatures()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Landroid/net/ConnectivityManager;->mEnabledConnectivityManagerFeatures:Ljava/lang/Long;
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_13} :catch_14
    .catchall {:try_start_7 .. :try_end_13} :catchall_2a

    .line 4900
    goto :goto_18

    .line 4898
    :catch_14
    move-exception v1

    .line 4899
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_15
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 4902
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_18
    :goto_18
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mEnabledConnectivityManagerFeatures:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    and-long/2addr v1, p1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_27

    const/4 v1, 0x1

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    monitor-exit v0

    return v1

    .line 4903
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_15 .. :try_end_2c} :catchall_2a

    throw v1
.end method

.method public greylist-max-p isNetworkSupported(I)Z
    .registers 4
    .param p1, "networkType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3794
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->isNetworkSupported(I)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 3795
    :catch_7
    move-exception v0

    .line 3796
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isTetheringSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3156
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/TetheringManager;->isTetheringSupported()Z

    move-result v0

    return v0
.end method

.method public blacklist isUidNetworkingBlocked(IZ)Z
    .registers 5
    .param p1, "uid"    # I
    .param p2, "isNetworkMetered"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6803
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 6807
    invoke-static {}, Landroid/net/connectivity/android/net/NetworkStackBpfNetMaps;->getInstance()Landroid/net/connectivity/android/net/NetworkStackBpfNetMaps;

    move-result-object v0

    .line 6813
    .local v0, "reader":Landroid/net/connectivity/android/net/NetworkStackBpfNetMaps;
    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/android/net/NetworkStackBpfNetMaps;->isUidNetworkingBlocked(IZ)Z

    move-result v1

    return v1

    .line 6804
    .end local v0    # "reader":Landroid/net/connectivity/android/net/NetworkStackBpfNetMaps;
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "isUidNetworkingBlocked is not supported on pre-U devices"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist offerNetwork(ILandroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/android/net/INetworkOfferCallback;)V
    .registers 9
    .param p1, "providerId"    # I
    .param p2, "score"    # Landroid/net/NetworkScore;
    .param p3, "caps"    # Landroid/net/NetworkCapabilities;
    .param p4, "callback"    # Landroid/net/connectivity/android/net/INetworkOfferCallback;

    .line 3937
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const-string v1, "null score"

    .line 3938
    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkScore;

    const-string v2, "null caps"

    .line 3939
    invoke-static {p3, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkCapabilities;

    const-string v3, "null callback"

    .line 3940
    invoke-static {p4, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/android/net/INetworkOfferCallback;

    .line 3937
    invoke-interface {v0, p1, v1, v2, v3}, Landroid/net/IConnectivityManager;->offerNetwork(ILandroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/android/net/INetworkOfferCallback;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1d} :catch_1f

    .line 3943
    nop

    .line 3944
    return-void

    .line 3941
    :catch_1f
    move-exception v0

    .line 3942
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist onOttCallStateChanged(IZ)V
    .registers 5
    .param p1, "uid"    # I
    .param p2, "isAdded"    # Z

    .line 6942
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->onOttCallStateChanged(IZ)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 6945
    nop

    .line 6946
    return-void

    .line 6943
    :catch_7
    move-exception v0

    .line 6944
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist registerBestMatchingNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 11
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 5537
    iget-object v1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 5538
    .local v1, "nc":Landroid/net/NetworkCapabilities;
    new-instance v6, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v6, p3}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    .line 5539
    .local v6, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    sget-object v4, Landroid/net/NetworkRequest$Type;->LISTEN_FOR_BEST:Landroid/net/NetworkRequest$Type;

    const/4 v5, -0x1

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p2

    .end local p2    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v2, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-direct/range {v0 .. v6}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5540
    return-void
.end method

.method public whitelist registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 3
    .param p1, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 5406
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getDefaultHandler()Landroid/net/ConnectivityManager$CallbackHandler;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 5407
    return-void
.end method

.method public whitelist registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 4
    .param p1, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 5432
    const/4 v0, -0x1

    invoke-virtual {p0, v0, p1, p2}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallbackForUid(ILandroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 5433
    return-void
.end method

.method public blacklist registerDefaultNetworkCallbackForUid(ILandroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 13
    .param p1, "uid"    # I
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "handler"    # Landroid/os/Handler;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 5464
    new-instance v0, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v0, p3}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    move-object v8, v0

    .line 5465
    .local v8, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    sget-object v6, Landroid/net/NetworkRequest$Type;->TRACK_DEFAULT:Landroid/net/NetworkRequest$Type;

    const/4 v7, -0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move-object v4, p2

    .end local p1    # "uid":I
    .end local p2    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v2, "uid":I
    .local v4, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-direct/range {v1 .. v8}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(ILandroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5467
    return-void
.end method

.method public blacklist registerNetworkAgent(Landroid/net/INetworkAgent;Landroid/net/NetworkInfo;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;I)Landroid/net/connectivity/android/net/NetworkAndAgentRegistryParcelable;
    .registers 17
    .param p1, "na"    # Landroid/net/INetworkAgent;
    .param p2, "ni"    # Landroid/net/NetworkInfo;
    .param p3, "lp"    # Landroid/net/LinkProperties;
    .param p4, "nc"    # Landroid/net/NetworkCapabilities;
    .param p5, "score"    # Landroid/net/NetworkScore;
    .param p6, "config"    # Landroid/net/NetworkAgentConfig;
    .param p7, "providerId"    # I

    .line 3985
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    move-object v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Landroid/net/ConnectivityManager;->registerNetworkAgent(Landroid/net/INetworkAgent;Landroid/net/NetworkInfo;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/android/net/LocalNetworkConfig;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;I)Landroid/net/connectivity/android/net/NetworkAndAgentRegistryParcelable;

    move-result-object v5

    return-object v5
.end method

.method public blacklist registerNetworkAgent(Landroid/net/INetworkAgent;Landroid/net/NetworkInfo;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/android/net/LocalNetworkConfig;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;I)Landroid/net/connectivity/android/net/NetworkAndAgentRegistryParcelable;
    .registers 18
    .param p1, "na"    # Landroid/net/INetworkAgent;
    .param p2, "ni"    # Landroid/net/NetworkInfo;
    .param p3, "lp"    # Landroid/net/LinkProperties;
    .param p4, "nc"    # Landroid/net/NetworkCapabilities;
    .param p5, "localNetworkConfig"    # Landroid/net/connectivity/android/net/LocalNetworkConfig;
    .param p6, "score"    # Landroid/net/NetworkScore;
    .param p7, "config"    # Landroid/net/NetworkAgentConfig;
    .param p8, "providerId"    # I

    .line 4004
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    move-object v5, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-interface/range {v0 .. v8}, Landroid/net/IConnectivityManager;->registerNetworkAgent(Landroid/net/INetworkAgent;Landroid/net/NetworkInfo;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/NetworkScore;Landroid/net/connectivity/android/net/LocalNetworkConfig;Landroid/net/NetworkAgentConfig;I)Landroid/net/connectivity/android/net/NetworkAndAgentRegistryParcelable;

    move-result-object v0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v0

    .line 4006
    :catch_11
    move-exception v0

    .line 4007
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V
    .registers 7
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "operation"    # Landroid/app/PendingIntent;

    .line 5371
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 5372
    invoke-static {p2}, Landroid/net/ConnectivityManager;->checkPendingIntentNotNull(Landroid/app/PendingIntent;)V

    .line 5374
    :try_start_6
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    iget-object v1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object v2, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 5375
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 5376
    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 5374
    invoke-interface {v0, v1, p2, v2, v3}, Landroid/net/IConnectivityManager;->pendingListenForNetwork(Landroid/net/NetworkCapabilities;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_19} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_19} :catch_1b

    .line 5381
    nop

    .line 5382
    return-void

    .line 5379
    :catch_1b
    move-exception v0

    .line 5380
    .local v0, "e":Landroid/os/ServiceSpecificException;
    invoke-static {v0}, Landroid/net/ConnectivityManager;->convertServiceException(Landroid/os/ServiceSpecificException;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 5377
    .end local v0    # "e":Landroid/os/ServiceSpecificException;
    :catch_21
    move-exception v0

    .line 5378
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 4
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 5295
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getDefaultHandler()Landroid/net/ConnectivityManager$CallbackHandler;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 5296
    return-void
.end method

.method public whitelist registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 12
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 5323
    new-instance v0, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v0, p3}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    move-object v7, v0

    .line 5324
    .local v7, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    iget-object v2, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 5325
    .local v2, "nc":Landroid/net/NetworkCapabilities;
    sget-object v5, Landroid/net/NetworkRequest$Type;->LISTEN:Landroid/net/NetworkRequest$Type;

    const/4 v6, -0x1

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p2

    .end local p2    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v3, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-direct/range {v1 .. v7}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5326
    return-void
.end method

.method public whitelist registerNetworkProvider(Landroid/net/NetworkProvider;)I
    .registers 5
    .param p1, "provider"    # Landroid/net/NetworkProvider;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3872
    invoke-virtual {p1}, Landroid/net/NetworkProvider;->getProviderId()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_24

    .line 3877
    :try_start_7
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-virtual {p1}, Landroid/net/NetworkProvider;->getMessenger()Landroid/os/Messenger;

    move-result-object v1

    .line 3878
    invoke-virtual {p1}, Landroid/net/NetworkProvider;->getName()Ljava/lang/String;

    move-result-object v2

    .line 3877
    invoke-interface {v0, v1, v2}, Landroid/net/IConnectivityManager;->registerNetworkProvider(Landroid/os/Messenger;Ljava/lang/String;)I

    move-result v0

    .line 3879
    .local v0, "providerId":I
    invoke-virtual {p1, v0}, Landroid/net/NetworkProvider;->setProviderId(I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_18} :catch_1e

    .line 3882
    .end local v0    # "providerId":I
    nop

    .line 3883
    invoke-virtual {p1}, Landroid/net/NetworkProvider;->getProviderId()I

    move-result v0

    return v0

    .line 3880
    :catch_1e
    move-exception v0

    .line 3881
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 3873
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "NetworkProviders can only be registered once"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist registerQosCallback(Landroid/net/QosSocketInfo;Ljava/util/concurrent/Executor;Landroid/net/QosCallback;)V
    .registers 7
    .param p1, "socketInfo"    # Landroid/net/QosSocketInfo;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/QosCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6207
    const-string v0, "socketInfo must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6208
    const-string v0, "executor must be non-null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6209
    const-string v0, "callback must be non-null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6212
    :try_start_f
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mQosCallbackConnections:Ljava/util/List;

    monitor-enter v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_12} :catch_4a
    .catch Landroid/os/ServiceSpecificException; {:try_start_f .. :try_end_12} :catch_3a

    .line 6213
    :try_start_12
    invoke-direct {p0, p3}, Landroid/net/ConnectivityManager;->getQosCallbackConnection(Landroid/net/QosCallback;)Landroid/net/connectivity/android/net/QosCallbackConnection;

    move-result-object v1

    if-nez v1, :cond_2a

    .line 6214
    new-instance v1, Landroid/net/connectivity/android/net/QosCallbackConnection;

    invoke-direct {v1, p0, p3, p2}, Landroid/net/connectivity/android/net/QosCallbackConnection;-><init>(Landroid/net/ConnectivityManager;Landroid/net/QosCallback;Ljava/util/concurrent/Executor;)V

    .line 6216
    .local v1, "connection":Landroid/net/connectivity/android/net/QosCallbackConnection;
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mQosCallbackConnections:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6217
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v2, p1, v1}, Landroid/net/IConnectivityManager;->registerQosSocketCallback(Landroid/net/QosSocketInfo;Landroid/net/connectivity/android/net/IQosCallback;)V

    .line 6218
    .end local v1    # "connection":Landroid/net/connectivity/android/net/QosCallbackConnection;
    nop

    .line 6222
    monitor-exit v0

    goto :goto_58

    .line 6219
    :cond_2a
    const-string v1, "ConnectivityManager"

    const-string v2, "registerQosCallback: Callback already registered"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6220
    new-instance v1, Landroid/net/QosCallback$QosCallbackRegistrationException;

    invoke-direct {v1}, Landroid/net/QosCallback$QosCallbackRegistrationException;-><init>()V

    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "socketInfo":Landroid/net/QosSocketInfo;
    .end local p2    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "callback":Landroid/net/QosCallback;
    throw v1

    .line 6222
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "socketInfo":Landroid/net/QosSocketInfo;
    .restart local p2    # "executor":Ljava/util/concurrent/Executor;
    .restart local p3    # "callback":Landroid/net/QosCallback;
    :catchall_37
    move-exception v1

    monitor-exit v0
    :try_end_39
    .catchall {:try_start_12 .. :try_end_39} :catchall_37

    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "socketInfo":Landroid/net/QosSocketInfo;
    .end local p2    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "callback":Landroid/net/QosCallback;
    :try_start_39
    throw v1
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_3a} :catch_4a
    .catch Landroid/os/ServiceSpecificException; {:try_start_39 .. :try_end_3a} :catch_3a

    .line 6231
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "socketInfo":Landroid/net/QosSocketInfo;
    .restart local p2    # "executor":Ljava/util/concurrent/Executor;
    .restart local p3    # "callback":Landroid/net/QosCallback;
    :catch_3a
    move-exception v0

    .line 6232
    .local v0, "e":Landroid/os/ServiceSpecificException;
    const-string v1, "ConnectivityManager"

    const-string v2, "registerQosCallback: Error while registering "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6233
    invoke-virtual {p0, p3}, Landroid/net/ConnectivityManager;->unregisterQosCallback(Landroid/net/QosCallback;)V

    .line 6234
    invoke-static {v0}, Landroid/net/ConnectivityManager;->convertServiceException(Landroid/os/ServiceSpecificException;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 6223
    .end local v0    # "e":Landroid/os/ServiceSpecificException;
    :catch_4a
    move-exception v0

    .line 6224
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "ConnectivityManager"

    const-string v2, "registerQosCallback: Error while registering "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6229
    invoke-virtual {p0, p3}, Landroid/net/ConnectivityManager;->unregisterQosCallback(Landroid/net/QosCallback;)V

    .line 6230
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 6235
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_58
    nop

    .line 6236
    return-void
.end method

.method public blacklist registerQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;[B)V
    .registers 5
    .param p1, "pfd"    # Landroid/os/ParcelFileDescriptor;
    .param p2, "payload"    # [B

    .line 6904
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->registerQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;[B)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 6907
    nop

    .line 6908
    return-void

    .line 6905
    :catch_7
    move-exception v0

    .line 6906
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist registerSystemDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 11
    .param p1, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p2, "handler"    # Landroid/os/Handler;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 5507
    new-instance v0, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v0, p2}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    move-object v7, v0

    .line 5508
    .local v7, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    sget-object v5, Landroid/net/NetworkRequest$Type;->TRACK_SYSTEM_DEFAULT:Landroid/net/NetworkRequest$Type;

    const/4 v6, -0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p1

    .end local p1    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v3, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-direct/range {v1 .. v7}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5510
    return-void
.end method

.method public whitelist registerTetheringEventCallback(Ljava/util/concurrent/Executor;Landroid/net/ConnectivityManager$OnTetheringEventCallback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/ConnectivityManager$OnTetheringEventCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3314
    const-string v0, "OnTetheringEventCallback cannot be null."

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3316
    new-instance v0, Landroid/net/ConnectivityManager$4;

    invoke-direct {v0, p0, p2}, Landroid/net/ConnectivityManager$4;-><init>(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$OnTetheringEventCallback;)V

    .line 3324
    .local v0, "tetherCallback":Landroid/net/TetheringManager$TetheringEventCallback;
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mTetheringEventCallbacks:Landroid/util/ArrayMap;

    monitor-enter v1

    .line 3325
    :try_start_d
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mTetheringEventCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2, p2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3326
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v2

    invoke-virtual {v2, p1, v0}, Landroid/net/TetheringManager;->registerTetheringEventCallback(Ljava/util/concurrent/Executor;Landroid/net/TetheringManager$TetheringEventCallback;)V

    .line 3327
    monitor-exit v1

    .line 3328
    return-void

    .line 3327
    :catchall_1b
    move-exception v2

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_1b

    throw v2
.end method

.method public whitelist releaseNetworkRequest(Landroid/app/PendingIntent;)V
    .registers 4
    .param p1, "operation"    # Landroid/app/PendingIntent;

    .line 5248
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 5249
    invoke-static {p1}, Landroid/net/ConnectivityManager;->checkPendingIntentNotNull(Landroid/app/PendingIntent;)V

    .line 5251
    :try_start_6
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->releasePendingNetworkRequest(Landroid/app/PendingIntent;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_d

    .line 5254
    nop

    .line 5255
    return-void

    .line 5252
    :catch_d
    move-exception v0

    .line 5253
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeDefaultNetworkActiveListener(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V
    .registers 6
    .param p1, "l"    # Landroid/net/ConnectivityManager$OnNetworkActiveListener;

    .line 2903
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mNetworkActivityListeners:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 2904
    :try_start_3
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mNetworkActivityListeners:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/INetworkActivityListener;
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_28

    .line 2905
    .local v1, "rl":Landroid/net/connectivity/android/net/INetworkActivityListener;
    if-eqz v1, :cond_20

    .line 2909
    :try_start_d
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v2, v1}, Landroid/net/IConnectivityManager;->unregisterNetworkActivityListener(Landroid/net/connectivity/android/net/INetworkActivityListener;)V

    .line 2910
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mNetworkActivityListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_17} :catch_1a
    .catchall {:try_start_d .. :try_end_17} :catchall_28

    .line 2913
    nop

    .line 2914
    .end local v1    # "rl":Landroid/net/connectivity/android/net/INetworkActivityListener;
    :try_start_18
    monitor-exit v0

    .line 2915
    return-void

    .line 2911
    .restart local v1    # "rl":Landroid/net/connectivity/android/net/INetworkActivityListener;
    :catch_1a
    move-exception v2

    .line 2912
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "l":Landroid/net/ConnectivityManager$OnNetworkActiveListener;
    throw v3

    .line 2906
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "l":Landroid/net/ConnectivityManager$OnNetworkActiveListener;
    :cond_20
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Listener was not registered."

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "l":Landroid/net/ConnectivityManager$OnNetworkActiveListener;
    throw v2

    .line 2914
    .end local v1    # "rl":Landroid/net/connectivity/android/net/INetworkActivityListener;
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "l":Landroid/net/ConnectivityManager$OnNetworkActiveListener;
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_18 .. :try_end_2a} :catchall_28

    throw v1
.end method

.method public blacklist removeUidFromMeteredNetworkAllowList(I)V
    .registers 5
    .param p1, "uid"    # I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6590
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const/16 v1, 0xa

    const/4 v2, 0x2

    invoke-interface {v0, v1, p1, v2}, Landroid/net/IConnectivityManager;->setUidFirewallRule(III)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_a

    .line 6593
    nop

    .line 6594
    return-void

    .line 6591
    :catch_a
    move-exception v0

    .line 6592
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist removeUidFromMeteredNetworkDenyList(I)V
    .registers 5
    .param p1, "uid"    # I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6649
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const/16 v1, 0xb

    const/4 v2, 0x1

    invoke-interface {v0, v1, p1, v2}, Landroid/net/IConnectivityManager;->setUidFirewallRule(III)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_a

    .line 6652
    nop

    .line 6653
    return-void

    .line 6650
    :catch_a
    move-exception v0

    .line 6651
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist replaceFirewallChain(I[I)V
    .registers 5
    .param p1, "chain"    # I
    .param p2, "uids"    # [I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6770
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6772
    :try_start_3
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->replaceFirewallChain(I[I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_a

    .line 6775
    nop

    .line 6776
    return-void

    .line 6773
    :catch_a
    move-exception v0

    .line 6774
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist reportBadNetwork(Landroid/net/Network;)V
    .registers 4
    .param p1, "network"    # Landroid/net/Network;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3664
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 3668
    :try_start_3
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Landroid/net/IConnectivityManager;->reportNetworkConnectivity(Landroid/net/Network;Z)V

    .line 3669
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/net/IConnectivityManager;->reportNetworkConnectivity(Landroid/net/Network;Z)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_f} :catch_11

    .line 3672
    nop

    .line 3673
    return-void

    .line 3670
    :catch_11
    move-exception v0

    .line 3671
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o reportInetCondition(II)V
    .registers 5
    .param p1, "networkType"    # I
    .param p2, "percentage"    # I

    .line 3643
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 3645
    :try_start_3
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->reportInetCondition(II)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_a

    .line 3648
    nop

    .line 3649
    return-void

    .line 3646
    :catch_a
    move-exception v0

    .line 3647
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist reportNetworkConnectivity(Landroid/net/Network;Z)V
    .registers 5
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "hasConnectivity"    # Z

    .line 3687
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 3689
    :try_start_3
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->reportNetworkConnectivity(Landroid/net/Network;Z)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_a

    .line 3692
    nop

    .line 3693
    return-void

    .line 3690
    :catch_a
    move-exception v0

    .line 3691
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist requestBackgroundNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 11
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "handler"    # Landroid/os/Handler;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6369
    iget-object v1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 6370
    .local v1, "nc":Landroid/net/NetworkCapabilities;
    sget-object v4, Landroid/net/NetworkRequest$Type;->BACKGROUND_REQUEST:Landroid/net/NetworkRequest$Type;

    new-instance v6, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v6, p3}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    const/4 v3, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move-object v2, p2

    .end local p2    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v2, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-direct/range {v0 .. v6}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 6372
    return-void
.end method

.method public whitelist requestBandwidthUpdate(Landroid/net/Network;)Z
    .registers 4
    .param p1, "network"    # Landroid/net/Network;

    .line 5556
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->requestBandwidthUpdate(Landroid/net/Network;)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 5557
    :catch_7
    move-exception v0

    .line 5558
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist requestNetwork(Landroid/net/NetworkRequest;IILandroid/os/Handler;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 14
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "timeoutMs"    # I
    .param p3, "legacyType"    # I
    .param p4, "handler"    # Landroid/os/Handler;
    .param p5, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4935
    const/4 v0, -0x1

    if-eq p3, v0, :cond_15

    .line 4938
    new-instance v0, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v0, p4}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    move-object v7, v0

    .line 4939
    .local v7, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    iget-object v2, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 4940
    .local v2, "nc":Landroid/net/NetworkCapabilities;
    sget-object v5, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    move-object v1, p0

    move v4, p2

    move v6, p3

    move-object v3, p5

    .end local p2    # "timeoutMs":I
    .end local p3    # "legacyType":I
    .end local p5    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v3, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v4, "timeoutMs":I
    .local v6, "legacyType":I
    invoke-direct/range {v1 .. v7}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 4941
    return-void

    .line 4936
    .end local v2    # "nc":Landroid/net/NetworkCapabilities;
    .end local v3    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .end local v4    # "timeoutMs":I
    .end local v6    # "legacyType":I
    .end local v7    # "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    .restart local p2    # "timeoutMs":I
    .restart local p3    # "legacyType":I
    .restart local p5    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    :cond_15
    move v4, p2

    move v6, p3

    .end local p2    # "timeoutMs":I
    .end local p3    # "legacyType":I
    .restart local v4    # "timeoutMs":I
    .restart local v6    # "legacyType":I
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string p3, "TYPE_NONE is meaningless legacy type"

    invoke-direct {p2, p3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public whitelist requestNetwork(Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V
    .registers 7
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "operation"    # Landroid/app/PendingIntent;

    .line 5222
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 5223
    invoke-static {p2}, Landroid/net/ConnectivityManager;->checkPendingIntentNotNull(Landroid/app/PendingIntent;)V

    .line 5225
    :try_start_6
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    iget-object v1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object v2, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 5226
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 5227
    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 5225
    invoke-interface {v0, v1, p2, v2, v3}, Landroid/net/IConnectivityManager;->pendingRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/lang/String;)Landroid/net/NetworkRequest;
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_19} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_19} :catch_1b

    .line 5232
    nop

    .line 5233
    return-void

    .line 5230
    :catch_1b
    move-exception v0

    .line 5231
    .local v0, "e":Landroid/os/ServiceSpecificException;
    invoke-static {v0}, Landroid/net/ConnectivityManager;->convertServiceException(Landroid/os/ServiceSpecificException;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 5228
    .end local v0    # "e":Landroid/os/ServiceSpecificException;
    :catch_21
    move-exception v0

    .line 5229
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 4
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 5024
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getDefaultHandler()Landroid/net/ConnectivityManager$CallbackHandler;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 5025
    return-void
.end method

.method public whitelist requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;I)V
    .registers 11
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "timeoutMs"    # I

    .line 5113
    invoke-static {p3}, Landroid/net/ConnectivityManager;->checkTimeout(I)V

    .line 5114
    iget-object v1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 5115
    .local v1, "nc":Landroid/net/NetworkCapabilities;
    sget-object v4, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    .line 5116
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getDefaultHandler()Landroid/net/ConnectivityManager$CallbackHandler;

    move-result-object v6

    .line 5115
    const/4 v5, -0x1

    move-object v0, p0

    move-object v2, p2

    move v3, p3

    .end local p2    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .end local p3    # "timeoutMs":I
    .local v2, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v3, "timeoutMs":I
    invoke-direct/range {v0 .. v6}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5117
    return-void
.end method

.method public whitelist requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .registers 12
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 5044
    new-instance v0, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v0, p3}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    move-object v7, v0

    .line 5045
    .local v7, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    iget-object v2, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 5046
    .local v2, "nc":Landroid/net/NetworkCapabilities;
    sget-object v5, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    const/4 v6, -0x1

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p2

    .end local p2    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v3, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-direct/range {v1 .. v7}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5047
    return-void
.end method

.method public whitelist requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;I)V
    .registers 13
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "timeoutMs"    # I

    .line 5140
    invoke-static {p4}, Landroid/net/ConnectivityManager;->checkTimeout(I)V

    .line 5141
    new-instance v0, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v0, p3}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    move-object v7, v0

    .line 5142
    .local v7, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    iget-object v2, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 5143
    .local v2, "nc":Landroid/net/NetworkCapabilities;
    sget-object v5, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    const/4 v6, -0x1

    move-object v1, p0

    move-object v3, p2

    move v4, p4

    .end local p2    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .end local p4    # "timeoutMs":I
    .local v3, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v4, "timeoutMs":I
    invoke-direct/range {v1 .. v7}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5144
    return-void
.end method

.method public greylist requestRouteToHost(II)Z
    .registers 4
    .param p1, "networkType"    # I
    .param p2, "hostAddress"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2753
    invoke-static {p2}, Landroid/net/NetworkUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/net/ConnectivityManager;->requestRouteToHostAddress(ILjava/net/InetAddress;)Z

    move-result v0

    return v0
.end method

.method public greylist requestRouteToHostAddress(ILjava/net/InetAddress;)Z
    .registers 7
    .param p1, "networkType"    # I
    .param p2, "hostAddress"    # Ljava/net/InetAddress;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2778
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->checkLegacyRoutingApiAccess()V

    .line 2780
    :try_start_3
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-virtual {p2}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v1

    iget-object v2, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    .line 2781
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/ConnectivityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 2780
    invoke-interface {v0, p1, v1, v2, v3}, Landroid/net/IConnectivityManager;->requestRouteToHostAddress(I[BLjava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_19} :catch_1a

    return v0

    .line 2782
    :catch_1a
    move-exception v0

    .line 2783
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist reserveNetwork(Landroid/net/NetworkRequest;Landroid/os/Handler;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 12
    .param p1, "request"    # Landroid/net/NetworkRequest;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 5079
    new-instance v0, Landroid/net/ConnectivityManager$CallbackHandler;

    invoke-direct {v0, p2}, Landroid/net/ConnectivityManager$CallbackHandler;-><init>(Landroid/os/Handler;)V

    move-object v7, v0

    .line 5080
    .local v7, "cbHandler":Landroid/net/ConnectivityManager$CallbackHandler;
    iget-object v2, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 5081
    .local v2, "nc":Landroid/net/NetworkCapabilities;
    sget-object v5, Landroid/net/NetworkRequest$Type;->RESERVATION:Landroid/net/NetworkRequest$Type;

    const/4 v6, -0x1

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p3

    .end local p3    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    .local v3, "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-direct/range {v1 .. v7}, Landroid/net/ConnectivityManager;->sendRequestForNetwork(Landroid/net/NetworkCapabilities;Landroid/net/ConnectivityManager$NetworkCallback;ILandroid/net/NetworkRequest$Type;ILandroid/net/ConnectivityManager$CallbackHandler;)Landroid/net/NetworkRequest;

    .line 5082
    return-void
.end method

.method public blacklist setAcceptPartialConnectivity(Landroid/net/Network;ZZ)V
    .registers 6
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "accept"    # Z
    .param p3, "always"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 5671
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/IConnectivityManager;->setAcceptPartialConnectivity(Landroid/net/Network;ZZ)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5674
    nop

    .line 5675
    return-void

    .line 5672
    :catch_7
    move-exception v0

    .line 5673
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o setAcceptUnvalidated(Landroid/net/Network;ZZ)V
    .registers 6
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "accept"    # Z
    .param p3, "always"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 5642
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/IConnectivityManager;->setAcceptUnvalidated(Landroid/net/Network;ZZ)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5645
    nop

    .line 5646
    return-void

    .line 5643
    :catch_7
    move-exception v0

    .line 5644
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setAirplaneMode(Z)V
    .registers 4
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3851
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->setAirplaneMode(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3854
    nop

    .line 3855
    return-void

    .line 3852
    :catch_7
    move-exception v0

    .line 3853
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o setAvoidUnvalidated(Landroid/net/Network;)V
    .registers 4
    .param p1, "network"    # Landroid/net/Network;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 5695
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->setAvoidUnvalidated(Landroid/net/Network;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5698
    nop

    .line 5699
    return-void

    .line 5696
    :catch_7
    move-exception v0

    .line 5697
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist setBackgroundDataSetting(Z)V
    .registers 2
    .param p1, "allowBackgroundData"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2824
    return-void
.end method

.method public blacklist setDataSaverEnabled(Z)V
    .registers 4
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6545
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->setDataSaverEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 6548
    nop

    .line 6549
    return-void

    .line 6546
    :catch_7
    move-exception v0

    .line 6547
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setFirewallChainEnabled(IZ)V
    .registers 5
    .param p1, "chain"    # I
    .param p2, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6725
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->setFirewallChainEnabled(IZ)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 6728
    nop

    .line 6729
    return-void

    .line 6726
    :catch_7
    move-exception v0

    .line 6727
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o setGlobalProxy(Landroid/net/ProxyInfo;)V
    .registers 4
    .param p1, "p"    # Landroid/net/ProxyInfo;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 3718
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->setGlobalProxy(Landroid/net/ProxyInfo;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3721
    nop

    .line 3722
    return-void

    .line 3719
    :catch_7
    move-exception v0

    .line 3720
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setLegacyLockdownVpnEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 1725
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->setLegacyLockdownVpnEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1728
    nop

    .line 1729
    return-void

    .line 1726
    :catch_7
    move-exception v0

    .line 1727
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setNetworkPreference(I)V
    .registers 2
    .param p1, "preference"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1486
    return-void
.end method

.method public whitelist setOemNetworkPreference(Landroid/net/OemNetworkPreferences;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .registers 8
    .param p1, "preference"    # Landroid/net/OemNetworkPreferences;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "listener"    # Ljava/lang/Runnable;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6397
    const-string v0, "OemNetworkPreferences must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6398
    if-eqz p3, :cond_c

    .line 6399
    const-string v0, "Executor must be non-null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6401
    :cond_c
    if-nez p3, :cond_10

    const/4 v0, 0x0

    goto :goto_15

    .line 6402
    :cond_10
    new-instance v0, Landroid/net/ConnectivityManager$6;

    invoke-direct {v0, p0, p2, p3}, Landroid/net/ConnectivityManager$6;-><init>(Landroid/net/ConnectivityManager;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    :goto_15
    nop

    .line 6410
    .local v0, "listenerInternal":Landroid/net/connectivity/android/net/IOnCompleteListener;
    :try_start_16
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v1, p1, v0}, Landroid/net/IConnectivityManager;->setOemNetworkPreference(Landroid/net/OemNetworkPreferences;Landroid/net/connectivity/android/net/IOnCompleteListener;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1b} :catch_1d

    .line 6414
    nop

    .line 6415
    return-void

    .line 6411
    :catch_1d
    move-exception v1

    .line 6412
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setOemNetworkPreference() failed for preference: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/OemNetworkPreferences;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ConnectivityManager"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6413
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public blacklist setProfileNetworkPreference(Landroid/os/UserHandle;ILjava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .registers 7
    .param p1, "profile"    # Landroid/os/UserHandle;
    .param p2, "preference"    # I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "listener"    # Ljava/lang/Runnable;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 6446
    new-instance v0, Landroid/net/ProfileNetworkPreference$Builder;

    invoke-direct {v0}, Landroid/net/ProfileNetworkPreference$Builder;-><init>()V

    .line 6448
    .local v0, "preferenceBuilder":Landroid/net/ProfileNetworkPreference$Builder;
    invoke-virtual {v0, p2}, Landroid/net/ProfileNetworkPreference$Builder;->setPreference(I)Landroid/net/ProfileNetworkPreference$Builder;

    .line 6449
    if-eqz p2, :cond_e

    .line 6450
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/ProfileNetworkPreference$Builder;->setPreferenceEnterpriseId(I)Landroid/net/ProfileNetworkPreference$Builder;

    .line 6452
    :cond_e
    nop

    .line 6453
    invoke-virtual {v0}, Landroid/net/ProfileNetworkPreference$Builder;->build()Landroid/net/ProfileNetworkPreference;

    move-result-object v1

    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 6452
    invoke-virtual {p0, p1, v1, p3, p4}, Landroid/net/ConnectivityManager;->setProfileNetworkPreferences(Landroid/os/UserHandle;Ljava/util/List;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    .line 6454
    return-void
.end method

.method public blacklist setProfileNetworkPreferences(Landroid/os/UserHandle;Ljava/util/List;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .registers 8
    .param p1, "profile"    # Landroid/os/UserHandle;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "listener"    # Ljava/lang/Runnable;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            "Ljava/util/List<",
            "Landroid/net/ProfileNetworkPreference;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 6484
    .local p2, "profileNetworkPreferences":Ljava/util/List;, "Ljava/util/List<Landroid/net/ProfileNetworkPreference;>;"
    if-eqz p4, :cond_7

    .line 6485
    const-string v0, "Pass a non-null executor, or a null listener"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6488
    :cond_7
    if-nez p4, :cond_b

    .line 6489
    const/4 v0, 0x0

    .local v0, "proxy":Landroid/net/connectivity/android/net/IOnCompleteListener;
    goto :goto_10

    .line 6491
    .end local v0    # "proxy":Landroid/net/connectivity/android/net/IOnCompleteListener;
    :cond_b
    new-instance v0, Landroid/net/ConnectivityManager$7;

    invoke-direct {v0, p0, p3, p4}, Landroid/net/ConnectivityManager$7;-><init>(Landroid/net/ConnectivityManager;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    .line 6499
    .restart local v0    # "proxy":Landroid/net/connectivity/android/net/IOnCompleteListener;
    :goto_10
    :try_start_10
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v1, p1, p2, v0}, Landroid/net/IConnectivityManager;->setProfileNetworkPreferences(Landroid/os/UserHandle;Ljava/util/List;Landroid/net/connectivity/android/net/IOnCompleteListener;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_17

    .line 6502
    nop

    .line 6503
    return-void

    .line 6500
    :catch_17
    move-exception v1

    .line 6501
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public greylist-max-o setProvisioningNotificationVisible(ZILjava/lang/String;)V
    .registers 6
    .param p1, "visible"    # Z
    .param p2, "networkType"    # I
    .param p3, "action"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3830
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/IConnectivityManager;->setProvisioningNotificationVisible(ZILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3833
    nop

    .line 3834
    return-void

    .line 3831
    :catch_7
    move-exception v0

    .line 3832
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setRequireVpnForUids(ZLjava/util/Collection;)V
    .registers 6
    .param p1, "requireVpn"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Collection<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 1628
    .local p2, "ranges":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/util/Range<Ljava/lang/Integer;>;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1633
    invoke-static {p2}, Landroid/net/ConnectivityManager;->getUidRangeArray(Ljava/util/Collection;)[Landroid/net/UidRange;

    move-result-object v0

    .line 1635
    .local v0, "rangesArray":[Landroid/net/UidRange;
    :try_start_7
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v1, p1, v0}, Landroid/net/IConnectivityManager;->setRequireVpnForUids(Z[Landroid/net/UidRange;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    .line 1638
    nop

    .line 1639
    return-void

    .line 1636
    :catch_e
    move-exception v1

    .line 1637
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public blacklist setTestAllowBadWifiUntil(J)V
    .registers 5
    .param p1, "timeMs"    # J

    .line 5711
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->setTestAllowBadWifiUntil(J)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5714
    nop

    .line 5715
    return-void

    .line 5712
    :catch_7
    move-exception v0

    .line 5713
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setTestLowTcpPollingTimerForKeepalive(J)V
    .registers 5
    .param p1, "timeMs"    # J

    .line 1686
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->setTestLowTcpPollingTimerForKeepalive(J)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1689
    nop

    .line 1690
    return-void

    .line 1687
    :catch_7
    move-exception v0

    .line 1688
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setUidFirewallRule(III)V
    .registers 6
    .param p1, "chain"    # I
    .param p2, "uid"    # I
    .param p3, "rule"    # I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6674
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/IConnectivityManager;->setUidFirewallRule(III)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 6677
    nop

    .line 6678
    return-void

    .line 6675
    :catch_7
    move-exception v0

    .line 6676
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist setUsbTethering(Z)I
    .registers 3
    .param p1, "enable"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3429
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/TetheringManager;->setUsbTethering(Z)I

    move-result v0

    return v0
.end method

.method public blacklist setVpnDefaultForUids(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 6
    .param p1, "session"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 1667
    .local p2, "ranges":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/util/Range<Ljava/lang/Integer;>;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1668
    invoke-static {p2}, Landroid/net/ConnectivityManager;->getUidRangeArray(Ljava/util/Collection;)[Landroid/net/UidRange;

    move-result-object v0

    .line 1670
    .local v0, "rangesArray":[Landroid/net/UidRange;
    :try_start_7
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v1, p1, v0}, Landroid/net/IConnectivityManager;->setVpnNetworkPreference(Ljava/lang/String;[Landroid/net/UidRange;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    .line 1673
    nop

    .line 1674
    return-void

    .line 1671
    :catch_e
    move-exception v1

    .line 1672
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public whitelist shouldAvoidBadWifi()Z
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5770
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->shouldAvoidBadWifi()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 5771
    :catch_7
    move-exception v0

    .line 5772
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist simulateDataStall(IJLandroid/net/Network;Landroid/os/PersistableBundle;)V
    .registers 12
    .param p1, "detectionMethod"    # I
    .param p2, "timestampMillis"    # J
    .param p4, "network"    # Landroid/net/Network;
    .param p5, "extras"    # Landroid/os/PersistableBundle;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 6165
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_2} :catch_d

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    .end local p1    # "detectionMethod":I
    .end local p2    # "timestampMillis":J
    .end local p4    # "network":Landroid/net/Network;
    .end local p5    # "extras":Landroid/os/PersistableBundle;
    .local v1, "detectionMethod":I
    .local v2, "timestampMillis":J
    .local v4, "network":Landroid/net/Network;
    .local v5, "extras":Landroid/os/PersistableBundle;
    :try_start_6
    invoke-interface/range {v0 .. v5}, Landroid/net/IConnectivityManager;->simulateDataStall(IJLandroid/net/Network;Landroid/os/PersistableBundle;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_9} :catch_a

    .line 6168
    goto :goto_16

    .line 6166
    :catch_a
    move-exception v0

    move-object p1, v0

    goto :goto_13

    .end local v1    # "detectionMethod":I
    .end local v2    # "timestampMillis":J
    .end local v4    # "network":Landroid/net/Network;
    .end local v5    # "extras":Landroid/os/PersistableBundle;
    .restart local p1    # "detectionMethod":I
    .restart local p2    # "timestampMillis":J
    .restart local p4    # "network":Landroid/net/Network;
    .restart local p5    # "extras":Landroid/os/PersistableBundle;
    :catch_d
    move-exception v0

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    move-object p1, v0

    .line 6167
    .end local p2    # "timestampMillis":J
    .end local p4    # "network":Landroid/net/Network;
    .end local p5    # "extras":Landroid/os/PersistableBundle;
    .restart local v1    # "detectionMethod":I
    .restart local v2    # "timestampMillis":J
    .restart local v4    # "network":Landroid/net/Network;
    .restart local v5    # "extras":Landroid/os/PersistableBundle;
    .local p1, "e":Landroid/os/RemoteException;
    :goto_13
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 6169
    .end local p1    # "e":Landroid/os/RemoteException;
    :goto_16
    return-void
.end method

.method public greylist-max-o startCaptivePortalApp(Landroid/net/Network;)V
    .registers 4
    .param p1, "network"    # Landroid/net/Network;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 5735
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->startCaptivePortalApp(Landroid/net/Network;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5738
    nop

    .line 5739
    return-void

    .line 5736
    :catch_7
    move-exception v0

    .line 5737
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist startCaptivePortalApp(Landroid/net/Network;Landroid/os/Bundle;)V
    .registers 5
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "appExtras"    # Landroid/os/Bundle;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5754
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IConnectivityManager;->startCaptivePortalAppInternal(Landroid/net/Network;Landroid/os/Bundle;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5757
    nop

    .line 5758
    return-void

    .line 5755
    :catch_7
    move-exception v0

    .line 5756
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-r startNattKeepalive(Landroid/net/Network;ILandroid/net/ConnectivityManager$PacketKeepaliveCallback;Ljava/net/InetAddress;ILjava/net/InetAddress;)Landroid/net/ConnectivityManager$PacketKeepalive;
    .registers 16
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "intervalSeconds"    # I
    .param p3, "callback"    # Landroid/net/ConnectivityManager$PacketKeepaliveCallback;
    .param p4, "srcAddr"    # Ljava/net/InetAddress;
    .param p5, "srcPort"    # I
    .param p6, "dstAddr"    # Ljava/net/InetAddress;

    .line 2579
    new-instance v0, Landroid/net/ConnectivityManager$PacketKeepalive;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, Landroid/net/ConnectivityManager$PacketKeepalive;-><init>(Landroid/net/ConnectivityManager;Landroid/net/Network;Landroid/net/ConnectivityManager$PacketKeepaliveCallback;Landroid/net/ConnectivityManager-IA;)V

    move-object v1, v0

    .line 2581
    .local v1, "k":Landroid/net/ConnectivityManager$PacketKeepalive;
    :try_start_7
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-static {v1}, Landroid/net/ConnectivityManager$PacketKeepalive;->-$$Nest$fgetmCallback(Landroid/net/ConnectivityManager$PacketKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    move-result-object v5

    .line 2582
    invoke-virtual {p4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_15} :catch_20

    .line 2581
    move-object v3, p1

    move v4, p2

    move v7, p5

    .end local p1    # "network":Landroid/net/Network;
    .end local p2    # "intervalSeconds":I
    .end local p5    # "srcPort":I
    .local v3, "network":Landroid/net/Network;
    .local v4, "intervalSeconds":I
    .local v7, "srcPort":I
    :try_start_18
    invoke-interface/range {v2 .. v8}, Landroid/net/IConnectivityManager;->startNattKeepalive(Landroid/net/Network;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1b} :catch_1d

    .line 2586
    nop

    .line 2587
    return-object v1

    .line 2583
    :catch_1d
    move-exception v0

    move-object p1, v0

    goto :goto_25

    .end local v3    # "network":Landroid/net/Network;
    .end local v4    # "intervalSeconds":I
    .end local v7    # "srcPort":I
    .restart local p1    # "network":Landroid/net/Network;
    .restart local p2    # "intervalSeconds":I
    .restart local p5    # "srcPort":I
    :catch_20
    move-exception v0

    move-object v3, p1

    move v4, p2

    move v7, p5

    move-object p1, v0

    .line 2584
    .end local p2    # "intervalSeconds":I
    .end local p5    # "srcPort":I
    .restart local v3    # "network":Landroid/net/Network;
    .restart local v4    # "intervalSeconds":I
    .restart local v7    # "srcPort":I
    .local p1, "e":Landroid/os/RemoteException;
    :goto_25
    const-string p2, "ConnectivityManager"

    const-string p5, "Error starting packet keepalive: "

    invoke-static {p2, p5, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2585
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2
.end method

.method public blacklist startOrGetTestNetworkManager()Landroid/net/TestNetworkManager;
    .registers 4

    .line 6129
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->startOrGetTestNetworkService()Landroid/os/IBinder;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_11

    .line 6132
    .local v0, "tnBinder":Landroid/os/IBinder;
    nop

    .line 6134
    new-instance v1, Landroid/net/TestNetworkManager;

    invoke-static {v0}, Landroid/net/connectivity/android/net/ITestNetworkManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/ITestNetworkManager;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/TestNetworkManager;-><init>(Landroid/net/connectivity/android/net/ITestNetworkManager;)V

    return-object v1

    .line 6130
    .end local v0    # "tnBinder":Landroid/os/IBinder;
    :catch_11
    move-exception v0

    .line 6131
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist startTethering(IZLandroid/net/ConnectivityManager$OnStartTetheringCallback;)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "showProvisioningUi"    # Z
    .param p3, "callback"    # Landroid/net/ConnectivityManager$OnStartTetheringCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3192
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/net/ConnectivityManager;->startTethering(IZLandroid/net/ConnectivityManager$OnStartTetheringCallback;Landroid/os/Handler;)V

    .line 3193
    return-void
.end method

.method public whitelist startTethering(IZLandroid/net/ConnectivityManager$OnStartTetheringCallback;Landroid/os/Handler;)V
    .registers 9
    .param p1, "type"    # I
    .param p2, "showProvisioningUi"    # Z
    .param p3, "callback"    # Landroid/net/ConnectivityManager$OnStartTetheringCallback;
    .param p4, "handler"    # Landroid/os/Handler;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3221
    const-string v0, "OnStartTetheringCallback cannot be null."

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3223
    new-instance v0, Landroid/net/ConnectivityManager$2;

    invoke-direct {v0, p0, p4}, Landroid/net/ConnectivityManager$2;-><init>(Landroid/net/ConnectivityManager;Landroid/os/Handler;)V

    .line 3234
    .local v0, "executor":Ljava/util/concurrent/Executor;
    new-instance v1, Landroid/net/ConnectivityManager$3;

    invoke-direct {v1, p0, p3}, Landroid/net/ConnectivityManager$3;-><init>(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$OnStartTetheringCallback;)V

    .line 3246
    .local v1, "tetheringCallback":Landroid/net/TetheringManager$StartTetheringCallback;
    new-instance v2, Landroid/net/TetheringManager$TetheringRequest$Builder;

    invoke-direct {v2, p1}, Landroid/net/TetheringManager$TetheringRequest$Builder;-><init>(I)V

    .line 3247
    invoke-virtual {v2, p2}, Landroid/net/TetheringManager$TetheringRequest$Builder;->setShouldShowEntitlementUi(Z)Landroid/net/TetheringManager$TetheringRequest$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/TetheringManager$TetheringRequest$Builder;->build()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v2

    .line 3249
    .local v2, "request":Landroid/net/TetheringManager$TetheringRequest;
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v3

    invoke-virtual {v3, v2, v0, v1}, Landroid/net/TetheringManager;->startTethering(Landroid/net/TetheringManager$TetheringRequest;Ljava/util/concurrent/Executor;Landroid/net/TetheringManager$StartTetheringCallback;)V

    .line 3250
    return-void
.end method

.method public greylist startUsingNetworkFeature(ILjava/lang/String;)I
    .registers 11
    .param p1, "networkType"    # I
    .param p2, "feature"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2113
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->checkLegacyRoutingApiAccess()V

    .line 2114
    invoke-direct {p0, p1, p2}, Landroid/net/ConnectivityManager;->networkCapabilitiesForFeature(ILjava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 2115
    .local v0, "netCap":Landroid/net/NetworkCapabilities;
    const/4 v1, 0x3

    if-nez v0, :cond_2d

    .line 2116
    const-string v2, "ConnectivityManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t satisfy startUsingNetworkFeature for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2118
    return v1

    .line 2121
    :cond_2d
    const/4 v2, 0x0

    .line 2122
    .local v2, "request":Landroid/net/NetworkRequest;
    sget-object v3, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    monitor-enter v3

    .line 2123
    :try_start_31
    sget-object v4, Landroid/net/ConnectivityManager;->sLegacyRequests:Ljava/util/HashMap;

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/ConnectivityManager$LegacyRequest;

    .line 2124
    .local v4, "l":Landroid/net/ConnectivityManager$LegacyRequest;
    const/4 v5, 0x1

    if-eqz v4, :cond_62

    .line 2125
    const-string v1, "ConnectivityManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "renewing startUsingNetworkFeature request "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v4, Landroid/net/ConnectivityManager$LegacyRequest;->networkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2126
    invoke-direct {p0, v4}, Landroid/net/ConnectivityManager;->renewRequestLocked(Landroid/net/ConnectivityManager$LegacyRequest;)V

    .line 2127
    iget-object v1, v4, Landroid/net/ConnectivityManager$LegacyRequest;->currentNetwork:Landroid/net/Network;

    if-eqz v1, :cond_60

    .line 2128
    monitor-exit v3

    const/4 v1, 0x0

    return v1

    .line 2130
    :cond_60
    monitor-exit v3

    return v5

    .line 2134
    :cond_62
    invoke-direct {p0, v0}, Landroid/net/ConnectivityManager;->requestNetworkForFeatureLocked(Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest;

    move-result-object v6

    move-object v2, v6

    .line 2135
    .end local v4    # "l":Landroid/net/ConnectivityManager$LegacyRequest;
    monitor-exit v3
    :try_end_68
    .catchall {:try_start_31 .. :try_end_68} :catchall_8b

    .line 2136
    if-eqz v2, :cond_83

    .line 2137
    const-string v1, "ConnectivityManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "starting startUsingNetworkFeature for request "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2138
    return v5

    .line 2140
    :cond_83
    const-string v3, "ConnectivityManager"

    const-string v4, " request Failed"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2141
    return v1

    .line 2135
    :catchall_8b
    move-exception v1

    :try_start_8c
    monitor-exit v3
    :try_end_8d
    .catchall {:try_start_8c .. :try_end_8d} :catchall_8b

    throw v1
.end method

.method public whitelist stopTethering(I)V
    .registers 3
    .param p1, "type"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3268
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/TetheringManager;->stopTethering(I)V

    .line 3269
    return-void
.end method

.method public greylist stopUsingNetworkFeature(ILjava/lang/String;)I
    .registers 8
    .param p1, "networkType"    # I
    .param p2, "feature"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2170
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->checkLegacyRoutingApiAccess()V

    .line 2171
    invoke-direct {p0, p1, p2}, Landroid/net/ConnectivityManager;->networkCapabilitiesForFeature(ILjava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 2172
    .local v0, "netCap":Landroid/net/NetworkCapabilities;
    const-string v1, ", "

    const-string v2, "ConnectivityManager"

    if-nez v0, :cond_2d

    .line 2173
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t satisfy stopUsingNetworkFeature for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2175
    const/4 v1, -0x1

    return v1

    .line 2178
    :cond_2d
    invoke-direct {p0, v0}, Landroid/net/ConnectivityManager;->removeRequestForFeature(Landroid/net/NetworkCapabilities;)Z

    move-result v3

    if-eqz v3, :cond_51

    .line 2179
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stopUsingNetworkFeature for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2181
    :cond_51
    const/4 v1, 0x1

    return v1
.end method

.method public blacklist systemReady()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 1355
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0}, Landroid/net/IConnectivityManager;->systemReady()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1358
    nop

    .line 1359
    return-void

    .line 1356
    :catch_7
    move-exception v0

    .line 1357
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-r tether(Ljava/lang/String;)I
    .registers 3
    .param p1, "iface"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3105
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/TetheringManager;->tether(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist unofferNetwork(Landroid/net/connectivity/android/net/INetworkOfferCallback;)V
    .registers 4
    .param p1, "callback"    # Landroid/net/connectivity/android/net/INetworkOfferCallback;

    .line 3955
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/android/net/INetworkOfferCallback;

    invoke-interface {v0, v1}, Landroid/net/IConnectivityManager;->unofferNetwork(Landroid/net/connectivity/android/net/INetworkOfferCallback;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 3958
    nop

    .line 3959
    return-void

    .line 3956
    :catch_d
    move-exception v0

    .line 3957
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist unregisterNetworkCallback(Landroid/app/PendingIntent;)V
    .registers 2
    .param p1, "operation"    # Landroid/app/PendingIntent;

    .line 5617
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->releaseNetworkRequest(Landroid/app/PendingIntent;)V

    .line 5618
    return-void
.end method

.method public whitelist unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 7
    .param p1, "networkCallback"    # Landroid/net/ConnectivityManager$NetworkCallback;

    .line 5575
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->printStackTrace()V

    .line 5576
    invoke-static {p1}, Landroid/net/ConnectivityManager;->checkCallbackNotNull(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 5577
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5580
    .local v0, "reqs":Ljava/util/List;, "Ljava/util/List<Landroid/net/NetworkRequest;>;"
    sget-object v1, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    monitor-enter v1

    .line 5581
    :try_start_e
    invoke-static {p1}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fgetnetworkRequest(Landroid/net/ConnectivityManager$NetworkCallback;)Landroid/net/NetworkRequest;

    move-result-object v2

    if-eqz v2, :cond_75

    .line 5584
    invoke-static {p1}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fgetnetworkRequest(Landroid/net/ConnectivityManager$NetworkCallback;)Landroid/net/NetworkRequest;

    move-result-object v2

    sget-object v3, Landroid/net/ConnectivityManager;->ALREADY_UNREGISTERED:Landroid/net/NetworkRequest;

    if-ne v2, v3, :cond_25

    .line 5585
    const-string v2, "ConnectivityManager"

    const-string v3, "NetworkCallback was already unregistered"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5586
    monitor-exit v1

    return-void

    .line 5588
    :cond_25
    sget-object v2, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 5589
    .local v3, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p1, :cond_4a

    .line 5590
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/NetworkRequest;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5592
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;>;"
    :cond_4a
    goto :goto_2f

    .line 5594
    :cond_4b
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/NetworkRequest;
    :try_end_5b
    .catchall {:try_start_e .. :try_end_5b} :catchall_7d

    .line 5596
    .local v3, "r":Landroid/net/NetworkRequest;
    :try_start_5b
    iget-object v4, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v4, v3}, Landroid/net/IConnectivityManager;->releaseNetworkRequest(Landroid/net/NetworkRequest;)V
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_5b .. :try_end_60} :catch_68
    .catchall {:try_start_5b .. :try_end_60} :catchall_7d

    .line 5599
    nop

    .line 5601
    :try_start_61
    sget-object v4, Landroid/net/ConnectivityManager;->sCallbacks:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5602
    nop

    .end local v3    # "r":Landroid/net/NetworkRequest;
    goto :goto_4f

    .line 5597
    .restart local v3    # "r":Landroid/net/NetworkRequest;
    :catch_68
    move-exception v2

    .line 5598
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v4

    .end local v0    # "reqs":Ljava/util/List;, "Ljava/util/List<Landroid/net/NetworkRequest;>;"
    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    throw v4

    .line 5603
    .end local v2    # "e":Landroid/os/RemoteException;
    .end local v3    # "r":Landroid/net/NetworkRequest;
    .restart local v0    # "reqs":Ljava/util/List;, "Ljava/util/List<Landroid/net/NetworkRequest;>;"
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    :cond_6e
    sget-object v2, Landroid/net/ConnectivityManager;->ALREADY_UNREGISTERED:Landroid/net/NetworkRequest;

    invoke-static {p1, v2}, Landroid/net/ConnectivityManager$NetworkCallback;->-$$Nest$fputnetworkRequest(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/net/NetworkRequest;)V

    .line 5604
    monitor-exit v1

    .line 5605
    return-void

    .line 5582
    :cond_75
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "NetworkCallback was not registered"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "reqs":Ljava/util/List;, "Ljava/util/List<Landroid/net/NetworkRequest;>;"
    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    throw v2

    .line 5604
    .restart local v0    # "reqs":Ljava/util/List;, "Ljava/util/List<Landroid/net/NetworkRequest;>;"
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "networkCallback":Landroid/net/ConnectivityManager$NetworkCallback;
    :catchall_7d
    move-exception v2

    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_61 .. :try_end_7f} :catchall_7d

    throw v2
.end method

.method public whitelist unregisterNetworkProvider(Landroid/net/NetworkProvider;)V
    .registers 4
    .param p1, "provider"    # Landroid/net/NetworkProvider;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3898
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-virtual {p1}, Landroid/net/NetworkProvider;->getMessenger()Landroid/os/Messenger;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/IConnectivityManager;->unregisterNetworkProvider(Landroid/os/Messenger;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_f

    .line 3901
    nop

    .line 3902
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/net/NetworkProvider;->setProviderId(I)V

    .line 3903
    return-void

    .line 3899
    :catch_f
    move-exception v0

    .line 3900
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist unregisterQosCallback(Landroid/net/QosCallback;)V
    .registers 6
    .param p1, "callback"    # Landroid/net/QosCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6250
    const-string v0, "The callback must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6252
    :try_start_5
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mQosCallbackConnections:Ljava/util/List;

    monitor-enter v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_28

    .line 6253
    :try_start_8
    invoke-direct {p0, p1}, Landroid/net/ConnectivityManager;->getQosCallbackConnection(Landroid/net/QosCallback;)Landroid/net/connectivity/android/net/QosCallbackConnection;

    move-result-object v1

    .line 6254
    .local v1, "connection":Landroid/net/connectivity/android/net/QosCallbackConnection;
    if-eqz v1, :cond_1c

    .line 6255
    invoke-virtual {v1}, Landroid/net/connectivity/android/net/QosCallbackConnection;->stopReceivingMessages()V

    .line 6256
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v2, v1}, Landroid/net/IConnectivityManager;->unregisterQosCallback(Landroid/net/connectivity/android/net/IQosCallback;)V

    .line 6257
    iget-object v2, p0, Landroid/net/ConnectivityManager;->mQosCallbackConnections:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_23

    .line 6259
    :cond_1c
    const-string v2, "ConnectivityManager"

    const-string v3, "unregisterQosCallback: Callback not registered"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6261
    .end local v1    # "connection":Landroid/net/connectivity/android/net/QosCallbackConnection;
    :goto_23
    monitor-exit v0

    .line 6265
    goto :goto_33

    .line 6261
    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_25

    .end local p0    # "this":Landroid/net/ConnectivityManager;
    .end local p1    # "callback":Landroid/net/QosCallback;
    :try_start_27
    throw v1
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_28} :catch_28

    .line 6262
    .restart local p0    # "this":Landroid/net/ConnectivityManager;
    .restart local p1    # "callback":Landroid/net/QosCallback;
    :catch_28
    move-exception v0

    .line 6263
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "ConnectivityManager"

    const-string v2, "unregisterQosCallback: Error while unregistering "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6264
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 6266
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_33
    return-void
.end method

.method public blacklist unregisterQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;)V
    .registers 4
    .param p1, "pfd"    # Landroid/os/ParcelFileDescriptor;

    .line 6922
    :try_start_0
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mService:Landroid/net/IConnectivityManager;

    invoke-interface {v0, p1}, Landroid/net/IConnectivityManager;->unregisterQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 6925
    nop

    .line 6926
    return-void

    .line 6923
    :catch_7
    move-exception v0

    .line 6924
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist unregisterTetheringEventCallback(Landroid/net/ConnectivityManager$OnTetheringEventCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/net/ConnectivityManager$OnTetheringEventCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3344
    const-string v0, "The callback must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3345
    iget-object v0, p0, Landroid/net/ConnectivityManager;->mTetheringEventCallbacks:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 3346
    :try_start_8
    iget-object v1, p0, Landroid/net/ConnectivityManager;->mTetheringEventCallbacks:Landroid/util/ArrayMap;

    .line 3347
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/TetheringManager$TetheringEventCallback;

    .line 3348
    .local v1, "tetherCallback":Landroid/net/TetheringManager$TetheringEventCallback;
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/net/TetheringManager;->unregisterTetheringEventCallback(Landroid/net/TetheringManager$TetheringEventCallback;)V

    .line 3349
    .end local v1    # "tetherCallback":Landroid/net/TetheringManager$TetheringEventCallback;
    monitor-exit v0

    .line 3350
    return-void

    .line 3349
    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_19

    throw v1
.end method

.method public greylist untether(Ljava/lang/String;)I
    .registers 3
    .param p1, "iface"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3130
    invoke-direct {p0}, Landroid/net/ConnectivityManager;->getTetheringManager()Landroid/net/TetheringManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/TetheringManager;->untether(Ljava/lang/String;)I

    move-result v0

    return v0
.end method
