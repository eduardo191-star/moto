.class public Landroid/net/wifi/WifiManager;
.super Ljava/lang/Object;
.source "WifiManager.java"


# annotations
.annotation runtime Landroid/annotation/RestrictedForEnvironment;
    environments = {
        "SDK Runtime"
    }
    from = 0x22
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;,
        Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;,
        Landroid/net/wifi/WifiManager$AddNetworkResult;,
        Landroid/net/wifi/WifiManager$NetworkRequestMatchCallbackProxy;,
        Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;,
        Landroid/net/wifi/WifiManager$OnWifiActivityEnergyInfoProxy;,
        Landroid/net/wifi/WifiManager$OnWifiActivityEnergyInfoListener;,
        Landroid/net/wifi/WifiManager$OnDriverCountryCodeChangedProxy;,
        Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;,
        Landroid/net/wifi/WifiManager$OnWifiNetworkStateChangedProxy;,
        Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;,
        Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;,
        Landroid/net/wifi/WifiManager$WifiStateChangedListenerProxy;,
        Landroid/net/wifi/WifiManager$WifiStateChangedListener;,
        Landroid/net/wifi/WifiManager$CoexCallback;,
        Landroid/net/wifi/WifiManager$SoftApCallbackProxy;,
        Landroid/net/wifi/WifiManager$SoftApCallback;,
        Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;,
        Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;,
        Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;,
        Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserver;,
        Landroid/net/wifi/WifiManager$ActionListenerProxy;,
        Landroid/net/wifi/WifiManager$ActionListener;,
        Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;,
        Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;,
        Landroid/net/wifi/WifiManager$WpsCallback;,
        Landroid/net/wifi/WifiManager$WifiLock;,
        Landroid/net/wifi/WifiManager$OnWifiLowLatencyLockProxy;,
        Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;,
        Landroid/net/wifi/WifiManager$MulticastLock;,
        Landroid/net/wifi/WifiManager$ProvisioningCallbackProxy;,
        Landroid/net/wifi/WifiManager$TrafficStateCallbackProxy;,
        Landroid/net/wifi/WifiManager$TrafficStateCallback;,
        Landroid/net/wifi/WifiManager$EasyConnectCallbackProxy;,
        Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;,
        Landroid/net/wifi/WifiManager$ScanResultsCallback;,
        Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;,
        Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListenerProxy;,
        Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;,
        Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;,
        Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;,
        Landroid/net/wifi/WifiManager$LocalOnlyConnectionStatusListenerProxy;,
        Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;,
        Landroid/net/wifi/WifiManager$PnoScanResultsCallbackProxy;,
        Landroid/net/wifi/WifiManager$PnoScanResultsCallback;,
        Landroid/net/wifi/WifiManager$WifiConnectedNetworkScorerProxy;,
        Landroid/net/wifi/WifiManager$WifiConnectedNetworkScorer;,
        Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListenerProxy;,
        Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;,
        Landroid/net/wifi/WifiManager$TwtCallbackProxy;,
        Landroid/net/wifi/WifiManager$TwtCapabilities;,
        Landroid/net/wifi/WifiManager$SendDhcpHostnameRestriction;,
        Landroid/net/wifi/WifiManager$InterfaceCreationImpact;,
        Landroid/net/wifi/WifiManager$WifiInterfaceType;,
        Landroid/net/wifi/WifiManager$DialogReply;,
        Landroid/net/wifi/WifiManager$DialogType;,
        Landroid/net/wifi/WifiManager$ScoreUpdateObserverProxy;,
        Landroid/net/wifi/WifiManager$ScoreUpdateObserver;,
        Landroid/net/wifi/WifiManager$VerboseLoggingLevel;,
        Landroid/net/wifi/WifiManager$EasyConnectCryptographyCurve;,
        Landroid/net/wifi/WifiManager$EasyConnectNetworkRole;,
        Landroid/net/wifi/WifiManager$DeviceMobilityState;,
        Landroid/net/wifi/WifiManager$LocalOnlyHotspotSubscription;,
        Landroid/net/wifi/WifiManager$LocalOnlyHotspotReservation;,
        Landroid/net/wifi/WifiManager$ActionListenerFailureReason;,
        Landroid/net/wifi/WifiManager$CoexRestriction;,
        Landroid/net/wifi/WifiManager$NetworkRequestUserSelectionCallbackProxy;,
        Landroid/net/wifi/WifiManager$NetworkRequestUserSelectionCallback;,
        Landroid/net/wifi/WifiManager$RoamingMode;,
        Landroid/net/wifi/WifiManager$MloMode;,
        Landroid/net/wifi/WifiManager$QosRequestStatus;,
        Landroid/net/wifi/WifiManager$WifiMultiInternetMode;,
        Landroid/net/wifi/WifiManager$IfaceIpMode;,
        Landroid/net/wifi/WifiManager$SapClientBlockedReason;,
        Landroid/net/wifi/WifiManager$SapStartFailure;,
        Landroid/net/wifi/WifiManager$WifiApState;,
        Landroid/net/wifi/WifiManager$WifiState;,
        Landroid/net/wifi/WifiManager$ApiType;,
        Landroid/net/wifi/WifiManager$ActionAfterRemovingSuggestion;,
        Landroid/net/wifi/WifiManager$PnoScanState;,
        Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatus;,
        Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusCode;,
        Landroid/net/wifi/WifiManager$LocalOnlyConnectionStatusCode;,
        Landroid/net/wifi/WifiManager$SuggestionConnectionStatusCode;,
        Landroid/net/wifi/WifiManager$NetworkSuggestionsStatusCode;
    }
.end annotation


# static fields
.field public static final blacklist ACTION_DISMISS_DIALOG:Ljava/lang/String; = "android.net.wifi.action.DISMISS_DIALOG"

.field public static final blacklist ACTION_LAUNCH_DIALOG:Ljava/lang/String; = "android.net.wifi.action.LAUNCH_DIALOG"

.field public static final whitelist ACTION_LINK_CONFIGURATION_CHANGED:Ljava/lang/String; = "android.net.wifi.LINK_CONFIGURATION_CHANGED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_NETWORK_SETTINGS_RESET:Ljava/lang/String; = "android.net.wifi.action.NETWORK_SETTINGS_RESET"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final greylist-max-o ACTION_PASSPOINT_DEAUTH_IMMINENT:Ljava/lang/String; = "android.net.wifi.action.PASSPOINT_DEAUTH_IMMINENT"

.field public static final greylist-max-o ACTION_PASSPOINT_ICON:Ljava/lang/String; = "android.net.wifi.action.PASSPOINT_ICON"

.field public static final whitelist ACTION_PASSPOINT_LAUNCH_OSU_VIEW:Ljava/lang/String; = "android.net.wifi.action.PASSPOINT_LAUNCH_OSU_VIEW"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final greylist-max-o ACTION_PASSPOINT_OSU_PROVIDERS_LIST:Ljava/lang/String; = "android.net.wifi.action.PASSPOINT_OSU_PROVIDERS_LIST"

.field public static final greylist-max-o ACTION_PASSPOINT_SUBSCRIPTION_REMEDIATION:Ljava/lang/String; = "android.net.wifi.action.PASSPOINT_SUBSCRIPTION_REMEDIATION"

.field public static final whitelist ACTION_PICK_WIFI_NETWORK:Ljava/lang/String; = "android.net.wifi.PICK_WIFI_NETWORK"

.field public static final whitelist ACTION_REFRESH_USER_PROVISIONING:Ljava/lang/String; = "android.net.wifi.action.REFRESH_USER_PROVISIONING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_REMOVE_SUGGESTION_DISCONNECT:I = 0x2

.field public static final whitelist ACTION_REMOVE_SUGGESTION_LINGER:I = 0x1

.field public static final whitelist ACTION_REQUEST_DISABLE:Ljava/lang/String; = "android.net.wifi.action.REQUEST_DISABLE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_REQUEST_ENABLE:Ljava/lang/String; = "android.net.wifi.action.REQUEST_ENABLE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_REQUEST_SCAN_ALWAYS_AVAILABLE:Ljava/lang/String; = "android.net.wifi.action.REQUEST_SCAN_ALWAYS_AVAILABLE"

.field public static final whitelist ACTION_WIFI_NETWORK_SUGGESTION_POST_CONNECTION:Ljava/lang/String; = "android.net.wifi.action.WIFI_NETWORK_SUGGESTION_POST_CONNECTION"

.field public static final whitelist ACTION_WIFI_SCAN_AVAILABILITY_CHANGED:Ljava/lang/String; = "android.net.wifi.action.WIFI_SCAN_AVAILABILITY_CHANGED"

.field public static final blacklist ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

.field public static final whitelist API_ADD_NETWORK:I = 0xa
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_ALLOW_AUTOJOIN:I = 0xc
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_AUTOJOIN_GLOBAL:I = 0x5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_CONNECT_CONFIG:I = 0xd
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_CONNECT_NETWORK_ID:I = 0xe
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_DISABLE_NETWORK:I = 0xf
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist API_DISCONNECT:I = 0x27
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_ENABLE_NETWORK:I = 0x10
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_FORGET:I = 0x11
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist API_MAX:I = 0x28

.field public static final whitelist API_P2P_CANCEL_CONNECT:I = 0x1a
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_CONNECT:I = 0x19
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_CREATE_GROUP:I = 0x1b
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_CREATE_GROUP_P2P_CONFIG:I = 0x1c
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_DISCOVER_PEERS:I = 0x15
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_DISCOVER_PEERS_ON_SOCIAL_CHANNELS:I = 0x16
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_DISCOVER_PEERS_ON_SPECIFIC_FREQUENCY:I = 0x17
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_DISCOVER_PEERS_WITH_CONFIG_PARAMS:I = 0x25
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_REMOVE_GROUP:I = 0x1d
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_SET_CHANNELS:I = 0x20
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_START_LISTENING:I = 0x1e
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_STOP_LISTENING:I = 0x1f
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_P2P_STOP_PEER_DISCOVERY:I = 0x18
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SAVE:I = 0x12
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SCANNING_ENABLED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_NETWORK_SELECTION_CONFIG:I = 0x8
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_ONE_SHOT_SCREEN_ON_CONNECTIVITY_SCAN_DELAY:I = 0x7
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_PNO_SCAN_ENABLED:I = 0x24
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_PNO_SCAN_SCHEDULE:I = 0x26
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_SCAN_SCHEDULE:I = 0x6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_TDLS_ENABLED:I = 0x22
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_TDLS_ENABLED_WITH_MAC_ADDRESS:I = 0x23
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SET_THIRD_PARTY_APPS_ENABLING_WIFI_CONFIRMATION_DIALOG:I = 0x9
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_SOFT_AP:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_START_LOCAL_ONLY_HOTSPOT:I = 0x14
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_START_SCAN:I = 0x13
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_TETHERED_HOTSPOT:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_UPDATE_NETWORK:I = 0xb
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_WIFI_ENABLED:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist API_WIFI_SCANNER_START_SCAN:I = 0x21
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final greylist-max-o BATCHED_SCAN_RESULTS_AVAILABLE_ACTION:Ljava/lang/String; = "android.net.wifi.BATCHED_RESULTS"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist CHANGE_REASON_ADDED:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANGE_REASON_CONFIG_CHANGE:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANGE_REASON_REMOVED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CHANNEL_DATA_KEY_FREQUENCY_MHZ:Ljava/lang/String; = "CHANNEL_DATA_KEY_FREQUENCY_MHZ"

.field public static final whitelist CHANNEL_DATA_KEY_NUM_AP:Ljava/lang/String; = "CHANNEL_DATA_KEY_NUM_AP"

.field public static final whitelist COEX_RESTRICTION_SOFTAP:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist COEX_RESTRICTION_WIFI_AWARE:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist COEX_RESTRICTION_WIFI_DIRECT:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CONFIGURED_NETWORKS_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.CONFIGURED_NETWORKS_CHANGE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final greylist-max-o DEFAULT_POOR_NETWORK_AVOIDANCE_ENABLED:Z = false

.field public static final whitelist DEVICE_MOBILITY_STATE_HIGH_MVMT:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DEVICE_MOBILITY_STATE_LOW_MVMT:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DEVICE_MOBILITY_STATE_STATIONARY:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DEVICE_MOBILITY_STATE_UNKNOWN:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist DIALOG_REPLY_CANCELLED:I = 0x3

.field public static final blacklist DIALOG_REPLY_NEGATIVE:I = 0x1

.field public static final blacklist DIALOG_REPLY_NEUTRAL:I = 0x2

.field public static final blacklist DIALOG_REPLY_POSITIVE:I = 0x0

.field public static final blacklist DIALOG_TYPE_P2P_INVITATION_RECEIVED:I = 0x3

.field public static final blacklist DIALOG_TYPE_P2P_INVITATION_SENT:I = 0x2

.field public static final blacklist DIALOG_TYPE_SIMPLE:I = 0x1

.field public static final blacklist DIALOG_TYPE_UNKNOWN:I = 0x0

.field public static final whitelist EASY_CONNECT_CRYPTOGRAPHY_CURVE_BRAINPOOLP256R1:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EASY_CONNECT_CRYPTOGRAPHY_CURVE_BRAINPOOLP384R1:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EASY_CONNECT_CRYPTOGRAPHY_CURVE_BRAINPOOLP512R1:I = 0x5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EASY_CONNECT_CRYPTOGRAPHY_CURVE_PRIME256V1:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EASY_CONNECT_CRYPTOGRAPHY_CURVE_SECP384R1:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EASY_CONNECT_CRYPTOGRAPHY_CURVE_SECP521R1:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final blacklist EASY_CONNECT_DEVICE_INFO_MAXIMUM_LENGTH:I = 0x28

.field public static final whitelist EASY_CONNECT_NETWORK_ROLE_AP:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EASY_CONNECT_NETWORK_ROLE_STA:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ERROR_AUTHENTICATING:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o ERROR_AUTH_FAILURE_EAP_FAILURE:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o ERROR_AUTH_FAILURE_NONE:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o ERROR_AUTH_FAILURE_TIMEOUT:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o ERROR_AUTH_FAILURE_WRONG_PSWD:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o EXTRA_ANQP_ELEMENT_DATA:Ljava/lang/String; = "android.net.wifi.extra.ANQP_ELEMENT_DATA"

.field public static final whitelist EXTRA_BSSID:Ljava/lang/String; = "bssid"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o EXTRA_BSSID_LONG:Ljava/lang/String; = "android.net.wifi.extra.BSSID_LONG"

.field public static final whitelist EXTRA_CHANGE_REASON:Ljava/lang/String; = "changeReason"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist EXTRA_CLOSE_SYSTEM_DIALOGS_EXCEPT_WIFI:Ljava/lang/String; = "android.net.wifi.extra.CLOSE_SYSTEM_DIALOGS_EXCEPT_WIFI"

.field public static final greylist-max-o EXTRA_DELAY:Ljava/lang/String; = "android.net.wifi.extra.DELAY"

.field public static final blacklist EXTRA_DIALOG_ID:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_ID"

.field public static final blacklist EXTRA_DIALOG_LIST_CONTENTS:Ljava/lang/String; = "android.net.wifi.extra.EXTRA_DIALOG_LIST_CONTENTS"

.field public static final blacklist EXTRA_DIALOG_LIST_LABELS:Ljava/lang/String; = "android.net.wifi.extra.EXTRA_DIALOG_LIST_LABELS"

.field public static final blacklist EXTRA_DIALOG_MESSAGE:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_MESSAGE"

.field public static final blacklist EXTRA_DIALOG_MESSAGE_URL:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_MESSAGE_URL"

.field public static final blacklist EXTRA_DIALOG_MESSAGE_URL_END:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_MESSAGE_URL_END"

.field public static final blacklist EXTRA_DIALOG_MESSAGE_URL_START:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_MESSAGE_URL_START"

.field public static final blacklist EXTRA_DIALOG_NEGATIVE_BUTTON_TEXT:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_NEGATIVE_BUTTON_TEXT"

.field public static final blacklist EXTRA_DIALOG_NEUTRAL_BUTTON_TEXT:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_NEUTRAL_BUTTON_TEXT"

.field public static final blacklist EXTRA_DIALOG_POSITIVE_BUTTON_TEXT:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_POSITIVE_BUTTON_TEXT"

.field public static final blacklist EXTRA_DIALOG_TIMEOUT_MS:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_TIMEOUT_MS"

.field public static final blacklist EXTRA_DIALOG_TITLE:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_TITLE"

.field public static final blacklist EXTRA_DIALOG_TYPE:Ljava/lang/String; = "android.net.wifi.extra.DIALOG_TYPE"

.field public static final greylist-max-o EXTRA_ESS:Ljava/lang/String; = "android.net.wifi.extra.ESS"

.field public static final greylist-max-o EXTRA_FILENAME:Ljava/lang/String; = "android.net.wifi.extra.FILENAME"

.field public static final greylist-max-o EXTRA_ICON:Ljava/lang/String; = "android.net.wifi.extra.ICON"

.field public static final whitelist EXTRA_LINK_PROPERTIES:Ljava/lang/String; = "android.net.wifi.extra.LINK_PROPERTIES"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_MULTIPLE_NETWORKS_CHANGED:Ljava/lang/String; = "multipleChanges"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o EXTRA_NETWORK_CAPABILITIES:Ljava/lang/String; = "networkCapabilities"

.field public static final whitelist EXTRA_NETWORK_INFO:Ljava/lang/String; = "networkInfo"

.field public static final whitelist EXTRA_NETWORK_SUGGESTION:Ljava/lang/String; = "android.net.wifi.extra.NETWORK_SUGGESTION"

.field public static final whitelist EXTRA_NEW_RSSI:Ljava/lang/String; = "newRssi"

.field public static final whitelist EXTRA_NEW_STATE:Ljava/lang/String; = "newState"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_OSU_NETWORK:Ljava/lang/String; = "android.net.wifi.extra.OSU_NETWORK"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist EXTRA_P2P_DEVICE_NAME:Ljava/lang/String; = "android.net.wifi.extra.P2P_DEVICE_NAME"

.field public static final blacklist EXTRA_P2P_DISPLAY_PASSWORD:Ljava/lang/String; = "android.net.wifi.extra.P2P_DISPLAY_PASSWORD"

.field public static final blacklist EXTRA_P2P_DISPLAY_PIN:Ljava/lang/String; = "android.net.wifi.extra.P2P_DISPLAY_PIN"

.field public static final blacklist EXTRA_P2P_PASSWORD_REQUESTED:Ljava/lang/String; = "android.net.wifi.extra.P2P_PASSWORD_REQUESTED"

.field public static final blacklist EXTRA_P2P_PIN_REQUESTED:Ljava/lang/String; = "android.net.wifi.extra.P2P_PIN_REQUESTED"

.field public static final blacklist EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE:Ljava/lang/String; = "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

.field public static final whitelist EXTRA_PREVIOUS_WIFI_AP_STATE:Ljava/lang/String; = "previous_wifi_state"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_PREVIOUS_WIFI_STATE:Ljava/lang/String; = "previous_wifi_state"

.field public static final whitelist EXTRA_RESULTS_UPDATED:Ljava/lang/String; = "resultsUpdated"

.field public static final whitelist EXTRA_SCAN_AVAILABLE:Ljava/lang/String; = "android.net.wifi.extra.SCAN_AVAILABLE"

.field public static final greylist-max-o EXTRA_SUBSCRIPTION_REMEDIATION_METHOD:Ljava/lang/String; = "android.net.wifi.extra.SUBSCRIPTION_REMEDIATION_METHOD"

.field public static final whitelist EXTRA_SUPPLICANT_CONNECTED:Ljava/lang/String; = "connected"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_SUPPLICANT_ERROR:Ljava/lang/String; = "supplicantError"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o EXTRA_SUPPLICANT_ERROR_REASON:Ljava/lang/String; = "supplicantErrorReason"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_URL:Ljava/lang/String; = "android.net.wifi.extra.URL"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_AP_FAILURE_REASON:Ljava/lang/String; = "android.net.wifi.extra.WIFI_AP_FAILURE_REASON"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_AP_INTERFACE_NAME:Ljava/lang/String; = "android.net.wifi.extra.WIFI_AP_INTERFACE_NAME"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_AP_MODE:Ljava/lang/String; = "android.net.wifi.extra.WIFI_AP_MODE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_AP_STATE:Ljava/lang/String; = "wifi_state"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_CONFIGURATION:Ljava/lang/String; = "wifiConfiguration"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_CREDENTIAL_EVENT_TYPE:Ljava/lang/String; = "et"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_CREDENTIAL_SSID:Ljava/lang/String; = "ssid"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_INFO:Ljava/lang/String; = "wifiInfo"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist EXTRA_WIFI_STATE:Ljava/lang/String; = "wifi_state"

.field public static final whitelist FLAG_SEND_DHCP_HOSTNAME_RESTRICTION_OPEN:I = 0x1

.field public static final whitelist FLAG_SEND_DHCP_HOSTNAME_RESTRICTION_SECURE:I = 0x2

.field public static final whitelist IFACE_IP_MODE_CONFIGURATION_ERROR:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist IFACE_IP_MODE_LOCAL_ONLY:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist IFACE_IP_MODE_TETHERED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist IFACE_IP_MODE_UNSPECIFIED:I = -0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist INVALID_DIALOG_ID:I = -0x1

.field public static final greylist-max-r LINK_CONFIGURATION_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.LINK_CONFIGURATION_CHANGED"

.field private static final greylist-max-o MAX_ACTIVE_LOCKS:I = 0x32

.field private static final blacklist MAX_POLICIES_PER_QOS_REQUEST:I = 0x10

.field private static final greylist MAX_RSSI:I = -0x37

.field private static final greylist MIN_RSSI:I = -0x64

.field public static final whitelist MLO_MODE_DEFAULT:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist MLO_MODE_HIGH_THROUGHPUT:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist MLO_MODE_LOW_LATENCY:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist MLO_MODE_LOW_POWER:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist NETWORK_IDS_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.NETWORK_IDS_CHANGED"

.field public static final whitelist NETWORK_STATE_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.STATE_CHANGE"

.field public static final blacklist NETWORK_SUGGESTIONS_MAX_PER_APP_HIGH_RAM:I = 0x400

.field public static final blacklist NETWORK_SUGGESTIONS_MAX_PER_APP_LOW_RAM:I = 0x100

.field public static final blacklist NOT_OVERRIDE_EXISTING_NETWORKS_ON_RESTORE:J = 0xdfea96dL

.field public static final whitelist PASSPOINT_HOME_NETWORK:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PASSPOINT_ROAMING_NETWORK:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PNO_SCAN_STATE_DISABLED_UNTIL_REBOOT:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PNO_SCAN_STATE_DISABLED_UNTIL_WIFI_TOGGLE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist PNO_SCAN_STATE_ENABLED:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist QOS_REQUEST_STATUS_ALREADY_ACTIVE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist QOS_REQUEST_STATUS_FAILURE_UNKNOWN:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist QOS_REQUEST_STATUS_INSUFFICIENT_RESOURCES:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist QOS_REQUEST_STATUS_INVALID_PARAMETERS:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist QOS_REQUEST_STATUS_TRACKING:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ROAMING_MODE_AGGRESSIVE:I = 0x2

.field public static final whitelist ROAMING_MODE_NONE:I = 0x0

.field public static final whitelist ROAMING_MODE_NORMAL:I = 0x1

.field public static final whitelist RSSI_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.RSSI_CHANGED"

.field public static final greylist-max-r RSSI_LEVELS:I = 0x5

.field public static final whitelist SAP_CLIENT_BLOCK_REASON_CODE_BLOCKED_BY_USER:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SAP_CLIENT_BLOCK_REASON_CODE_NO_MORE_STAS:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist SAP_CLIENT_DISCONNECT_REASON_CODE_UNSPECIFIED:I = 0x2

.field public static final whitelist SAP_START_FAILURE_GENERAL:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SAP_START_FAILURE_NO_CHANNEL:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SAP_START_FAILURE_UNSUPPORTED_CONFIGURATION:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SAP_START_FAILURE_USER_REJECTED:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SCAN_RESULTS_AVAILABLE_ACTION:Ljava/lang/String; = "android.net.wifi.SCAN_RESULTS"

.field public static final whitelist STATUS_LOCAL_ONLY_CONNECTION_FAILURE_ASSOCIATION:I = 0x1

.field public static final whitelist STATUS_LOCAL_ONLY_CONNECTION_FAILURE_AUTHENTICATION:I = 0x2

.field public static final whitelist STATUS_LOCAL_ONLY_CONNECTION_FAILURE_IP_PROVISIONING:I = 0x3

.field public static final whitelist STATUS_LOCAL_ONLY_CONNECTION_FAILURE_NOT_FOUND:I = 0x4

.field public static final whitelist STATUS_LOCAL_ONLY_CONNECTION_FAILURE_NO_RESPONSE:I = 0x5

.field public static final whitelist STATUS_LOCAL_ONLY_CONNECTION_FAILURE_UNKNOWN:I = 0x0

.field public static final whitelist STATUS_LOCAL_ONLY_CONNECTION_FAILURE_USER_REJECT:I = 0x6

.field public static final blacklist STATUS_LOCAL_ONLY_DISCONNECTION_AIRPLANE_MODE_ON:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist STATUS_LOCAL_ONLY_DISCONNECTION_DISABLE_WIFI:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist STATUS_LOCAL_ONLY_DISCONNECTION_DISCONNECT_API:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist STATUS_LOCAL_ONLY_DISCONNECTION_NEW_CONNECTION:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist STATUS_LOCAL_ONLY_DISCONNECTION_UNKNOWN:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_ADD_DUPLICATE:I = 0x3

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_ADD_EXCEEDS_MAX_PER_APP:I = 0x4

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_ADD_INVALID:I = 0x7

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_ADD_NOT_ALLOWED:I = 0x6

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_APP_DISALLOWED:I = 0x2

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_INTERNAL:I = 0x1

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_REMOVE_INVALID:I = 0x5

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_ERROR_RESTRICTED_BY_ADMIN:I = 0x8

.field public static final whitelist STATUS_NETWORK_SUGGESTIONS_SUCCESS:I = 0x0

.field public static final whitelist STATUS_SUGGESTION_APPROVAL_APPROVED_BY_CARRIER_PRIVILEGE:I = 0x4

.field public static final whitelist STATUS_SUGGESTION_APPROVAL_APPROVED_BY_USER:I = 0x2

.field public static final whitelist STATUS_SUGGESTION_APPROVAL_PENDING:I = 0x1

.field public static final whitelist STATUS_SUGGESTION_APPROVAL_REJECTED_BY_USER:I = 0x3

.field public static final whitelist STATUS_SUGGESTION_APPROVAL_UNKNOWN:I = 0x0

.field public static final whitelist STATUS_SUGGESTION_CONNECTION_FAILURE_ASSOCIATION:I = 0x1

.field public static final whitelist STATUS_SUGGESTION_CONNECTION_FAILURE_AUTHENTICATION:I = 0x2

.field public static final whitelist STATUS_SUGGESTION_CONNECTION_FAILURE_IP_PROVISIONING:I = 0x3

.field public static final whitelist STATUS_SUGGESTION_CONNECTION_FAILURE_UNKNOWN:I = 0x0

.field public static final whitelist SUPPLICANT_CONNECTION_CHANGE_ACTION:Ljava/lang/String; = "android.net.wifi.supplicant.CONNECTION_CHANGE"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SUPPLICANT_STATE_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.supplicant.STATE_CHANGE"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final greylist-max-o TAG:Ljava/lang/String; = "WifiManager"

.field public static final whitelist TWT_CAPABILITIES_KEY_BOOLEAN_TWT_REQUESTER:Ljava/lang/String; = "key_requester"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TWT_CAPABILITIES_KEY_INT_MAX_WAKE_DURATION_MICROS:Ljava/lang/String; = "key_max_wake_duration"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TWT_CAPABILITIES_KEY_INT_MIN_WAKE_DURATION_MICROS:Ljava/lang/String; = "key_min_wake_duration"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TWT_CAPABILITIES_KEY_LONG_MAX_WAKE_INTERVAL_MICROS:Ljava/lang/String; = "key_max_wake_interval"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist TWT_CAPABILITIES_KEY_LONG_MIN_WAKE_INTERVAL_MICROS:Ljava/lang/String; = "key_min_wake_interval"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist UNKNOWN_SSID:Ljava/lang/String; = "<unknown ssid>"

.field public static final whitelist VERBOSE_LOGGING_LEVEL_DISABLED:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist VERBOSE_LOGGING_LEVEL_ENABLED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist VERBOSE_LOGGING_LEVEL_ENABLED_SHOW_KEY:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist VERBOSE_LOGGING_LEVEL_WIFI_AWARE_ENABLED_ONLY:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AP_STATE_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.WIFI_AP_STATE_CHANGED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AP_STATE_DISABLED:I = 0xb
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AP_STATE_DISABLING:I = 0xa
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AP_STATE_ENABLED:I = 0xd
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AP_STATE_ENABLING:I = 0xc
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_AP_STATE_FAILED:I = 0xe
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_CREDENTIAL_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.WIFI_CREDENTIAL_CHANGED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_CREDENTIAL_FORGOT:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist WIFI_CREDENTIAL_SAVED:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist WIFI_FEATURE_ADDITIONAL_STA_LOCAL_ONLY:I = 0x2c

.field public static final blacklist WIFI_FEATURE_ADDITIONAL_STA_MBB:I = 0x2d

.field public static final blacklist WIFI_FEATURE_ADDITIONAL_STA_MULTI_INTERNET:I = 0x35

.field public static final blacklist WIFI_FEATURE_ADDITIONAL_STA_RESTRICTED:I = 0x2e

.field public static final blacklist WIFI_FEATURE_AGGRESSIVE_ROAMING_MODE_SUPPORT:I = 0x3d

.field public static final blacklist WIFI_FEATURE_AP_RAND_MAC:I = 0x22

.field public static final greylist-max-o WIFI_FEATURE_AP_STA:I = 0xf

.field public static final greylist-max-o WIFI_FEATURE_AWARE:I = 0x6

.field public static final blacklist WIFI_FEATURE_BRIDGED_AP:I = 0x2a

.field public static final greylist-max-o WIFI_FEATURE_CONFIG_NDO:I = 0x15

.field public static final blacklist WIFI_FEATURE_CONNECTED_RAND_MAC:I = 0x21

.field public static final greylist-max-o WIFI_FEATURE_CONTROL_ROAMING:I = 0x17

.field public static final greylist-max-o WIFI_FEATURE_D2AP_RTT:I = 0x8

.field public static final greylist-max-o WIFI_FEATURE_D2D_RTT:I = 0x7

.field public static final blacklist WIFI_FEATURE_D2D_WHEN_INFRA_STA_DISABLED:I = 0x3e

.field public static final blacklist WIFI_FEATURE_DECORATED_IDENTITY:I = 0x33

.field public static final blacklist WIFI_FEATURE_DPP:I = 0x1f

.field public static final blacklist WIFI_FEATURE_DPP_AKM:I = 0x36

.field public static final blacklist WIFI_FEATURE_DPP_ENROLLEE_RESPONDER:I = 0x2f

.field public static final blacklist WIFI_FEATURE_DUAL_BAND_SIMULTANEOUS:I = 0x39

.field public static final blacklist WIFI_FEATURE_FILS_SHA256:I = 0x26

.field public static final blacklist WIFI_FEATURE_FILS_SHA384:I = 0x27

.field public static final greylist-max-o WIFI_FEATURE_IE_WHITELIST:I = 0x18

.field public static final greylist-max-o WIFI_FEATURE_INFRA:I = 0x0

.field public static final blacklist WIFI_FEATURE_INFRA_60G:I = 0x2b

.field public static final greylist-max-o WIFI_FEATURE_LINK_LAYER_STATS:I = 0x10

.field public static final greylist-max-o WIFI_FEATURE_LOGGER:I = 0x11

.field public static final blacklist WIFI_FEATURE_LOW_LATENCY:I = 0x1e

.field public static final blacklist WIFI_FEATURE_MBO:I = 0x23

.field public static final greylist-max-o WIFI_FEATURE_MKEEP_ALIVE:I = 0x14

.field public static final greylist-max-o WIFI_FEATURE_MOBILE_HOTSPOT:I = 0x4

.field public static final blacklist WIFI_FEATURE_MULTIPLE_MLD_ON_SAP:I = 0x40

.field public static final blacklist WIFI_FEATURE_OCE:I = 0x24

.field public static final blacklist WIFI_FEATURE_OWE:I = 0x1d

.field public static final greylist-max-o WIFI_FEATURE_P2P:I = 0x3

.field public static final blacklist WIFI_FEATURE_P2P_RAND_MAC:I = 0x20

.field public static final greylist-max-o WIFI_FEATURE_PASSPOINT:I = 0x2

.field public static final blacklist WIFI_FEATURE_PASSPOINT_TERMS_AND_CONDITIONS:I = 0x30

.field public static final greylist-max-o WIFI_FEATURE_PNO:I = 0xa

.field public static final greylist-max-o WIFI_FEATURE_RSSI_MONITOR:I = 0x13

.field public static final blacklist WIFI_FEATURE_SAE_H2E:I = 0x31

.field public static final blacklist WIFI_FEATURE_SAE_PK:I = 0x28

.field public static final greylist-max-o WIFI_FEATURE_SCANNER:I = 0x5

.field public static final greylist-max-o WIFI_FEATURE_SCAN_RAND:I = 0x19

.field public static final blacklist WIFI_FEATURE_SET_TLS_MINIMUM_VERSION:I = 0x37

.field public static final blacklist WIFI_FEATURE_SOFTAP_MLO:I = 0x3f

.field public static final blacklist WIFI_FEATURE_STA_BRIDGED_AP:I = 0x29

.field public static final blacklist WIFI_FEATURE_T2LM_NEGOTIATION:I = 0x3a

.field public static final greylist-max-o WIFI_FEATURE_TDLS:I = 0xc

.field public static final greylist-max-o WIFI_FEATURE_TDLS_OFFCHANNEL:I = 0xd

.field public static final blacklist WIFI_FEATURE_TLS_V1_3:I = 0x38

.field public static final blacklist WIFI_FEATURE_TRUST_ON_FIRST_USE:I = 0x34

.field public static final greylist-max-o WIFI_FEATURE_TX_POWER_LIMIT:I = 0x1a

.field public static final blacklist WIFI_FEATURE_WAPI:I = 0x25

.field public static final blacklist WIFI_FEATURE_WEP:I = 0x3b

.field public static final blacklist WIFI_FEATURE_WFD_R2:I = 0x32

.field public static final blacklist WIFI_FEATURE_WPA3_SAE:I = 0x1b

.field public static final blacklist WIFI_FEATURE_WPA3_SUITE_B:I = 0x1c

.field public static final blacklist WIFI_FEATURE_WPA_PERSONAL:I = 0x3c

.field public static final greylist WIFI_FREQUENCY_BAND_2GHZ:I = 0x2

.field public static final greylist WIFI_FREQUENCY_BAND_5GHZ:I = 0x1

.field public static final greylist WIFI_FREQUENCY_BAND_AUTO:I = 0x0

.field public static final whitelist WIFI_INTERFACE_TYPE_AP:I = 0x1

.field public static final whitelist WIFI_INTERFACE_TYPE_AWARE:I = 0x2

.field public static final whitelist WIFI_INTERFACE_TYPE_DIRECT:I = 0x3

.field public static final whitelist WIFI_INTERFACE_TYPE_STA:I = 0x0

.field public static final whitelist WIFI_MODE_FULL:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist WIFI_MODE_FULL_HIGH_PERF:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist WIFI_MODE_FULL_LOW_LATENCY:I = 0x4

.field public static final greylist-max-o WIFI_MODE_NO_LOCKS_HELD:I = 0x0

.field public static final whitelist WIFI_MODE_SCAN_ONLY:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist WIFI_MULTI_INTERNET_MODE_DBS_AP:I = 0x1

.field public static final whitelist WIFI_MULTI_INTERNET_MODE_DISABLED:I = 0x0

.field public static final whitelist WIFI_MULTI_INTERNET_MODE_MULTI_AP:I = 0x2

.field public static final whitelist WIFI_STATE_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.WIFI_STATE_CHANGED"

.field public static final whitelist WIFI_STATE_DISABLED:I = 0x1

.field public static final whitelist WIFI_STATE_DISABLING:I = 0x0

.field public static final whitelist WIFI_STATE_ENABLED:I = 0x3

.field public static final whitelist WIFI_STATE_ENABLING:I = 0x2

.field public static final whitelist WIFI_STATE_UNKNOWN:I = 0x4

.field public static final whitelist WPS_AUTH_FAILURE:I = 0x6

.field public static final whitelist WPS_OVERLAP_ERROR:I = 0x3

.field public static final whitelist WPS_TIMED_OUT:I = 0x7

.field public static final whitelist WPS_TKIP_ONLY_PROHIBITED:I = 0x5

.field public static final whitelist WPS_WEP_PROHIBITED:I = 0x4

.field private static final blacklist sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/ILocalOnlyConnectionStatusListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/ISoftApCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/INetworkRequestMatchCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IWifiNetworkStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IOnWifiUsabilityStatsListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sSoftApCallbackMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/ISoftApCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/ISuggestionConnectionStatusListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/ISuggestionUserApprovalStatusListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sTrafficStateCallbackMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/ITrafficStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IWifiLowLatencyLockListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sWifiStateChangedListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IWifiStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private greylist mActiveLockCount:I

.field private greylist-max-o mContext:Landroid/content/Context;

.field private greylist-max-o mLOHSCallbackProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;

.field private greylist-max-o mLOHSObserverProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;

.field private final greylist-max-o mLock:Ljava/lang/Object;

.field private greylist-max-o mLooper:Landroid/os/Looper;

.field greylist mService:Landroid/net/wifi/IWifiManager;

.field private final greylist-max-o mTargetSdkVersion:I

.field private blacklist mVerboseLoggingEnabled:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActiveLockCount(Landroid/net/wifi/WifiManager;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/WifiManager;->mActiveLockCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmContext(Landroid/net/wifi/WifiManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Landroid/net/wifi/WifiManager;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmVerboseLoggingEnabled(Landroid/net/wifi/WifiManager;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmActiveLockCount(Landroid/net/wifi/WifiManager;I)V
    .registers 2

    iput p1, p0, Landroid/net/wifi/WifiManager;->mActiveLockCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetAttributionSourceInternal(Landroid/net/wifi/WifiManager;)Landroid/content/AttributionSource;
    .registers 1

    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mstopLocalOnlyHotspot(Landroid/net/wifi/WifiManager;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->stopLocalOnlyHotspot()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 2055
    nop

    .line 2056
    const-string v0, "00:00:00:00:00:00"

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    sput-object v0, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    .line 2185
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;

    .line 2187
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 2189
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;

    .line 2191
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;

    .line 2193
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;

    .line 2195
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sTrafficStateCallbackMap:Landroid/util/SparseArray;

    .line 2196
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sSoftApCallbackMap:Landroid/util/SparseArray;

    .line 2198
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    .line 2200
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;

    .line 2202
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 2204
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 2206
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    .line 2208
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    .line 2210
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    .line 2212
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/net/wifi/IWifiManager;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/wifi/IWifiManager;

    .line 2309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2176
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    .line 2178
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/wifi/WifiManager;->mLock:Ljava/lang/Object;

    .line 2310
    iput-object p1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2311
    iput-object p2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    .line 2312
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    iput v0, p0, Landroid/net/wifi/WifiManager;->mTargetSdkVersion:I

    .line 2313
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->updateVerboseLoggingEnabledFromService()V

    .line 2314
    return-void
.end method

.method private greylist-max-o addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;)I
    .registers 5
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;

    .line 3360
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 3361
    .local v0, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 3362
    nop

    .line 3363
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v1

    .line 3362
    const-string v2, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3366
    :cond_15
    :try_start_15
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p1, v2, v0}, Landroid/net/wifi/IWifiManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Landroid/os/Bundle;)I

    move-result v1
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_21} :catch_22

    return v1

    .line 3367
    :catch_22
    move-exception v1

    .line 3368
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public static whitelist calculateSignalLevel(II)I
    .registers 5
    .param p0, "rssi"    # I
    .param p1, "numLevels"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5811
    const/16 v0, -0x64

    if-gt p0, v0, :cond_6

    .line 5812
    const/4 v0, 0x0

    return v0

    .line 5813
    :cond_6
    const/16 v0, -0x37

    if-lt p0, v0, :cond_d

    .line 5814
    add-int/lit8 v0, p1, -0x1

    return v0

    .line 5816
    :cond_d
    const/high16 v0, 0x42340000    # 45.0f

    .line 5817
    .local v0, "inputRange":F
    add-int/lit8 v1, p1, -0x1

    int-to-float v1, v1

    .line 5818
    .local v1, "outputRange":F
    add-int/lit8 v2, p0, 0x64

    int-to-float v2, v2

    mul-float/2addr v2, v1

    div-float/2addr v2, v0

    float-to-int v2, v2

    return v2
.end method

.method public static whitelist compareSignalLevel(II)I
    .registers 3
    .param p0, "rssiA"    # I
    .param p1, "rssiB"    # I

    .line 5858
    sub-int v0, p0, p1

    return v0
.end method

.method private blacklist connectInternal(Landroid/net/wifi/WifiConfiguration;ILandroid/net/wifi/WifiManager$ActionListener;)V
    .registers 11
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;
    .param p2, "networkId"    # I
    .param p3, "listener"    # Landroid/net/wifi/WifiManager$ActionListener;

    .line 7872
    const/4 v0, 0x0

    .line 7873
    .local v0, "listenerProxy":Landroid/net/wifi/WifiManager$ActionListenerProxy;
    if-eqz p3, :cond_13

    .line 7874
    new-instance v1, Landroid/net/wifi/WifiManager$ActionListenerProxy;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const-string v3, "connect"

    invoke-direct {v1, p0, v3, v2, p3}, Landroid/net/wifi/WifiManager$ActionListenerProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/lang/String;Landroid/os/Looper;Landroid/net/wifi/WifiManager$ActionListener;)V

    move-object v0, v1

    move-object v4, v0

    goto :goto_14

    .line 7873
    :cond_13
    move-object v4, v0

    .line 7877
    .end local v0    # "listenerProxy":Landroid/net/wifi/WifiManager$ActionListenerProxy;
    .local v4, "listenerProxy":Landroid/net/wifi/WifiManager$ActionListenerProxy;
    :goto_14
    :try_start_14
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 7878
    .local v6, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1d} :catch_4d
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_1d} :catch_43

    if-eqz v0, :cond_31

    .line 7879
    :try_start_1f
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 7880
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v1

    .line 7879
    invoke-virtual {v6, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_28} :catch_2d
    .catch Ljava/lang/SecurityException; {:try_start_1f .. :try_end_28} :catch_29

    goto :goto_31

    .line 7887
    .end local v6    # "extras":Landroid/os/Bundle;
    :catch_29
    move-exception v0

    move-object v2, p1

    move v3, p2

    goto :goto_46

    .line 7883
    :catch_2d
    move-exception v0

    move-object v2, p1

    move v3, p2

    goto :goto_50

    .line 7882
    .restart local v6    # "extras":Landroid/os/Bundle;
    :cond_31
    :goto_31
    :try_start_31
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v5
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_39} :catch_4d
    .catch Ljava/lang/SecurityException; {:try_start_31 .. :try_end_39} :catch_43

    move-object v2, p1

    move v3, p2

    .end local p1    # "config":Landroid/net/wifi/WifiConfiguration;
    .end local p2    # "networkId":I
    .local v2, "config":Landroid/net/wifi/WifiConfiguration;
    .local v3, "networkId":I
    :try_start_3b
    invoke-interface/range {v1 .. v6}, Landroid/net/wifi/IWifiManager;->connect(Landroid/net/wifi/WifiConfiguration;ILandroid/net/wifi/IActionListener;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_3e} :catch_41
    .catch Ljava/lang/SecurityException; {:try_start_3b .. :try_end_3e} :catch_3f

    .end local v6    # "extras":Landroid/os/Bundle;
    goto :goto_56

    .line 7887
    :catch_3f
    move-exception v0

    goto :goto_46

    .line 7883
    :catch_41
    move-exception v0

    goto :goto_50

    .line 7887
    .end local v2    # "config":Landroid/net/wifi/WifiConfiguration;
    .end local v3    # "networkId":I
    .restart local p1    # "config":Landroid/net/wifi/WifiConfiguration;
    .restart local p2    # "networkId":I
    :catch_43
    move-exception v0

    move-object v2, p1

    move v3, p2

    .line 7888
    .end local p1    # "config":Landroid/net/wifi/WifiConfiguration;
    .end local p2    # "networkId":I
    .local v0, "e":Ljava/lang/SecurityException;
    .restart local v2    # "config":Landroid/net/wifi/WifiConfiguration;
    .restart local v3    # "networkId":I
    :goto_46
    if-eqz v4, :cond_57

    .line 7889
    const/4 p1, 0x4

    invoke-virtual {v4, p1}, Landroid/net/wifi/WifiManager$ActionListenerProxy;->onFailure(I)V

    goto :goto_57

    .line 7883
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v2    # "config":Landroid/net/wifi/WifiConfiguration;
    .end local v3    # "networkId":I
    .restart local p1    # "config":Landroid/net/wifi/WifiConfiguration;
    .restart local p2    # "networkId":I
    :catch_4d
    move-exception v0

    move-object v2, p1

    move v3, p2

    .line 7884
    .end local p1    # "config":Landroid/net/wifi/WifiConfiguration;
    .end local p2    # "networkId":I
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v2    # "config":Landroid/net/wifi/WifiConfiguration;
    .restart local v3    # "networkId":I
    :goto_50
    if-eqz v4, :cond_56

    .line 7885
    const/4 p1, 0x0

    invoke-virtual {v4, p1}, Landroid/net/wifi/WifiManager$ActionListenerProxy;->onFailure(I)V

    .line 7891
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_56
    :goto_56
    nop

    .line 7892
    :cond_57
    :goto_57
    return-void
.end method

.method private blacklist getAttributionSourceInternal()Landroid/content/AttributionSource;
    .registers 3

    .line 2435
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    .line 2437
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2435
    if-eqz v0, :cond_12

    .line 2436
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/content/Context;->createDeviceContext(I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    goto :goto_16

    .line 2437
    :cond_12
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    .line 2435
    :goto_16
    return-object v0
.end method

.method public static whitelist getEasyConnectMaxAllowedResponderDeviceInfoLength()I
    .registers 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10042
    const/16 v0, 0x28

    return v0
.end method

.method public static blacklist getMaxNumberOfNetworkSuggestionsPerApp(Z)I
    .registers 2
    .param p0, "isLowRamDevice"    # Z

    .line 3807
    if-eqz p0, :cond_5

    .line 3808
    const/16 v0, 0x100

    goto :goto_7

    .line 3809
    :cond_5
    const/16 v0, 0x400

    .line 3807
    :goto_7
    return v0
.end method

.method public static whitelist getMaxNumberOfPoliciesPerQosRequest()I
    .registers 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2163
    const/16 v0, 0x10

    return v0
.end method

.method private greylist-max-o isFeatureSupported(I)Z
    .registers 4
    .param p1, "feature"    # I

    .line 4368
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->isFeatureSupported(I)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4369
    :catch_7
    move-exception v0

    .line 4370
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static blacklist parseDppChannelList(Ljava/lang/String;)Landroid/util/SparseArray;
    .registers 12
    .param p0, "channelList"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation

    .line 10851
    const-string v0, "Cannot parse DPP channel list"

    const-string v1, "WifiManager"

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    .line 10853
    .local v2, "channelListArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 10854
    return-object v2

    .line 10856
    :cond_10
    new-instance v3, Ljava/util/StringTokenizer;

    const-string v4, ","

    invoke-direct {v3, p0, v4}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 10857
    .local v3, "str":Ljava/util/StringTokenizer;
    const/4 v4, 0x0

    .line 10858
    .local v4, "classStr":Ljava/lang/String;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 10861
    .local v5, "channelsInClass":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :goto_1d
    :try_start_1d
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_8b

    .line 10862
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v6

    .line 10873
    .local v6, "cur":Ljava/lang/String;
    const/16 v7, 0x2f

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 10874
    .local v7, "classDelim":I
    const/4 v8, -0x1

    if-eq v7, v8, :cond_74

    .line 10875
    if-eqz v4, :cond_5b

    .line 10878
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    new-array v8, v8, [I

    .line 10879
    .local v8, "channelsArray":[I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_39
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_4e

    .line 10880
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    aput v10, v8, v9

    .line 10879
    add-int/lit8 v9, v9, 0x1

    goto :goto_39

    .line 10882
    .end local v9    # "i":I
    :cond_4e
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v2, v9, v8}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 10883
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v9

    .line 10887
    .end local v8    # "channelsArray":[I
    :cond_5b
    const/4 v8, 0x0

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    move-object v4, v8

    .line 10888
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 10889
    .local v8, "channelStr":Ljava/lang/String;
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 10890
    nop

    .end local v8    # "channelStr":Ljava/lang/String;
    goto :goto_8a

    .line 10891
    :cond_74
    if-nez v4, :cond_7f

    .line 10893
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10894
    new-instance v8, Landroid/util/SparseArray;

    invoke-direct {v8}, Landroid/util/SparseArray;-><init>()V

    return-object v8

    .line 10896
    :cond_7f
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 10898
    .end local v6    # "cur":Ljava/lang/String;
    .end local v7    # "classDelim":I
    :goto_8a
    goto :goto_1d

    .line 10901
    :cond_8b
    if-eqz v4, :cond_b0

    .line 10902
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [I

    .line 10903
    .local v6, "channelsArray":[I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_94
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_a9

    .line 10904
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v6, v7

    .line 10903
    add-int/lit8 v7, v7, 0x1

    goto :goto_94

    .line 10906
    .end local v7    # "i":I
    :cond_a9
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v2, v7, v6}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V
    :try_end_b0
    .catch Ljava/lang/NumberFormatException; {:try_start_1d .. :try_end_b0} :catch_b1

    .line 10908
    .end local v6    # "channelsArray":[I
    :cond_b0
    return-object v2

    .line 10909
    :catch_b1
    move-exception v6

    .line 10910
    .local v6, "e":Ljava/lang/NumberFormatException;
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10911
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    return-object v0
.end method

.method private blacklist startLocalOnlyHotspotInternal(Landroid/net/wifi/SoftApConfiguration;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;Z)V
    .registers 14
    .param p1, "config"    # Landroid/net/wifi/SoftApConfiguration;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;
    .param p4, "isCalledFromSystemApi"    # Z

    .line 6377
    if-nez p2, :cond_8

    .line 6378
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    .line 6380
    :cond_8
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 6381
    :try_start_b
    new-instance v0, Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;

    invoke-direct {v0, p0, p2, p3}, Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;)V
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_58

    move-object v3, v0

    .line 6384
    .local v3, "proxy":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    :try_start_11
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    .line 6385
    .local v4, "packageName":Ljava/lang/String;
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    .line 6386
    .local v5, "featureId":Ljava/lang/String;
    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    .line 6387
    .local v7, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_26} :catch_50
    .catchall {:try_start_11 .. :try_end_26} :catchall_58

    if-eqz v0, :cond_3a

    .line 6388
    :try_start_28
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 6389
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 6388
    invoke-virtual {v7, v0, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_31} :catch_36
    .catchall {:try_start_28 .. :try_end_31} :catchall_32

    goto :goto_3a

    .line 6402
    .end local v3    # "proxy":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    .end local v4    # "packageName":Ljava/lang/String;
    .end local v5    # "featureId":Ljava/lang/String;
    .end local v7    # "extras":Landroid/os/Bundle;
    :catchall_32
    move-exception v0

    move-object v6, p1

    move v8, p4

    goto :goto_5b

    .line 6399
    .restart local v3    # "proxy":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    :catch_36
    move-exception v0

    move-object v6, p1

    move v8, p4

    goto :goto_53

    .line 6391
    .restart local v4    # "packageName":Ljava/lang/String;
    .restart local v5    # "featureId":Ljava/lang/String;
    .restart local v7    # "extras":Landroid/os/Bundle;
    :cond_3a
    :goto_3a
    :try_start_3a
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_3c} :catch_50
    .catchall {:try_start_3a .. :try_end_3c} :catchall_58

    move-object v6, p1

    move v8, p4

    .end local p1    # "config":Landroid/net/wifi/SoftApConfiguration;
    .end local p4    # "isCalledFromSystemApi":Z
    .local v6, "config":Landroid/net/wifi/SoftApConfiguration;
    .local v8, "isCalledFromSystemApi":Z
    :try_start_3e
    invoke-interface/range {v2 .. v8}, Landroid/net/wifi/IWifiManager;->startLocalOnlyHotspot(Landroid/net/wifi/ILocalOnlyHotspotCallback;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;Landroid/os/Bundle;Z)I

    move-result p1

    .line 6393
    .local p1, "returnCode":I
    if-eqz p1, :cond_49

    .line 6395
    invoke-virtual {v3, p1}, Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;->onHotspotFailed(I)V
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_47} :catch_4e
    .catchall {:try_start_3e .. :try_end_47} :catchall_5d

    .line 6396
    :try_start_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_5d

    return-void

    .line 6398
    :cond_49
    :try_start_49
    iput-object v3, p0, Landroid/net/wifi/WifiManager;->mLOHSCallbackProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_4b} :catch_4e
    .catchall {:try_start_49 .. :try_end_4b} :catchall_5d

    .line 6401
    .end local v4    # "packageName":Ljava/lang/String;
    .end local v5    # "featureId":Ljava/lang/String;
    .end local v7    # "extras":Landroid/os/Bundle;
    .end local p1    # "returnCode":I
    nop

    .line 6402
    .end local v3    # "proxy":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    :try_start_4c
    monitor-exit v1

    .line 6403
    return-void

    .line 6399
    .restart local v3    # "proxy":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    :catch_4e
    move-exception v0

    goto :goto_53

    .end local v6    # "config":Landroid/net/wifi/SoftApConfiguration;
    .end local v8    # "isCalledFromSystemApi":Z
    .local p1, "config":Landroid/net/wifi/SoftApConfiguration;
    .restart local p4    # "isCalledFromSystemApi":Z
    :catch_50
    move-exception v0

    move-object v6, p1

    move v8, p4

    .line 6400
    .end local p1    # "config":Landroid/net/wifi/SoftApConfiguration;
    .end local p4    # "isCalledFromSystemApi":Z
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v6    # "config":Landroid/net/wifi/SoftApConfiguration;
    .restart local v8    # "isCalledFromSystemApi":Z
    :goto_53
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p1

    .end local v6    # "config":Landroid/net/wifi/SoftApConfiguration;
    .end local v8    # "isCalledFromSystemApi":Z
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p2    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "callback":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;
    throw p1

    .line 6402
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v3    # "proxy":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "config":Landroid/net/wifi/SoftApConfiguration;
    .restart local p2    # "executor":Ljava/util/concurrent/Executor;
    .restart local p3    # "callback":Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;
    .restart local p4    # "isCalledFromSystemApi":Z
    :catchall_58
    move-exception v0

    move-object v6, p1

    move v8, p4

    .end local p1    # "config":Landroid/net/wifi/SoftApConfiguration;
    .end local p4    # "isCalledFromSystemApi":Z
    .restart local v6    # "config":Landroid/net/wifi/SoftApConfiguration;
    .restart local v8    # "isCalledFromSystemApi":Z
    :goto_5b
    monitor-exit v1
    :try_end_5c
    .catchall {:try_start_4c .. :try_end_5c} :catchall_5d

    throw v0

    :catchall_5d
    move-exception v0

    goto :goto_5b
.end method

.method private greylist-max-o stopLocalOnlyHotspot()V
    .registers 4

    .line 6436
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6437
    :try_start_3
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mLOHSCallbackProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;

    if-nez v1, :cond_9

    .line 6439
    monitor-exit v0

    return-void

    .line 6441
    :cond_9
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/wifi/WifiManager;->mLOHSCallbackProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallbackProxy;
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_1a

    .line 6443
    :try_start_c
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1}, Landroid/net/wifi/IWifiManager;->stopLocalOnlyHotspot()V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_14
    .catchall {:try_start_c .. :try_end_11} :catchall_1a

    .line 6446
    nop

    .line 6447
    :try_start_12
    monitor-exit v0

    .line 6448
    return-void

    .line 6444
    :catch_14
    move-exception v1

    .line 6445
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    throw v2

    .line 6447
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    :catchall_1a
    move-exception v1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_12 .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method private blacklist updateVerboseLoggingEnabledFromService()V
    .registers 2

    .line 9541
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isVerboseLoggingEnabled()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    .line 9542
    return-void
.end method


# virtual methods
.method public blacklist addCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[BLjava/util/List;)V
    .registers 6
    .param p1, "ssid"    # Landroid/net/wifi/WifiSsid;
    .param p2, "oui"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/WifiSsid;",
            "[B",
            "Ljava/util/List<",
            "Landroid/net/DhcpOption;",
            ">;)V"
        }
    .end annotation

    .line 12553
    .local p3, "options":Ljava/util/List;, "Ljava/util/List<Landroid/net/DhcpOption;>;"
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p3}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    invoke-interface {v0, p1, p2, v1}, Landroid/net/wifi/IWifiManager;->addCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[BLcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_c

    .line 12556
    nop

    .line 12557
    return-void

    .line 12554
    :catch_c
    move-exception v0

    .line 12555
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist addLocalOnlyConnectionFailureListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;)V
    .registers 8
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;

    .line 10794
    if-eqz p2, :cond_4f

    .line 10795
    if-eqz p1, :cond_47

    .line 10797
    :try_start_4
    sget-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_41

    .line 10798
    :try_start_7
    sget-object v1, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 10799
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 10800
    const-string v1, "WifiManager"

    const-string v2, "Same listener already registered"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10801
    monitor-exit v0

    return-void

    .line 10803
    :cond_1c
    new-instance v1, Landroid/net/wifi/WifiManager$LocalOnlyConnectionStatusListenerProxy;

    invoke-direct {v1, p1, p2}, Landroid/net/wifi/WifiManager$LocalOnlyConnectionStatusListenerProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;)V

    .line 10805
    .local v1, "binderCallback":Landroid/net/wifi/ILocalOnlyConnectionStatusListener$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 10807
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 10808
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    .line 10807
    invoke-interface {v2, v1, v3, v4}, Landroid/net/wifi/IWifiManager;->addLocalOnlyConnectionStatusListener(Landroid/net/wifi/ILocalOnlyConnectionStatusListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 10809
    .end local v1    # "binderCallback":Landroid/net/wifi/ILocalOnlyConnectionStatusListener$Stub;
    monitor-exit v0

    .line 10812
    nop

    .line 10813
    return-void

    .line 10809
    :catchall_3e
    move-exception v1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_7 .. :try_end_40} :catchall_3e

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;
    :try_start_40
    throw v1
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_41} :catch_41

    .line 10810
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;
    :catch_41
    move-exception v0

    .line 10811
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10795
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_47
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 10794
    :cond_4f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addLocalOnlyDisconnectionStatusListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10722
    const-string v0, "Listener cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10723
    const-string v0, "Executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10725
    :try_start_a
    sget-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_d} :catch_41

    .line 10726
    :try_start_d
    sget-object v1, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 10727
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 10728
    const-string v1, "WifiManager"

    const-string v2, "Same listener already registered"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10729
    monitor-exit v0

    return-void

    .line 10731
    :cond_22
    new-instance v1, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;

    invoke-direct {v1, p1, p2}, Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListenerProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;)V

    .line 10733
    .local v1, "binderCallback":Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 10734
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    .line 10733
    invoke-interface {v2, v1, v3}, Landroid/net/wifi/IWifiManager;->addLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V

    .line 10735
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 10737
    .end local v1    # "binderCallback":Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;
    monitor-exit v0

    .line 10740
    nop

    .line 10741
    return-void

    .line 10737
    :catchall_3e
    move-exception v1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_d .. :try_end_40} :catchall_3e

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;
    :try_start_40
    throw v1
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_41} :catch_41

    .line 10738
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;
    :catch_41
    move-exception v0

    .line 10739
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist addNetwork(Landroid/net/wifi/WifiConfiguration;)I
    .registers 3
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3157
    const/4 v0, -0x1

    if-nez p1, :cond_4

    .line 3158
    return v0

    .line 3160
    :cond_4
    iput v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3161
    invoke-direct {p0, p1}, Landroid/net/wifi/WifiManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    return v0
.end method

.method public whitelist addNetworkPrivileged(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiManager$AddNetworkResult;
    .registers 4
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;

    .line 3192
    if-eqz p1, :cond_31

    .line 3193
    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 3194
    const/16 v0, 0x36

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_1b

    .line 3195
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "dpp akm is not supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3197
    :cond_1b
    :goto_1b
    const/4 v0, -0x1

    iput v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3199
    :try_start_1e
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->addOrUpdateNetworkPrivileged(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/wifi/WifiManager$AddNetworkResult;

    move-result-object v0
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_2a} :catch_2b

    return-object v0

    .line 3200
    :catch_2b
    move-exception v0

    .line 3201
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 3192
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_31
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "config cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addNetworkSuggestions(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiNetworkSuggestion;",
            ">;)I"
        }
    .end annotation

    .line 3720
    .local p1, "networkSuggestions":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 3721
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 3720
    invoke-interface {v0, v1, v2, v3}, Landroid/net/wifi/IWifiManager;->addNetworkSuggestions(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_17} :catch_18

    return v0

    .line 3722
    :catch_18
    move-exception v0

    .line 3723
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist addOnWifiUsabilityStatsListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10191
    if-eqz p1, :cond_4a

    .line 10192
    if-eqz p2, :cond_42

    .line 10193
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_20

    .line 10194
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addOnWifiUsabilityStatsListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10197
    :cond_20
    :try_start_20
    sget-object v0, Landroid/net/wifi/WifiManager;->sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_23} :catch_3c

    .line 10198
    :try_start_23
    new-instance v1, Landroid/net/wifi/WifiManager$11;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$11;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;)V

    .line 10212
    .local v1, "binderCallback":Landroid/net/wifi/IOnWifiUsabilityStatsListener$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 10214
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v1}, Landroid/net/wifi/IWifiManager;->addOnWifiUsabilityStatsListener(Landroid/net/wifi/IOnWifiUsabilityStatsListener;)V

    .line 10215
    .end local v1    # "binderCallback":Landroid/net/wifi/IOnWifiUsabilityStatsListener$Stub;
    monitor-exit v0

    .line 10218
    nop

    .line 10219
    return-void

    .line 10215
    :catchall_39
    move-exception v1

    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_23 .. :try_end_3b} :catchall_39

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;
    :try_start_3b
    throw v1
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_3c} :catch_3c

    .line 10216
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;
    :catch_3c
    move-exception v0

    .line 10217
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10192
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_42
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 10191
    :cond_4a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addOrUpdatePasspointConfiguration(Landroid/net/wifi/hotspot2/PasspointConfiguration;)V
    .registers 4
    .param p1, "config"    # Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 3843
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->addOrUpdatePasspointConfiguration(Landroid/net/wifi/hotspot2/PasspointConfiguration;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 3848
    nop

    .line 3849
    return-void

    .line 3844
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "config":Landroid/net/wifi/hotspot2/PasspointConfiguration;
    throw v0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_16} :catch_16

    .line 3846
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "config":Landroid/net/wifi/hotspot2/PasspointConfiguration;
    :catch_16
    move-exception v0

    .line 3847
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist addQosPolicies(Ljava/util/List;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 9
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/QosPolicyParams;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 12809
    .local p1, "policyParamsList":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/QosPolicyParams;>;"
    .local p3, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Ljava/lang/Integer;>;>;"
    const-string v0, "policyParamsList cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12810
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12811
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12813
    :try_start_f
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    new-instance v2, Landroid/os/Binder;

    invoke-direct {v2}, Landroid/os/Binder;-><init>()V

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 12814
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Landroid/net/wifi/WifiManager$17;

    invoke-direct {v4, p0, p2, p3}, Landroid/net/wifi/WifiManager$17;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 12813
    invoke-interface {v0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager;->addQosPolicies(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/os/IBinder;Ljava/lang/String;Landroid/net/wifi/IListListener;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_29} :catch_2b

    .line 12826
    nop

    .line 12827
    return-void

    .line 12824
    :catch_2b
    move-exception v0

    .line 12825
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist addRestrictAutoJoinToSubscriptionIdCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8018
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8019
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8020
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2c

    .line 8021
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addRestrictAutoJoinToSubscriptionIdCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8024
    :cond_2c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 8027
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 8028
    .local v0, "callbackIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 8030
    :try_start_39
    sget-object v2, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 8031
    const-string v2, "WifiManager"

    const-string v3, "Same listener already registered"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_48} :catch_5e
    .catchall {:try_start_39 .. :try_end_48} :catchall_5c

    .line 8032
    :try_start_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_5c

    return-void

    .line 8034
    :cond_4a
    :try_start_4a
    new-instance v2, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;

    invoke-direct {v2, p1, p2}, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;)V

    .line 8036
    .local v2, "callbackProxy":Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Stub;
    sget-object v3, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 8037
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v3, v2}, Landroid/net/wifi/IWifiManager;->addRestrictAutoJoinToSubIdCallback(Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;)V
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_59} :catch_5e
    .catchall {:try_start_4a .. :try_end_59} :catchall_5c

    .line 8041
    .end local v2    # "callbackProxy":Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Stub;
    nop

    .line 8042
    :try_start_5a
    monitor-exit v1

    .line 8043
    return-void

    .line 8042
    :catchall_5c
    move-exception v2

    goto :goto_69

    .line 8038
    :catch_5e
    move-exception v2

    .line 8039
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 8040
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    throw v3

    .line 8042
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    :goto_69
    monitor-exit v1
    :try_end_6a
    .catchall {:try_start_5a .. :try_end_6a} :catchall_5c

    throw v2

    .line 8025
    .end local v0    # "callbackIdentifier":I
    :cond_6b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist addSuggestionConnectionStatusListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;)V
    .registers 8
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;

    .line 10656
    if-eqz p2, :cond_5c

    .line 10657
    if-eqz p1, :cond_54

    .line 10658
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addSuggestionConnectionStatusListener listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10661
    :try_start_26
    sget-object v0, Landroid/net/wifi/WifiManager;->sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_29} :catch_4e

    .line 10662
    :try_start_29
    new-instance v1, Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListenerProxy;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListenerProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;)V

    .line 10664
    .local v1, "binderCallback":Landroid/net/wifi/ISuggestionConnectionStatusListener$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 10666
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 10667
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    .line 10666
    invoke-interface {v2, v1, v3, v4}, Landroid/net/wifi/IWifiManager;->registerSuggestionConnectionStatusListener(Landroid/net/wifi/ISuggestionConnectionStatusListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 10668
    .end local v1    # "binderCallback":Landroid/net/wifi/ISuggestionConnectionStatusListener$Stub;
    monitor-exit v0

    .line 10671
    nop

    .line 10673
    return-void

    .line 10668
    :catchall_4b
    move-exception v1

    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_29 .. :try_end_4d} :catchall_4b

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;
    :try_start_4d
    throw v1
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_4d .. :try_end_4e} :catch_4e

    .line 10669
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;
    :catch_4e
    move-exception v0

    .line 10670
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10657
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_54
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 10656
    :cond_5c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addSuggestionUserApprovalStatusListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;

    .line 11890
    if-eqz p2, :cond_56

    .line 11891
    if-eqz p1, :cond_4e

    .line 11892
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addSuggestionUserApprovalStatusListener listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 11895
    :try_start_26
    sget-object v0, Landroid/net/wifi/WifiManager;->sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_29} :catch_48

    .line 11896
    :try_start_29
    new-instance v1, Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListenerProxy;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListenerProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;)V

    .line 11898
    .local v1, "binderCallback":Landroid/net/wifi/ISuggestionUserApprovalStatusListener$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 11900
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 11901
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    .line 11900
    invoke-interface {v2, v1, v3}, Landroid/net/wifi/IWifiManager;->addSuggestionUserApprovalStatusListener(Landroid/net/wifi/ISuggestionUserApprovalStatusListener;Ljava/lang/String;)V

    .line 11902
    .end local v1    # "binderCallback":Landroid/net/wifi/ISuggestionUserApprovalStatusListener$Stub;
    monitor-exit v0

    .line 11905
    nop

    .line 11907
    return-void

    .line 11902
    :catchall_45
    move-exception v1

    monitor-exit v0
    :try_end_47
    .catchall {:try_start_29 .. :try_end_47} :catchall_45

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;
    :try_start_47
    throw v1
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_48} :catch_48

    .line 11903
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;
    :catch_48
    move-exception v0

    .line 11904
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 11891
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_4e
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11890
    :cond_56
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addWifiLowLatencyLockListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8784
    if-eqz p1, :cond_59

    .line 8785
    if-eqz p2, :cond_51

    .line 8786
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 8787
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addWifiLowLatencyLockListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8790
    :cond_2a
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 8792
    .local v0, "listenerIdentifier":I
    :try_start_2e
    sget-object v1, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    monitor-enter v1
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_31} :catch_46

    .line 8793
    :try_start_31
    new-instance v2, Landroid/net/wifi/WifiManager$OnWifiLowLatencyLockProxy;

    invoke-direct {v2, p1, p2}, Landroid/net/wifi/WifiManager$OnWifiLowLatencyLockProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;)V

    .line 8796
    .local v2, "listenerProxy":Landroid/net/wifi/IWifiLowLatencyLockListener$Stub;
    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 8797
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v3, v2}, Landroid/net/wifi/IWifiManager;->addWifiLowLatencyLockListener(Landroid/net/wifi/IWifiLowLatencyLockListener;)V

    .line 8798
    .end local v2    # "listenerProxy":Landroid/net/wifi/IWifiLowLatencyLockListener$Stub;
    monitor-exit v1

    .line 8802
    nop

    .line 8803
    return-void

    .line 8798
    :catchall_43
    move-exception v2

    monitor-exit v1
    :try_end_45
    .catchall {:try_start_31 .. :try_end_45} :catchall_43

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    :try_start_45
    throw v2
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_45 .. :try_end_46} :catch_46

    .line 8799
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    :catch_46
    move-exception v1

    .line 8800
    .local v1, "e":Landroid/os/RemoteException;
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 8801
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 8785
    .end local v0    # "listenerIdentifier":I
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_51
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 8784
    :cond_59
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addWifiNetworkStateChangedListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5291
    if-eqz p1, :cond_5a

    .line 5292
    if-eqz p2, :cond_52

    .line 5293
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 5294
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addWifiNetworkStateChangedListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5297
    :cond_2a
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 5298
    .local v0, "listenerIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 5300
    :try_start_31
    new-instance v2, Landroid/net/wifi/WifiManager$OnWifiNetworkStateChangedProxy;

    invoke-direct {v2, p1, p2}, Landroid/net/wifi/WifiManager$OnWifiNetworkStateChangedProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;)V

    .line 5302
    .local v2, "listenerProxy":Landroid/net/wifi/IWifiNetworkStateChangedListener$Stub;
    sget-object v3, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 5304
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v3, v2}, Landroid/net/wifi/IWifiManager;->addWifiNetworkStateChangedListener(Landroid/net/wifi/IWifiNetworkStateChangedListener;)V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_40} :catch_45
    .catchall {:try_start_31 .. :try_end_40} :catchall_43

    .line 5308
    .end local v2    # "listenerProxy":Landroid/net/wifi/IWifiNetworkStateChangedListener$Stub;
    nop

    .line 5309
    :try_start_41
    monitor-exit v1

    .line 5310
    return-void

    .line 5309
    :catchall_43
    move-exception v2

    goto :goto_50

    .line 5305
    :catch_45
    move-exception v2

    .line 5306
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5307
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    throw v3

    .line 5309
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    :goto_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_41 .. :try_end_51} :catchall_43

    throw v2

    .line 5292
    .end local v0    # "listenerIdentifier":I
    :cond_52
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5291
    :cond_5a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addWifiStateChangedListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiStateChangedListener;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$WifiStateChangedListener;

    .line 5710
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5711
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5712
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2c

    .line 5713
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addWifiStateChangedListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5716
    :cond_2c
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 5717
    .local v0, "listenerIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 5719
    :try_start_33
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 5720
    const-string v2, "WifiManager"

    const-string v3, "Same listener already registered"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_42} :catch_58
    .catchall {:try_start_33 .. :try_end_42} :catchall_56

    .line 5721
    :try_start_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_56

    return-void

    .line 5723
    :cond_44
    :try_start_44
    new-instance v2, Landroid/net/wifi/WifiManager$WifiStateChangedListenerProxy;

    invoke-direct {v2, p1, p2}, Landroid/net/wifi/WifiManager$WifiStateChangedListenerProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiStateChangedListener;)V

    .line 5725
    .local v2, "listenerProxy":Landroid/net/wifi/IWifiStateChangedListener$Stub;
    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 5726
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v3, v2}, Landroid/net/wifi/IWifiManager;->addWifiStateChangedListener(Landroid/net/wifi/IWifiStateChangedListener;)V
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_53} :catch_58
    .catchall {:try_start_44 .. :try_end_53} :catchall_56

    .line 5730
    .end local v2    # "listenerProxy":Landroid/net/wifi/IWifiStateChangedListener$Stub;
    nop

    .line 5731
    :try_start_54
    monitor-exit v1

    .line 5732
    return-void

    .line 5731
    :catchall_56
    move-exception v2

    goto :goto_63

    .line 5727
    :catch_58
    move-exception v2

    .line 5728
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5729
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$WifiStateChangedListener;
    throw v3

    .line 5731
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$WifiStateChangedListener;
    :goto_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_54 .. :try_end_64} :catchall_56

    throw v2
.end method

.method public whitelist addWifiVerboseLoggingStatusChangedListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10573
    if-eqz p2, :cond_54

    .line 10574
    if-eqz p1, :cond_4c

    .line 10575
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2a

    .line 10576
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addWifiVerboseLoggingStatusChangedListener listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10580
    :cond_2a
    :try_start_2a
    sget-object v0, Landroid/net/wifi/WifiManager;->sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_2d} :catch_46

    .line 10581
    :try_start_2d
    new-instance v1, Landroid/net/wifi/WifiManager$13;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$13;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;)V

    .line 10594
    .local v1, "binderCallback":Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 10596
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v1}, Landroid/net/wifi/IWifiManager;->addWifiVerboseLoggingStatusChangedListener(Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;)V

    .line 10597
    .end local v1    # "binderCallback":Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener$Stub;
    monitor-exit v0

    .line 10600
    nop

    .line 10601
    return-void

    .line 10597
    :catchall_43
    move-exception v1

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_2d .. :try_end_45} :catchall_43

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;
    :try_start_45
    throw v1
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_45 .. :try_end_46} :catch_46

    .line 10598
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;
    :catch_46
    move-exception v0

    .line 10599
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10574
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_4c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 10573
    :cond_54
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist allowAutojoin(IZ)V
    .registers 5
    .param p1, "netId"    # I
    .param p2, "allowAutojoin"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8342
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->allowAutojoin(IZ)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 8345
    nop

    .line 8346
    return-void

    .line 8343
    :catch_7
    move-exception v0

    .line 8344
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist allowAutojoinGlobal(Z)V
    .registers 5
    .param p1, "allowAutojoin"    # Z

    .line 8283
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 8284
    .local v0, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 8285
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 8286
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 8285
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 8288
    :cond_14
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p1, v2, v0}, Landroid/net/wifi/IWifiManager;->allowAutojoinGlobal(ZLjava/lang/String;Landroid/os/Bundle;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1f} :catch_21

    .line 8291
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 8292
    return-void

    .line 8289
    :catch_21
    move-exception v0

    .line 8290
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist allowAutojoinPasspoint(Ljava/lang/String;Z)V
    .registers 5
    .param p1, "fqdn"    # Ljava/lang/String;
    .param p2, "allowAutojoin"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8359
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->allowAutojoinPasspoint(Ljava/lang/String;Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 8362
    nop

    .line 8363
    return-void

    .line 8360
    :catch_7
    move-exception v0

    .line 8361
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist calculateSignalLevel(I)I
    .registers 4
    .param p1, "rssi"    # I

    .line 5833
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->calculateSignalLevel(I)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 5834
    :catch_7
    move-exception v0

    .line 5835
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist cancelLocalOnlyHotspotRequest()V
    .registers 3

    .line 6420
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6421
    :try_start_3
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->stopLocalOnlyHotspot()V

    .line 6422
    monitor-exit v0

    .line 6423
    return-void

    .line 6422
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public whitelist cancelWps(Landroid/net/wifi/WifiManager$WpsCallback;)V
    .registers 3
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$WpsCallback;

    .line 8451
    if-eqz p1, :cond_6

    .line 8452
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager$WpsCallback;->onFailed(I)V

    .line 8454
    :cond_6
    return-void
.end method

.method public whitelist clearExternalPnoScanRequest()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11605
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->clearExternalPnoScanRequest()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11608
    nop

    .line 11609
    return-void

    .line 11606
    :catch_7
    move-exception v0

    .line 11607
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist clearOverrideCountryCode()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5418
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->clearOverrideCountryCode()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5421
    nop

    .line 5422
    return-void

    .line 5419
    :catch_7
    move-exception v0

    .line 5420
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist clearWifiConnectedNetworkScorer()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11692
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 11693
    const-string v0, "WifiManager"

    const-string v1, "clearWifiConnectedNetworkScorer"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 11696
    :cond_b
    :try_start_b
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->clearWifiConnectedNetworkScorer()V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_12

    .line 11699
    nop

    .line 11700
    return-void

    .line 11697
    :catch_12
    move-exception v0

    .line 11698
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist connect(ILandroid/net/wifi/WifiManager$ActionListener;)V
    .registers 5
    .param p1, "networkId"    # I
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 7943
    if-ltz p1, :cond_7

    .line 7944
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2}, Landroid/net/wifi/WifiManager;->connectInternal(Landroid/net/wifi/WifiConfiguration;ILandroid/net/wifi/WifiManager$ActionListener;)V

    .line 7945
    return-void

    .line 7943
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Network id cannot be negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist connect(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiManager$ActionListener;)V
    .registers 5
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 7916
    if-eqz p1, :cond_7

    .line 7917
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, p2}, Landroid/net/wifi/WifiManager;->connectInternal(Landroid/net/wifi/WifiConfiguration;ILandroid/net/wifi/WifiManager$ActionListener;)V

    .line 7918
    return-void

    .line 7916
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "config cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;
    .registers 4
    .param p1, "tag"    # Ljava/lang/String;

    .line 8873
    new-instance v0, Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Landroid/net/wifi/WifiManager$MulticastLock;-><init>(Landroid/net/wifi/WifiManager;Ljava/lang/String;Landroid/net/wifi/WifiManager-IA;)V

    return-object v0
.end method

.method public whitelist createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;
    .registers 5
    .param p1, "lockType"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 8672
    new-instance v0, Landroid/net/wifi/WifiManager$WifiLock;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Landroid/net/wifi/WifiManager$WifiLock;-><init>(Landroid/net/wifi/WifiManager;ILjava/lang/String;Landroid/net/wifi/WifiManager-IA;)V

    return-object v0
.end method

.method public whitelist createWifiLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;
    .registers 5
    .param p1, "tag"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 8856
    new-instance v0, Landroid/net/wifi/WifiManager$WifiLock;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, p1, v2}, Landroid/net/wifi/WifiManager$WifiLock;-><init>(Landroid/net/wifi/WifiManager;ILjava/lang/String;Landroid/net/wifi/WifiManager-IA;)V

    return-object v0
.end method

.method public whitelist disable(ILandroid/net/wifi/WifiManager$ActionListener;)V
    .registers 5
    .param p1, "netId"    # I
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 8248
    if-ltz p1, :cond_13

    .line 8251
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->disableNetwork(I)Z

    move-result v0

    .line 8252
    .local v0, "status":Z
    if-eqz p2, :cond_12

    .line 8253
    if-eqz v0, :cond_e

    .line 8254
    invoke-interface {p2}, Landroid/net/wifi/WifiManager$ActionListener;->onSuccess()V

    goto :goto_12

    .line 8256
    :cond_e
    const/4 v1, 0x0

    invoke-interface {p2, v1}, Landroid/net/wifi/WifiManager$ActionListener;->onFailure(I)V

    .line 8259
    :cond_12
    :goto_12
    return-void

    .line 8248
    .end local v0    # "status":Z
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Network id cannot be negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist disableEphemeralNetwork(Ljava/lang/String;)V
    .registers 4
    .param p1, "network"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8417
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 8421
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->disableEphemeralNetwork(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_11} :catch_13

    .line 8424
    nop

    .line 8425
    return-void

    .line 8422
    :catch_13
    move-exception v0

    .line 8423
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 8418
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "SSID cannot be null or empty!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist disableMscs()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13265
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->disableMscs()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 13268
    nop

    .line 13269
    return-void

    .line 13266
    :catch_7
    move-exception v0

    .line 13267
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist disableNetwork(I)Z
    .registers 4
    .param p1, "netId"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4058
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->disableNetwork(ILjava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 4059
    :catch_d
    move-exception v0

    .line 4060
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist disallowCurrentSuggestedNetwork(Landroid/net/wifi/BlockingOption;)V
    .registers 4
    .param p1, "blockingOption"    # Landroid/net/wifi/BlockingOption;

    .line 13921
    const-string v0, "blockingOption cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13923
    :try_start_5
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->disallowCurrentSuggestedNetwork(Landroid/net/wifi/BlockingOption;Ljava/lang/String;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_12

    .line 13926
    nop

    .line 13927
    return-void

    .line 13924
    :catch_12
    move-exception v0

    .line 13925
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist disconnect()Z
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4087
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->disconnect(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 4088
    :catch_d
    move-exception v0

    .line 4089
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist enableMscs(Landroid/net/wifi/MscsParams;)V
    .registers 4
    .param p1, "mscsParams"    # Landroid/net/wifi/MscsParams;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13243
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13245
    :try_start_3
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->enableMscs(Landroid/net/wifi/MscsParams;)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_a

    .line 13248
    nop

    .line 13249
    return-void

    .line 13246
    :catch_a
    move-exception v0

    .line 13247
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist enableNetwork(IZ)Z
    .registers 5
    .param p1, "netId"    # I
    .param p2, "attemptConnect"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4022
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, p2, v1}, Landroid/net/wifi/IWifiManager;->enableNetwork(IZLjava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 4023
    :catch_d
    move-exception v0

    .line 4024
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-q enableVerboseLogging(I)V
    .registers 4
    .param p1, "verbose"    # I

    .line 9112
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->enableVerboseLogging(I)V

    .line 9113
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v0, :cond_d

    if-ne p1, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :cond_d
    :goto_d
    iput-boolean v1, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_f} :catch_11

    .line 9118
    nop

    .line 9119
    return-void

    .line 9116
    :catch_11
    move-exception v0

    .line 9117
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist factoryReset()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9168
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->factoryReset(Ljava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 9171
    nop

    .line 9172
    return-void

    .line 9169
    :catch_d
    move-exception v0

    .line 9170
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist flushPasspointAnqpCache()V
    .registers 3

    .line 12000
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->flushPasspointAnqpCache(Ljava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 12003
    nop

    .line 12004
    return-void

    .line 12001
    :catch_d
    move-exception v0

    .line 12002
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist forget(ILandroid/net/wifi/WifiManager$ActionListener;)V
    .registers 7
    .param p1, "netId"    # I
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8212
    if-ltz p1, :cond_2a

    .line 8213
    const/4 v0, 0x0

    .line 8214
    .local v0, "listenerProxy":Landroid/net/wifi/WifiManager$ActionListenerProxy;
    if-eqz p2, :cond_13

    .line 8215
    new-instance v1, Landroid/net/wifi/WifiManager$ActionListenerProxy;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const-string v3, "forget"

    invoke-direct {v1, p0, v3, v2, p2}, Landroid/net/wifi/WifiManager$ActionListenerProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/lang/String;Landroid/os/Looper;Landroid/net/wifi/WifiManager$ActionListener;)V

    move-object v0, v1

    .line 8218
    :cond_13
    :try_start_13
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, p1, v0}, Landroid/net/wifi/IWifiManager;->forget(ILandroid/net/wifi/IActionListener;)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_18} :catch_21
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_18} :catch_19

    .line 8227
    :cond_18
    :goto_18
    goto :goto_29

    .line 8223
    :catch_19
    move-exception v1

    .line 8224
    .local v1, "e":Ljava/lang/SecurityException;
    if-eqz v0, :cond_29

    .line 8225
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager$ActionListenerProxy;->onFailure(I)V

    goto :goto_29

    .line 8219
    .end local v1    # "e":Ljava/lang/SecurityException;
    :catch_21
    move-exception v1

    .line 8220
    .local v1, "e":Landroid/os/RemoteException;
    if-eqz v0, :cond_18

    .line 8221
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager$ActionListenerProxy;->onFailure(I)V

    goto :goto_18

    .line 8228
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_29
    :goto_29
    return-void

    .line 8212
    .end local v0    # "listenerProxy":Landroid/net/wifi/WifiManager$ActionListenerProxy;
    :cond_2a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Network id cannot be negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getAllMatchingWifiConfigs(Ljava/util/List;)Ljava/util/List;
    .registers 9
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/net/wifi/WifiConfiguration;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;>;>;>;"
        }
    .end annotation

    .line 2501
    .local p1, "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2503
    .local v0, "configs":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Landroid/net/wifi/WifiConfiguration;Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/net/wifi/ScanResult;>;>;>;>;"
    :try_start_5
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v2, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    .line 2504
    invoke-interface {v1, v2}, Landroid/net/wifi/IWifiManager;->getAllMatchingPasspointProfilesForScanResults(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Ljava/util/Map;

    move-result-object v1

    .line 2506
    .local v1, "results":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/net/wifi/ScanResult;>;>;>;"
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 2507
    return-object v0

    .line 2509
    :cond_17
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v3, Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;

    new-instance v4, Ljava/util/ArrayList;

    .line 2511
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v3, v4}, Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;-><init>(Ljava/util/List;)V

    .line 2510
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->getWifiConfigsForPasspointProfiles(Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v2

    .line 2512
    invoke-virtual {v2}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v2

    .line 2513
    .local v2, "wifiConfigurations":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiConfiguration;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_54

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 2514
    .local v4, "configuration":Landroid/net/wifi/WifiConfiguration;
    nop

    .line 2515
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 2516
    .local v5, "scanResultsPerNetworkType":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/net/wifi/ScanResult;>;>;"
    if-eqz v5, :cond_53

    .line 2517
    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_53} :catch_56

    .line 2519
    .end local v4    # "configuration":Landroid/net/wifi/WifiConfiguration;
    .end local v5    # "scanResultsPerNetworkType":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/net/wifi/ScanResult;>;>;"
    :cond_53
    goto :goto_33

    .line 2522
    .end local v1    # "results":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/Integer;Ljava/util/List<Landroid/net/wifi/ScanResult;>;>;>;"
    .end local v2    # "wifiConfigurations":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiConfiguration;>;"
    :cond_54
    nop

    .line 2524
    return-object v0

    .line 2520
    :catch_56
    move-exception v1

    .line 2521
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public whitelist getAllowedChannels(II)Ljava/util/List;
    .registers 10
    .param p1, "band"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiAvailableChannel;",
            ">;"
        }
    .end annotation

    .line 12043
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 12047
    :try_start_6
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v6, v0

    .line 12048
    .local v6, "extras":Landroid/os/Bundle;
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 12049
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v1

    .line 12048
    invoke-virtual {v6, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 12050
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 12051
    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v5
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_1d} :catch_28

    .line 12050
    const/4 v4, 0x0

    move v2, p1

    move v3, p2

    .end local p1    # "band":I
    .end local p2    # "mode":I
    .local v2, "band":I
    .local v3, "mode":I
    :try_start_20
    invoke-interface/range {v1 .. v6}, Landroid/net/wifi/IWifiManager;->getUsableChannels(IIILjava/lang/String;Landroid/os/Bundle;)Ljava/util/List;

    move-result-object p1
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_24} :catch_25

    return-object p1

    .line 12052
    .end local v6    # "extras":Landroid/os/Bundle;
    :catch_25
    move-exception v0

    move-object p1, v0

    goto :goto_2c

    .end local v2    # "band":I
    .end local v3    # "mode":I
    .restart local p1    # "band":I
    .restart local p2    # "mode":I
    :catch_28
    move-exception v0

    move v2, p1

    move v3, p2

    move-object p1, v0

    .line 12053
    .end local p2    # "mode":I
    .restart local v2    # "band":I
    .restart local v3    # "mode":I
    .local p1, "e":Landroid/os/RemoteException;
    :goto_2c
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2

    .line 12044
    .end local v2    # "band":I
    .end local v3    # "mode":I
    .local p1, "band":I
    .restart local p2    # "mode":I
    :cond_31
    move v2, p1

    .end local p1    # "band":I
    .restart local v2    # "band":I
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public whitelist getAutojoinDisallowedSecurityTypes(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "[I>;)V"
        }
    .end annotation

    .line 13854
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<[I>;"
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 13857
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13858
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13860
    :try_start_10
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13861
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13862
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13861
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13863
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$30;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$30;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v1, v2, v0}, Landroid/net/wifi/IWifiManager;->getAutojoinDisallowedSecurityTypes(Landroid/net/wifi/IIntegerListener;Landroid/os/Bundle;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_28} :catch_2a

    .line 13884
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 13885
    return-void

    .line 13882
    :catch_2a
    move-exception v0

    .line 13883
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13855
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_30
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getAvailableAdvancedProtectionFeatures()Ljava/util/List;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/security/advancedprotection/AdvancedProtectionFeature;",
            ">;"
        }
    .end annotation

    .line 13901
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 13904
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13905
    .local v0, "features":Ljava/util/List;, "Ljava/util/List<Landroid/security/advancedprotection/AdvancedProtectionFeature;>;"
    return-object v0

    .line 13902
    .end local v0    # "features":Ljava/util/List;, "Ljava/util/List<Landroid/security/advancedprotection/AdvancedProtectionFeature;>;"
    :cond_c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getBssidBlocklist(Ljava/util/List;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiSsid;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroid/net/MacAddress;",
            ">;>;)V"
        }
    .end annotation

    .line 10293
    .local p1, "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .local p3, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroid/net/MacAddress;>;>;"
    const-string v0, "ssids cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10294
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10295
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10297
    :try_start_f
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    new-instance v2, Landroid/net/wifi/WifiManager$12;

    invoke-direct {v2, p0, p2, p3}, Landroid/net/wifi/WifiManager$12;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->getBssidBlocklist(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/net/wifi/IMacAddressListListener;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1e} :catch_20

    .line 10310
    nop

    .line 10311
    return-void

    .line 10308
    :catch_20
    move-exception v0

    .line 10309
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getCallerConfiguredNetworks()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;"
        }
    .end annotation

    .line 2383
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2384
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2385
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 2384
    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Landroid/net/wifi/IWifiManager;->getConfiguredNetworks(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    .line 2386
    .local v0, "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    if-nez v0, :cond_1a

    .line 2387
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 2389
    :cond_1a
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v1
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1e} :catch_1f

    return-object v1

    .line 2390
    .end local v0    # "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    :catch_1f
    move-exception v0

    .line 2391
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getChannelData(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;>;)V"
        }
    .end annotation

    .line 4969
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroid/os/Bundle;>;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4970
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4972
    :try_start_a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 4973
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 4974
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 4973
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 4975
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$2;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$2;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 4983
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    .line 4975
    invoke-interface {v1, v2, v3, v0}, Landroid/net/wifi/IWifiManager;->getChannelData(Landroid/net/wifi/IListListener;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_28} :catch_2a

    .line 4986
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 4987
    return-void

    .line 4984
    :catch_2a
    move-exception v0

    .line 4985
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getConfiguredNetworks()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2358
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2359
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2360
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 2359
    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/net/wifi/IWifiManager;->getConfiguredNetworks(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    .line 2361
    .local v0, "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    if-nez v0, :cond_1a

    .line 2362
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 2364
    :cond_1a
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v1
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1e} :catch_1f

    return-object v1

    .line 2365
    .end local v0    # "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    :catch_1f
    move-exception v0

    .line 2366
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getConnectionInfo()Landroid/net/wifi/WifiInfo;
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4842
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 4843
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 4842
    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->getConnectionInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/net/wifi/WifiInfo;

    move-result-object v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    return-object v0

    .line 4844
    :catch_13
    move-exception v0

    .line 4845
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getCountryCode()Ljava/lang/String;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5380
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 5381
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 5380
    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->getCountryCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    return-object v0

    .line 5382
    :catch_13
    move-exception v0

    .line 5383
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getCurrentNetwork()Landroid/net/Network;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9186
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getCurrentNetwork()Landroid/net/Network;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 9187
    :catch_7
    move-exception v0

    .line 9188
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o getCurrentNetworkWpsNfcConfigurationToken()Ljava/lang/String;
    .registers 2

    .line 4785
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist getDhcpInfo()Landroid/net/DhcpInfo;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5467
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getDhcpInfo(Ljava/lang/String;)Landroid/net/DhcpInfo;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 5468
    :catch_d
    move-exception v0

    .line 5469
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o getEnableAutoJoinWhenAssociated()Z
    .registers 2

    .line 9209
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getFactoryMacAddresses()[Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9716
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getFactoryMacAddresses()[Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 9717
    :catch_7
    move-exception v0

    .line 9718
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getLastCallerInfoForApi(ILjava/util/concurrent/Executor;Ljava/util/function/BiConsumer;)V
    .registers 6
    .param p1, "apiType"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 11632
    .local p3, "resultsCallback":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Ljava/lang/String;Ljava/lang/Boolean;>;"
    if-eqz p2, :cond_1e

    .line 11635
    if-eqz p3, :cond_16

    .line 11639
    :try_start_4
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$15;

    invoke-direct {v1, p0, p2, p3}, Landroid/net/wifi/WifiManager$15;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/BiConsumer;)V

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->getLastCallerInfoForApi(ILandroid/net/wifi/ILastCallerListener;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_e} :catch_10

    .line 11651
    nop

    .line 11652
    return-void

    .line 11649
    :catch_10
    move-exception v0

    .line 11650
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 11636
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "resultsCallback can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11633
    :cond_1e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getLinkLayerStatsPollingInterval(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 12919
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12920
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12922
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$18;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$18;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getLinkLayerStatsPollingInterval(Landroid/net/wifi/IIntegerListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 12934
    nop

    .line 12935
    return-void

    .line 12932
    :catch_16
    move-exception v0

    .line 12933
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMatchingOsuProviders(Ljava/util/List;)Ljava/util/Map;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)",
            "Ljava/util/Map<",
            "Landroid/net/wifi/hotspot2/OsuProvider;",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;>;"
        }
    .end annotation

    .line 3086
    .local p1, "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    if-nez p1, :cond_8

    .line 3087
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    return-object v0

    .line 3090
    :cond_8
    :try_start_8
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getMatchingOsuProviders(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Ljava/util/Map;

    move-result-object v0
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_13} :catch_14

    return-object v0

    .line 3091
    :catch_14
    move-exception v0

    .line 3092
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMatchingPasspointConfigsForOsuProviders(Ljava/util/Set;)Ljava/util/Map;
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/net/wifi/hotspot2/OsuProvider;",
            ">;)",
            "Ljava/util/Map<",
            "Landroid/net/wifi/hotspot2/OsuProvider;",
            "Landroid/net/wifi/hotspot2/PasspointConfiguration;",
            ">;"
        }
    .end annotation

    .line 3117
    .local p1, "osuProviders":Ljava/util/Set;, "Ljava/util/Set<Landroid/net/wifi/hotspot2/OsuProvider;>;"
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, v2}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getMatchingPasspointConfigsForOsuProviders(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Ljava/util/Map;

    move-result-object v0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v0

    .line 3119
    :catch_11
    move-exception v0

    .line 3120
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMatchingScanResults(Ljava/util/List;Ljava/util/List;)Ljava/util/Map;
    .registers 8
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiNetworkSuggestion;",
            ">;",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)",
            "Ljava/util/Map<",
            "Landroid/net/wifi/WifiNetworkSuggestion;",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;>;"
        }
    .end annotation

    .line 4899
    .local p1, "networkSuggestionsToMatch":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    .local p2, "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    if-eqz p1, :cond_25

    .line 4903
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v2, p2}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 4906
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    .line 4903
    invoke-interface {v0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager;->getMatchingScanResults(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_1e} :catch_1f

    return-object v0

    .line 4907
    :catch_1f
    move-exception v0

    .line 4908
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 4900
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "networkSuggestions must not be null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getMaxMloAssociationLinkCount(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 13042
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13043
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13045
    :try_start_a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13046
    .local v0, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 13047
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13048
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13047
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13050
    :cond_1e
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$21;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$21;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v1, v2, v0}, Landroid/net/wifi/IWifiManager;->getMaxMloAssociationLinkCount(Landroid/net/wifi/IIntegerListener;Landroid/os/Bundle;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_28} :catch_2a

    .line 13061
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 13062
    return-void

    .line 13059
    :catch_2a
    move-exception v0

    .line 13060
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMaxMloStrLinkCount(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 13089
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13090
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13092
    :try_start_a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13093
    .local v0, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 13094
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13095
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13094
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13097
    :cond_1e
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$22;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$22;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v1, v2, v0}, Landroid/net/wifi/IWifiManager;->getMaxMloStrLinkCount(Landroid/net/wifi/IIntegerListener;Landroid/os/Bundle;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_28} :catch_2a

    .line 13108
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 13109
    return-void

    .line 13106
    :catch_2a
    move-exception v0

    .line 13107
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMaxNumberOfChannelsPerNetworkSpecifierRequest()I
    .registers 3

    .line 12762
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getMaxNumberOfChannelsPerRequest()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 12763
    :catch_7
    move-exception v0

    .line 12764
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMaxNumberOfNetworkSuggestionsPerApp()I
    .registers 3

    .line 3801
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/ActivityManager;

    .line 3802
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v0

    .line 3801
    invoke-static {v0}, Landroid/net/wifi/WifiManager;->getMaxNumberOfNetworkSuggestionsPerApp(Z)I

    move-result v0

    return v0
.end method

.method public whitelist getMaxSignalLevel()I
    .registers 2

    .line 5845
    const v0, 0x7fffffff

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(I)I

    move-result v0

    return v0
.end method

.method public whitelist getMaxSupportedConcurrentTdlsSessions(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 6940
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6941
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6943
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$7;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$7;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getMaxSupportedConcurrentTdlsSessions(Landroid/net/wifi/IIntegerListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 6955
    nop

    .line 6956
    return-void

    .line 6953
    :catch_16
    move-exception v0

    .line 6954
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMloMode(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 13001
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13002
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13004
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$20;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$20;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getMloMode(Landroid/net/wifi/IIntegerListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 13015
    nop

    .line 13016
    return-void

    .line 13013
    :catch_16
    move-exception v0

    .line 13014
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getNetworkSelectionConfig(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/net/wifi/WifiNetworkSelectionConfig;",
            ">;)V"
        }
    .end annotation

    .line 2765
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/net/wifi/WifiNetworkSelectionConfig;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2766
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2768
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$1;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$1;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getNetworkSelectionConfig(Landroid/net/wifi/IWifiNetworkSelectionConfigListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 2780
    nop

    .line 2781
    return-void

    .line 2778
    :catch_16
    move-exception v0

    .line 2779
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getNetworkSuggestions()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiNetworkSuggestion;",
            ">;"
        }
    .end annotation

    .line 3789
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getNetworkSuggestions(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v0

    .line 3790
    :catch_11
    move-exception v0

    .line 3791
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getNumberOfEnabledTdlsSessions(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 6975
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6976
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6978
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$8;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$8;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getNumberOfEnabledTdlsSessions(Landroid/net/wifi/IIntegerListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 6990
    nop

    .line 6991
    return-void

    .line 6988
    :catch_16
    move-exception v0

    .line 6989
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getOemPrivilegedWifiAdminPackages()Ljava/util/Set;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 12480
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1}, Landroid/net/wifi/IWifiManager;->getOemPrivilegedWifiAdminPackages()[Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    .line 12481
    :catch_c
    move-exception v0

    .line 12482
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getPasspointConfigurations()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/hotspot2/PasspointConfiguration;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3888
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getPasspointConfigurations(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v0

    .line 3889
    :catch_11
    move-exception v0

    .line 3890
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getPerSsidRoamingModes(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 13434
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13435
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13437
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/net/wifi/WifiManager$26;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$26;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->getPerSsidRoamingModes(Ljava/lang/String;Landroid/net/wifi/IMapListener;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_1a} :catch_1c

    .line 13448
    nop

    .line 13449
    return-void

    .line 13446
    :catch_1c
    move-exception v0

    .line 13447
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getPrivilegedConfiguredNetworks()Ljava/util/List;
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;"
        }
    .end annotation

    .line 2416
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2417
    .local v0, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 2418
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 2419
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 2418
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2421
    :cond_14
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2422
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2423
    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 2422
    invoke-interface {v1, v2, v3, v0}, Landroid/net/wifi/IWifiManager;->getPrivilegedConfiguredNetworks(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v1

    .line 2424
    .local v1, "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    if-nez v1, :cond_2d

    .line 2425
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 2427
    :cond_2d
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v2
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_31} :catch_32

    return-object v2

    .line 2428
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    :catch_32
    move-exception v0

    .line 2429
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getPrivilegedConnectedNetwork()Landroid/net/wifi/WifiConfiguration;
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2469
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2470
    .local v0, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 2471
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 2472
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 2471
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2474
    :cond_14
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 2475
    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 2474
    invoke-interface {v1, v2, v3, v0}, Landroid/net/wifi/IWifiManager;->getPrivilegedConnectedNetwork(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_26} :catch_27

    return-object v1

    .line 2476
    .end local v0    # "extras":Landroid/os/Bundle;
    :catch_27
    move-exception v0

    .line 2477
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getScanResults()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation

    .line 4869
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 4870
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->getScanResults(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    .line 4871
    .local v0, "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    if-nez v0, :cond_19

    .line 4872
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 4874
    :cond_19
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v1
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object v1

    .line 4875
    .end local v0    # "parceledList":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    :catch_1e
    move-exception v0

    .line 4876
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6670
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 6671
    :catch_7
    move-exception v0

    .line 6672
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getSsidsAllowlist()Ljava/util/Set;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/net/wifi/WifiSsid;",
            ">;"
        }
    .end annotation

    .line 3061
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 3062
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/net/wifi/IWifiManager;->getSsidsAllowlist(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_15} :catch_16

    .line 3061
    return-object v0

    .line 3063
    :catch_16
    move-exception v0

    .line 3064
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getStaConcurrencyForMultiInternetMode()I
    .registers 3

    .line 12167
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getStaConcurrencyForMultiInternetMode()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 12168
    :catch_7
    move-exception v0

    .line 12169
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getStatsTwtSession(ILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "sessionId"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/os/Bundle;",
            ">;)V"
        }
    .end annotation

    .line 13657
    .local p3, "resultCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/Bundle;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13658
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13659
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 13663
    :try_start_10
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13664
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13665
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13664
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13666
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$28;

    invoke-direct {v2, p0, p2, p3}, Landroid/net/wifi/WifiManager$28;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v1, p1, v2, v0}, Landroid/net/wifi/IWifiManager;->getStatsTwtSession(ILandroid/net/wifi/ITwtStatsListener;Landroid/os/Bundle;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_28} :catch_2a

    .line 13678
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 13679
    return-void

    .line 13676
    :catch_2a
    move-exception v0

    .line 13677
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13660
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_30
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist getSupportedInterfaceNames(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 14137
    .local p2, "resultsCallback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Ljava/lang/String;>;Ljava/lang/Exception;>;"
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 14140
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 14141
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 14143
    :try_start_10
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$33;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$33;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getSupportedInterfaceNames(Landroid/net/wifi/IListListener;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c

    .line 14162
    nop

    .line 14163
    return-void

    .line 14160
    :catch_1c
    move-exception v0

    .line 14161
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 14138
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_22
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getSupportedSimultaneousBandCombinations(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "[I>;>;)V"
        }
    .end annotation

    .line 13133
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<[I>;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13134
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13136
    :try_start_a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13137
    .local v0, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 13138
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13139
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13138
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13141
    :cond_1e
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$23;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$23;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v1, v2, v0}, Landroid/net/wifi/IWifiManager;->getSupportedSimultaneousBandCombinations(Landroid/net/wifi/IWifiBandsListener;Landroid/os/Bundle;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_28} :catch_2a

    .line 13156
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 13157
    return-void

    .line 13154
    :catch_2a
    move-exception v0

    .line 13155
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getTwtCapabilities(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/os/Bundle;",
            ">;)V"
        }
    .end annotation

    .line 13526
    .local p2, "resultCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/Bundle;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13527
    const-string v0, "resultCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13528
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 13532
    :try_start_10
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13533
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13534
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13533
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13535
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$27;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$27;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v1, v2, v0}, Landroid/net/wifi/IWifiManager;->getTwtCapabilities(Landroid/net/wifi/ITwtCapabilitiesListener;Landroid/os/Bundle;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_28} :catch_2a

    .line 13547
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 13548
    return-void

    .line 13545
    :catch_2a
    move-exception v0

    .line 13546
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13529
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_30
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getUsableChannels(II)Ljava/util/List;
    .registers 10
    .param p1, "band"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiAvailableChannel;",
            ">;"
        }
    .end annotation

    .line 12095
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 12099
    :try_start_6
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v6, v0

    .line 12100
    .local v6, "extras":Landroid/os/Bundle;
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 12101
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v1

    .line 12100
    invoke-virtual {v6, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 12102
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    .line 12103
    invoke-static {}, Landroid/net/wifi/WifiAvailableChannel;->getUsableFilter()I

    move-result v4

    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v5
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_21} :catch_2b

    .line 12102
    move v2, p1

    move v3, p2

    .end local p1    # "band":I
    .end local p2    # "mode":I
    .local v2, "band":I
    .local v3, "mode":I
    :try_start_23
    invoke-interface/range {v1 .. v6}, Landroid/net/wifi/IWifiManager;->getUsableChannels(IIILjava/lang/String;Landroid/os/Bundle;)Ljava/util/List;

    move-result-object p1
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_27} :catch_28

    return-object p1

    .line 12104
    .end local v6    # "extras":Landroid/os/Bundle;
    :catch_28
    move-exception v0

    move-object p1, v0

    goto :goto_2f

    .end local v2    # "band":I
    .end local v3    # "mode":I
    .restart local p1    # "band":I
    .restart local p2    # "mode":I
    :catch_2b
    move-exception v0

    move v2, p1

    move v3, p2

    move-object p1, v0

    .line 12105
    .end local p2    # "mode":I
    .restart local v2    # "band":I
    .restart local v3    # "mode":I
    .local p1, "e":Landroid/os/RemoteException;
    :goto_2f
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2

    .line 12096
    .end local v2    # "band":I
    .end local v3    # "mode":I
    .local p1, "band":I
    .restart local p2    # "mode":I
    :cond_34
    move v2, p1

    .end local p1    # "band":I
    .restart local v2    # "band":I
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public whitelist getVerboseLoggingLevel()I
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9152
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getVerboseLoggingLevel()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 9153
    :catch_7
    move-exception v0

    .line 9154
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getWifiActivityEnergyInfoAsync(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$OnWifiActivityEnergyInfoListener;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$OnWifiActivityEnergyInfoListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4727
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4728
    const-string v0, "listener cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4730
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$OnWifiActivityEnergyInfoProxy;

    invoke-direct {v1, p1, p2}, Landroid/net/wifi/WifiManager$OnWifiActivityEnergyInfoProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$OnWifiActivityEnergyInfoListener;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getWifiActivityEnergyInfoAsync(Landroid/net/wifi/IOnWifiActivityEnergyInfoListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 4734
    nop

    .line 4735
    return-void

    .line 4732
    :catch_16
    move-exception v0

    .line 4733
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getWifiApConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 6650
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getWifiApConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 6651
    :catch_7
    move-exception v0

    .line 6652
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getWifiApState()I
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6615
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getWifiApEnabledState()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 6616
    :catch_7
    move-exception v0

    .line 6617
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getWifiConfigForMatchedNetworkSuggestionsSharedWithUser(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;"
        }
    .end annotation

    .line 3012
    .local p1, "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->getWifiConfigForMatchedNetworkSuggestionsSharedWithUser(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    .line 3013
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_f} :catch_10

    .line 3012
    return-object v0

    .line 3014
    :catch_10
    move-exception v0

    .line 3015
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getWifiState()I
    .registers 3

    .line 5682
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->getWifiEnabledState()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 5683
    :catch_7
    move-exception v0

    .line 5684
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist initializeMulticastFiltering()Z
    .registers 3

    .line 9059
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->initializeMulticastFiltering()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 9060
    const/4 v0, 0x1

    return v0

    .line 9061
    :catch_7
    move-exception v0

    .line 9062
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist is24GHzBandSupported()Z
    .registers 3

    .line 4572
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->is24GHzBandSupported()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4573
    :catch_7
    move-exception v0

    .line 4574
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist is5GHzBandSupported()Z
    .registers 3

    .line 4584
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->is5GHzBandSupported()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4585
    :catch_7
    move-exception v0

    .line 4586
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist is60GHzBandSupported()Z
    .registers 3

    .line 4598
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->is60GHzBandSupported()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4599
    :catch_7
    move-exception v0

    .line 4600
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist is6GHzBandSupported()Z
    .registers 3

    .line 4610
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->is6GHzBandSupported()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4611
    :catch_7
    move-exception v0

    .line 4612
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isAggressiveRoamingModeSupported()Z
    .registers 2

    .line 13355
    const/16 v0, 0x3d

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isApMacRandomizationSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4553
    const/16 v0, 0x22

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isAutoWakeupEnabled()Z
    .registers 3

    .line 11786
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isAutoWakeupEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 11787
    :catch_7
    move-exception v0

    .line 11788
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isBridgedApConcurrencySupported()Z
    .registers 2

    .line 4649
    const/16 v0, 0x2a

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isCarrierNetworkOffloadEnabled(IZ)Z
    .registers 5
    .param p1, "subscriptionId"    # I
    .param p2, "merged"    # Z

    .line 11834
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->isCarrierNetworkOffloadEnabled(IZ)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 11835
    :catch_7
    move-exception v0

    .line 11836
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isConnectedMacRandomizationSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4544
    const/16 v0, 0x21

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isD2dSupportedWhenInfraStaDisabled()Z
    .registers 2

    .line 4658
    const/16 v0, 0x3e

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isDecoratedIdentitySupported()Z
    .registers 2

    .line 9626
    const/16 v0, 0x33

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public blacklist isDefaultCoexAlgorithmEnabled()Z
    .registers 3

    .line 5938
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isDefaultCoexAlgorithmEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 5939
    :catch_7
    move-exception v0

    .line 5940
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isDeviceToApRttSupported()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4502
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isDeviceToDeviceRttSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4491
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isDualBandSimultaneousSupported()Z
    .registers 2

    .line 9675
    const/16 v0, 0x39

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isEasyConnectDppAkmSupported()Z
    .registers 2

    .line 9646
    const/16 v0, 0x36

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isEasyConnectEnrolleeResponderModeSupported()Z
    .registers 2

    .line 9581
    const/16 v0, 0x2f

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isEasyConnectSupported()Z
    .registers 2

    .line 9574
    const/16 v0, 0x1f

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isEnhancedOpenSupported()Z
    .registers 2

    .line 9562
    const/16 v0, 0x1d

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isEnhancedPowerReportingSupported()Z
    .registers 2

    .line 4535
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isLowLatencyModeSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4563
    const/16 v0, 0x1e

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isMakeBeforeBreakWifiSwitchingSupported()Z
    .registers 2

    .line 4451
    const/16 v0, 0x2d

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public greylist-max-o isMulticastEnabled()Z
    .registers 3

    .line 9046
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isMulticastEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 9047
    :catch_7
    move-exception v0

    .line 9048
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o isOffChannelTdlsSupported()Z
    .registers 2

    .line 4528
    const/16 v0, 0xd

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public blacklist isOpenNetworkNotifierEnabled(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 14097
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 14098
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 14100
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$32;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$32;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->isOpenNetworkNotifierEnabled(Landroid/net/wifi/IBooleanListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 14112
    nop

    .line 14113
    return-void

    .line 14110
    :catch_16
    move-exception v0

    .line 14111
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isP2pSupported()Z
    .registers 3

    .line 4389
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.wifi.direct"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 4390
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    .line 4389
    :goto_18
    return v0
.end method

.method public greylist-max-o isPasspointSupported()Z
    .registers 3

    .line 4380
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.wifi.passpoint"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 4381
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    .line 4380
    :goto_18
    return v0
.end method

.method public whitelist isPasspointTermsAndConditionsSupported()Z
    .registers 2

    .line 9605
    const/16 v0, 0x30

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isPortableHotspotSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4399
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isPreferredNetworkOffloadSupported()Z
    .registers 3

    .line 4510
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isPnoSupported()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4511
    :catch_7
    move-exception v0

    .line 4512
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isScanAlwaysAvailable()Z
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4945
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isScanAlwaysAvailable()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4946
    :catch_7
    move-exception v0

    .line 4947
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isScanThrottleEnabled()Z
    .registers 3

    .line 11740
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isScanThrottleEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 11741
    :catch_7
    move-exception v0

    .line 11742
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isStaApConcurrencySupported()Z
    .registers 2

    .line 4427
    const/16 v0, 0xf

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isStaBridgedApConcurrencySupported()Z
    .registers 2

    .line 4638
    const/16 v0, 0x29

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isStaConcurrencyForLocalOnlyConnectionsSupported()Z
    .registers 2

    .line 4438
    const/16 v0, 0x2c

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isStaConcurrencyForMultiInternetSupported()Z
    .registers 2

    .line 4463
    const/16 v0, 0x35

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isStaConcurrencyForRestrictedConnectionsSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4477
    const/16 v0, 0x2e

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isTdlsOperationCurrentlyAvailable(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 6907
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6908
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6910
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$6;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$6;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->isTdlsOperationCurrentlyAvailable(Landroid/net/wifi/IBooleanListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 6922
    nop

    .line 6923
    return-void

    .line 6920
    :catch_16
    move-exception v0

    .line 6921
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isTdlsSupported()Z
    .registers 2

    .line 4520
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isThirdPartyAppEnablingWifiConfirmationDialogEnabled()Z
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2837
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isThirdPartyAppEnablingWifiConfirmationDialogEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 2838
    :catch_7
    move-exception v0

    .line 2839
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isTidToLinkMappingNegotiationSupported()Z
    .registers 2

    .line 9682
    const/16 v0, 0x3a

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isTlsMinimumVersionSupported()Z
    .registers 2

    .line 9657
    const/16 v0, 0x37

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isTlsV13Supported()Z
    .registers 2

    .line 9668
    const/16 v0, 0x38

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isTrustOnFirstUseSupported()Z
    .registers 2

    .line 9633
    const/16 v0, 0x34

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isUsdPublisherSupported()Z
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13965
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 13969
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isUsdPublisherSupported()Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_d

    return v0

    .line 13970
    :catch_d
    move-exception v0

    .line 13971
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13966
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist isUsdSubscriberSupported()Z
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13938
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 13942
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isUsdSubscriberSupported()Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_d

    return v0

    .line 13943
    :catch_d
    move-exception v0

    .line 13944
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13939
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist isVerboseLoggingEnabled()Z
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9133
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getVerboseLoggingLevel()I

    move-result v0

    .line 9134
    .local v0, "verboseLoggingLevel":I
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_c

    if-ne v0, v2, :cond_b

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :cond_c
    :goto_c
    return v2
.end method

.method public whitelist isWapiSupported()Z
    .registers 2

    .line 9588
    const/16 v0, 0x25

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isWepSupported()Z
    .registers 2

    .line 9691
    const/16 v0, 0x3b

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isWifiApEnabled()Z
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6631
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiApState()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public greylist-max-o isWifiAwareSupported()Z
    .registers 3

    .line 4417
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.wifi.aware"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 4418
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    .line 4417
    :goto_18
    return v0
.end method

.method public whitelist isWifiDisplayR2Supported()Z
    .registers 2

    .line 9619
    const/16 v0, 0x32

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isWifiEnabled()Z
    .registers 3

    .line 5694
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public whitelist isWifiPasspointEnabled()Z
    .registers 3

    .line 12118
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->isWifiPasspointEnabled()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 12119
    :catch_7
    move-exception v0

    .line 12120
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isWifiScannerSupported()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4408
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isWifiStandardSupported(I)Z
    .registers 4
    .param p1, "standard"    # I

    .line 4624
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->isWifiStandardSupported(I)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 4625
    :catch_7
    move-exception v0

    .line 4626
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isWpa3SaeH2eSupported()Z
    .registers 2

    .line 9612
    const/16 v0, 0x31

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isWpa3SaePublicKeySupported()Z
    .registers 2

    .line 9598
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist isWpa3SaeSupported()Z
    .registers 2

    .line 9548
    const/16 v0, 0x1b

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isWpa3SuiteBSupported()Z
    .registers 2

    .line 9555
    const/16 v0, 0x1c

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public whitelist isWpaPersonalSupported()Z
    .registers 2

    .line 9702
    const/16 v0, 0x3c

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiManager;->isFeatureSupported(I)Z

    move-result v0

    return v0
.end method

.method public greylist-max-o matchProviderWithCurrentNetwork(Ljava/lang/String;)I
    .registers 4
    .param p1, "fqdn"    # Ljava/lang/String;

    .line 3922
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->matchProviderWithCurrentNetwork(Ljava/lang/String;)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 3923
    :catch_7
    move-exception v0

    .line 3924
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist notifyMinimumRequiredWifiSecurityLevelChanged(I)V
    .registers 4
    .param p1, "level"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 12184
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 12185
    const-string v0, "WifiManager"

    const-string v1, "notifyMinimumRequiredWifiSecurityLevelChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 12188
    :cond_b
    :try_start_b
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->notifyMinimumRequiredWifiSecurityLevelChanged(I)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_12

    .line 12191
    nop

    .line 12192
    return-void

    .line 12189
    :catch_12
    move-exception v0

    .line 12190
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist notifyWifiSsidPolicyChanged(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 7
    .param p1, "policy"    # Landroid/app/admin/WifiSsidPolicy;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 12205
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 12206
    const-string v0, "WifiManager"

    const-string v1, "notifyWifiSsidPolicyChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 12209
    :cond_b
    if-eqz p1, :cond_2b

    .line 12210
    :try_start_d
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-virtual {p1}, Landroid/app/admin/WifiSsidPolicy;->getPolicyType()I

    move-result v1

    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    new-instance v3, Ljava/util/ArrayList;

    .line 12211
    invoke-virtual {p1}, Landroid/app/admin/WifiSsidPolicy;->getSsids()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v2, v3}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    .line 12210
    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->notifyWifiSsidPolicyChanged(ILcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_24} :catch_25

    goto :goto_2b

    .line 12213
    :catch_25
    move-exception v0

    .line 12214
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 12215
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2b
    :goto_2b
    nop

    .line 12216
    return-void
.end method

.method public whitelist pingSupplicant()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4155
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    return v0
.end method

.method public whitelist queryAutojoinGlobal(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 8311
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 8312
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 8314
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$9;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$9;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->queryAutojoinGlobal(Landroid/net/wifi/IBooleanListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 8326
    nop

    .line 8327
    return-void

    .line 8324
    :catch_16
    move-exception v0

    .line 8325
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist queryD2dAllowedWhenInfraStaDisabled(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 13753
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13754
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13756
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$29;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$29;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->queryD2dAllowedWhenInfraStaDisabled(Landroid/net/wifi/IBooleanListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 13768
    nop

    .line 13769
    return-void

    .line 13766
    :catch_16
    move-exception v0

    .line 13767
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist queryLastConfiguredTetheredApPassphraseSinceBoot(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 6697
    .local p2, "resultCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/String;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6698
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6700
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$3;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$3;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->queryLastConfiguredTetheredApPassphraseSinceBoot(Landroid/net/wifi/IStringListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 6712
    nop

    .line 6713
    return-void

    .line 6710
    :catch_16
    move-exception v0

    .line 6711
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o queryPasspointIcon(JLjava/lang/String;)V
    .registers 6
    .param p1, "bssid"    # J
    .param p3, "fileName"    # Ljava/lang/String;

    .line 3908
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/IWifiManager;->queryPasspointIcon(JLjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3911
    nop

    .line 3912
    return-void

    .line 3909
    :catch_7
    move-exception v0

    .line 3910
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist queryPrivilegedConfiguredNetworks(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 13996
    .local p2, "resultsCallback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/net/wifi/WifiConfiguration;>;Ljava/lang/Exception;>;"
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 13999
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 14000
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 14001
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 14002
    .local v0, "extras":Landroid/os/Bundle;
    nop

    .line 14003
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v1

    .line 14002
    const-string v2, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 14005
    :try_start_1f
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$31;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$31;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v1, v2, v0}, Landroid/net/wifi/IWifiManager;->queryPrivilegedConfiguredNetworks(Landroid/net/wifi/IPrivilegedConfiguredNetworksListener;Landroid/os/Bundle;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_29} :catch_2b

    .line 14023
    nop

    .line 14024
    return-void

    .line 14021
    :catch_2b
    move-exception v1

    .line 14022
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 13997
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_31
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist querySendDhcpHostnameRestriction(Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "resultsCallback"    # Ljava/util/function/IntConsumer;

    .line 13331
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13332
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13334
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/net/wifi/WifiManager$25;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$25;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V

    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->querySendDhcpHostnameRestriction(Ljava/lang/String;Landroid/net/wifi/IIntegerListener;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_1a} :catch_1c

    .line 13346
    nop

    .line 13347
    return-void

    .line 13344
    :catch_1c
    move-exception v0

    .line 13345
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist queryWepAllowed(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 13208
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13209
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13211
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$24;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$24;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->queryWepAllowed(Landroid/net/wifi/IBooleanListener;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16

    .line 13223
    nop

    .line 13224
    return-void

    .line 13221
    :catch_16
    move-exception v0

    .line 13222
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist reassociate()Z
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4141
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->reassociate(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 4142
    :catch_d
    move-exception v0

    .line 4143
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist reconnect()Z
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4117
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->reconnect(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 4118
    :catch_d
    move-exception v0

    .line 4119
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist refreshMacRandomization(I)V
    .registers 4
    .param p1, "networkId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 14048
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->refreshMacRandomization(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 14051
    nop

    .line 14052
    return-void

    .line 14049
    :catch_7
    move-exception v0

    .line 14050
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist registerActiveCountryCodeChangedCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;)V
    .registers 9
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5089
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 5092
    if-eqz p1, :cond_6c

    .line 5093
    if-eqz p2, :cond_64

    .line 5094
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_30

    .line 5095
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerActiveCountryCodeChangedCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5098
    :cond_30
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 5099
    .local v0, "callbackIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 5101
    :try_start_37
    new-instance v2, Landroid/net/wifi/WifiManager$OnDriverCountryCodeChangedProxy;

    invoke-direct {v2, p1, p2}, Landroid/net/wifi/WifiManager$OnDriverCountryCodeChangedProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;)V

    .line 5103
    .local v2, "binderListener":Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener$Stub;
    sget-object v3, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 5105
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 5106
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    .line 5105
    invoke-interface {v3, v2, v4, v5}, Landroid/net/wifi/IWifiManager;->registerDriverCountryCodeChangedListener(Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_52} :catch_57
    .catchall {:try_start_37 .. :try_end_52} :catchall_55

    .line 5110
    .end local v2    # "binderListener":Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener$Stub;
    nop

    .line 5111
    :try_start_53
    monitor-exit v1

    .line 5112
    return-void

    .line 5111
    :catchall_55
    move-exception v2

    goto :goto_62

    .line 5107
    :catch_57
    move-exception v2

    .line 5108
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5109
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    throw v3

    .line 5111
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    :goto_62
    monitor-exit v1
    :try_end_63
    .catchall {:try_start_53 .. :try_end_63} :catchall_55

    throw v2

    .line 5093
    .end local v0    # "callbackIdentifier":I
    :cond_64
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5092
    :cond_6c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5090
    :cond_74
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist registerCoexCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$CoexCallback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$CoexCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5988
    if-eqz p1, :cond_20

    .line 5989
    if-eqz p2, :cond_18

    .line 5990
    invoke-virtual {p2}, Landroid/net/wifi/WifiManager$CoexCallback;->getProxy()Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;

    move-result-object v0

    .line 5991
    .local v0, "proxy":Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;
    invoke-virtual {v0, p1, p2}, Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;->initProxy(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$CoexCallback;)V

    .line 5993
    :try_start_b
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, v0}, Landroid/net/wifi/IWifiManager;->registerCoexCallback(Landroid/net/wifi/ICoexCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_12

    .line 5996
    nop

    .line 5997
    return-void

    .line 5994
    :catch_12
    move-exception v1

    .line 5995
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 5989
    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5988
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist registerLocalOnlyHotspotSoftApCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SoftApCallback;)V
    .registers 8
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$SoftApCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6485
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 6488
    if-eqz p1, :cond_65

    .line 6489
    if-eqz p2, :cond_5d

    .line 6490
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerLocalOnlyHotspotSoftApCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6493
    :try_start_2c
    sget-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_2c .. :try_end_2f} :catch_57

    .line 6494
    :try_start_2f
    new-instance v1, Landroid/net/wifi/WifiManager$SoftApCallbackProxy;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, p2, v2}, Landroid/net/wifi/WifiManager$SoftApCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SoftApCallback;I)V

    .line 6496
    .local v1, "binderCallback":Landroid/net/wifi/ISoftApCallback$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 6498
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 6499
    .local v2, "extras":Landroid/os/Bundle;
    const-string v3, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 6500
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v4

    .line 6499
    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6501
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v3, v1, v2}, Landroid/net/wifi/IWifiManager;->registerLocalOnlyHotspotSoftApCallback(Landroid/net/wifi/ISoftApCallback;Landroid/os/Bundle;)V

    .line 6502
    .end local v1    # "binderCallback":Landroid/net/wifi/ISoftApCallback$Stub;
    .end local v2    # "extras":Landroid/os/Bundle;
    monitor-exit v0

    .line 6505
    nop

    .line 6506
    return-void

    .line 6502
    :catchall_54
    move-exception v1

    monitor-exit v0
    :try_end_56
    .catchall {:try_start_2f .. :try_end_56} :catchall_54

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :try_start_56
    throw v1
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_57} :catch_57

    .line 6503
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :catch_57
    move-exception v0

    .line 6504
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 6489
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_5d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6488
    :cond_65
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6486
    :cond_6d
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist registerNetworkRequestMatchCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3596
    if-eqz p1, :cond_50

    .line 3597
    if-eqz p2, :cond_48

    .line 3598
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerNetworkRequestMatchCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3602
    :try_start_26
    sget-object v0, Landroid/net/wifi/WifiManager;->sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_29} :catch_42

    .line 3603
    :try_start_29
    new-instance v1, Landroid/net/wifi/WifiManager$NetworkRequestMatchCallbackProxy;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$NetworkRequestMatchCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;)V

    .line 3605
    .local v1, "binderCallback":Landroid/net/wifi/INetworkRequestMatchCallback$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3607
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v1}, Landroid/net/wifi/IWifiManager;->registerNetworkRequestMatchCallback(Landroid/net/wifi/INetworkRequestMatchCallback;)V

    .line 3608
    .end local v1    # "binderCallback":Landroid/net/wifi/INetworkRequestMatchCallback$Stub;
    monitor-exit v0

    .line 3611
    nop

    .line 3612
    return-void

    .line 3608
    :catchall_3f
    move-exception v1

    monitor-exit v0
    :try_end_41
    .catchall {:try_start_29 .. :try_end_41} :catchall_3f

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;
    :try_start_41
    throw v1
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_42} :catch_42

    .line 3609
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;
    :catch_42
    move-exception v0

    .line 3610
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 3597
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_48
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3596
    :cond_50
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist registerScanResultsCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$ScanResultsCallback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$ScanResultsCallback;

    .line 10397
    if-eqz p1, :cond_42

    .line 10398
    if-eqz p2, :cond_3a

    .line 10400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerScanResultsCallback: callback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", executor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10402
    invoke-virtual {p2}, Landroid/net/wifi/WifiManager$ScanResultsCallback;->getProxy()Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;

    move-result-object v0

    .line 10403
    .local v0, "proxy":Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;
    invoke-virtual {v0, p1, p2}, Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;->initProxy(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$ScanResultsCallback;)V

    .line 10405
    :try_start_2d
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, v0}, Landroid/net/wifi/IWifiManager;->registerScanResultsCallback(Landroid/net/wifi/IScanResultsCallback;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_32} :catch_34

    .line 10408
    nop

    .line 10409
    return-void

    .line 10406
    :catch_34
    move-exception v1

    .line 10407
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 10398
    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_3a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 10397
    :cond_42
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist registerSoftApCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SoftApCallback;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$SoftApCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 7484
    if-eqz p1, :cond_51

    .line 7485
    if-eqz p2, :cond_49

    .line 7486
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerSoftApCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7489
    :try_start_26
    sget-object v0, Landroid/net/wifi/WifiManager;->sSoftApCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_29} :catch_43

    .line 7490
    :try_start_29
    new-instance v1, Landroid/net/wifi/WifiManager$SoftApCallbackProxy;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, p2, v2}, Landroid/net/wifi/WifiManager$SoftApCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SoftApCallback;I)V

    .line 7492
    .local v1, "binderCallback":Landroid/net/wifi/ISoftApCallback$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sSoftApCallbackMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 7493
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v1}, Landroid/net/wifi/IWifiManager;->registerSoftApCallback(Landroid/net/wifi/ISoftApCallback;)V

    .line 7494
    .end local v1    # "binderCallback":Landroid/net/wifi/ISoftApCallback$Stub;
    monitor-exit v0

    .line 7497
    nop

    .line 7498
    return-void

    .line 7494
    :catchall_40
    move-exception v1

    monitor-exit v0
    :try_end_42
    .catchall {:try_start_29 .. :try_end_42} :catchall_40

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :try_start_42
    throw v1
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_43} :catch_43

    .line 7495
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :catch_43
    move-exception v0

    .line 7496
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 7485
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_49
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 7484
    :cond_51
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist registerSubsystemRestartTrackingCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;

    .line 5612
    if-eqz p1, :cond_23

    .line 5613
    if-eqz p2, :cond_1b

    .line 5614
    invoke-virtual {p2}, Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;->getProxy()Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;

    move-result-object v0

    .line 5615
    .local v0, "proxy":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;
    invoke-virtual {v0, p1, p2}, Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;->initProxy(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V

    .line 5617
    :try_start_b
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, v0}, Landroid/net/wifi/IWifiManager;->registerSubsystemRestartCallback(Landroid/net/wifi/ISubsystemRestartCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_12

    .line 5621
    nop

    .line 5622
    return-void

    .line 5618
    :catch_12
    move-exception v1

    .line 5619
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;->cleanUpProxy()V

    .line 5620
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 5613
    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5612
    :cond_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist registerTrafficStateCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$TrafficStateCallback;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$TrafficStateCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9491
    if-eqz p1, :cond_50

    .line 9492
    if-eqz p2, :cond_48

    .line 9493
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerTrafficStateCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", executor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 9496
    :try_start_26
    sget-object v0, Landroid/net/wifi/WifiManager;->sTrafficStateCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_29} :catch_42

    .line 9497
    :try_start_29
    new-instance v1, Landroid/net/wifi/WifiManager$TrafficStateCallbackProxy;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$TrafficStateCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$TrafficStateCallback;)V

    .line 9499
    .local v1, "binderCallback":Landroid/net/wifi/ITrafficStateCallback$Stub;
    sget-object v2, Landroid/net/wifi/WifiManager;->sTrafficStateCallbackMap:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 9500
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v1}, Landroid/net/wifi/IWifiManager;->registerTrafficStateCallback(Landroid/net/wifi/ITrafficStateCallback;)V

    .line 9501
    .end local v1    # "binderCallback":Landroid/net/wifi/ITrafficStateCallback$Stub;
    monitor-exit v0

    .line 9504
    nop

    .line 9505
    return-void

    .line 9501
    :catchall_3f
    move-exception v1

    monitor-exit v0
    :try_end_41
    .catchall {:try_start_29 .. :try_end_41} :catchall_3f

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/net/wifi/WifiManager$TrafficStateCallback;
    :try_start_41
    throw v1
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_42} :catch_42

    .line 9502
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Landroid/net/wifi/WifiManager$TrafficStateCallback;
    :catch_42
    move-exception v0

    .line 9503
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 9492
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_48
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 9491
    :cond_50
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeAllQosPolicies()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 12873
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->removeAllQosPolicies(Ljava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 12876
    nop

    .line 12877
    return-void

    .line 12874
    :catch_d
    move-exception v0

    .line 12875
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeAppState(ILjava/lang/String;)V
    .registers 5
    .param p1, "targetAppUid"    # I
    .param p2, "targetAppPackageName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3665
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->removeAppState(ILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3668
    nop

    .line 3669
    return-void

    .line 3666
    :catch_7
    move-exception v0

    .line 3667
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist removeCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[B)V
    .registers 5
    .param p1, "ssid"    # Landroid/net/wifi/WifiSsid;
    .param p2, "oui"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 12575
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->removeCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[B)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 12578
    nop

    .line 12579
    return-void

    .line 12576
    :catch_7
    move-exception v0

    .line 12577
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeLocalOnlyConnectionFailureListener(Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;

    .line 10824
    if-eqz p1, :cond_4f

    .line 10826
    :try_start_2
    sget-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_5} :catch_49

    .line 10827
    :try_start_5
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 10828
    .local v1, "listenerIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_2b

    .line 10829
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10830
    monitor-exit v0

    return-void

    .line 10832
    :cond_2b
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 10833
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ILocalOnlyConnectionStatusListener;

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 10834
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    .line 10832
    invoke-interface {v2, v3, v4}, Landroid/net/wifi/IWifiManager;->removeLocalOnlyConnectionStatusListener(Landroid/net/wifi/ILocalOnlyConnectionStatusListener;Ljava/lang/String;)V

    .line 10835
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyConnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 10836
    .end local v1    # "listenerIdentifier":I
    monitor-exit v0

    .line 10839
    nop

    .line 10840
    return-void

    .line 10836
    :catchall_46
    move-exception v1

    monitor-exit v0
    :try_end_48
    .catchall {:try_start_5 .. :try_end_48} :catchall_46

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;
    :try_start_48
    throw v1
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_48 .. :try_end_49} :catch_49

    .line 10837
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyConnectionFailureListener;
    :catch_49
    move-exception v0

    .line 10838
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10824
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_4f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10758
    const-string v0, "Listener cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10760
    :try_start_5
    sget-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_4c

    .line 10761
    :try_start_8
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 10762
    .local v1, "listenerIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 10763
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external listener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10764
    monitor-exit v0

    return-void

    .line 10766
    :cond_2e
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 10767
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 10768
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    .line 10766
    invoke-interface {v2, v3, v4}, Landroid/net/wifi/IWifiManager;->removeLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V

    .line 10769
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyDisconnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 10770
    .end local v1    # "listenerIdentifier":I
    monitor-exit v0

    .line 10773
    nop

    .line 10774
    return-void

    .line 10770
    :catchall_49
    move-exception v1

    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_8 .. :try_end_4b} :catchall_49

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;
    :try_start_4b
    throw v1
    :try_end_4c
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_4c} :catch_4c

    .line 10771
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$LocalOnlyDisconnectionStatusListener;
    :catch_4c
    move-exception v0

    .line 10772
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeNetwork(I)Z
    .registers 4
    .param p1, "netId"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3958
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->removeNetwork(ILjava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 3959
    :catch_d
    move-exception v0

    .line 3960
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeNetworkSuggestions(Ljava/util/List;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiNetworkSuggestion;",
            ">;)I"
        }
    .end annotation

    .line 3749
    .local p1, "networkSuggestions":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/wifi/WifiManager;->removeNetworkSuggestions(Ljava/util/List;I)I

    move-result v0

    return v0
.end method

.method public whitelist removeNetworkSuggestions(Ljava/util/List;I)I
    .registers 6
    .param p2, "action"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiNetworkSuggestion;",
            ">;I)I"
        }
    .end annotation

    .line 3773
    .local p1, "networkSuggestions":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v1, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 3774
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    .line 3773
    invoke-interface {v0, v1, v2, p2}, Landroid/net/wifi/IWifiManager;->removeNetworkSuggestions(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;I)I

    move-result v0
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_11} :catch_12

    return v0

    .line 3775
    :catch_12
    move-exception v0

    .line 3776
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeNonCallerConfiguredNetworks()Z
    .registers 3

    .line 3974
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->removeNonCallerConfiguredNetworks(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 3975
    :catch_d
    move-exception v0

    .line 3976
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeOnWifiUsabilityStatsListener(Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10232
    if-eqz p1, :cond_65

    .line 10233
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1e

    .line 10234
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeOnWifiUsabilityStatsListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10237
    :cond_1e
    :try_start_1e
    sget-object v0, Landroid/net/wifi/WifiManager;->sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_21} :catch_5f

    .line 10238
    :try_start_21
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 10239
    .local v1, "listenerIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_47

    .line 10240
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10241
    monitor-exit v0

    return-void

    .line 10243
    :cond_47
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;

    .line 10244
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IOnWifiUsabilityStatsListener;

    .line 10243
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->removeOnWifiUsabilityStatsListener(Landroid/net/wifi/IOnWifiUsabilityStatsListener;)V

    .line 10245
    sget-object v2, Landroid/net/wifi/WifiManager;->sOnWifiUsabilityStatsListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 10246
    .end local v1    # "listenerIdentifier":I
    monitor-exit v0

    .line 10249
    nop

    .line 10250
    return-void

    .line 10246
    :catchall_5c
    move-exception v1

    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_21 .. :try_end_5e} :catchall_5c

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;
    :try_start_5e
    throw v1
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_5e .. :try_end_5f} :catch_5f

    .line 10247
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$OnWifiUsabilityStatsListener;
    :catch_5f
    move-exception v0

    .line 10248
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10232
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_65
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removePasspointConfiguration(Ljava/lang/String;)V
    .registers 4
    .param p1, "fqdn"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3866
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->removePasspointConfiguration(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 3871
    nop

    .line 3872
    return-void

    .line 3867
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "fqdn":Ljava/lang/String;
    throw v0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_16} :catch_16

    .line 3869
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "fqdn":Ljava/lang/String;
    :catch_16
    move-exception v0

    .line 3870
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removePerSsidRoamingMode(Landroid/net/wifi/WifiSsid;)V
    .registers 4
    .param p1, "ssid"    # Landroid/net/wifi/WifiSsid;

    .line 13407
    const-string v0, "ssid cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13409
    :try_start_5
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->removePerSsidRoamingMode(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_12

    .line 13412
    nop

    .line 13413
    return-void

    .line 13410
    :catch_12
    move-exception v0

    .line 13411
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeQosPolicies([I)V
    .registers 4
    .param p1, "policyIdList"    # [I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 12850
    const-string v0, "policyIdList cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12852
    :try_start_5
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->removeQosPolicies([ILjava/lang/String;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_12

    .line 12855
    nop

    .line 12856
    return-void

    .line 12853
    :catch_12
    move-exception v0

    .line 12854
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist removeRestrictAutoJoinToSubscriptionIdCallback(Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;)V
    .registers 7
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8061
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8062
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1f

    .line 8063
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeRestrictAutoJoinToSubscriptionIdCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8065
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 8068
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 8069
    .local v0, "callbackIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 8071
    :try_start_2c
    sget-object v2, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_53

    .line 8072
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external listener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4c
    .catch Landroid/os/RemoteException; {:try_start_2c .. :try_end_4c} :catch_6a
    .catchall {:try_start_2c .. :try_end_4c} :catchall_68

    .line 8080
    :try_start_4c
    sget-object v2, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    monitor-exit v1
    :try_end_52
    .catchall {:try_start_4c .. :try_end_52} :catchall_77

    .line 8073
    return-void

    .line 8075
    :cond_53
    :try_start_53
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    .line 8076
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;

    .line 8075
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->removeRestrictAutoJoinToSubIdCallback(Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;)V
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_60} :catch_6a
    .catchall {:try_start_53 .. :try_end_60} :catchall_68

    .line 8080
    :try_start_60
    sget-object v2, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 8081
    nop

    .line 8082
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_60 .. :try_end_67} :catchall_77

    .line 8083
    return-void

    .line 8080
    :catchall_68
    move-exception v2

    goto :goto_70

    .line 8077
    :catch_6a
    move-exception v2

    .line 8078
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_6b
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    throw v3
    :try_end_70
    .catchall {:try_start_6b .. :try_end_70} :catchall_68

    .line 8080
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    :goto_70
    :try_start_70
    sget-object v3, Landroid/net/wifi/WifiManager;->sRestrictAutoJoinToSubscriptionIdCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 8081
    nop

    .end local v0    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    throw v2

    .line 8082
    .restart local v0    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;
    :catchall_77
    move-exception v2

    monitor-exit v1
    :try_end_79
    .catchall {:try_start_70 .. :try_end_79} :catchall_77

    throw v2

    .line 8066
    .end local v0    # "callbackIdentifier":I
    :cond_7a
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist removeSuggestionConnectionStatusListener(Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;

    .line 10684
    if-eqz p1, :cond_67

    .line 10685
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeSuggestionConnectionStatusListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10687
    :try_start_1a
    sget-object v0, Landroid/net/wifi/WifiManager;->sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1d} :catch_61

    .line 10688
    :try_start_1d
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 10689
    .local v1, "listenerIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_43

    .line 10690
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10691
    monitor-exit v0

    return-void

    .line 10693
    :cond_43
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;

    .line 10694
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ISuggestionConnectionStatusListener;

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 10695
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    .line 10693
    invoke-interface {v2, v3, v4}, Landroid/net/wifi/IWifiManager;->unregisterSuggestionConnectionStatusListener(Landroid/net/wifi/ISuggestionConnectionStatusListener;Ljava/lang/String;)V

    .line 10696
    sget-object v2, Landroid/net/wifi/WifiManager;->sSuggestionConnectionStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 10697
    .end local v1    # "listenerIdentifier":I
    monitor-exit v0

    .line 10700
    nop

    .line 10701
    return-void

    .line 10697
    :catchall_5e
    move-exception v1

    monitor-exit v0
    :try_end_60
    .catchall {:try_start_1d .. :try_end_60} :catchall_5e

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;
    :try_start_60
    throw v1
    :try_end_61
    .catch Landroid/os/RemoteException; {:try_start_60 .. :try_end_61} :catch_61

    .line 10698
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$SuggestionConnectionStatusListener;
    :catch_61
    move-exception v0

    .line 10699
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10684
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_67
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeSuggestionUserApprovalStatusListener(Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;

    .line 11919
    if-eqz p1, :cond_67

    .line 11920
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeSuggestionUserApprovalStatusListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 11922
    :try_start_1a
    sget-object v0, Landroid/net/wifi/WifiManager;->sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1d} :catch_61

    .line 11923
    :try_start_1d
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 11924
    .local v1, "listenerIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_43

    .line 11925
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 11926
    monitor-exit v0

    return-void

    .line 11928
    :cond_43
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;

    .line 11929
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ISuggestionUserApprovalStatusListener;

    iget-object v4, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 11930
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    .line 11928
    invoke-interface {v2, v3, v4}, Landroid/net/wifi/IWifiManager;->removeSuggestionUserApprovalStatusListener(Landroid/net/wifi/ISuggestionUserApprovalStatusListener;Ljava/lang/String;)V

    .line 11931
    sget-object v2, Landroid/net/wifi/WifiManager;->sSuggestionUserApprovalStatusListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 11932
    .end local v1    # "listenerIdentifier":I
    monitor-exit v0

    .line 11935
    nop

    .line 11936
    return-void

    .line 11932
    :catchall_5e
    move-exception v1

    monitor-exit v0
    :try_end_60
    .catchall {:try_start_1d .. :try_end_60} :catchall_5e

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;
    :try_start_60
    throw v1
    :try_end_61
    .catch Landroid/os/RemoteException; {:try_start_60 .. :try_end_61} :catch_61

    .line 11933
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$SuggestionUserApprovalStatusListener;
    :catch_61
    move-exception v0

    .line 11934
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 11919
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_67
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeWifiLowLatencyLockListener(Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8818
    if-eqz p1, :cond_73

    .line 8819
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1e

    .line 8820
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeWifiLowLatencyLockListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8822
    :cond_1e
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 8823
    .local v0, "listenerIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 8825
    :try_start_25
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_4c

    .line 8826
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external listener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_45} :catch_63
    .catchall {:try_start_25 .. :try_end_45} :catchall_61

    .line 8835
    :try_start_45
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_45 .. :try_end_4b} :catchall_70

    .line 8827
    return-void

    .line 8829
    :cond_4c
    :try_start_4c
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    .line 8830
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IWifiLowLatencyLockListener;

    .line 8829
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->removeWifiLowLatencyLockListener(Landroid/net/wifi/IWifiLowLatencyLockListener;)V
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_59} :catch_63
    .catchall {:try_start_4c .. :try_end_59} :catchall_61

    .line 8835
    :try_start_59
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 8836
    nop

    .line 8837
    monitor-exit v1
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_70

    .line 8838
    return-void

    .line 8835
    :catchall_61
    move-exception v2

    goto :goto_69

    .line 8832
    :catch_63
    move-exception v2

    .line 8833
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_64
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    throw v3
    :try_end_69
    .catchall {:try_start_64 .. :try_end_69} :catchall_61

    .line 8835
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    :goto_69
    :try_start_69
    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiLowLatencyLockListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 8836
    nop

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    throw v2

    .line 8837
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$WifiLowLatencyLockListener;
    :catchall_70
    move-exception v2

    monitor-exit v1
    :try_end_72
    .catchall {:try_start_69 .. :try_end_72} :catchall_70

    throw v2

    .line 8818
    .end local v0    # "listenerIdentifier":I
    :cond_73
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeWifiNetworkStateChangedListener(Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5323
    if-eqz p1, :cond_73

    .line 5324
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1e

    .line 5325
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeWifiNetworkStateChangedListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5327
    :cond_1e
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 5328
    .local v0, "listenerIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 5330
    :try_start_25
    sget-object v2, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_4c

    .line 5331
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external listener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_45} :catch_63
    .catchall {:try_start_25 .. :try_end_45} :catchall_61

    .line 5339
    :try_start_45
    sget-object v2, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_45 .. :try_end_4b} :catchall_70

    .line 5332
    return-void

    .line 5334
    :cond_4c
    :try_start_4c
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    .line 5335
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IWifiNetworkStateChangedListener;

    .line 5334
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->removeWifiNetworkStateChangedListener(Landroid/net/wifi/IWifiNetworkStateChangedListener;)V
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_59} :catch_63
    .catchall {:try_start_4c .. :try_end_59} :catchall_61

    .line 5339
    :try_start_59
    sget-object v2, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5340
    nop

    .line 5341
    monitor-exit v1
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_70

    .line 5342
    return-void

    .line 5339
    :catchall_61
    move-exception v2

    goto :goto_69

    .line 5336
    :catch_63
    move-exception v2

    .line 5337
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_64
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    throw v3
    :try_end_69
    .catchall {:try_start_64 .. :try_end_69} :catchall_61

    .line 5339
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    :goto_69
    :try_start_69
    sget-object v3, Landroid/net/wifi/WifiManager;->sOnWifiNetworkStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5340
    nop

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    throw v2

    .line 5341
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$WifiNetworkStateChangedListener;
    :catchall_70
    move-exception v2

    monitor-exit v1
    :try_end_72
    .catchall {:try_start_69 .. :try_end_72} :catchall_70

    throw v2

    .line 5323
    .end local v0    # "listenerIdentifier":I
    :cond_73
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeWifiStateChangedListener(Landroid/net/wifi/WifiManager$WifiStateChangedListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$WifiStateChangedListener;

    .line 5742
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5743
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1f

    .line 5744
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeWifiStateChangedListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5746
    :cond_1f
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 5747
    .local v0, "listenerIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 5749
    :try_start_26
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_4d

    .line 5750
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external listener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_46} :catch_64
    .catchall {:try_start_26 .. :try_end_46} :catchall_62

    .line 5758
    :try_start_46
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_46 .. :try_end_4c} :catchall_71

    .line 5751
    return-void

    .line 5753
    :cond_4d
    :try_start_4d
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    .line 5754
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IWifiStateChangedListener;

    .line 5753
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->removeWifiStateChangedListener(Landroid/net/wifi/IWifiStateChangedListener;)V
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_4d .. :try_end_5a} :catch_64
    .catchall {:try_start_4d .. :try_end_5a} :catchall_62

    .line 5758
    :try_start_5a
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5759
    nop

    .line 5760
    monitor-exit v1
    :try_end_61
    .catchall {:try_start_5a .. :try_end_61} :catchall_71

    .line 5761
    return-void

    .line 5758
    :catchall_62
    move-exception v2

    goto :goto_6a

    .line 5755
    :catch_64
    move-exception v2

    .line 5756
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_65
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$WifiStateChangedListener;
    throw v3
    :try_end_6a
    .catchall {:try_start_65 .. :try_end_6a} :catchall_62

    .line 5758
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$WifiStateChangedListener;
    :goto_6a
    :try_start_6a
    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiStateChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5759
    nop

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$WifiStateChangedListener;
    throw v2

    .line 5760
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$WifiStateChangedListener;
    :catchall_71
    move-exception v2

    monitor-exit v1
    :try_end_73
    .catchall {:try_start_6a .. :try_end_73} :catchall_71

    throw v2
.end method

.method public whitelist removeWifiVerboseLoggingStatusChangedListener(Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10618
    if-eqz p1, :cond_61

    .line 10619
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeWifiVerboseLoggingStatusChangedListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10621
    :try_start_1a
    sget-object v0, Landroid/net/wifi/WifiManager;->sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1d} :catch_5b

    .line 10622
    :try_start_1d
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 10623
    .local v1, "listenerIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_43

    .line 10624
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10625
    monitor-exit v0

    return-void

    .line 10627
    :cond_43
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;

    .line 10628
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;

    .line 10627
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->removeWifiVerboseLoggingStatusChangedListener(Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;)V

    .line 10629
    sget-object v2, Landroid/net/wifi/WifiManager;->sWifiVerboseLoggingStatusChangedListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 10630
    .end local v1    # "listenerIdentifier":I
    monitor-exit v0

    .line 10633
    nop

    .line 10634
    return-void

    .line 10630
    :catchall_58
    move-exception v1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_1d .. :try_end_5a} :catchall_58

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "listener":Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;
    :try_start_5a
    throw v1
    :try_end_5b
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_5b} :catch_5b

    .line 10631
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "listener":Landroid/net/wifi/WifiManager$WifiVerboseLoggingStatusChangedListener;
    :catch_5b
    move-exception v0

    .line 10632
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 10618
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_61
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist replyToP2pInvitationReceivedDialog(IZLjava/lang/String;)V
    .registers 6
    .param p1, "dialogId"    # I
    .param p2, "accepted"    # Z
    .param p3, "optionalPin"    # Ljava/lang/String;

    .line 12513
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_30

    .line 12514
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "replyToP2pInvitationReceivedDialog: dialogId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", accepted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 12520
    :cond_30
    :try_start_30
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/IWifiManager;->replyToP2pInvitationReceivedDialog(IZLjava/lang/String;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_35} :catch_37

    .line 12523
    nop

    .line 12524
    return-void

    .line 12521
    :catch_37
    move-exception v0

    .line 12522
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist replyToSimpleDialog(II)V
    .registers 5
    .param p1, "dialogId"    # I
    .param p2, "reply"    # I

    .line 12493
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_26

    .line 12494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "replyToWifiEnableRequestDialog: dialogId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reply="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 12498
    :cond_26
    :try_start_26
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->replyToSimpleDialog(II)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2b} :catch_2d

    .line 12501
    nop

    .line 12502
    return-void

    .line 12499
    :catch_2d
    move-exception v0

    .line 12500
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist reportCreateInterfaceImpact(IZLjava/util/concurrent/Executor;Ljava/util/function/BiConsumer;)V
    .registers 8
    .param p1, "interfaceType"    # I
    .param p2, "requireNewInterface"    # Z
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/Boolean;",
            "Ljava/util/Set<",
            "Landroid/net/wifi/WifiManager$InterfaceCreationImpact;",
            ">;>;)V"
        }
    .end annotation

    .line 12706
    .local p4, "resultCallback":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Ljava/lang/Boolean;Ljava/util/Set<Landroid/net/wifi/WifiManager$InterfaceCreationImpact;>;>;"
    const-string v0, "Non-null executor required"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12707
    const-string v0, "Non-null resultCallback required"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12709
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/net/wifi/WifiManager$16;

    invoke-direct {v2, p0, p3, p4}, Landroid/net/wifi/WifiManager$16;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/BiConsumer;)V

    invoke-interface {v0, v1, p1, p2, v2}, Landroid/net/wifi/IWifiManager;->reportCreateInterfaceImpact(Ljava/lang/String;IZLandroid/net/wifi/IInterfaceCreationInfoCallback;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_1a} :catch_1c

    .line 12749
    nop

    .line 12750
    return-void

    .line 12747
    :catch_1c
    move-exception v0

    .line 12748
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist restartWifiSubsystem()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5667
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->restartWifiSubsystem()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5670
    nop

    .line 5671
    return-void

    .line 5668
    :catch_7
    move-exception v0

    .line 5669
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist restoreBackupData([B)V
    .registers 4
    .param p1, "data"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9292
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->restoreBackupData([B)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 9295
    nop

    .line 9296
    return-void

    .line 9293
    :catch_7
    move-exception v0

    .line 9294
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist restoreSoftApBackupData([B)Landroid/net/wifi/SoftApConfiguration;
    .registers 4
    .param p1, "data"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9327
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->restoreSoftApBackupData([B)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 9328
    :catch_7
    move-exception v0

    .line 9329
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist restoreSupplicantBackupData([B[B)V
    .registers 5
    .param p1, "supplicantData"    # [B
    .param p2, "ipConfigData"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9346
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->restoreSupplicantBackupData([B[B)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 9349
    nop

    .line 9350
    return-void

    .line 9347
    :catch_7
    move-exception v0

    .line 9348
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist restoreWifiBackupData([B)V
    .registers 4
    .param p1, "data"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9256
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 9260
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->restoreWifiBackupData([B)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_d

    .line 9263
    nop

    .line 9264
    return-void

    .line 9261
    :catch_d
    move-exception v0

    .line 9262
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 9257
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist retrieveBackupData()[B
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9277
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->retrieveBackupData()[B

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 9278
    :catch_7
    move-exception v0

    .line 9279
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist retrieveSoftApBackupData()[B
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9310
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->retrieveSoftApBackupData()[B

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 9311
    :catch_7
    move-exception v0

    .line 9312
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist retrieveWifiBackupData(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "[B>;)V"
        }
    .end annotation

    .line 9224
    .local p2, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<[B>;"
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 9228
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 9229
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 9231
    :try_start_10
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$10;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/wifi/WifiManager$10;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Landroid/net/wifi/IWifiManager;->retrieveWifiBackupData(Landroid/net/wifi/IByteArrayListener;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c

    .line 9243
    nop

    .line 9244
    return-void

    .line 9241
    :catch_1c
    move-exception v0

    .line 9242
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 9225
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_22
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist save(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiManager$ActionListener;)V
    .registers 7
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8174
    if-eqz p1, :cond_30

    .line 8175
    const/4 v0, 0x0

    .line 8176
    .local v0, "listenerProxy":Landroid/net/wifi/WifiManager$ActionListenerProxy;
    if-eqz p2, :cond_13

    .line 8177
    new-instance v1, Landroid/net/wifi/WifiManager$ActionListenerProxy;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const-string v3, "save"

    invoke-direct {v1, p0, v3, v2, p2}, Landroid/net/wifi/WifiManager$ActionListenerProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/lang/String;Landroid/os/Looper;Landroid/net/wifi/WifiManager$ActionListener;)V

    move-object v0, v1

    .line 8180
    :cond_13
    :try_start_13
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p1, v0, v2}, Landroid/net/wifi/IWifiManager;->save(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/IActionListener;Ljava/lang/String;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_1e} :catch_27
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_1e} :catch_1f

    goto :goto_2e

    .line 8185
    :catch_1f
    move-exception v1

    .line 8186
    .local v1, "e":Ljava/lang/SecurityException;
    if-eqz v0, :cond_2f

    .line 8187
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager$ActionListenerProxy;->onFailure(I)V

    goto :goto_2f

    .line 8181
    .end local v1    # "e":Ljava/lang/SecurityException;
    :catch_27
    move-exception v1

    .line 8182
    .local v1, "e":Landroid/os/RemoteException;
    if-eqz v0, :cond_2e

    .line 8183
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiManager$ActionListenerProxy;->onFailure(I)V

    .line 8189
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_2e
    :goto_2e
    nop

    .line 8190
    :cond_2f
    :goto_2f
    return-void

    .line 8174
    .end local v0    # "listenerProxy":Landroid/net/wifi/WifiManager$ActionListenerProxy;
    :cond_30
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "config cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist saveConfiguration()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5003
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist setAutoWakeupEnabled(Z)V
    .registers 4
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11763
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setAutoWakeupEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11766
    nop

    .line 11767
    return-void

    .line 11764
    :catch_7
    move-exception v0

    .line 11765
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setAutojoinDisallowedSecurityTypes([I)V
    .registers 8
    .param p1, "restrictions"    # [I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13817
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 13820
    const-string v0, "restrictions cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13822
    :try_start_b
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13823
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13824
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13823
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13825
    const/4 v1, 0x0

    .line 13826
    .local v1, "restrictionBitmap":I
    array-length v2, p1

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v2, :cond_26

    aget v4, p1, v3

    .line 13827
    .local v4, "securityType":I
    const/4 v5, 0x1

    shl-int/2addr v5, v4

    or-int/2addr v1, v5

    .line 13826
    .end local v4    # "securityType":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 13829
    :cond_26
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v1, v0}, Landroid/net/wifi/IWifiManager;->setAutojoinDisallowedSecurityTypes(ILandroid/os/Bundle;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_2b} :catch_2d

    .line 13832
    .end local v0    # "extras":Landroid/os/Bundle;
    .end local v1    # "restrictionBitmap":I
    nop

    .line 13833
    return-void

    .line 13830
    :catch_2d
    move-exception v0

    .line 13831
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13818
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_33
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setCarrierNetworkOffloadEnabled(IZZ)V
    .registers 6
    .param p1, "subscriptionId"    # I
    .param p2, "merged"    # Z
    .param p3, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11817
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/IWifiManager;->setCarrierNetworkOffloadEnabled(IZZ)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11820
    nop

    .line 11821
    return-void

    .line 11818
    :catch_7
    move-exception v0

    .line 11819
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setCoexUnsafeChannels(Ljava/util/List;I)V
    .registers 5
    .param p2, "restrictions"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/CoexUnsafeChannel;",
            ">;I)V"
        }
    .end annotation

    .line 5962
    .local p1, "unsafeChannels":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/CoexUnsafeChannel;>;"
    if-eqz p1, :cond_f

    .line 5966
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->setCoexUnsafeChannels(Ljava/util/List;I)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_7} :catch_9

    .line 5969
    nop

    .line 5970
    return-void

    .line 5967
    :catch_9
    move-exception v0

    .line 5968
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 5963
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "unsafeChannels must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setD2dAllowedWhenInfraStaDisabled(Z)V
    .registers 4
    .param p1, "isAllowed"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13731
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setD2dAllowedWhenInfraStaDisabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 13734
    nop

    .line 13735
    return-void

    .line 13732
    :catch_7
    move-exception v0

    .line 13733
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setDefaultCountryCode(Ljava/lang/String;)V
    .registers 4
    .param p1, "country"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5436
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setDefaultCountryCode(Ljava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5439
    nop

    .line 5440
    return-void

    .line 5437
    :catch_7
    move-exception v0

    .line 5438
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setDeviceMobilityState(I)V
    .registers 4
    .param p1, "state"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9785
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setDeviceMobilityState(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 9788
    nop

    .line 9789
    return-void

    .line 9786
    :catch_7
    move-exception v0

    .line 9787
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setEmergencyScanRequestInProgress(Z)V
    .registers 4
    .param p1, "inProgress"    # Z

    .line 11955
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setEmergencyScanRequestInProgress(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11958
    nop

    .line 11959
    return-void

    .line 11956
    :catch_7
    move-exception v0

    .line 11957
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o setEnableAutoJoinWhenAssociated(Z)Z
    .registers 3
    .param p1, "enabled"    # Z

    .line 9199
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist setExternalPnoScanRequest(Ljava/util/List;[ILjava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$PnoScanResultsCallback;)V
    .registers 12
    .param p2, "frequencies"    # [I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "callback"    # Landroid/net/wifi/WifiManager$PnoScanResultsCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiSsid;",
            ">;[I",
            "Ljava/util/concurrent/Executor;",
            "Landroid/net/wifi/WifiManager$PnoScanResultsCallback;",
            ")V"
        }
    .end annotation

    .line 11501
    .local p1, "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    if-eqz p3, :cond_3f

    .line 11502
    if-eqz p4, :cond_36

    .line 11504
    :try_start_4
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/os/Binder;

    invoke-direct {v1}, Landroid/os/Binder;-><init>()V

    new-instance v2, Landroid/net/wifi/WifiManager$PnoScanResultsCallbackProxy;

    invoke-direct {v2, p0, p3, p4}, Landroid/net/wifi/WifiManager$PnoScanResultsCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$PnoScanResultsCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_10} :catch_2f

    .line 11506
    if-nez p2, :cond_1a

    const/4 v3, 0x0

    :try_start_13
    new-array v3, v3, [I
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_15} :catch_17

    move-object v4, v3

    goto :goto_1b

    .line 11508
    :catch_17
    move-exception v0

    move-object v3, p1

    goto :goto_31

    .line 11506
    :cond_1a
    move-object v4, p2

    :goto_1b
    :try_start_1b
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 11507
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v6
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_27} :catch_2f

    .line 11504
    move-object v3, p1

    .end local p1    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .local v3, "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    :try_start_28
    invoke-interface/range {v0 .. v6}, Landroid/net/wifi/IWifiManager;->setExternalPnoScanRequest(Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2b} :catch_2d

    .line 11510
    nop

    .line 11511
    return-void

    .line 11508
    :catch_2d
    move-exception v0

    goto :goto_31

    .end local v3    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .restart local p1    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    :catch_2f
    move-exception v0

    move-object v3, p1

    .line 11509
    .end local p1    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v3    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    :goto_31
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    .line 11502
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v3    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .restart local p1    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    :cond_36
    move-object v3, p1

    .end local p1    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .restart local v3    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "callback cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 11501
    .end local v3    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .restart local p1    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    :cond_3f
    move-object v3, p1

    .end local p1    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .restart local v3    # "ssids":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "executor cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public whitelist setLinkLayerStatsPollingInterval(I)V
    .registers 4
    .param p1, "intervalMs"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 12896
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setLinkLayerStatsPollingInterval(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 12899
    nop

    .line 12900
    return-void

    .line 12897
    :catch_7
    move-exception v0

    .line 12898
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setMacRandomizationSettingPasspointEnabled(Ljava/lang/String;Z)V
    .registers 5
    .param p1, "fqdn"    # Ljava/lang/String;
    .param p2, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8377
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->setMacRandomizationSettingPasspointEnabled(Ljava/lang/String;Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 8380
    nop

    .line 8381
    return-void

    .line 8378
    :catch_7
    move-exception v0

    .line 8379
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setMloMode(ILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "mode"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 12963
    .local p3, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    if-ltz p1, :cond_21

    const/4 v0, 0x3

    if-gt p1, v0, :cond_21

    .line 12966
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12967
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 12969
    :try_start_f
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$19;

    invoke-direct {v1, p0, p2, p3}, Landroid/net/wifi/WifiManager$19;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->setMloMode(ILandroid/net/wifi/IBooleanListener;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_19} :catch_1b

    .line 12980
    nop

    .line 12981
    return-void

    .line 12978
    :catch_1b
    move-exception v0

    .line 12979
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 12964
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_21
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setNetworkSelectionConfig(Landroid/net/wifi/WifiNetworkSelectionConfig;)V
    .registers 4
    .param p1, "nsConfig"    # Landroid/net/wifi/WifiNetworkSelectionConfig;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2732
    if-eqz p1, :cond_b

    .line 2735
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setNetworkSelectionConfig(Landroid/net/wifi/WifiNetworkSelectionConfig;)V

    .line 2738
    nop

    .line 2739
    return-void

    .line 2736
    :catch_9
    move-exception v0

    goto :goto_13

    .line 2733
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "nsConfig can not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "nsConfig":Landroid/net/wifi/WifiNetworkSelectionConfig;
    throw v0
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_13} :catch_9

    .line 2737
    .local v0, "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "nsConfig":Landroid/net/wifi/WifiNetworkSelectionConfig;
    :goto_13
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setOneShotScreenOnConnectivityScanDelayMillis(I)V
    .registers 4
    .param p1, "delayMs"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2982
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setOneShotScreenOnConnectivityScanDelayMillis(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 2985
    nop

    .line 2986
    return-void

    .line 2983
    :catch_7
    move-exception v0

    .line 2984
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setOpenNetworkNotifierEnabled(Z)V
    .registers 4
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 14071
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setOpenNetworkNotifierEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 14074
    nop

    .line 14075
    return-void

    .line 14072
    :catch_7
    move-exception v0

    .line 14073
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setOverrideCountryCode(Ljava/lang/String;)V
    .registers 4
    .param p1, "country"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5400
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setOverrideCountryCode(Ljava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5403
    nop

    .line 5404
    return-void

    .line 5401
    :catch_7
    move-exception v0

    .line 5402
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setPasspointMeteredOverride(Ljava/lang/String;I)V
    .registers 5
    .param p1, "fqdn"    # Ljava/lang/String;
    .param p2, "meteredOverride"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 8397
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->setPasspointMeteredOverride(Ljava/lang/String;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 8400
    nop

    .line 8401
    return-void

    .line 8398
    :catch_7
    move-exception v0

    .line 8399
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setPerSsidRoamingMode(Landroid/net/wifi/WifiSsid;I)V
    .registers 6
    .param p1, "ssid"    # Landroid/net/wifi/WifiSsid;
    .param p2, "roamingMode"    # I

    .line 13379
    if-ltz p2, :cond_1d

    const/4 v0, 0x2

    if-gt p2, v0, :cond_1d

    .line 13382
    const-string v0, "ssid cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13384
    :try_start_a
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, p2, v1}, Landroid/net/wifi/IWifiManager;->setPerSsidRoamingMode(Landroid/net/wifi/WifiSsid;ILjava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_15} :catch_17

    .line 13387
    nop

    .line 13388
    return-void

    .line 13385
    :catch_17
    move-exception v0

    .line 13386
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13380
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid roaming mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setPnoScanEnabled(ZZ)V
    .registers 5
    .param p1, "enabled"    # Z
    .param p2, "enablePnoScanAfterWifiToggle"    # Z

    .line 11587
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 11588
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    .line 11587
    invoke-interface {v0, p1, p2, v1}, Landroid/net/wifi/IWifiManager;->setPnoScanEnabled(ZZLjava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 11591
    nop

    .line 11592
    return-void

    .line 11589
    :catch_d
    move-exception v0

    .line 11590
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setPnoScanState(I)V
    .registers 6
    .param p1, "pnoScanState"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11541
    const/4 v0, 0x0

    .line 11542
    .local v0, "enabled":Z
    const/4 v1, 0x0

    .line 11543
    .local v1, "enablePnoScanAfterWifiToggle":Z
    packed-switch p1, :pswitch_data_26

    .line 11553
    :try_start_5
    new-instance v2, Ljava/lang/IllegalArgumentException;

    goto :goto_1a

    .line 11550
    :pswitch_8
    const/4 v0, 0x1

    .line 11551
    goto :goto_d

    .line 11547
    :pswitch_a
    const/4 v1, 0x1

    .line 11548
    goto :goto_d

    .line 11545
    :pswitch_c
    nop

    .line 11555
    :goto_d
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 11556
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    .line 11555
    invoke-interface {v2, v0, v1, v3}, Landroid/net/wifi/IWifiManager;->setPnoScanEnabled(ZZLjava/lang/String;)V

    .line 11559
    .end local v0    # "enabled":Z
    .end local v1    # "enablePnoScanAfterWifiToggle":Z
    nop

    .line 11560
    return-void

    .line 11553
    .restart local v0    # "enabled":Z
    .restart local v1    # "enablePnoScanAfterWifiToggle":Z
    :goto_1a
    const-string v3, "Invalid PnoScanState"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "pnoScanState":I
    throw v2
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_20} :catch_20

    .line 11557
    .end local v0    # "enabled":Z
    .end local v1    # "enablePnoScanAfterWifiToggle":Z
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "pnoScanState":I
    :catch_20
    move-exception v0

    .line 11558
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_c
        :pswitch_a
        :pswitch_8
    .end packed-switch
.end method

.method public whitelist setScanAlwaysAvailable(Z)V
    .registers 4
    .param p1, "isAvailable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4926
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->setScanAlwaysAvailable(ZLjava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 4929
    nop

    .line 4930
    return-void

    .line 4927
    :catch_d
    move-exception v0

    .line 4928
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setScanThrottleEnabled(Z)V
    .registers 4
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11718
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setScanThrottleEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 11721
    nop

    .line 11722
    return-void

    .line 11719
    :catch_7
    move-exception v0

    .line 11720
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setScreenOffScanSchedule(Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;)V
    .registers 7
    .param p1, "screenOffScanSchedule"    # Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2937
    nop

    .line 2945
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    .line 2937
    if-nez p1, :cond_a

    .line 2938
    const/4 v1, 0x0

    :try_start_6
    invoke-interface {v0, v1, v1, v1, v1}, Landroid/net/wifi/IWifiManager;->setScreenOffScanSchedule(IIII)V

    .line 2943
    return-void

    .line 2945
    :cond_a
    nop

    .line 2946
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->getMovingScanInterval()Ljava/time/Duration;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    long-to-int v1, v1

    .line 2947
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->getStationaryScanInterval()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    long-to-int v2, v2

    .line 2948
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->getScanIterations()I

    move-result v3

    .line 2949
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$ScreenOffScanSchedule;->getScanMultiplier()I

    move-result v4

    .line 2945
    invoke-interface {v0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager;->setScreenOffScanSchedule(IIII)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_28} :catch_2a

    .line 2952
    nop

    .line 2953
    return-void

    .line 2950
    :catch_2a
    move-exception v0

    .line 2951
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setScreenOnScanSchedule(Ljava/util/List;)V
    .registers 7
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;",
            ">;)V"
        }
    .end annotation

    .line 2879
    .local p1, "screenOnScanSchedule":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;>;"
    if-nez p1, :cond_9

    .line 2880
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    const/4 v1, 0x0

    invoke-interface {v0, v1, v1}, Landroid/net/wifi/IWifiManager;->setScreenOnScanSchedule([I[I)V

    .line 2881
    return-void

    .line 2883
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_49

    .line 2887
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 2888
    .local v0, "scanSchedule":[I
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 2889
    .local v1, "scanType":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_42

    .line 2890
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;->getScanInterval()Ljava/time/Duration;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Duration;->toSeconds()J

    move-result-wide v3

    long-to-int v3, v3

    aput v3, v0, v2

    .line 2891
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;->getScanType()I

    move-result v3

    aput v3, v1, v2

    .line 2889
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 2893
    .end local v2    # "i":I
    :cond_42
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v0, v1}, Landroid/net/wifi/IWifiManager;->setScreenOnScanSchedule([I[I)V

    .line 2896
    .end local v0    # "scanSchedule":[I
    .end local v1    # "scanType":[I
    nop

    .line 2897
    return-void

    .line 2884
    :cond_49
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The input should either be null or a non-empty list"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "screenOnScanSchedule":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;>;"
    throw v0
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_51} :catch_51

    .line 2894
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "screenOnScanSchedule":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiManager$ScreenOnScanSchedule;>;"
    :catch_51
    move-exception v0

    .line 2895
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setSendDhcpHostnameRestriction(I)V
    .registers 4
    .param p1, "restriction"    # I

    .line 13307
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/net/wifi/IWifiManager;->setSendDhcpHostnameRestriction(Ljava/lang/String;I)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 13310
    nop

    .line 13311
    return-void

    .line 13308
    :catch_d
    move-exception v0

    .line 13309
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)Z
    .registers 4
    .param p1, "softApConfig"    # Landroid/net/wifi/SoftApConfiguration;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6765
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 6766
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    .line 6765
    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->setSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 6767
    :catch_d
    move-exception v0

    .line 6768
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setSsidsAllowlist(Ljava/util/Set;)V
    .registers 6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/net/wifi/WifiSsid;",
            ">;)V"
        }
    .end annotation

    .line 3036
    .local p1, "ssids":Ljava/util/Set;, "Ljava/util/Set<Landroid/net/wifi/WifiSsid;>;"
    if-eqz p1, :cond_1f

    .line 3040
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v2, v3}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->setSsidsAllowlist(Ljava/lang/String;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_17} :catch_19

    .line 3044
    nop

    .line 3045
    return-void

    .line 3042
    :catch_19
    move-exception v0

    .line 3043
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 3037
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "WifiManager: ssids can not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setStaConcurrencyForMultiInternetMode(I)Z
    .registers 4
    .param p1, "mode"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 12238
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1c

    .line 12239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setStaConcurrencyForMultiInternetMode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 12242
    :cond_1c
    :try_start_1c
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setStaConcurrencyForMultiInternetMode(I)Z

    move-result v0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_22} :catch_23

    return v0

    .line 12243
    :catch_23
    move-exception v0

    .line 12244
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setTdlsEnabled(Ljava/net/InetAddress;Z)V
    .registers 5
    .param p1, "remoteIPAddress"    # Ljava/net/InetAddress;
    .param p2, "enable"    # Z

    .line 6794
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Landroid/net/wifi/IWifiManager;->enableTdls(Ljava/lang/String;Z)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_b

    .line 6797
    nop

    .line 6798
    return-void

    .line 6795
    :catch_b
    move-exception v0

    .line 6796
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setTdlsEnabled(Ljava/net/InetAddress;ZLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 8
    .param p1, "remoteIPAddress"    # Ljava/net/InetAddress;
    .param p2, "enable"    # Z
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/InetAddress;",
            "Z",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 6818
    .local p4, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6819
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6820
    const-string v0, "remote IP address cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6822
    :try_start_f
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/net/wifi/WifiManager$4;

    invoke-direct {v2, p0, p3, p4}, Landroid/net/wifi/WifiManager$4;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1, p2, v2}, Landroid/net/wifi/IWifiManager;->enableTdlsWithRemoteIpAddress(Ljava/lang/String;ZLandroid/net/wifi/IBooleanListener;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1d} :catch_1f

    .line 6834
    nop

    .line 6835
    return-void

    .line 6832
    :catch_1f
    move-exception v0

    .line 6833
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setTdlsEnabledWithMacAddress(Ljava/lang/String;Z)V
    .registers 5
    .param p1, "remoteMacAddress"    # Ljava/lang/String;
    .param p2, "enable"    # Z

    .line 6845
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->enableTdlsWithMacAddress(Ljava/lang/String;Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 6848
    nop

    .line 6849
    return-void

    .line 6846
    :catch_7
    move-exception v0

    .line 6847
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setTdlsEnabledWithMacAddress(Ljava/lang/String;ZLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "remoteMacAddress"    # Ljava/lang/String;
    .param p2, "enable"    # Z
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 6869
    .local p4, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6870
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6871
    const-string v0, "remote Mac address cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 6873
    :try_start_f
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$5;

    invoke-direct {v1, p0, p3, p4}, Landroid/net/wifi/WifiManager$5;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, p1, p2, v1}, Landroid/net/wifi/IWifiManager;->enableTdlsWithRemoteMacAddress(Ljava/lang/String;ZLandroid/net/wifi/IBooleanListener;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_19} :catch_1b

    .line 6885
    nop

    .line 6886
    return-void

    .line 6883
    :catch_1b
    move-exception v0

    .line 6884
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setThirdPartyAppEnablingWifiConfirmationDialogEnabled(Z)V
    .registers 4
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2808
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setThirdPartyAppEnablingWifiConfirmationDialogEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 2811
    nop

    .line 2812
    return-void

    .line 2809
    :catch_7
    move-exception v0

    .line 2810
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setVerboseLoggingEnabled(Z)V
    .registers 3
    .param p1, "enable"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9079
    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    .line 9080
    :cond_4
    const/4 v0, 0x0

    .line 9079
    :goto_5
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->enableVerboseLogging(I)V

    .line 9081
    return-void
.end method

.method public whitelist setVerboseLoggingLevel(I)V
    .registers 2
    .param p1, "verbose"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9098
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->enableVerboseLogging(I)V

    .line 9099
    return-void
.end method

.method public whitelist setWepAllowed(Z)V
    .registers 4
    .param p1, "isAllowed"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13179
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setWepAllowed(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 13182
    nop

    .line 13183
    return-void

    .line 13180
    :catch_7
    move-exception v0

    .line 13181
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setWifiApConfiguration(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4
    .param p1, "wifiConfig"    # Landroid/net/wifi/WifiConfiguration;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 6728
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->setWifiApConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 6729
    :catch_d
    move-exception v0

    .line 6730
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setWifiConnectedNetworkScorer(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiConnectedNetworkScorer;)Z
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "scorer"    # Landroid/net/wifi/WifiManager$WifiConnectedNetworkScorer;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11670
    if-eqz p1, :cond_3f

    .line 11671
    if-eqz p2, :cond_37

    .line 11672
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_20

    .line 11673
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setWifiConnectedNetworkScorer: scorer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 11676
    :cond_20
    :try_start_20
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/os/Binder;

    invoke-direct {v1}, Landroid/os/Binder;-><init>()V

    new-instance v2, Landroid/net/wifi/WifiManager$WifiConnectedNetworkScorerProxy;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/WifiManager$WifiConnectedNetworkScorerProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$WifiConnectedNetworkScorer;)V

    invoke-interface {v0, v1, v2}, Landroid/net/wifi/IWifiManager;->setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;)Z

    move-result v0
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_30} :catch_31

    return v0

    .line 11678
    :catch_31
    move-exception v0

    .line 11679
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 11671
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_37
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "scorer cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11670
    :cond_3f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setWifiEnabled(Z)Z
    .registers 4
    .param p1, "enabled"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5503
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/net/wifi/IWifiManager;->setWifiEnabled(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 5504
    :catch_d
    move-exception v0

    .line 5505
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setWifiPasspointEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 12139
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1c

    .line 12140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setWifiPasspointEnabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 12143
    :cond_1c
    :try_start_1c
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setWifiPasspointEnabled(Z)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_21} :catch_23

    .line 12146
    nop

    .line 12147
    return-void

    .line 12144
    :catch_23
    move-exception v0

    .line 12145
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setWifiScoringEnabled(Z)Z
    .registers 4
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 11973
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1c

    .line 11974
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setWifiScoringEnabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 11977
    :cond_1c
    :try_start_1c
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->setWifiScoringEnabled(Z)Z

    move-result v0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_22} :catch_23

    return v0

    .line 11978
    :catch_23
    move-exception v0

    .line 11979
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setupTwtSession(Landroid/net/wifi/twt/TwtRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/twt/TwtSessionCallback;)V
    .registers 8
    .param p1, "twtRequest"    # Landroid/net/wifi/twt/TwtRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/twt/TwtSessionCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 13620
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13621
    const-string v0, "callback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13622
    const-string v0, "twtRequest cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 13623
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 13627
    :try_start_15
    new-instance v0, Landroid/net/wifi/WifiManager$TwtCallbackProxy;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p3, v1}, Landroid/net/wifi/WifiManager$TwtCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/twt/TwtSessionCallback;Landroid/net/wifi/WifiManager-IA;)V

    .line 13628
    .local v0, "binderCallback":Landroid/net/wifi/ITwtCallback$Stub;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 13629
    .local v1, "extras":Landroid/os/Bundle;
    const-string v2, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13630
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v3

    .line 13629
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13631
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, p1, v0, v1}, Landroid/net/wifi/IWifiManager;->setupTwtSession(Landroid/net/wifi/twt/TwtRequest;Landroid/net/wifi/ITwtCallback;Landroid/os/Bundle;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_2e} :catch_30

    .line 13634
    .end local v0    # "binderCallback":Landroid/net/wifi/ITwtCallback$Stub;
    .end local v1    # "extras":Landroid/os/Bundle;
    nop

    .line 13635
    return-void

    .line 13632
    :catch_30
    move-exception v0

    .line 13633
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13624
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_36
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist startEasyConnectAsConfiguratorInitiator(Ljava/lang/String;IILjava/util/concurrent/Executor;Landroid/net/wifi/EasyConnectStatusCallback;)V
    .registers 14
    .param p1, "enrolleeUri"    # Ljava/lang/String;
    .param p2, "selectedNetworkId"    # I
    .param p3, "enrolleeNetworkRole"    # I
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "callback"    # Landroid/net/wifi/EasyConnectStatusCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9950
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    move-object v2, v0

    .line 9952
    .local v2, "binder":Landroid/os/Binder;
    :try_start_6
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v7, Landroid/net/wifi/WifiManager$EasyConnectCallbackProxy;

    invoke-direct {v7, p4, p5}, Landroid/net/wifi/WifiManager$EasyConnectCallbackProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/EasyConnectStatusCallback;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_13} :catch_1e

    move-object v4, p1

    move v5, p2

    move v6, p3

    .end local p1    # "enrolleeUri":Ljava/lang/String;
    .end local p2    # "selectedNetworkId":I
    .end local p3    # "enrolleeNetworkRole":I
    .local v4, "enrolleeUri":Ljava/lang/String;
    .local v5, "selectedNetworkId":I
    .local v6, "enrolleeNetworkRole":I
    :try_start_16
    invoke-interface/range {v1 .. v7}, Landroid/net/wifi/IWifiManager;->startDppAsConfiguratorInitiator(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IILandroid/net/wifi/IDppCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_19} :catch_1b

    .line 9957
    nop

    .line 9958
    return-void

    .line 9955
    :catch_1b
    move-exception v0

    move-object p1, v0

    goto :goto_23

    .end local v4    # "enrolleeUri":Ljava/lang/String;
    .end local v5    # "selectedNetworkId":I
    .end local v6    # "enrolleeNetworkRole":I
    .restart local p1    # "enrolleeUri":Ljava/lang/String;
    .restart local p2    # "selectedNetworkId":I
    .restart local p3    # "enrolleeNetworkRole":I
    :catch_1e
    move-exception v0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object p1, v0

    .line 9956
    .end local p2    # "selectedNetworkId":I
    .end local p3    # "enrolleeNetworkRole":I
    .restart local v4    # "enrolleeUri":Ljava/lang/String;
    .restart local v5    # "selectedNetworkId":I
    .restart local v6    # "enrolleeNetworkRole":I
    .local p1, "e":Landroid/os/RemoteException;
    :goto_23
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p2

    throw p2
.end method

.method public whitelist startEasyConnectAsEnrolleeInitiator(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/wifi/EasyConnectStatusCallback;)V
    .registers 7
    .param p1, "configuratorUri"    # Ljava/lang/String;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/EasyConnectStatusCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9977
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    .line 9979
    .local v0, "binder":Landroid/os/Binder;
    :try_start_5
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$EasyConnectCallbackProxy;

    invoke-direct {v2, p2, p3}, Landroid/net/wifi/WifiManager$EasyConnectCallbackProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/EasyConnectStatusCallback;)V

    invoke-interface {v1, v0, p1, v2}, Landroid/net/wifi/IWifiManager;->startDppAsEnrolleeInitiator(Landroid/os/IBinder;Ljava/lang/String;Landroid/net/wifi/IDppCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_11

    .line 9983
    nop

    .line 9984
    return-void

    .line 9981
    :catch_11
    move-exception v1

    .line 9982
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public whitelist startEasyConnectAsEnrolleeResponder(Ljava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/wifi/EasyConnectStatusCallback;)V
    .registers 8
    .param p1, "deviceInfo"    # Ljava/lang/String;
    .param p2, "curve"    # I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "callback"    # Landroid/net/wifi/EasyConnectStatusCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10024
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    .line 10026
    .local v0, "binder":Landroid/os/Binder;
    :try_start_5
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v2, Landroid/net/wifi/WifiManager$EasyConnectCallbackProxy;

    invoke-direct {v2, p3, p4}, Landroid/net/wifi/WifiManager$EasyConnectCallbackProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/EasyConnectStatusCallback;)V

    invoke-interface {v1, v0, p1, p2, v2}, Landroid/net/wifi/IWifiManager;->startDppAsEnrolleeResponder(Landroid/os/IBinder;Ljava/lang/String;ILandroid/net/wifi/IDppCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_11

    .line 10030
    nop

    .line 10031
    return-void

    .line 10028
    :catch_11
    move-exception v1

    .line 10029
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public whitelist startLocalOnlyHotspot(Landroid/net/wifi/SoftApConfiguration;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;)V
    .registers 5
    .param p1, "config"    # Landroid/net/wifi/SoftApConfiguration;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6360
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6361
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/net/wifi/WifiManager;->startLocalOnlyHotspotInternal(Landroid/net/wifi/SoftApConfiguration;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;Z)V

    .line 6362
    return-void
.end method

.method public whitelist startLocalOnlyHotspot(Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;Landroid/os/Handler;)V
    .registers 6
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 6301
    const/4 v0, 0x0

    if-nez p2, :cond_5

    move-object v1, v0

    goto :goto_a

    :cond_5
    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-direct {v1, p2}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    .line 6302
    .local v1, "executor":Ljava/util/concurrent/Executor;
    :goto_a
    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Landroid/net/wifi/WifiManager;->startLocalOnlyHotspotInternal(Landroid/net/wifi/SoftApConfiguration;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;Z)V

    .line 6303
    return-void
.end method

.method public whitelist startLocalOnlyHotspotWithConfiguration(Landroid/net/wifi/SoftApConfiguration;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;)V
    .registers 5
    .param p1, "config"    # Landroid/net/wifi/SoftApConfiguration;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;

    .line 6326
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6327
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6328
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6329
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/net/wifi/WifiManager;->startLocalOnlyHotspotInternal(Landroid/net/wifi/SoftApConfiguration;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotCallback;Z)V

    .line 6330
    return-void
.end method

.method public whitelist startRestrictingAutoJoinToSubscriptionId(I)V
    .registers 4
    .param p1, "subscriptionId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 7968
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->startRestrictingAutoJoinToSubscriptionId(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 7971
    nop

    .line 7972
    return-void

    .line 7969
    :catch_7
    move-exception v0

    .line 7970
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist startScan()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4761
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->startScan(Landroid/os/WorkSource;)Z

    move-result v0

    return v0
.end method

.method public whitelist startScan(Landroid/os/WorkSource;)Z
    .registers 5
    .param p1, "workSource"    # Landroid/os/WorkSource;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4769
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v0

    .line 4770
    .local v0, "packageName":Ljava/lang/String;
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v1

    .line 4771
    .local v1, "attributionTag":Ljava/lang/String;
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v2, v0, v1}, Landroid/net/wifi/IWifiManager;->startScan(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_12} :catch_13

    return v2

    .line 4772
    .end local v0    # "packageName":Ljava/lang/String;
    .end local v1    # "attributionTag":Ljava/lang/String;
    :catch_13
    move-exception v0

    .line 4773
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-o startSoftAp(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4
    .param p1, "wifiConfig"    # Landroid/net/wifi/WifiConfiguration;

    .line 6123
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->startSoftAp(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 6124
    :catch_d
    move-exception v0

    .line 6125
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist startSubscriptionProvisioning(Landroid/net/wifi/hotspot2/OsuProvider;Ljava/util/concurrent/Executor;Landroid/net/wifi/hotspot2/ProvisioningCallback;)V
    .registers 6
    .param p1, "provider"    # Landroid/net/wifi/hotspot2/OsuProvider;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/hotspot2/ProvisioningCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9368
    if-eqz p2, :cond_1e

    .line 9371
    if-eqz p3, :cond_16

    .line 9375
    :try_start_4
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v1, Landroid/net/wifi/WifiManager$ProvisioningCallbackProxy;

    invoke-direct {v1, p2, p3}, Landroid/net/wifi/WifiManager$ProvisioningCallbackProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/hotspot2/ProvisioningCallback;)V

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->startSubscriptionProvisioning(Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_e} :catch_10

    .line 9379
    nop

    .line 9380
    return-void

    .line 9377
    :catch_10
    move-exception v0

    .line 9378
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 9372
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 9369
    :cond_1e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist startTetheredHotspot(Landroid/net/TetheringManager$TetheringRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SoftApCallback;)V
    .registers 7
    .param p1, "request"    # Landroid/net/TetheringManager$TetheringRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/net/wifi/WifiManager$SoftApCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6178
    if-eqz p2, :cond_25

    .line 6179
    if-eqz p3, :cond_1d

    .line 6180
    new-instance v0, Landroid/net/wifi/WifiManager$SoftApCallbackProxy;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p2, p3, v1}, Landroid/net/wifi/WifiManager$SoftApCallbackProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SoftApCallback;I)V

    .line 6183
    .local v0, "binderCallback":Landroid/net/wifi/ISoftApCallback$Stub;
    :try_start_a
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    .line 6184
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    .line 6183
    invoke-interface {v1, p1, v0, v2}, Landroid/net/wifi/IWifiManager;->startTetheredHotspotRequest(Landroid/net/TetheringManager$TetheringRequest;Landroid/net/wifi/ISoftApCallback;Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_15} :catch_17

    .line 6187
    nop

    .line 6188
    return-void

    .line 6185
    :catch_17
    move-exception v1

    .line 6186
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 6179
    .end local v0    # "binderCallback":Landroid/net/wifi/ISoftApCallback$Stub;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6178
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "executor cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist startTetheredHotspot(Landroid/net/wifi/SoftApConfiguration;)Z
    .registers 4
    .param p1, "softApConfig"    # Landroid/net/wifi/SoftApConfiguration;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 6154
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/net/wifi/IWifiManager;->startTetheredHotspot(Landroid/net/wifi/SoftApConfiguration;Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 6155
    :catch_d
    move-exception v0

    .line 6156
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist startWps(Landroid/net/wifi/WpsInfo;Landroid/net/wifi/WifiManager$WpsCallback;)V
    .registers 4
    .param p1, "config"    # Landroid/net/wifi/WpsInfo;
    .param p2, "listener"    # Landroid/net/wifi/WifiManager$WpsCallback;

    .line 8437
    if-eqz p2, :cond_6

    .line 8438
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiManager$WpsCallback;->onFailed(I)V

    .line 8440
    :cond_6
    return-void
.end method

.method public whitelist stopEasyConnectSession()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10060
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->stopDppSession()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 10063
    nop

    .line 10064
    return-void

    .line 10061
    :catch_7
    move-exception v0

    .line 10062
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist stopRestrictingAutoJoinToSubscriptionId()V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 7986
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->stopRestrictingAutoJoinToSubscriptionId()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 7989
    nop

    .line 7990
    return-void

    .line 7987
    :catch_7
    move-exception v0

    .line 7988
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist stopSoftAp()Z
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6204
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0}, Landroid/net/wifi/IWifiManager;->stopSoftAp()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 6205
    :catch_7
    move-exception v0

    .line 6206
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist storeCapturedData(Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;IZJJ)V
    .registers 18
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "resultsCallback"    # Ljava/util/function/IntConsumer;
    .param p3, "triggerType"    # I
    .param p4, "isFullCapture"    # Z
    .param p5, "triggerStartTimeMillis"    # J
    .param p7, "triggerStopTimeMillis"    # J

    .line 10937
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10938
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 10940
    :try_start_a
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    new-instance v8, Landroid/net/wifi/WifiManager$14;

    invoke-direct {v8, p0, p1, p2}, Landroid/net/wifi/WifiManager$14;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V

    move v2, p3

    move v3, p4

    move-wide v4, p5

    move-wide/from16 v6, p7

    invoke-interface/range {v1 .. v8}, Landroid/net/wifi/IWifiManager;->storeCapturedData(IZJJLandroid/net/wifi/IIntegerListener;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_19} :catch_1b

    .line 10952
    nop

    .line 10953
    return-void

    .line 10950
    :catch_1b
    move-exception v0

    .line 10951
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist teardownTwtSession(I)V
    .registers 5
    .param p1, "sessionId"    # I

    .line 13694
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 13698
    :try_start_6
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 13699
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 13700
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v2

    .line 13699
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 13701
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, p1, v0}, Landroid/net/wifi/IWifiManager;->teardownTwtSession(ILandroid/os/Bundle;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_19} :catch_1b

    .line 13704
    .end local v0    # "extras":Landroid/os/Bundle;
    nop

    .line 13705
    return-void

    .line 13702
    :catch_1b
    move-exception v0

    .line 13703
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 13695
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_21
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist unregisterActiveCountryCodeChangedCallback(Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;)V
    .registers 7
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5127
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_81

    .line 5130
    if-eqz p1, :cond_79

    .line 5131
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_24

    .line 5132
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterActiveCountryCodeChangedCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5134
    :cond_24
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 5135
    .local v0, "callbackIdentifier":I
    sget-object v1, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 5137
    :try_start_2b
    sget-object v2, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_52

    .line 5138
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external listener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_4b} :catch_69
    .catchall {:try_start_2b .. :try_end_4b} :catchall_67

    .line 5146
    :try_start_4b
    sget-object v2, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    monitor-exit v1
    :try_end_51
    .catchall {:try_start_4b .. :try_end_51} :catchall_76

    .line 5139
    return-void

    .line 5141
    :cond_52
    :try_start_52
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    .line 5142
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;

    .line 5141
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->unregisterDriverCountryCodeChangedListener(Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;)V
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_52 .. :try_end_5f} :catch_69
    .catchall {:try_start_52 .. :try_end_5f} :catchall_67

    .line 5146
    :try_start_5f
    sget-object v2, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5147
    nop

    .line 5148
    monitor-exit v1
    :try_end_66
    .catchall {:try_start_5f .. :try_end_66} :catchall_76

    .line 5149
    return-void

    .line 5146
    :catchall_67
    move-exception v2

    goto :goto_6f

    .line 5143
    :catch_69
    move-exception v2

    .line 5144
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_6a
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    throw v3
    :try_end_6f
    .catchall {:try_start_6a .. :try_end_6f} :catchall_67

    .line 5146
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    :goto_6f
    :try_start_6f
    sget-object v3, Landroid/net/wifi/WifiManager;->sActiveCountryCodeChangedCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 5147
    nop

    .end local v0    # "callbackIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    throw v2

    .line 5148
    .restart local v0    # "callbackIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;
    :catchall_76
    move-exception v2

    monitor-exit v1
    :try_end_78
    .catchall {:try_start_6f .. :try_end_78} :catchall_76

    throw v2

    .line 5130
    .end local v0    # "callbackIdentifier":I
    :cond_79
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5128
    :cond_81
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist unregisterCoexCallback(Landroid/net/wifi/WifiManager$CoexCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$CoexCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6010
    if-eqz p1, :cond_1c

    .line 6011
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$CoexCallback;->getProxy()Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;

    move-result-object v0

    .line 6013
    .local v0, "proxy":Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;
    :try_start_6
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, v0}, Landroid/net/wifi/IWifiManager;->unregisterCoexCallback(Landroid/net/wifi/ICoexCallback;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_12
    .catchall {:try_start_6 .. :try_end_b} :catchall_10

    .line 6017
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;->cleanUpProxy()V

    .line 6018
    nop

    .line 6019
    return-void

    .line 6017
    :catchall_10
    move-exception v1

    goto :goto_18

    .line 6014
    :catch_12
    move-exception v1

    .line 6015
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_13
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$CoexCallback;
    throw v2
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_10

    .line 6017
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local v0    # "proxy":Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$CoexCallback;
    :goto_18
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;->cleanUpProxy()V

    .line 6018
    throw v1

    .line 6010
    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$CoexCallback$CoexCallbackProxy;
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o unregisterLocalOnlyHotspotObserver()V
    .registers 4

    .line 6588
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 6589
    :try_start_3
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mLOHSObserverProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;

    if-nez v1, :cond_9

    .line 6591
    monitor-exit v0

    return-void

    .line 6593
    :cond_9
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/wifi/WifiManager;->mLOHSObserverProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_1a

    .line 6595
    :try_start_c
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1}, Landroid/net/wifi/IWifiManager;->stopWatchLocalOnlyHotspot()V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_14
    .catchall {:try_start_c .. :try_end_11} :catchall_1a

    .line 6598
    nop

    .line 6599
    :try_start_12
    monitor-exit v0

    .line 6600
    return-void

    .line 6596
    :catch_14
    move-exception v1

    .line 6597
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    throw v2

    .line 6599
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    :catchall_1a
    move-exception v1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_12 .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public whitelist unregisterLocalOnlyHotspotSoftApCallback(Landroid/net/wifi/WifiManager$SoftApCallback;)V
    .registers 7
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$SoftApCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 6522
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 6525
    if-eqz p1, :cond_75

    .line 6526
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterLocalOnlyHotspotSoftApCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6529
    :try_start_20
    sget-object v0, Landroid/net/wifi/WifiManager;->sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_23} :catch_6f

    .line 6530
    :try_start_23
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 6531
    .local v1, "callbackIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_49

    .line 6532
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6533
    monitor-exit v0

    return-void

    .line 6535
    :cond_49
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 6536
    .local v2, "extras":Landroid/os/Bundle;
    const-string v3, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 6537
    invoke-direct {p0}, Landroid/net/wifi/WifiManager;->getAttributionSourceInternal()Landroid/content/AttributionSource;

    move-result-object v4

    .line 6536
    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 6538
    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v4, Landroid/net/wifi/WifiManager;->sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;

    .line 6539
    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/ISoftApCallback;

    .line 6538
    invoke-interface {v3, v4, v2}, Landroid/net/wifi/IWifiManager;->unregisterLocalOnlyHotspotSoftApCallback(Landroid/net/wifi/ISoftApCallback;Landroid/os/Bundle;)V

    .line 6540
    sget-object v3, Landroid/net/wifi/WifiManager;->sLocalOnlyHotspotSoftApCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 6541
    .end local v1    # "callbackIdentifier":I
    .end local v2    # "extras":Landroid/os/Bundle;
    monitor-exit v0

    .line 6544
    nop

    .line 6545
    return-void

    .line 6541
    :catchall_6c
    move-exception v1

    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_23 .. :try_end_6e} :catchall_6c

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :try_start_6e
    throw v1
    :try_end_6f
    .catch Landroid/os/RemoteException; {:try_start_6e .. :try_end_6f} :catch_6f

    .line 6542
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :catch_6f
    move-exception v0

    .line 6543
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 6525
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6523
    :cond_7d
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist unregisterNetworkRequestMatchCallback(Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;)V
    .registers 7
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3629
    if-eqz p1, :cond_61

    .line 3630
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterNetworkRequestMatchCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3633
    :try_start_1a
    sget-object v0, Landroid/net/wifi/WifiManager;->sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1d} :catch_5b

    .line 3634
    :try_start_1d
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 3635
    .local v1, "callbackIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_43

    .line 3636
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3637
    monitor-exit v0

    return-void

    .line 3639
    :cond_43
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;

    .line 3640
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/INetworkRequestMatchCallback;

    .line 3639
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->unregisterNetworkRequestMatchCallback(Landroid/net/wifi/INetworkRequestMatchCallback;)V

    .line 3641
    sget-object v2, Landroid/net/wifi/WifiManager;->sNetworkRequestMatchCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 3642
    .end local v1    # "callbackIdentifier":I
    monitor-exit v0

    .line 3645
    nop

    .line 3646
    return-void

    .line 3642
    :catchall_58
    move-exception v1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_1d .. :try_end_5a} :catchall_58

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;
    :try_start_5a
    throw v1
    :try_end_5b
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_5b} :catch_5b

    .line 3643
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$NetworkRequestMatchCallback;
    :catch_5b
    move-exception v0

    .line 3644
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 3629
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_61
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist unregisterScanResultsCallback(Landroid/net/wifi/WifiManager$ScanResultsCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$ScanResultsCallback;

    .line 10419
    if-eqz p1, :cond_34

    .line 10420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterScanResultsCallback: Callback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 10421
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$ScanResultsCallback;->getProxy()Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;

    move-result-object v0

    .line 10423
    .local v0, "proxy":Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;
    :try_start_1e
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, v0}, Landroid/net/wifi/IWifiManager;->unregisterScanResultsCallback(Landroid/net/wifi/IScanResultsCallback;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_23} :catch_2a
    .catchall {:try_start_1e .. :try_end_23} :catchall_28

    .line 10427
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;->cleanUpProxy()V

    .line 10428
    nop

    .line 10429
    return-void

    .line 10427
    :catchall_28
    move-exception v1

    goto :goto_30

    .line 10424
    :catch_2a
    move-exception v1

    .line 10425
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_2b
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$ScanResultsCallback;
    throw v2
    :try_end_30
    .catchall {:try_start_2b .. :try_end_30} :catchall_28

    .line 10427
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local v0    # "proxy":Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$ScanResultsCallback;
    :goto_30
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;->cleanUpProxy()V

    .line 10428
    throw v1

    .line 10419
    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$ScanResultsCallback$ScanResultsCallbackProxy;
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist unregisterSoftApCallback(Landroid/net/wifi/WifiManager$SoftApCallback;)V
    .registers 7
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$SoftApCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 7515
    if-eqz p1, :cond_61

    .line 7516
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterSoftApCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7519
    :try_start_1a
    sget-object v0, Landroid/net/wifi/WifiManager;->sSoftApCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1d} :catch_5b

    .line 7520
    :try_start_1d
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 7521
    .local v1, "callbackIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sSoftApCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_43

    .line 7522
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 7523
    monitor-exit v0

    return-void

    .line 7525
    :cond_43
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sSoftApCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ISoftApCallback;

    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->unregisterSoftApCallback(Landroid/net/wifi/ISoftApCallback;)V

    .line 7526
    sget-object v2, Landroid/net/wifi/WifiManager;->sSoftApCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 7527
    .end local v1    # "callbackIdentifier":I
    monitor-exit v0

    .line 7530
    nop

    .line 7531
    return-void

    .line 7527
    :catchall_58
    move-exception v1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_1d .. :try_end_5a} :catchall_58

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :try_start_5a
    throw v1
    :try_end_5b
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_5b} :catch_5b

    .line 7528
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$SoftApCallback;
    :catch_5b
    move-exception v0

    .line 7529
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 7515
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_61
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist unregisterSubsystemRestartTrackingCallback(Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;

    .line 5634
    if-eqz p1, :cond_1c

    .line 5635
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;->getProxy()Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;

    move-result-object v0

    .line 5637
    .local v0, "proxy":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;
    :try_start_6
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v1, v0}, Landroid/net/wifi/IWifiManager;->unregisterSubsystemRestartCallback(Landroid/net/wifi/ISubsystemRestartCallback;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_12
    .catchall {:try_start_6 .. :try_end_b} :catchall_10

    .line 5641
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;->cleanUpProxy()V

    .line 5642
    nop

    .line 5643
    return-void

    .line 5641
    :catchall_10
    move-exception v1

    goto :goto_18

    .line 5638
    :catch_12
    move-exception v1

    .line 5639
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_13
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;
    throw v2
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_10

    .line 5641
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local v0    # "proxy":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;
    :goto_18
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;->cleanUpProxy()V

    .line 5642
    throw v1

    .line 5634
    .end local v0    # "proxy":Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback$SubsystemRestartCallbackProxy;
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist unregisterTrafficStateCallback(Landroid/net/wifi/WifiManager$TrafficStateCallback;)V
    .registers 7
    .param p1, "callback"    # Landroid/net/wifi/WifiManager$TrafficStateCallback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 9517
    if-eqz p1, :cond_61

    .line 9518
    const-string v0, "WifiManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterTrafficStateCallback: callback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 9521
    :try_start_1a
    sget-object v0, Landroid/net/wifi/WifiManager;->sTrafficStateCallbackMap:Landroid/util/SparseArray;

    monitor-enter v0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1d} :catch_5b

    .line 9522
    :try_start_1d
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 9523
    .local v1, "callbackIdentifier":I
    sget-object v2, Landroid/net/wifi/WifiManager;->sTrafficStateCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_43

    .line 9524
    const-string v2, "WifiManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown external callback "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 9525
    monitor-exit v0

    return-void

    .line 9527
    :cond_43
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    sget-object v3, Landroid/net/wifi/WifiManager;->sTrafficStateCallbackMap:Landroid/util/SparseArray;

    .line 9528
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ITrafficStateCallback;

    .line 9527
    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->unregisterTrafficStateCallback(Landroid/net/wifi/ITrafficStateCallback;)V

    .line 9529
    sget-object v2, Landroid/net/wifi/WifiManager;->sTrafficStateCallbackMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 9530
    .end local v1    # "callbackIdentifier":I
    monitor-exit v0

    .line 9533
    nop

    .line 9534
    return-void

    .line 9530
    :catchall_58
    move-exception v1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_1d .. :try_end_5a} :catchall_58

    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "callback":Landroid/net/wifi/WifiManager$TrafficStateCallback;
    :try_start_5a
    throw v1
    :try_end_5b
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_5b} :catch_5b

    .line 9531
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "callback":Landroid/net/wifi/WifiManager$TrafficStateCallback;
    :catch_5b
    move-exception v0

    .line 9532
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 9517
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_61
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist updateInterfaceIpState(Ljava/lang/String;I)V
    .registers 5
    .param p1, "ifaceName"    # Ljava/lang/String;
    .param p2, "mode"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 5880
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/IWifiManager;->updateInterfaceIpState(Ljava/lang/String;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 5883
    nop

    .line 5884
    return-void

    .line 5881
    :catch_7
    move-exception v0

    .line 5882
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist updateNetwork(Landroid/net/wifi/WifiConfiguration;)I
    .registers 3
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3345
    if-eqz p1, :cond_c

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-gez v0, :cond_7

    goto :goto_c

    .line 3348
    :cond_7
    invoke-direct {p0, p1}, Landroid/net/wifi/WifiManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    return v0

    .line 3346
    :cond_c
    :goto_c
    const/4 v0, -0x1

    return v0
.end method

.method public whitelist updateWifiUsabilityScore(III)V
    .registers 6
    .param p1, "seqNum"    # I
    .param p2, "score"    # I
    .param p3, "predictionHorizonSec"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 10269
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/IWifiManager;->updateWifiUsabilityScore(III)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 10272
    nop

    .line 10273
    return-void

    .line 10270
    :catch_7
    move-exception v0

    .line 10271
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist validateSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)Z
    .registers 4
    .param p1, "config"    # Landroid/net/wifi/SoftApConfiguration;

    .line 6228
    if-eqz p1, :cond_f

    .line 6232
    :try_start_2
    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/IWifiManager;->validateSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)Z

    move-result v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_8} :catch_9

    return v0

    .line 6233
    :catch_9
    move-exception v0

    .line 6234
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 6229
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "WifiManager: config can not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o watchLocalOnlyHotspot(Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserver;Landroid/os/Handler;)V
    .registers 7
    .param p1, "observer"    # Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserver;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 6566
    if-nez p2, :cond_9

    iget-object v0, p0, Landroid/net/wifi/WifiManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    goto :goto_e

    .line 6567
    :cond_9
    new-instance v0, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-direct {v0, p2}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    :goto_e
    nop

    .line 6568
    .local v0, "executor":Ljava/util/concurrent/Executor;
    iget-object v1, p0, Landroid/net/wifi/WifiManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 6569
    :try_start_12
    new-instance v2, Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;

    invoke-direct {v2, p0, v0, p1}, Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;-><init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserver;)V

    iput-object v2, p0, Landroid/net/wifi/WifiManager;->mLOHSObserverProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_31

    .line 6572
    :try_start_19
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v3, p0, Landroid/net/wifi/WifiManager;->mLOHSObserverProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;

    invoke-interface {v2, v3}, Landroid/net/wifi/IWifiManager;->startWatchLocalOnlyHotspot(Landroid/net/wifi/ILocalOnlyHotspotCallback;)V

    .line 6573
    iget-object v2, p0, Landroid/net/wifi/WifiManager;->mLOHSObserverProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;->registered()V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_25} :catch_28
    .catchall {:try_start_19 .. :try_end_25} :catchall_31

    .line 6577
    nop

    .line 6578
    :try_start_26
    monitor-exit v1

    .line 6579
    return-void

    .line 6574
    :catch_28
    move-exception v2

    .line 6575
    .local v2, "e":Landroid/os/RemoteException;
    const/4 v3, 0x0

    iput-object v3, p0, Landroid/net/wifi/WifiManager;->mLOHSObserverProxy:Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserverProxy;

    .line 6576
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "executor":Ljava/util/concurrent/Executor;
    .end local p0    # "this":Landroid/net/wifi/WifiManager;
    .end local p1    # "observer":Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserver;
    .end local p2    # "handler":Landroid/os/Handler;
    throw v3

    .line 6578
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "executor":Ljava/util/concurrent/Executor;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager;
    .restart local p1    # "observer":Landroid/net/wifi/WifiManager$LocalOnlyHotspotObserver;
    .restart local p2    # "handler":Landroid/os/Handler;
    :catchall_31
    move-exception v2

    monitor-exit v1
    :try_end_33
    .catchall {:try_start_26 .. :try_end_33} :catchall_31

    throw v2
.end method
