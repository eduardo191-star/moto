.class public Landroid/net/wifi/p2p/WifiP2pManager;
.super Ljava/lang/Object;
.source "WifiP2pManager.java"


# annotations
.annotation runtime Landroid/annotation/RestrictedForEnvironment;
    environments = {
        "SDK Runtime"
    }
    from = 0x22
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/p2p/WifiP2pManager$OnWifiP2pListenerProxy;,
        Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$Channel;,
        Landroid/net/wifi/p2p/WifiP2pManager$ServiceResponseListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$DnsSdServiceResponseListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$UpnpServiceResponseListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoValidationListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$ConnectionRequestResponse;,
        Landroid/net/wifi/p2p/WifiP2pManager$MiracastMode;,
        Landroid/net/wifi/p2p/WifiP2pManager$GroupCreationFailureReason;,
        Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$OngoingPeerInfoListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$ListenStateListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$P2pStateListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$HandoverMessageListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$PersistentGroupInfoListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;,
        Landroid/net/wifi/p2p/WifiP2pManager$FailureReason;,
        Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pScanType;,
        Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListenState;,
        Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDiscoveryState;,
        Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pState;,
        Landroid/net/wifi/p2p/WifiP2pManager$CredentialType;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_WIFI_P2P_LISTEN_STATE_CHANGED:Ljava/lang/String; = "android.net.wifi.p2p.action.WIFI_P2P_LISTEN_STATE_CHANGED"

.field public static final whitelist ACTION_WIFI_P2P_PERSISTENT_GROUPS_CHANGED:Ljava/lang/String; = "android.net.wifi.p2p.action.WIFI_P2P_PERSISTENT_GROUPS_CHANGED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_WIFI_P2P_REQUEST_RESPONSE_CHANGED:Ljava/lang/String; = "android.net.wifi.p2p.action.WIFI_P2P_REQUEST_RESPONSE_CHANGED"

.field public static final blacklist ADD_EXTERNAL_APPROVER:I = 0x22066

.field public static final greylist-max-o ADD_LOCAL_SERVICE:I = 0x2201c

.field public static final greylist-max-o ADD_LOCAL_SERVICE_FAILED:I = 0x2201d

.field public static final greylist-max-o ADD_LOCAL_SERVICE_SUCCEEDED:I = 0x2201e

.field public static final greylist-max-o ADD_SERVICE_REQUEST:I = 0x22025

.field public static final greylist-max-o ADD_SERVICE_REQUEST_FAILED:I = 0x22026

.field public static final greylist-max-o ADD_SERVICE_REQUEST_SUCCEEDED:I = 0x22027

.field private static final greylist-max-o BASE:I = 0x22000

.field public static final whitelist BUSY:I = 0x2

.field public static final blacklist CALLING_BINDER:Ljava/lang/String; = "android.net.wifi.p2p.CALLING_BINDER"

.field public static final blacklist CALLING_FEATURE_ID:Ljava/lang/String; = "android.net.wifi.p2p.CALLING_FEATURE_ID"

.field public static final greylist-max-o CALLING_PACKAGE:Ljava/lang/String; = "android.net.wifi.p2p.CALLING_PACKAGE"

.field public static final greylist-max-o CANCEL_CONNECT:I = 0x2200a

.field public static final greylist-max-o CANCEL_CONNECT_FAILED:I = 0x2200b

.field public static final greylist-max-o CANCEL_CONNECT_SUCCEEDED:I = 0x2200c

.field public static final greylist-max-o CLEAR_LOCAL_SERVICES:I = 0x22022

.field public static final greylist-max-o CLEAR_LOCAL_SERVICES_FAILED:I = 0x22023

.field public static final greylist-max-o CLEAR_LOCAL_SERVICES_SUCCEEDED:I = 0x22024

.field public static final greylist-max-o CLEAR_SERVICE_REQUESTS:I = 0x2202b

.field public static final greylist-max-o CLEAR_SERVICE_REQUESTS_FAILED:I = 0x2202c

.field public static final greylist-max-o CLEAR_SERVICE_REQUESTS_SUCCEEDED:I = 0x2202d

.field public static final greylist-max-o CONNECT:I = 0x22007

.field public static final whitelist CONNECTION_REQUEST_ACCEPT:I = 0x0

.field public static final whitelist CONNECTION_REQUEST_DEFER_SHOW_PASSWORD_TO_SERVICE:I = 0x4

.field public static final whitelist CONNECTION_REQUEST_DEFER_SHOW_PIN_TO_SERVICE:I = 0x3

.field public static final whitelist CONNECTION_REQUEST_DEFER_TO_SERVICE:I = 0x2

.field public static final whitelist CONNECTION_REQUEST_REJECT:I = 0x1

.field public static final greylist-max-o CONNECT_FAILED:I = 0x22008

.field public static final greylist-max-o CONNECT_SUCCEEDED:I = 0x22009

.field public static final greylist-max-r CREATE_GROUP:I = 0x2200d

.field public static final greylist-max-o CREATE_GROUP_FAILED:I = 0x2200e

.field public static final greylist-max-o CREATE_GROUP_SUCCEEDED:I = 0x2200f

.field public static final blacklist CREDENTIAL_TYPE_PASSWORD:I = 0x2

.field public static final blacklist CREDENTIAL_TYPE_PIN:I = 0x1

.field public static final greylist-max-o DELETE_PERSISTENT_GROUP:I = 0x22036

.field public static final greylist-max-o DELETE_PERSISTENT_GROUP_FAILED:I = 0x22037

.field public static final greylist-max-o DELETE_PERSISTENT_GROUP_SUCCEEDED:I = 0x22038

.field public static final greylist-max-o DISCOVER_PEERS:I = 0x22001

.field public static final greylist-max-o DISCOVER_PEERS_FAILED:I = 0x22002

.field public static final greylist-max-o DISCOVER_PEERS_SUCCEEDED:I = 0x22003

.field public static final greylist-max-o DISCOVER_SERVICES:I = 0x2202e

.field public static final greylist-max-o DISCOVER_SERVICES_FAILED:I = 0x2202f

.field public static final greylist-max-o DISCOVER_SERVICES_SUCCEEDED:I = 0x22030

.field public static final whitelist ERROR:I = 0x0

.field public static final blacklist EXTERNAL_APPROVER_ATTACH:I = 0x22067

.field public static final blacklist EXTERNAL_APPROVER_CONNECTION_REQUESTED:I = 0x22069

.field public static final blacklist EXTERNAL_APPROVER_DETACH:I = 0x22068

.field public static final blacklist EXTERNAL_APPROVER_PIN_OR_PASSWORD_GENERATED:I = 0x2206a

.field public static final whitelist EXTRA_DISCOVERY_STATE:Ljava/lang/String; = "discoveryState"

.field public static final greylist-max-o EXTRA_HANDOVER_MESSAGE:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_HANDOVER_MESSAGE"

.field public static final whitelist EXTRA_LISTEN_STATE:Ljava/lang/String; = "android.net.wifi.p2p.extra.LISTEN_STATE"

.field public static final whitelist EXTRA_NETWORK_INFO:Ljava/lang/String; = "networkInfo"

.field public static final whitelist EXTRA_P2P_DEVICE_LIST:Ljava/lang/String; = "wifiP2pDeviceList"

.field public static final blacklist EXTRA_PARAM_KEY_BUNDLE:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

.field public static final blacklist EXTRA_PARAM_KEY_CONFIG:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_CONFIG"

.field public static final blacklist EXTRA_PARAM_KEY_CREDENTIAL_TYPE:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_CREDENTIAL_TYPE"

.field public static final blacklist EXTRA_PARAM_KEY_DEVICE:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_DEVICE"

.field public static final blacklist EXTRA_PARAM_KEY_DIR_INFO:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_DIR_INFO"

.field public static final blacklist EXTRA_PARAM_KEY_DISCOVERY_CONFIG:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_DISCOVERY_CONFIG"

.field public static final blacklist EXTRA_PARAM_KEY_DISPLAY_ID:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_DISPLAY_ID"

.field public static final blacklist EXTRA_PARAM_KEY_EXT_LISTEN_PARAMS:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_EXT_LISTEN_PARAMS"

.field public static final blacklist EXTRA_PARAM_KEY_INFORMATION_ELEMENT_LIST:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_INFORMATION_ELEMENT_LIST"

.field public static final blacklist EXTRA_PARAM_KEY_INTERNAL_MESSAGE:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_INTERNAL_MESSAGE"

.field public static final blacklist EXTRA_PARAM_KEY_PEER_ADDRESS:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

.field public static final blacklist EXTRA_PARAM_KEY_PEER_DISCOVERY_FREQ:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_DISCOVERY_FREQ"

.field public static final blacklist EXTRA_PARAM_KEY_PIN_OR_PASSWORD:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_PIN_OR_PASSWORD"

.field public static final blacklist EXTRA_PARAM_KEY_SERVICE_INFO:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_SERVICE_INFO"

.field public static final blacklist EXTRA_PARAM_KEY_USD_BASED_LOCAL_SERVICE_ADVERTISEMENT_CONFIG:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_USD_BASED_LOCAL_SERVICE_ADVERTISEMENT_CONFIG"

.field public static final blacklist EXTRA_PARAM_KEY_USD_BASED_SERVICE_DISCOVERY_CONFIG:Ljava/lang/String; = "android.net.wifi.p2p.EXTRA_PARAM_KEY_USD_BASED_SERVICE_DISCOVERY_CONFIG"

.field public static final whitelist EXTRA_REQUEST_CONFIG:Ljava/lang/String; = "android.net.wifi.p2p.extra.REQUEST_CONFIG"

.field public static final whitelist EXTRA_REQUEST_RESPONSE:Ljava/lang/String; = "android.net.wifi.p2p.extra.REQUEST_RESPONSE"

.field public static final whitelist EXTRA_WIFI_P2P_DEVICE:Ljava/lang/String; = "wifiP2pDevice"

.field public static final whitelist EXTRA_WIFI_P2P_GROUP:Ljava/lang/String; = "p2pGroupInfo"

.field public static final whitelist EXTRA_WIFI_P2P_INFO:Ljava/lang/String; = "wifiP2pInfo"

.field public static final whitelist EXTRA_WIFI_STATE:Ljava/lang/String; = "wifi_p2p_state"

.field public static final blacklist FACTORY_RESET:I = 0x22052

.field public static final blacklist FACTORY_RESET_FAILED:I = 0x22053

.field public static final blacklist FACTORY_RESET_SUCCEEDED:I = 0x22054

.field public static final blacklist FEATURE_FLEXIBLE_DISCOVERY:J = 0x2L

.field public static final blacklist FEATURE_GROUP_CLIENT_REMOVAL:J = 0x4L

.field public static final blacklist FEATURE_GROUP_OWNER_IPV6_LINK_LOCAL_ADDRESS_PROVIDED:J = 0x8L

.field public static final blacklist FEATURE_PCC_MODE_ALLOW_LEGACY_AND_R2_CONNECTION:J = 0x20L

.field public static final blacklist FEATURE_SET_VENDOR_ELEMENTS:J = 0x1L

.field public static final blacklist FEATURE_WIFI_DIRECT_R2:J = 0x10L

.field public static final blacklist GET_DIR_INFO:I = 0x22077

.field public static final blacklist GET_DIR_INFO_FAILED:I = 0x22078

.field public static final greylist-max-o GET_HANDOVER_REQUEST:I = 0x2204b

.field public static final greylist-max-o GET_HANDOVER_SELECT:I = 0x2204c

.field public static final blacklist GET_LISTEN_STATE:I = 0x22074

.field public static final blacklist GET_LISTEN_STATE_FAILED:I = 0x22075

.field public static final whitelist GROUP_CREATION_FAILURE_REASON_CONNECTION_CANCELLED:I = 0x0

.field public static final whitelist GROUP_CREATION_FAILURE_REASON_GROUP_REMOVED:I = 0x4

.field public static final whitelist GROUP_CREATION_FAILURE_REASON_INVITATION_FAILED:I = 0x5

.field public static final whitelist GROUP_CREATION_FAILURE_REASON_PROVISION_DISCOVERY_FAILED:I = 0x3

.field public static final whitelist GROUP_CREATION_FAILURE_REASON_TIMED_OUT:I = 0x1

.field public static final whitelist GROUP_CREATION_FAILURE_REASON_USER_REJECTED:I = 0x2

.field public static final greylist-max-o INITIATOR_REPORT_NFC_HANDOVER:I = 0x2204e

.field public static final whitelist MIRACAST_DISABLED:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist MIRACAST_SINK:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist MIRACAST_SOURCE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist NO_PERMISSION:I = 0x4

.field public static final whitelist NO_SERVICE_REQUESTS:I = 0x3

.field public static final whitelist P2P_UNSUPPORTED:I = 0x1

.field public static final greylist-max-o PING:I = 0x22031

.field public static final blacklist REMOVE_CLIENT:I = 0x22063

.field public static final blacklist REMOVE_CLIENT_FAILED:I = 0x22064

.field public static final blacklist REMOVE_CLIENT_SUCCEEDED:I = 0x22065

.field public static final blacklist REMOVE_EXTERNAL_APPROVER:I = 0x2206b

.field public static final blacklist REMOVE_EXTERNAL_APPROVER_FAILED:I = 0x2206c

.field public static final blacklist REMOVE_EXTERNAL_APPROVER_SUCCEEDED:I = 0x2206d

.field public static final greylist-max-o REMOVE_GROUP:I = 0x22010

.field public static final greylist-max-o REMOVE_GROUP_FAILED:I = 0x22011

.field public static final greylist-max-o REMOVE_GROUP_SUCCEEDED:I = 0x22012

.field public static final greylist-max-o REMOVE_LOCAL_SERVICE:I = 0x2201f

.field public static final greylist-max-o REMOVE_LOCAL_SERVICE_FAILED:I = 0x22020

.field public static final greylist-max-o REMOVE_LOCAL_SERVICE_SUCCEEDED:I = 0x22021

.field public static final greylist-max-o REMOVE_SERVICE_REQUEST:I = 0x22028

.field public static final greylist-max-o REMOVE_SERVICE_REQUEST_FAILED:I = 0x22029

.field public static final greylist-max-o REMOVE_SERVICE_REQUEST_SUCCEEDED:I = 0x2202a

.field public static final greylist-max-o REPORT_NFC_HANDOVER_FAILED:I = 0x22051

.field public static final greylist-max-o REPORT_NFC_HANDOVER_SUCCEEDED:I = 0x22050

.field public static final greylist-max-o REQUEST_CONNECTION_INFO:I = 0x22015

.field public static final blacklist REQUEST_DEVICE_INFO:I = 0x22061

.field public static final blacklist REQUEST_DISCOVERY_STATE:I = 0x2205c

.field public static final greylist-max-o REQUEST_GROUP_INFO:I = 0x22017

.field public static final blacklist REQUEST_NETWORK_INFO:I = 0x2205e

.field public static final blacklist REQUEST_ONGOING_PEER_CONFIG:I = 0x22055

.field public static final blacklist REQUEST_P2P_STATE:I = 0x2205a

.field public static final greylist-max-o REQUEST_PEERS:I = 0x22013

.field public static final greylist-max-o REQUEST_PERSISTENT_GROUP_INFO:I = 0x22039

.field public static final greylist-max-o RESPONDER_REPORT_NFC_HANDOVER:I = 0x2204f

.field public static final greylist-max-o RESPONSE_CONNECTION_INFO:I = 0x22016

.field public static final blacklist RESPONSE_DEVICE_INFO:I = 0x22062

.field public static final blacklist RESPONSE_DISCOVERY_STATE:I = 0x2205d

.field public static final blacklist RESPONSE_GET_DIR_INFO:I = 0x22079

.field public static final greylist-max-o RESPONSE_GET_HANDOVER_MESSAGE:I = 0x2204d

.field public static final blacklist RESPONSE_GET_LISTEN_STATE:I = 0x22076

.field public static final greylist-max-o RESPONSE_GROUP_INFO:I = 0x22018

.field public static final blacklist RESPONSE_NETWORK_INFO:I = 0x2205f

.field public static final blacklist RESPONSE_ONGOING_PEER_CONFIG:I = 0x22056

.field public static final blacklist RESPONSE_P2P_STATE:I = 0x2205b

.field public static final greylist-max-o RESPONSE_PEERS:I = 0x22014

.field public static final greylist-max-o RESPONSE_PERSISTENT_GROUP_INFO:I = 0x2203a

.field public static final greylist-max-o RESPONSE_SERVICE:I = 0x22032

.field public static final blacklist RESPONSE_VALIDATE_DIR_INFO:I = 0x2207c

.field public static final greylist-max-o SET_CHANNEL:I = 0x22047

.field public static final greylist-max-o SET_CHANNEL_FAILED:I = 0x22048

.field public static final greylist-max-o SET_CHANNEL_SUCCEEDED:I = 0x22049

.field public static final blacklist SET_CONNECTION_REQUEST_RESULT:I = 0x2206e

.field public static final blacklist SET_CONNECTION_REQUEST_RESULT_FAILED:I = 0x2206f

.field public static final blacklist SET_CONNECTION_REQUEST_RESULT_SUCCEEDED:I = 0x22070

.field public static final greylist-max-o SET_DEVICE_NAME:I = 0x22033

.field public static final greylist-max-o SET_DEVICE_NAME_FAILED:I = 0x22034

.field public static final greylist-max-o SET_DEVICE_NAME_SUCCEEDED:I = 0x22035

.field public static final blacklist SET_ONGOING_PEER_CONFIG:I = 0x22057

.field public static final blacklist SET_ONGOING_PEER_CONFIG_FAILED:I = 0x22058

.field public static final blacklist SET_ONGOING_PEER_CONFIG_SUCCEEDED:I = 0x22059

.field public static final blacklist SET_VENDOR_ELEMENTS:I = 0x22071

.field public static final blacklist SET_VENDOR_ELEMENTS_FAILED:I = 0x22072

.field public static final blacklist SET_VENDOR_ELEMENTS_SUCCEEDED:I = 0x22073

.field public static final greylist-max-o SET_WFD_INFO:I = 0x2203b

.field public static final greylist-max-o SET_WFD_INFO_FAILED:I = 0x2203c

.field public static final greylist-max-o SET_WFD_INFO_SUCCEEDED:I = 0x2203d

.field public static final greylist-max-o START_LISTEN:I = 0x22041

.field public static final greylist-max-o START_LISTEN_FAILED:I = 0x22042

.field public static final greylist-max-o START_LISTEN_SUCCEEDED:I = 0x22043

.field public static final greylist-max-o START_WPS:I = 0x2203e

.field public static final greylist-max-o START_WPS_FAILED:I = 0x2203f

.field public static final greylist-max-o START_WPS_SUCCEEDED:I = 0x22040

.field public static final greylist-max-o STOP_DISCOVERY:I = 0x22004

.field public static final greylist-max-o STOP_DISCOVERY_FAILED:I = 0x22005

.field public static final greylist-max-o STOP_DISCOVERY_SUCCEEDED:I = 0x22006

.field public static final greylist-max-o STOP_LISTEN:I = 0x22044

.field public static final greylist-max-o STOP_LISTEN_FAILED:I = 0x22045

.field public static final greylist-max-o STOP_LISTEN_SUCCEEDED:I = 0x22046

.field private static final greylist-max-o TAG:Ljava/lang/String; = "WifiP2pManager"

.field public static final blacklist UPDATE_CHANNEL_INFO:I = 0x22060

.field public static final blacklist VALIDATE_DIR_INFO:I = 0x2207a

.field public static final blacklist VALIDATE_DIR_INFO_FAILED:I = 0x2207b

.field public static final whitelist WIFI_P2P_CONNECTION_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

.field public static final whitelist WIFI_P2P_DISCOVERY_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.p2p.DISCOVERY_STATE_CHANGE"

.field public static final whitelist WIFI_P2P_DISCOVERY_STARTED:I = 0x2

.field public static final whitelist WIFI_P2P_DISCOVERY_STOPPED:I = 0x1

.field public static final blacklist WIFI_P2P_EXT_LISTEN_WITH_PARAMS:I = 0x1

.field public static final whitelist WIFI_P2P_LISTEN_STARTED:I = 0x2

.field public static final whitelist WIFI_P2P_LISTEN_STOPPED:I = 0x1

.field public static final whitelist WIFI_P2P_PEERS_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.p2p.PEERS_CHANGED"

.field public static final blacklist WIFI_P2P_SCAN_FREQ_UNSPECIFIED:I = 0x0

.field public static final whitelist WIFI_P2P_SCAN_FULL:I = 0x0

.field public static final whitelist WIFI_P2P_SCAN_SINGLE_FREQ:I = 0x2

.field public static final whitelist WIFI_P2P_SCAN_SOCIAL:I = 0x1

.field public static final blacklist WIFI_P2P_SCAN_WITH_CONFIG_PARAMS:I = 0x3

.field public static final whitelist WIFI_P2P_STATE_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.p2p.STATE_CHANGED"

.field public static final whitelist WIFI_P2P_STATE_DISABLED:I = 0x1

.field public static final whitelist WIFI_P2P_STATE_ENABLED:I = 0x2

.field public static final whitelist WIFI_P2P_THIS_DEVICE_CHANGED_ACTION:Ljava/lang/String; = "android.net.wifi.p2p.THIS_DEVICE_CHANGED"

.field public static final blacklist WIFI_P2P_USD_BASED_ADD_LOCAL_SERVICE:I = 0x1

.field public static final blacklist WIFI_P2P_USD_BASED_SERVICE_DISCOVERY:I = 0x1

.field private static final blacklist WIFI_P2P_VENDOR_ELEMENTS_MAXIMUM_LENGTH:I = 0x200

.field private static final blacklist sWifiP2pListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/p2p/IWifiP2pListener;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mContext:Landroid/content/Context;

.field greylist-max-o mService:Landroid/net/wifi/p2p/IWifiP2pManager;


# direct methods
.method static bridge synthetic blacklist -$$Nest$smreasonCodeToException(I)Ljava/lang/Exception;
    .registers 1

    invoke-static {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->reasonCodeToException(I)Ljava/lang/Exception;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 962
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor greylist-max-p <init>(Landroid/net/wifi/p2p/IWifiP2pManager;)V
    .registers 2
    .param p1, "service"    # Landroid/net/wifi/p2p/IWifiP2pManager;

    .line 972
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 973
    iput-object p1, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    .line 974
    return-void
.end method

.method private static greylist-max-o checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V
    .registers 3
    .param p0, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 2160
    if-eqz p0, :cond_3

    .line 2161
    return-void

    .line 2160
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Channel needs to be initialized"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o checkP2pConfig(Landroid/net/wifi/p2p/WifiP2pConfig;)V
    .registers 4
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 2172
    if-eqz p1, :cond_13

    .line 2173
    iget-object v0, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 2176
    return-void

    .line 2174
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "deviceAddress cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2172
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "config cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static greylist-max-o checkServiceInfo(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)V
    .registers 3
    .param p0, "info"    # Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;

    .line 2164
    if-eqz p0, :cond_3

    .line 2165
    return-void

    .line 2164
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "service info is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static greylist-max-o checkServiceRequest(Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;)V
    .registers 3
    .param p0, "req"    # Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;

    .line 2168
    if-eqz p0, :cond_3

    .line 2169
    return-void

    .line 2168
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "service request is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist getMessenger(Landroid/os/Binder;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Messenger;
    .registers 6
    .param p1, "binder"    # Landroid/os/Binder;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 3452
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/p2p/IWifiP2pManager;->getMessenger(Landroid/os/IBinder;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Messenger;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 3453
    :catch_7
    move-exception v0

    .line 3454
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static whitelist getP2pMaxAllowedVendorElementsLengthBytes()I
    .registers 1

    .line 4020
    const/16 v0, 0x200

    return v0
.end method

.method private blacklist getSupportedFeatures()J
    .registers 3

    .line 3475
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    invoke-interface {v0}, Landroid/net/wifi/p2p/IWifiP2pManager;->getSupportedFeatures()J

    move-result-wide v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-wide v0

    .line 3476
    :catch_7
    move-exception v0

    .line 3477
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private blacklist initializeChannel(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;Landroid/os/Messenger;Landroid/os/Binder;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .registers 14
    .param p1, "srcContext"    # Landroid/content/Context;
    .param p2, "srcLooper"    # Landroid/os/Looper;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    .param p4, "messenger"    # Landroid/os/Messenger;
    .param p5, "binder"    # Landroid/os/Binder;

    .line 2264
    const/4 v0, 0x0

    if-nez p4, :cond_4

    return-object v0

    .line 2266
    :cond_4
    new-instance v1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-object v6, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p5

    .end local p1    # "srcContext":Landroid/content/Context;
    .end local p2    # "srcLooper":Landroid/os/Looper;
    .end local p3    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    .end local p5    # "binder":Landroid/os/Binder;
    .local v2, "srcContext":Landroid/content/Context;
    .local v3, "srcLooper":Landroid/os/Looper;
    .local v4, "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    .local v5, "binder":Landroid/os/Binder;
    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;Landroid/os/Binder;Landroid/net/wifi/p2p/WifiP2pManager;)V

    .line 2267
    .end local v2    # "srcContext":Landroid/content/Context;
    .end local v3    # "srcLooper":Landroid/os/Looper;
    .end local v4    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    .end local v5    # "binder":Landroid/os/Binder;
    .local v1, "c":Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .restart local p1    # "srcContext":Landroid/content/Context;
    .restart local p2    # "srcLooper":Landroid/os/Looper;
    .restart local p3    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    .restart local p5    # "binder":Landroid/os/Binder;
    invoke-static {v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v2

    invoke-static {v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmHandler(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;

    move-result-object v3

    invoke-virtual {v2, p1, v3, p4}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->connectSync(Landroid/content/Context;Landroid/os/Handler;Landroid/os/Messenger;)I

    move-result v2

    if-nez v2, :cond_53

    .line 2269
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 2270
    .local v6, "bundle":Landroid/os/Bundle;
    iget-object v2, v1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.net.wifi.p2p.CALLING_PACKAGE"

    invoke-virtual {v6, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2271
    iget-object v2, v1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.net.wifi.p2p.CALLING_FEATURE_ID"

    invoke-virtual {v6, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2272
    const-string v2, "android.net.wifi.p2p.CALLING_BINDER"

    invoke-virtual {v6, v2, p5}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 2273
    invoke-static {v1, v0}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v5

    iget-object v7, v1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    const v3, 0x22060

    const/4 v4, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v0

    .line 2275
    .local v0, "msg":Landroid/os/Message;
    invoke-static {v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2276
    return-object v1

    .line 2278
    .end local v0    # "msg":Landroid/os/Message;
    .end local v6    # "bundle":Landroid/os/Bundle;
    :cond_53
    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->close()V

    .line 2279
    return-object v0
.end method

.method private blacklist isFeatureSupported(J)Z
    .registers 5
    .param p1, "feature"    # J

    .line 3482
    invoke-direct {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->getSupportedFeatures()J

    move-result-wide v0

    and-long/2addr v0, p1

    cmp-long v0, v0, p1

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method private blacklist maybeGetAttributionSource(Landroid/content/Context;)Ljava/lang/Object;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 2253
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 2255
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/Context;->createDeviceContext(I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    return-object v0

    .line 2256
    :cond_10
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2257
    invoke-virtual {p1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    return-object v0

    .line 2259
    :cond_1b
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;
    .registers 5
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 2228
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2229
    .local v0, "b":Landroid/os/Bundle;
    const-string v1, "android.net.wifi.p2p.CALLING_BINDER"

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->getBinder()Landroid/os/Binder;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 2230
    return-object v0
.end method

.method private blacklist prepareExtrasBundleWithAttributionSource(Landroid/content/Context;)Landroid/os/Bundle;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 2240
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2241
    .local v0, "bundle":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    const-string v2, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    if-eqz v1, :cond_1b

    .line 2243
    nop

    .line 2244
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/content/Context;->createDeviceContext(I)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 2243
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto :goto_29

    .line 2245
    :cond_1b
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 2246
    nop

    .line 2247
    invoke-virtual {p1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 2246
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2249
    :cond_29
    :goto_29
    return-object v0
.end method

.method private blacklist prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;
    .registers 9
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "extras"    # Landroid/os/Bundle;
    .param p5, "context"    # Landroid/content/Context;

    .line 2218
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 2219
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->what:I

    .line 2220
    iput p2, v0, Landroid/os/Message;->arg1:I

    .line 2221
    iput p3, v0, Landroid/os/Message;->arg2:I

    .line 2222
    invoke-direct {p0, p5}, Landroid/net/wifi/p2p/WifiP2pManager;->maybeGetAttributionSource(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2223
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_BUNDLE"

    invoke-virtual {v1, v2, p4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2224
    return-object v0
.end method

.method private static blacklist reasonCodeToException(I)Ljava/lang/Exception;
    .registers 3
    .param p0, "reason"    # I

    .line 4024
    if-nez p0, :cond_a

    .line 4025
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 4026
    :cond_a
    const/4 v0, 0x2

    if-ne p0, v0, :cond_15

    .line 4027
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Framework is busy"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 4028
    :cond_15
    invoke-static {}, Lcom/android/wifi/x/com/android/wifi/flags/Flags;->wifiDirectR2()Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x4

    if-ne p0, v0, :cond_26

    .line 4029
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Application doesn\'t have required permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 4031
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    return-object v0
.end method


# virtual methods
.method public whitelist addExternalApprover(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/MacAddress;Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;)V
    .registers 11
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "deviceAddress"    # Landroid/net/MacAddress;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;

    .line 3852
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3853
    if-eqz p3, :cond_2f

    .line 3854
    if-eqz p2, :cond_27

    .line 3858
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3859
    .local v4, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

    invoke-virtual {v4, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3860
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3861
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3860
    const v1, 0x22066

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3862
    return-void

    .line 3855
    .end local v4    # "extras":Landroid/os/Bundle;
    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "deviceAddress cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3853
    :cond_2f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This listener cannot be null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 12
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "servInfo"    # Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2808
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2809
    invoke-static {p2}, Landroid/net/wifi/p2p/WifiP2pManager;->checkServiceInfo(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)V

    .line 2810
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2811
    invoke-virtual {p2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object v0

    if-nez v0, :cond_13

    goto :goto_1b

    .line 2812
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Application must call WifiP2pManager#startUsdBasedLocalServiceAdvertisement for USD config"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2816
    :cond_1b
    :goto_1b
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v6

    .line 2817
    .local v6, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_SERVICE_INFO"

    invoke-virtual {v6, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2818
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 2819
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v5

    iget-object v7, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2818
    const v3, 0x2201c

    const/4 v4, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2820
    return-void
.end method

.method public whitelist addServiceRequest(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 8
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "req"    # Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3097
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3098
    invoke-static {p2}, Landroid/net/wifi/p2p/WifiP2pManager;->checkServiceRequest(Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;)V

    .line 3099
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 3100
    invoke-virtual {p2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;->getWifiP2pUsdBasedServiceConfig()Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isWiFiDirectR2Supported()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1f

    .line 3101
    :cond_19
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 3104
    :cond_1f
    :goto_1f
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3105
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 3104
    const v2, 0x22025

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3106
    return-void
.end method

.method public whitelist cancelConnect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2539
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2540
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2200a

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 2541
    return-void
.end method

.method public whitelist clearLocalServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2915
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2916
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x22022

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 2917
    return-void
.end method

.method public whitelist clearServiceRequests(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3140
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3141
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3142
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 3141
    const v2, 0x2202b

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3143
    return-void
.end method

.method public whitelist connect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 11
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "config"    # Landroid/net/wifi/p2p/WifiP2pConfig;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2519
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2520
    invoke-direct {p0, p2}, Landroid/net/wifi/p2p/WifiP2pManager;->checkP2pConfig(Landroid/net/wifi/p2p/WifiP2pConfig;)V

    .line 2521
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 2522
    .local v4, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CONFIG"

    invoke-virtual {v4, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2523
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    const v1, 0x22007

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2525
    return-void
.end method

.method public whitelist createGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 11
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "config"    # Landroid/net/wifi/p2p/WifiP2pConfig;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2623
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2624
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 2625
    .local v4, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CONFIG"

    invoke-virtual {v4, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2626
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 2627
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2626
    const v1, 0x2200d

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2628
    return-void
.end method

.method public whitelist createGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2576
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2577
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 2578
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 2579
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2578
    const v1, 0x2200d

    const/4 v2, -0x2

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2581
    return-void
.end method

.method public whitelist deletePersistentGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;ILandroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "netId"    # I
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3315
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3316
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3317
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 3316
    const v2, 0x22036

    invoke-virtual {v0, v2, p2, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3318
    return-void
.end method

.method public whitelist discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2316
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2317
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 2318
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 2319
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2318
    const v1, 0x22001

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2320
    return-void
.end method

.method public whitelist discoverPeersOnSocialChannels(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2358
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isChannelConstrainedDiscoverySupported()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 2361
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2362
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 2363
    .local v5, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 2364
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2363
    const v2, 0x22001

    const/4 v3, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2365
    return-void

    .line 2359
    .end local v5    # "extras":Landroid/os/Bundle;
    :cond_24
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist discoverPeersOnSpecificFrequency(Landroid/net/wifi/p2p/WifiP2pManager$Channel;ILandroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 11
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "frequencyMhz"    # I
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2404
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isChannelConstrainedDiscoverySupported()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 2407
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2408
    if-lez p2, :cond_2b

    .line 2411
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 2412
    .local v5, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_DISCOVERY_FREQ"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2413
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 2414
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2413
    const v2, 0x22001

    const/4 v3, 0x2

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2415
    return-void

    .line 2409
    .end local v5    # "extras":Landroid/os/Bundle;
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This frequency must be a positive value."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2405
    :cond_33
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist discoverServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3001
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3002
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3003
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3004
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3003
    const v1, 0x2202e

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3005
    return-void
.end method

.method public whitelist discoverUsdBasedServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 11
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "config"    # Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3054
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 3057
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isWiFiDirectR2Supported()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 3060
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3061
    const-string v0, "Service discovery config cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3062
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 3063
    .local v5, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_USD_BASED_SERVICE_DISCOVERY_CONFIG"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3064
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3066
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3064
    const v2, 0x2202e

    const/4 v3, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3067
    return-void

    .line 3058
    .end local v5    # "extras":Landroid/os/Bundle;
    :cond_34
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 3055
    :cond_3a
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist factoryReset(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3628
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3629
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x22052

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3630
    return-void
.end method

.method public whitelist getListenState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 11
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/p2p/WifiP2pManager$Channel;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 3739
    .local p3, "resultsCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    const-string v0, "channel cannot be null and needs to be initialized)"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3740
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3741
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3742
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 3743
    .local v5, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    new-instance v1, Landroid/net/wifi/p2p/WifiP2pManager$1;

    invoke-direct {v1, p0, p2, p3}, Landroid/net/wifi/p2p/WifiP2pManager$1;-><init>(Landroid/net/wifi/p2p/WifiP2pManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 3744
    invoke-static {p1, v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3743
    const v2, 0x22074

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3753
    return-void
.end method

.method public greylist-max-o getNfcHandoverRequest(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$HandoverMessageListener;)V
    .registers 7
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$HandoverMessageListener;

    .line 3578
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3579
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2204b

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3580
    return-void
.end method

.method public greylist-max-o getNfcHandoverSelect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$HandoverMessageListener;)V
    .registers 7
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$HandoverMessageListener;

    .line 3588
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3589
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2204c

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3590
    return-void
.end method

.method public greylist-max-o getP2pStateMachineMessenger()Landroid/os/Messenger;
    .registers 3

    .line 3467
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    invoke-interface {v0}, Landroid/net/wifi/p2p/IWifiP2pManager;->getP2pStateMachineMessenger()Landroid/os/Messenger;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 3468
    :catch_7
    move-exception v0

    .line 3469
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .registers 12
    .param p1, "srcContext"    # Landroid/content/Context;
    .param p2, "srcLooper"    # Landroid/os/Looper;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;

    .line 2188
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    move-object v6, v0

    .line 2189
    .local v6, "binder":Landroid/os/Binder;
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundleWithAttributionSource(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v7

    .line 2190
    .local v7, "extras":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 2192
    .local v1, "displayId":I
    :try_start_b
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 2193
    .local v0, "display":Landroid/view/Display;
    if-eqz v0, :cond_16

    .line 2194
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v2
    :try_end_15
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_b .. :try_end_15} :catch_18

    move v1, v2

    .line 2199
    .end local v0    # "display":Landroid/view/Display;
    :cond_16
    move v0, v1

    goto :goto_1a

    .line 2196
    :catch_18
    move-exception v0

    move v0, v1

    .line 2200
    .end local v1    # "displayId":I
    .local v0, "displayId":I
    :goto_1a
    const-string v1, "android.net.wifi.p2p.EXTRA_PARAM_KEY_DISPLAY_ID"

    invoke-virtual {v7, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2201
    nop

    .line 2202
    invoke-virtual {p1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v6, v1, v7}, Landroid/net/wifi/p2p/WifiP2pManager;->getMessenger(Landroid/os/Binder;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Messenger;

    move-result-object v5

    .line 2201
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    .end local p1    # "srcContext":Landroid/content/Context;
    .end local p2    # "srcLooper":Landroid/os/Looper;
    .end local p3    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    .local v2, "srcContext":Landroid/content/Context;
    .local v3, "srcLooper":Landroid/os/Looper;
    .local v4, "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->initializeChannel(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;Landroid/os/Messenger;Landroid/os/Binder;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p1

    .line 2203
    .local p1, "channel":Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    iput-object v2, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mContext:Landroid/content/Context;

    .line 2204
    return-object p1
.end method

.method public greylist-max-o initializeInternal(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .registers 10
    .param p1, "srcContext"    # Landroid/content/Context;
    .param p2, "srcLooper"    # Landroid/os/Looper;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;

    .line 2213
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->getP2pStateMachineMessenger()Landroid/os/Messenger;

    move-result-object v4

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p1    # "srcContext":Landroid/content/Context;
    .end local p2    # "srcLooper":Landroid/os/Looper;
    .end local p3    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    .local v1, "srcContext":Landroid/content/Context;
    .local v2, "srcLooper":Landroid/os/Looper;
    .local v3, "listener":Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;
    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->initializeChannel(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;Landroid/os/Messenger;Landroid/os/Binder;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p1

    return-object p1
.end method

.method public greylist-max-o initiatorReportNfcHandover(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 9
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "handoverSelect"    # Ljava/lang/String;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3597
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3598
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 3599
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "android.net.wifi.p2p.EXTRA_HANDOVER_MESSAGE"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3600
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v1

    .line 3601
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    .line 3600
    const v3, 0x2204e

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v2, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3602
    return-void
.end method

.method public whitelist isChannelConstrainedDiscoverySupported()Z
    .registers 3

    .line 3510
    const-wide/16 v0, 0x2

    invoke-direct {p0, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->isFeatureSupported(J)Z

    move-result v0

    return v0
.end method

.method public whitelist isGroupClientRemovalSupported()Z
    .registers 3

    .line 3522
    const-wide/16 v0, 0x4

    invoke-direct {p0, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->isFeatureSupported(J)Z

    move-result v0

    return v0
.end method

.method public whitelist isGroupOwnerIPv6LinkLocalAddressProvided()Z
    .registers 3

    .line 3543
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 3544
    const-wide/16 v0, 0x8

    invoke-direct {p0, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->isFeatureSupported(J)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 3543
    :goto_11
    return v0
.end method

.method public whitelist isPccModeSupported()Z
    .registers 3

    .line 3570
    const-wide/16 v0, 0x20

    invoke-direct {p0, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->isFeatureSupported(J)Z

    move-result v0

    return v0
.end method

.method public whitelist isSetVendorElementsSupported()Z
    .registers 3

    .line 3495
    const-wide/16 v0, 0x1

    invoke-direct {p0, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->isFeatureSupported(J)Z

    move-result v0

    return v0
.end method

.method public whitelist isWiFiDirectR2Supported()Z
    .registers 3

    .line 3557
    const-wide/16 v0, 0x10

    invoke-direct {p0, v0, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->isFeatureSupported(J)Z

    move-result v0

    return v0
.end method

.method public whitelist registerWifiP2pListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;)V
    .registers 9
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;

    .line 1721
    const-string v0, "WifiP2pManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerWifiP2pListener: listener="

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

    .line 1722
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 1723
    .local v0, "listenerIdentifier":I
    sget-object v1, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 1725
    :try_start_29
    new-instance v2, Landroid/net/wifi/p2p/WifiP2pManager$OnWifiP2pListenerProxy;

    invoke-direct {v2, p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$OnWifiP2pListenerProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;)V

    .line 1727
    .local v2, "listenerProxy":Landroid/net/wifi/p2p/IWifiP2pListener$Stub;
    sget-object v3, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1728
    iget-object v3, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mContext:Landroid/content/Context;

    invoke-direct {p0, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundleWithAttributionSource(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v3

    .line 1729
    .local v3, "extras":Landroid/os/Bundle;
    iget-object v4, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    iget-object v5, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v2, v5, v3}, Landroid/net/wifi/p2p/IWifiP2pManager;->registerWifiP2pListener(Landroid/net/wifi/p2p/IWifiP2pListener;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_44
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_44} :catch_49
    .catchall {:try_start_29 .. :try_end_44} :catchall_47

    .line 1734
    .end local v2    # "listenerProxy":Landroid/net/wifi/p2p/IWifiP2pListener$Stub;
    .end local v3    # "extras":Landroid/os/Bundle;
    nop

    .line 1735
    :try_start_45
    monitor-exit v1

    .line 1736
    return-void

    .line 1735
    :catchall_47
    move-exception v2

    goto :goto_54

    .line 1731
    :catch_49
    move-exception v2

    .line 1732
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 1733
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/p2p/WifiP2pManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;
    throw v3

    .line 1735
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/p2p/WifiP2pManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;
    :goto_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_45 .. :try_end_55} :catchall_47

    throw v2
.end method

.method public whitelist removeClient(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/MacAddress;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 8
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "peerAddress"    # Landroid/net/MacAddress;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3280
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isGroupClientRemovalSupported()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 3283
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3284
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3285
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 3284
    const v2, 0x22063

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3286
    return-void

    .line 3281
    :cond_19
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist removeExternalApprover(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/MacAddress;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 11
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "deviceAddress"    # Landroid/net/MacAddress;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3879
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3880
    if-eqz p2, :cond_25

    .line 3884
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3885
    .local v4, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

    invoke-virtual {v4, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3886
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3887
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3886
    const v1, 0x2206b

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3888
    return-void

    .line 3881
    .end local v4    # "extras":Landroid/os/Bundle;
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "deviceAddress cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2642
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2643
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x22010

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 2644
    return-void
.end method

.method public whitelist removeLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 8
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "servInfo"    # Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2897
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2898
    invoke-static {p2}, Landroid/net/wifi/p2p/WifiP2pManager;->checkServiceInfo(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)V

    .line 2899
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 2900
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 2899
    const v2, 0x2201f

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 2901
    return-void
.end method

.method public whitelist removeServiceRequest(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 8
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "req"    # Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3122
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3123
    invoke-static {p2}, Landroid/net/wifi/p2p/WifiP2pManager;->checkServiceRequest(Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;)V

    .line 3124
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3125
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 3124
    const v2, 0x22028

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3126
    return-void
.end method

.method public whitelist requestConnectionInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;

    .line 3178
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3179
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3180
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 3179
    const v2, 0x22015

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3181
    return-void
.end method

.method public whitelist requestDeviceInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;)V
    .registers 10
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;

    .line 3813
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3814
    if-eqz p2, :cond_20

    .line 3816
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3817
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3818
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3817
    const v1, 0x22061

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3819
    return-void

    .line 3814
    .end local v4    # "extras":Landroid/os/Bundle;
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This listener cannot be null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist requestDirInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 11
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/p2p/WifiP2pManager$Channel;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/net/wifi/p2p/WifiP2pDirInfo;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 4086
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/net/wifi/p2p/WifiP2pDirInfo;Ljava/lang/Exception;>;"
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 4089
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isWiFiDirectR2Supported()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 4092
    const-string v0, "channel cannot be null and needs to be initialized)"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4093
    const-string v0, "executor cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4094
    const-string v0, "callback cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4095
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 4096
    .local v5, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    new-instance v1, Landroid/net/wifi/p2p/WifiP2pManager$2;

    invoke-direct {v1, p0, p2, p3}, Landroid/net/wifi/p2p/WifiP2pManager$2;-><init>(Landroid/net/wifi/p2p/WifiP2pManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 4097
    invoke-static {p1, v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 4096
    const v2, 0x22077

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 4114
    return-void

    .line 4090
    .end local v5    # "extras":Landroid/os/Bundle;
    :cond_3b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 4087
    :cond_41
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist requestDiscoveryState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;)V
    .registers 7
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;

    .line 3703
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3704
    if-eqz p2, :cond_15

    .line 3705
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2205c

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3706
    return-void

    .line 3704
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This listener cannot be null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist requestGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;

    .line 3203
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3204
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3205
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3206
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3205
    const v1, 0x22017

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3207
    return-void
.end method

.method public whitelist requestNetworkInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;)V
    .registers 7
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;

    .line 3772
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3773
    if-eqz p2, :cond_15

    .line 3774
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2205e

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3775
    return-void

    .line 3773
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This listener cannot be null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist requestOngoingPeerConfig(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$OngoingPeerInfoListener;)V
    .registers 7
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$OngoingPeerInfoListener;

    .line 3643
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3644
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3645
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    .line 3644
    const v3, 0x22055

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3646
    return-void
.end method

.method public whitelist requestP2pState(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$P2pStateListener;)V
    .registers 7
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$P2pStateListener;

    .line 3682
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3683
    if-eqz p2, :cond_15

    .line 3684
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2205a

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 3685
    return-void

    .line 3683
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This listener cannot be null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist requestPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;

    .line 3165
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3166
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3167
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3168
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3167
    const v1, 0x22013

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3169
    return-void
.end method

.method public whitelist requestPersistentGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$PersistentGroupInfoListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$PersistentGroupInfoListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3347
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3348
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3349
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3350
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3349
    const v1, 0x22039

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3351
    return-void
.end method

.method public greylist-max-o responderReportNfcHandover(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 9
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "handoverRequest"    # Ljava/lang/String;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3610
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3611
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 3612
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "android.net.wifi.p2p.EXTRA_HANDOVER_MESSAGE"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3613
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v1

    .line 3614
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    .line 3613
    const v3, 0x2204f

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v2, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3615
    return-void
.end method

.method public whitelist setConnectionRequestResult(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/MacAddress;ILandroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 12
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "deviceAddress"    # Landroid/net/MacAddress;
    .param p3, "result"    # I
    .param p4, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3906
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3907
    if-eqz p2, :cond_25

    .line 3911
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 3912
    .local v4, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

    invoke-virtual {v4, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3913
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 3914
    invoke-static {p1, p4}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3913
    const v1, 0x2206e

    move-object v0, p0

    move v2, p3

    .end local p3    # "result":I
    .local v2, "result":I
    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object p3

    invoke-virtual {v6, p3}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3915
    return-void

    .line 3908
    .end local v2    # "result":I
    .end local v4    # "extras":Landroid/os/Bundle;
    .restart local p3    # "result":I
    :cond_25
    move v2, p3

    .end local p3    # "result":I
    .restart local v2    # "result":I
    new-instance p3, Ljava/lang/IllegalArgumentException;

    const-string v0, "deviceAddress cannot be empty"

    invoke-direct {p3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public whitelist setConnectionRequestResult(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/MacAddress;ILjava/lang/String;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 14
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "deviceAddress"    # Landroid/net/MacAddress;
    .param p3, "result"    # I
    .param p4, "pinOrPassword"    # Ljava/lang/String;
    .param p5, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3936
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3937
    if-eqz p2, :cond_3b

    .line 3940
    if-nez p3, :cond_16

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_16

    .line 3941
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "PIN cannot be empty for accepting a request"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3944
    :cond_16
    :goto_16
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v6

    .line 3945
    .local v6, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

    invoke-virtual {v6, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3946
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PIN_OR_PASSWORD"

    invoke-virtual {v6, v0, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3947
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3948
    invoke-static {p1, p5}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v5

    iget-object v7, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 3947
    const v3, 0x2206e

    move-object v2, p0

    move v4, p3

    .end local p3    # "result":I
    .local v4, "result":I
    invoke-direct/range {v2 .. v7}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 3949
    return-void

    .line 3938
    .end local v4    # "result":I
    .end local v6    # "extras":Landroid/os/Bundle;
    .restart local p3    # "result":I
    :cond_3b
    move v4, p3

    .end local p3    # "result":I
    .restart local v4    # "result":I
    new-instance p3, Ljava/lang/IllegalArgumentException;

    const-string v0, "deviceAddress cannot be empty"

    invoke-direct {p3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public whitelist setDeviceName(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 9
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "devName"    # Ljava/lang/String;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3225
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3226
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 3227
    .local v0, "d":Landroid/net/wifi/p2p/WifiP2pDevice;
    iput-object p2, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 3228
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    const v4, 0x22033

    invoke-virtual {v1, v4, v2, v3, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3229
    return-void
.end method

.method public whitelist setDnsSdResponseListeners(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdServiceResponseListener;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;)V
    .registers 4
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "servListener"    # Landroid/net/wifi/p2p/WifiP2pManager$DnsSdServiceResponseListener;
    .param p3, "txtListener"    # Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;

    .line 2948
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2949
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fputmDnsSdServRspListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdServiceResponseListener;)V

    .line 2950
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fputmDnsSdTxtListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;)V

    .line 2951
    return-void
.end method

.method public whitelist setMiracastMode(I)V
    .registers 4
    .param p1, "mode"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3443
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/p2p/IWifiP2pManager;->setMiracastMode(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3446
    nop

    .line 3447
    return-void

    .line 3444
    :catch_7
    move-exception v0

    .line 3445
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setOngoingPeerConfig(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 8
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "config"    # Landroid/net/wifi/p2p/WifiP2pConfig;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3660
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3661
    invoke-direct {p0, p2}, Landroid/net/wifi/p2p/WifiP2pManager;->checkP2pConfig(Landroid/net/wifi/p2p/WifiP2pConfig;)V

    .line 3662
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 3663
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v1

    .line 3662
    const v2, 0x22057

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3664
    return-void
.end method

.method public whitelist setServiceResponseListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ServiceResponseListener;)V
    .registers 3
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ServiceResponseListener;

    .line 2932
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2933
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fputmServRspListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ServiceResponseListener;)V

    .line 2934
    return-void
.end method

.method public whitelist setUpnpServiceResponseListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$UpnpServiceResponseListener;)V
    .registers 3
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$UpnpServiceResponseListener;

    .line 2964
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2965
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fputmUpnpServRspListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$UpnpServiceResponseListener;)V

    .line 2966
    return-void
.end method

.method public whitelist setVendorElements(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/util/List;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 14
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/p2p/WifiP2pManager$Channel;",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult$InformationElement;",
            ">;",
            "Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;",
            ")V"
        }
    .end annotation

    .line 3982
    .local p2, "vendorElements":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult$InformationElement;>;"
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isSetVendorElementsSupported()Z

    move-result v0

    if-eqz v0, :cond_73

    .line 3985
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3986
    const/4 v0, 0x0

    .line 3987
    .local v0, "totalBytes":I
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult$InformationElement;

    .line 3988
    .local v2, "e":Landroid/net/wifi/ScanResult$InformationElement;
    iget v3, v2, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v4, 0xdd

    if-ne v3, v4, :cond_46

    .line 3993
    iget-object v3, v2, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    if-eqz v3, :cond_3e

    iget-object v3, v2, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v3, v3

    const/16 v4, 0xff

    if-gt v3, v4, :cond_3e

    .line 3998
    iget-object v3, v2, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v3, v3

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    .line 3999
    const/16 v3, 0x200

    if-gt v0, v3, :cond_36

    .line 4003
    .end local v2    # "e":Landroid/net/wifi/ScanResult$InformationElement;
    goto :goto_e

    .line 4000
    .restart local v2    # "e":Landroid/net/wifi/ScanResult$InformationElement;
    :cond_36
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v3, "received InformationElement whose total size is greater than 512."

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3994
    :cond_3e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v3, "received InformationElement whose payload size is 0 or greater than 255."

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3989
    :cond_46
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v3, "received InformationElement which is not a Vendor Specific IE (VSIE). VSIEs have an ID = 221."

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4004
    .end local v2    # "e":Landroid/net/wifi/ScanResult$InformationElement;
    :cond_4e
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v8

    .line 4005
    .local v8, "extras":Landroid/os/Bundle;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_INFORMATION_ELEMENT_LIST"

    invoke-virtual {v8, v2, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 4007
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v1

    .line 4008
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v7

    iget-object v9, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 4007
    const v5, 0x22071

    const/4 v6, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 4009
    return-void

    .line 3983
    .end local v0    # "totalBytes":I
    .end local v8    # "extras":Landroid/os/Bundle;
    :cond_73
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public greylist-max-r setWFDInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pWfdInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 8
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "wfdInfo"    # Landroid/net/wifi/p2p/WifiP2pWfdInfo;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3249
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 3251
    :try_start_3
    iget-object v0, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    invoke-interface {v0}, Landroid/net/wifi/p2p/IWifiP2pManager;->checkConfigureWifiDisplayPermission()V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_9

    .line 3254
    goto :goto_d

    .line 3252
    :catch_9
    move-exception v0

    .line 3253
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 3255
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_d
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2203b

    invoke-virtual {v0, v3, v1, v2, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 3256
    return-void
.end method

.method public whitelist setWfdInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pWfdInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 4
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "wfdInfo"    # Landroid/net/wifi/p2p/WifiP2pWfdInfo;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 3241
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/wifi/p2p/WifiP2pManager;->setWFDInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pWfdInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    .line 3242
    return-void
.end method

.method public whitelist setWifiP2pChannels(Landroid/net/wifi/p2p/WifiP2pManager$Channel;IILandroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listeningChannel"    # I
    .param p3, "operatingChannel"    # I
    .param p4, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2748
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2749
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2750
    .local v0, "p2pChannels":Landroid/os/Bundle;
    const-string v1, "lc"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2751
    const-string v1, "oc"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2752
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v1

    .line 2753
    invoke-static {p1, p4}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    .line 2752
    const v3, 0x22047

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v2, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 2754
    return-void
.end method

.method public whitelist startListening(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pExtListenParams;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 11
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "params"    # Landroid/net/wifi/p2p/WifiP2pExtListenParams;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2702
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2703
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 2704
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2705
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_EXT_LISTEN_PARAMS"

    invoke-virtual {v4, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2706
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 2707
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2706
    const v1, 0x22041

    const/4 v2, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2709
    return-void
.end method

.method public whitelist startListening(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 10
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2672
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2673
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v4

    .line 2674
    .local v4, "extras":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v6

    .line 2675
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v3

    iget-object v5, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2674
    const v1, 0x22041

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2676
    return-void
.end method

.method public whitelist startPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 11
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "config"    # Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2445
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isChannelConstrainedDiscoverySupported()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 2448
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2449
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2450
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 2451
    .local v5, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_DISCOVERY_CONFIG"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2452
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 2454
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2452
    const v2, 0x22001

    const/4 v3, 0x3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2455
    return-void

    .line 2446
    .end local v5    # "extras":Landroid/os/Bundle;
    :cond_2c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist startUsdBasedLocalServiceAdvertisement(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 12
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "servInfo"    # Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;
    .param p3, "config"    # Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;
    .param p4, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2866
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 2869
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isWiFiDirectR2Supported()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 2872
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2873
    const-string v0, "service info cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2874
    const-string v0, "Advertisement config cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2875
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 2876
    .local v5, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_SERVICE_INFO"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2877
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_USD_BASED_LOCAL_SERVICE_ADVERTISEMENT_CONFIG"

    invoke-virtual {v5, v0, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2878
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    .line 2880
    invoke-static {p1, p4}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 2878
    const v2, 0x2201c

    const/4 v3, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 2881
    return-void

    .line 2870
    .end local v5    # "extras":Landroid/os/Bundle;
    :cond_3e
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 2867
    :cond_44
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public greylist startWps(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/WpsInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 8
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "wps"    # Landroid/net/wifi/WpsInfo;
    .param p3, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2768
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2769
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p3}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x2203e

    invoke-virtual {v0, v3, v1, v2, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(IIILjava/lang/Object;)V

    .line 2770
    return-void
.end method

.method public whitelist stopListening(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2726
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2727
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x22044

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 2728
    return-void
.end method

.method public whitelist stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    .registers 7
    .param p1, "channel"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    .line 2474
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager;->checkChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)V

    .line 2475
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v2

    const v3, 0x22004

    invoke-virtual {v0, v3, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    .line 2476
    return-void
.end method

.method public whitelist unregisterWifiP2pListener(Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;)V
    .registers 7
    .param p1, "listener"    # Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;

    .line 1748
    const-string v0, "WifiP2pManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unregisterWifiP2pListener: listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 1750
    .local v0, "listenerIdentifier":I
    sget-object v1, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 1752
    :try_start_1f
    sget-object v2, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_46

    .line 1753
    const-string v2, "WifiP2pManager"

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
    :try_end_3f
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_3f} :catch_5d
    .catchall {:try_start_1f .. :try_end_3f} :catchall_5b

    .line 1760
    :try_start_3f
    sget-object v2, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    monitor-exit v1
    :try_end_45
    .catchall {:try_start_3f .. :try_end_45} :catchall_6a

    .line 1754
    return-void

    .line 1756
    :cond_46
    :try_start_46
    iget-object v2, p0, Landroid/net/wifi/p2p/WifiP2pManager;->mService:Landroid/net/wifi/p2p/IWifiP2pManager;

    sget-object v3, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/p2p/IWifiP2pListener;

    invoke-interface {v2, v3}, Landroid/net/wifi/p2p/IWifiP2pManager;->unregisterWifiP2pListener(Landroid/net/wifi/p2p/IWifiP2pListener;)V
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_46 .. :try_end_53} :catch_5d
    .catchall {:try_start_46 .. :try_end_53} :catchall_5b

    .line 1760
    :try_start_53
    sget-object v2, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 1761
    nop

    .line 1762
    monitor-exit v1
    :try_end_5a
    .catchall {:try_start_53 .. :try_end_5a} :catchall_6a

    .line 1763
    return-void

    .line 1760
    :catchall_5b
    move-exception v2

    goto :goto_63

    .line 1757
    :catch_5d
    move-exception v2

    .line 1758
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_5e
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/p2p/WifiP2pManager;
    .end local p1    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;
    throw v3
    :try_end_63
    .catchall {:try_start_5e .. :try_end_63} :catchall_5b

    .line 1760
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/p2p/WifiP2pManager;
    .restart local p1    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;
    :goto_63
    :try_start_63
    sget-object v3, Landroid/net/wifi/p2p/WifiP2pManager;->sWifiP2pListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 1761
    nop

    .end local v0    # "listenerIdentifier":I
    .end local p0    # "this":Landroid/net/wifi/p2p/WifiP2pManager;
    .end local p1    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;
    throw v2

    .line 1762
    .restart local v0    # "listenerIdentifier":I
    .restart local p0    # "this":Landroid/net/wifi/p2p/WifiP2pManager;
    .restart local p1    # "listener":Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pListener;
    :catchall_6a
    move-exception v2

    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_63 .. :try_end_6c} :catchall_6a

    throw v2
.end method

.method public whitelist validateDirInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pDirInfo;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 12
    .param p1, "c"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "dirInfo"    # Landroid/net/wifi/p2p/WifiP2pDirInfo;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/p2p/WifiP2pManager$Channel;",
            "Landroid/net/wifi/p2p/WifiP2pDirInfo;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 4172
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Ljava/lang/Exception;>;"
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 4175
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pManager;->isWiFiDirectR2Supported()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 4178
    const-string v0, "channel cannot be null and needs to be initialized)"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4179
    const-string v0, "dirInfo cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4180
    const-string v0, "executor cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4181
    const-string v0, "resultsCallback cannot be null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4182
    invoke-direct {p0, p1}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareExtrasBundle(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/os/Bundle;

    move-result-object v5

    .line 4184
    .local v5, "extras":Landroid/os/Bundle;
    const-string v0, "android.net.wifi.p2p.EXTRA_PARAM_KEY_DIR_INFO"

    invoke-virtual {v5, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 4185
    invoke-static {p1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmAsyncChannel(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v0

    new-instance v1, Landroid/net/wifi/p2p/WifiP2pManager$3;

    invoke-direct {v1, p0, p3, p4}, Landroid/net/wifi/p2p/WifiP2pManager$3;-><init>(Landroid/net/wifi/p2p/WifiP2pManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 4186
    invoke-static {p1, v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mputListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Ljava/lang/Object;)I

    move-result v4

    iget-object v6, p1, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->mContext:Landroid/content/Context;

    .line 4185
    const v2, 0x2207a

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Landroid/net/wifi/p2p/WifiP2pManager;->prepareMessage(IIILandroid/os/Bundle;Landroid/content/Context;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(Landroid/os/Message;)V

    .line 4203
    return-void

    .line 4176
    .end local v5    # "extras":Landroid/os/Bundle;
    :cond_45
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 4173
    :cond_4b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
