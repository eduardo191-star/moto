.class public Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteCommunicationRestrictionReason;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$DeviceHoldPosition;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteResult;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteDatagramTransferState;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteModemState;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$NTRadioTechnology;,
        Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$DatagramType;
    }
.end annotation


# static fields
.field public static final DATAGRAM_TYPE_KEEP_ALIVE:I = 0x3

.field public static final DATAGRAM_TYPE_LAST_SOS_MESSAGE_NO_HELP_NEEDED:I = 0x5

.field public static final DATAGRAM_TYPE_LAST_SOS_MESSAGE_STILL_NEED_HELP:I = 0x4

.field public static final DATAGRAM_TYPE_LOCATION_SHARING:I = 0x2

.field public static final DATAGRAM_TYPE_SOS_MESSAGE:I = 0x1

.field public static final DATAGRAM_TYPE_UNKNOWN:I = 0x0

.field public static final DEVICE_HOLD_POSITION_LANDSCAPE_LEFT:I = 0x2

.field public static final DEVICE_HOLD_POSITION_LANDSCAPE_RIGHT:I = 0x3

.field public static final DEVICE_HOLD_POSITION_PORTRAIT:I = 0x1

.field public static final DEVICE_HOLD_POSITION_UNKNOWN:I = 0x0

.field public static final NT_RADIO_TECHNOLOGY_EMTC_NTN:I = 0x3

.field public static final NT_RADIO_TECHNOLOGY_NB_IOT_NTN:I = 0x1

.field public static final NT_RADIO_TECHNOLOGY_NR_NTN:I = 0x2

.field public static final NT_RADIO_TECHNOLOGY_PROPRIETARY:I = 0x4

.field public static final NT_RADIO_TECHNOLOGY_UNKNOWN:I = 0x0

.field public static final SATELLITE_COMMUNICATION_RESTRICTION_REASON_ENTITLEMENT:I = 0x2

.field public static final SATELLITE_COMMUNICATION_RESTRICTION_REASON_GEOLOCATION:I = 0x1

.field public static final SATELLITE_COMMUNICATION_RESTRICTION_REASON_USER:I = 0x0

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_IDLE:I = 0x0

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_RECEIVE_FAILED:I = 0x7

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_RECEIVE_NONE:I = 0x6

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_RECEIVE_SUCCESS:I = 0x5

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_RECEIVING:I = 0x4

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_SENDING:I = 0x1

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_SEND_FAILED:I = 0x3

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_SEND_SUCCESS:I = 0x2

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_UNKNOWN:I = -0x1

.field public static final SATELLITE_DATAGRAM_TRANSFER_STATE_WAITING_TO_CONNECT:I = 0x8

.field public static final SATELLITE_MODEM_STATE_CONNECTED:I = 0x7

.field public static final SATELLITE_MODEM_STATE_DATAGRAM_RETRYING:I = 0x3

.field public static final SATELLITE_MODEM_STATE_DATAGRAM_TRANSFERRING:I = 0x2

.field public static final SATELLITE_MODEM_STATE_DISABLING_SATELLITE:I = 0x9

.field public static final SATELLITE_MODEM_STATE_ENABLING_SATELLITE:I = 0x8

.field public static final SATELLITE_MODEM_STATE_IDLE:I = 0x0

.field public static final SATELLITE_MODEM_STATE_LISTENING:I = 0x1

.field public static final SATELLITE_MODEM_STATE_NOT_CONNECTED:I = 0x6

.field public static final SATELLITE_MODEM_STATE_OFF:I = 0x4

.field public static final SATELLITE_MODEM_STATE_UNAVAILABLE:I = 0x5

.field public static final SATELLITE_MODEM_STATE_UNKNOWN:I = -0x1

.field public static final SATELLITE_RESULT_ACCESS_BARRED:I = 0x10

.field public static final SATELLITE_RESULT_ERROR:I = 0x1

.field public static final SATELLITE_RESULT_ILLEGAL_STATE:I = 0x17

.field public static final SATELLITE_RESULT_INVALID_ARGUMENTS:I = 0x8

.field public static final SATELLITE_RESULT_INVALID_MODEM_STATE:I = 0x7

.field public static final SATELLITE_RESULT_INVALID_TELEPHONY_STATE:I = 0x6

.field public static final SATELLITE_RESULT_MODEM_BUSY:I = 0x16

.field public static final SATELLITE_RESULT_MODEM_ERROR:I = 0x4

.field public static final SATELLITE_RESULT_NETWORK_ERROR:I = 0x5

.field public static final SATELLITE_RESULT_NETWORK_TIMEOUT:I = 0x11

.field public static final SATELLITE_RESULT_NOT_AUTHORIZED:I = 0x13

.field public static final SATELLITE_RESULT_NOT_REACHABLE:I = 0x12

.field public static final SATELLITE_RESULT_NOT_SUPPORTED:I = 0x14

.field public static final SATELLITE_RESULT_NO_RESOURCES:I = 0xc

.field public static final SATELLITE_RESULT_RADIO_NOT_AVAILABLE:I = 0xa

.field public static final SATELLITE_RESULT_REQUEST_ABORTED:I = 0xf

.field public static final SATELLITE_RESULT_REQUEST_FAILED:I = 0x9

.field public static final SATELLITE_RESULT_REQUEST_IN_PROGRESS:I = 0x15

.field public static final SATELLITE_RESULT_REQUEST_NOT_SUPPORTED:I = 0xb

.field public static final SATELLITE_RESULT_SERVER_ERROR:I = 0x2

.field public static final SATELLITE_RESULT_SERVICE_ERROR:I = 0x3

.field public static final SATELLITE_RESULT_SERVICE_NOT_PROVISIONED:I = 0xd

.field public static final SATELLITE_RESULT_SERVICE_PROVISION_IN_PROGRESS:I = 0xe

.field public static final SATELLITE_RESULT_SUCCESS:I = 0x0

.field private static final TAG:Ljava/lang/String; = "SatelliteManagerWrapper"

.field private static final sCarrierRoamingNtnModeListenerWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final sNtnSignalStrengthCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;",
            "Landroid/telephony/satellite/NtnSignalStrengthCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSatelliteCapabilitiesCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;",
            "Landroid/telephony/satellite/SatelliteCapabilitiesCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSatelliteCommunicationAllowedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/SatelliteCommunicationAllowedStateCallbackWrapper;",
            "Landroid/telephony/satellite/SatelliteCommunicationAllowedStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSatelliteDatagramCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;",
            "Landroid/telephony/satellite/SatelliteDatagramCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSatelliteModemStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/SatelliteModemStateCallbackWrapper;",
            "Landroid/telephony/satellite/SatelliteModemStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSatelliteProvisionStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;",
            "Landroid/telephony/satellite/SatelliteProvisionStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSatelliteSupportedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;",
            "Landroid/telephony/satellite/SatelliteSupportedStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSatelliteTransmissionUpdateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;",
            "Landroid/telephony/satellite/SatelliteTransmissionUpdateCallback;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public static synthetic $r8$lambda$F09dNkuGk-LotY_TxPyCMDMqG5Y(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;Landroid/telephony/satellite/SatelliteCapabilities;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->lambda$registerForCapabilitiesChanged$0(Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;Landroid/telephony/satellite/SatelliteCapabilities;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogd(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransformToAntennaPositionWrapperMap(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Ljava/util/Map;)Ljava/util/Map;
    .registers 2

    invoke-direct {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->transformToAntennaPositionWrapperMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 79
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteDatagramCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 83
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteProvisionStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 86
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteModemStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 91
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteTransmissionUpdateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 95
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sNtnSignalStrengthCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 99
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteCapabilitiesCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 103
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteSupportedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 107
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sCarrierRoamingNtnModeListenerWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 111
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteCommunicationAllowedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    const-class v0, Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteManager;

    iput-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    .line 119
    const-class v0, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    iput-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 120
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 121
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 129
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    invoke-direct {v0, p0}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private getServiceStateForSubscriptionId(I)Landroid/telephony/ServiceState;
    .registers 4
    .param p1, "subId"    # I

    .line 1385
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1386
    const/4 v0, 0x0

    return-object v0

    .line 1389
    :cond_8
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 1390
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    return-object v1
.end method

.method private synthetic lambda$registerForCapabilitiesChanged$0(Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;Landroid/telephony/satellite/SatelliteCapabilities;)V
    .registers 8
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;
    .param p2, "capabilities"    # Landroid/telephony/satellite/SatelliteCapabilities;

    .line 1048
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;

    .line 1050
    invoke-virtual {p2}, Landroid/telephony/satellite/SatelliteCapabilities;->getSupportedRadioTechnologies()Ljava/util/Set;

    move-result-object v1

    .line 1051
    invoke-virtual {p2}, Landroid/telephony/satellite/SatelliteCapabilities;->isPointingRequired()Z

    move-result v2

    .line 1052
    invoke-virtual {p2}, Landroid/telephony/satellite/SatelliteCapabilities;->getMaxBytesPerOutgoingDatagram()I

    move-result v3

    .line 1054
    invoke-virtual {p2}, Landroid/telephony/satellite/SatelliteCapabilities;->getAntennaPositionMap()Ljava/util/Map;

    move-result-object v4

    .line 1053
    invoke-direct {p0, v4}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->transformToAntennaPositionWrapperMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;-><init>(Ljava/util/Set;ZILjava/util/Map;)V

    .line 1048
    invoke-interface {p1, v0}, Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;->onSatelliteCapabilitiesChanged(Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;)V

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;

    .line 1394
    const-string v0, "SatelliteManagerWrapper"

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1395
    return-void
.end method

.method private transformToAntennaPositionWrapperMap(Ljava/util/Map;)Ljava/util/Map;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/satellite/AntennaPosition;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;",
            ">;"
        }
    .end annotation

    .line 942
    .local p1, "input":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/telephony/satellite/AntennaPosition;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 943
    .local v0, "output":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;>;"
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 944
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/telephony/satellite/AntennaPosition;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/satellite/AntennaPosition;

    .line 946
    .local v3, "position":Landroid/telephony/satellite/AntennaPosition;
    nop

    .line 947
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    new-instance v5, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;

    new-instance v6, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;

    .line 950
    invoke-virtual {v3}, Landroid/telephony/satellite/AntennaPosition;->getAntennaDirection()Landroid/telephony/satellite/AntennaDirection;

    move-result-object v7

    invoke-virtual {v7}, Landroid/telephony/satellite/AntennaDirection;->getX()F

    move-result v7

    .line 951
    invoke-virtual {v3}, Landroid/telephony/satellite/AntennaPosition;->getAntennaDirection()Landroid/telephony/satellite/AntennaDirection;

    move-result-object v8

    invoke-virtual {v8}, Landroid/telephony/satellite/AntennaDirection;->getY()F

    move-result v8

    .line 952
    invoke-virtual {v3}, Landroid/telephony/satellite/AntennaPosition;->getAntennaDirection()Landroid/telephony/satellite/AntennaDirection;

    move-result-object v9

    invoke-virtual {v9}, Landroid/telephony/satellite/AntennaDirection;->getZ()F

    move-result v9

    invoke-direct {v6, v7, v8, v9}, Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;-><init>(FFF)V

    .line 953
    invoke-virtual {v3}, Landroid/telephony/satellite/AntennaPosition;->getSuggestedHoldPosition()I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/telephony/satellite/wrapper/AntennaPositionWrapper;-><init>(Landroid/telephony/satellite/wrapper/AntennaDirectionWrapper;I)V

    .line 946
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 954
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/telephony/satellite/AntennaPosition;>;"
    .end local v3    # "position":Landroid/telephony/satellite/AntennaPosition;
    goto :goto_d

    .line 956
    :cond_50
    return-object v0
.end method


# virtual methods
.method public addAttachRestrictionForCarrier(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "subId"    # I
    .param p2, "reason"    # I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1238
    .local p4, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/telephony/satellite/SatelliteManager;->addAttachRestrictionForCarrier(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 1239
    return-void
.end method

.method public deprovisionService(Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 706
    .local p3, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1, p2, p3}, Landroid/telephony/satellite/SatelliteManager;->deprovisionService(Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 707
    return-void
.end method

.method public getAttachRestrictionReasonsForCarrier(I)Ljava/util/Set;
    .registers 3
    .param p1, "subId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1274
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1}, Landroid/telephony/satellite/SatelliteManager;->getAttachRestrictionReasonsForCarrier(I)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getAvailableServices(I)Ljava/util/List;
    .registers 8
    .param p1, "subId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1113
    invoke-direct {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->getServiceStateForSubscriptionId(I)Landroid/telephony/ServiceState;

    move-result-object v0

    .line 1114
    .local v0, "ss":Landroid/telephony/ServiceState;
    if-nez v0, :cond_11

    .line 1115
    const-string v1, "getAvailableServices(): ServiceState is null, return"

    invoke-direct {p0, v1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1116
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1

    .line 1119
    :cond_11
    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v1

    .line 1120
    .local v1, "nri":Landroid/telephony/NetworkRegistrationInfo;
    if-nez v1, :cond_24

    .line 1121
    const-string v2, "getAvailableServices(): NetworkRegistrationInfo is null, return empty list"

    invoke-direct {p0, v2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1122
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    return-object v2

    .line 1125
    :cond_24
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getAvailableServices()Ljava/util/List;

    move-result-object v2

    .line 1126
    .local v2, "serviceType":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAvailableServices() : serviceType="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 1127
    const-string v5, ", "

    invoke-static {v5}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1126
    invoke-direct {p0, v3}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1128
    return-object v2
.end method

.method public getSatellitePlmnsForCarrier(I)Ljava/util/List;
    .registers 3
    .param p1, "subId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1286
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1}, Landroid/telephony/satellite/SatelliteManager;->getSatellitePlmnsForCarrier(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isNonTerrestrialNetwork(I)Z
    .registers 7
    .param p1, "subId"    # I

    .line 1085
    invoke-direct {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->getServiceStateForSubscriptionId(I)Landroid/telephony/ServiceState;

    move-result-object v0

    .line 1087
    .local v0, "ss":Landroid/telephony/ServiceState;
    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 1088
    const-string v2, "isNonTerrestrialNetwork(): ServiceState is null, return"

    invoke-direct {p0, v2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1089
    return v1

    .line 1092
    :cond_d
    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v2

    .line 1093
    .local v2, "nri":Landroid/telephony/NetworkRegistrationInfo;
    if-nez v2, :cond_1b

    .line 1094
    const-string v3, "isNonTerrestrialNetwork(): NetworkRegistrationInfo is null, return"

    invoke-direct {p0, v3}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1095
    return v1

    .line 1098
    :cond_1b
    invoke-virtual {v2}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetwork()Z

    move-result v1

    .line 1099
    .local v1, "isNonTerrestrialNetwork":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isNonTerrestrialNetwork = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1100
    return v1
.end method

.method public isOnlyNonTerrestrialNetworkSubscription(I)Z
    .registers 6
    .param p1, "subId"    # I

    .line 1025
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getAvailableSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 1027
    .local v0, "subInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 1028
    .local v2, "subInfo":Landroid/telephony/SubscriptionInfo;
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    if-ne v3, p1, :cond_26

    .line 1029
    const-string v1, "found matched subscription info"

    invoke-direct {p0, v1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1030
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->isOnlyNonTerrestrialNetwork()Z

    move-result v1

    return v1

    .line 1032
    .end local v2    # "subInfo":Landroid/telephony/SubscriptionInfo;
    :cond_26
    goto :goto_a

    .line 1033
    :cond_27
    const-string v1, "failed to found matched subscription info"

    invoke-direct {p0, v1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1034
    const/4 v1, 0x0

    return v1
.end method

.method public isUsingNonTerrestrialNetwork(I)Z
    .registers 6
    .param p1, "subId"    # I

    .line 1142
    invoke-direct {p0, p1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->getServiceStateForSubscriptionId(I)Landroid/telephony/ServiceState;

    move-result-object v0

    .line 1144
    .local v0, "ss":Landroid/telephony/ServiceState;
    if-nez v0, :cond_d

    .line 1145
    const-string v1, "isUsingNonTerrestrialNetwork(): ServiceState is null, return"

    invoke-direct {p0, v1}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1146
    const/4 v1, 0x0

    return v1

    .line 1149
    :cond_d
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v1

    .line 1150
    .local v1, "isUsingNonTerrestrialNetwork":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isUsingNonTerrestrialNetwork() returns "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 1151
    return v1
.end method

.method public pollPendingDatagrams(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 4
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

    .line 870
    .local p2, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1, p2}, Landroid/telephony/satellite/SatelliteManager;->pollPendingDatagrams(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 871
    return-void
.end method

.method public provisionService(Ljava/lang/String;[BLandroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 12
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "provisionData"    # [B
    .param p3, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Landroid/os/CancellationSignal;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 692
    .local p5, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/telephony/satellite/SatelliteManager;->provisionService(Ljava/lang/String;[BLandroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 694
    return-void
.end method

.method public registerForCapabilitiesChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;)I
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;

    .line 1047
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$$ExternalSyntheticLambda0;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;)V

    .line 1055
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteCapabilitiesCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteCapabilitiesCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1056
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->registerForCapabilitiesChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteCapabilitiesCallback;)I

    move-result v1

    return v1
.end method

.method public registerForCarrierRoamingNtnModeChanged(ILjava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;)V
    .registers 6
    .param p1, "subId"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "listener"    # Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;

    .line 846
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerForCarrierRoamingNtnModeChanged: subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 847
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;

    invoke-direct {v0, p0, p3}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;)V

    .line 848
    .local v0, "internalListener":Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sCarrierRoamingNtnModeListenerWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 850
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 851
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v1, p2, v0}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 852
    return-void
.end method

.method public registerForCommunicationAllowedStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteCommunicationAllowedStateCallbackWrapper;)I
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteCommunicationAllowedStateCallbackWrapper;

    .line 1357
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$18;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$18;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteCommunicationAllowedStateCallbackWrapper;)V

    .line 1364
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteCommunicationAllowedStateCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteCommunicationAllowedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1365
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->registerForCommunicationAllowedStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteCommunicationAllowedStateCallback;)I

    move-result v1

    .line 1367
    .local v1, "result":I
    return v1
.end method

.method public registerForIncomingDatagram(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;)I
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;

    .line 795
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$10;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$10;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;)V

    .line 810
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteDatagramCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteDatagramCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 811
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->registerForIncomingDatagram(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteDatagramCallback;)I

    move-result v1

    .line 812
    .local v1, "result":I
    return v1
.end method

.method public registerForModemStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteModemStateCallbackWrapper;)I
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteModemStateCallbackWrapper;

    .line 764
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$9;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$9;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteModemStateCallbackWrapper;)V

    .line 770
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteModemStateCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteModemStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 772
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    .line 773
    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->registerForModemStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteModemStateCallback;)I

    move-result v1

    .line 774
    .local v1, "result":I
    return v1
.end method

.method public registerForNtnSignalStrengthChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;

    .line 985
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$14;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$14;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;)V

    .line 993
    .local v0, "internalCallback":Landroid/telephony/satellite/NtnSignalStrengthCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sNtnSignalStrengthCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 994
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->registerForNtnSignalStrengthChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/NtnSignalStrengthCallback;)V

    .line 995
    return-void
.end method

.method public registerForProvisionStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;)I
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;

    .line 714
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$7;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$7;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;)V

    .line 721
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteProvisionStateCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteProvisionStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 722
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    .line 723
    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->registerForProvisionStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteProvisionStateCallback;)I

    move-result v1

    .line 724
    .local v1, "result":I
    return v1
.end method

.method public registerForSupportedStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;)I
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;

    .line 1294
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$16;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$16;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;)V

    .line 1301
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteSupportedStateCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteSupportedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1302
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    .line 1303
    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->registerForSupportedStateChanged(Ljava/util/concurrent/Executor;Landroid/telephony/satellite/SatelliteSupportedStateCallback;)I

    move-result v1

    .line 1304
    .local v1, "result":I
    return v1
.end method

.method public removeAttachRestrictionForCarrier(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "subId"    # I
    .param p2, "reason"    # I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1258
    .local p4, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/telephony/satellite/SatelliteManager;->removeAttachRestrictionForCarrier(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 1259
    return-void
.end method

.method public requestAttachEnabledForCarrier(IZLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "subId"    # I
    .param p2, "enableSatellite"    # Z
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1181
    .local p4, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/telephony/satellite/SatelliteManager;->requestAttachEnabledForCarrier(IZLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 1183
    return-void
.end method

.method public requestCapabilities(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 590
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesWrapper;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$5;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 607
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestCapabilities(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 608
    return-void
.end method

.method public requestEnabled(ZZZLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 8
    .param p1, "enableSatellite"    # Z
    .param p2, "enableDemoMode"    # Z
    .param p3, "isEmergency"    # Z
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 504
    .local p5, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    new-instance v1, Landroid/telephony/satellite/EnableRequestAttributes$Builder;

    invoke-direct {v1, p1}, Landroid/telephony/satellite/EnableRequestAttributes$Builder;-><init>(Z)V

    .line 505
    invoke-virtual {v1, p2}, Landroid/telephony/satellite/EnableRequestAttributes$Builder;->setDemoMode(Z)Landroid/telephony/satellite/EnableRequestAttributes$Builder;

    move-result-object v1

    .line 506
    invoke-virtual {v1, p3}, Landroid/telephony/satellite/EnableRequestAttributes$Builder;->setEmergencyMode(Z)Landroid/telephony/satellite/EnableRequestAttributes$Builder;

    move-result-object v1

    .line 507
    invoke-virtual {v1}, Landroid/telephony/satellite/EnableRequestAttributes$Builder;->build()Landroid/telephony/satellite/EnableRequestAttributes;

    move-result-object v1

    .line 504
    invoke-virtual {v0, v1, p4, p5}, Landroid/telephony/satellite/SatelliteManager;->requestEnabled(Landroid/telephony/satellite/EnableRequestAttributes;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 508
    return-void
.end method

.method public requestIsAttachEnabledForCarrier(ILjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "subId"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 1206
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;

    invoke-direct {v0, p0, p3}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$15;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 1218
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, p2, v0}, Landroid/telephony/satellite/SatelliteManager;->requestIsAttachEnabledForCarrier(ILjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1219
    return-void
.end method

.method public requestIsCommunicationAllowedForCurrentLocation(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 895
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$11;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$11;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 907
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestIsCommunicationAllowedForCurrentLocation(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 909
    return-void
.end method

.method public requestIsDemoModeEnabled(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 533
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$2;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$2;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 545
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestIsDemoModeEnabled(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 546
    return-void
.end method

.method public requestIsEmergencyModeEnabled(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 552
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$3;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$3;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 564
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestIsEmergencyModeEnabled(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 565
    return-void
.end method

.method public requestIsEnabled(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 514
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$1;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$1;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 526
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestIsEnabled(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 527
    return-void
.end method

.method public requestIsProvisioned(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 744
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$8;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$8;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 756
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestIsProvisioned(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 757
    return-void
.end method

.method public requestIsSupported(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 571
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$4;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$4;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 583
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestIsSupported(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 584
    return-void
.end method

.method public requestNtnSignalStrength(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 965
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$13;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$13;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 977
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestNtnSignalStrength(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 978
    return-void
.end method

.method public requestSessionStats(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 1312
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/telephony/satellite/wrapper/SatelliteSessionStatsWrapper;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$17;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 1336
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestSessionStats(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1337
    return-void
.end method

.method public requestTimeForNextSatelliteVisibility(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/time/Duration;",
            "Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 918
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/time/Duration;Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$SatelliteExceptionWrapper;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$12;

    invoke-direct {v0, p0, p2}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$12;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/os/OutcomeReceiver;)V

    .line 930
    .local v0, "internalCallback":Landroid/os/OutcomeReceiver;
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, v0}, Landroid/telephony/satellite/SatelliteManager;->requestTimeForNextSatelliteVisibility(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 931
    return-void
.end method

.method public sendDatagram(ILandroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;ZLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 12
    .param p1, "datagramType"    # I
    .param p2, "datagram"    # Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;
    .param p3, "needFullScreenPointingUI"    # Z
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;",
            "Z",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 886
    .local p5, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    new-instance v2, Landroid/telephony/satellite/SatelliteDatagram;

    invoke-virtual {p2}, Landroid/telephony/satellite/wrapper/SatelliteDatagramWrapper;->getSatelliteDatagram()[B

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/telephony/satellite/SatelliteDatagram;-><init>([B)V

    .line 887
    .local v2, "datagramInternal":Landroid/telephony/satellite/SatelliteDatagram;
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    move v1, p1

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/telephony/satellite/SatelliteManager;->sendDatagram(ILandroid/telephony/satellite/SatelliteDatagram;ZLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 889
    return-void
.end method

.method public setDeviceAlignedWithSatellite(Z)V
    .registers 3
    .param p1, "isAligned"    # Z

    .line 937
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, p1}, Landroid/telephony/satellite/SatelliteManager;->setDeviceAlignedWithSatellite(Z)V

    .line 938
    return-void
.end method

.method public startTransmissionUpdates(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;",
            ")V"
        }
    .end annotation

    .line 623
    .local p2, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    new-instance v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;

    invoke-direct {v0, p0, p3}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;-><init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;)V

    .line 659
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteTransmissionUpdateCallback;
    sget-object v1, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteTransmissionUpdateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, p1, p2, v0}, Landroid/telephony/satellite/SatelliteManager;->startTransmissionUpdates(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;Landroid/telephony/satellite/SatelliteTransmissionUpdateCallback;)V

    .line 662
    return-void
.end method

.method public stopTransmissionUpdates(Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 674
    .local p3, "resultListener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteTransmissionUpdateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 675
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteTransmissionUpdateCallback;

    .line 676
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteTransmissionUpdateCallback;
    if-eqz v0, :cond_f

    .line 677
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0, p2, p3}, Landroid/telephony/satellite/SatelliteManager;->stopTransmissionUpdates(Landroid/telephony/satellite/SatelliteTransmissionUpdateCallback;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 680
    :cond_f
    return-void
.end method

.method public unregisterForCapabilitiesChanged(Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteCapabilitiesCallbackWrapper;

    .line 1068
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteCapabilitiesCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1069
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteCapabilitiesCallback;

    .line 1070
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteCapabilitiesCallback;
    if-eqz v0, :cond_f

    .line 1071
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0}, Landroid/telephony/satellite/SatelliteManager;->unregisterForCapabilitiesChanged(Landroid/telephony/satellite/SatelliteCapabilitiesCallback;)V

    .line 1073
    :cond_f
    return-void
.end method

.method public unregisterForCarrierRoamingNtnModeChanged(ILandroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;)V
    .registers 5
    .param p1, "subId"    # I
    .param p2, "listener"    # Landroid/telephony/satellite/wrapper/CarrierRoamingNtnModeListenerWrapper;

    .line 857
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterForCarrierRoamingNtnModeChanged: subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->logd(Ljava/lang/String;)V

    .line 858
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sCarrierRoamingNtnModeListenerWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 859
    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;

    .line 860
    .local v0, "internalListener":Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$CarrierRoamingNtnModeListener;
    if-eqz v0, :cond_29

    .line 861
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 862
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v1, v0}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    .line 864
    .end local v1    # "tm":Landroid/telephony/TelephonyManager;
    :cond_29
    return-void
.end method

.method public unregisterForCommunicationAllowedStateChanged(Landroid/telephony/satellite/wrapper/SatelliteCommunicationAllowedStateCallbackWrapper;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteCommunicationAllowedStateCallbackWrapper;

    .line 1376
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteCommunicationAllowedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1377
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteCommunicationAllowedStateCallback;

    .line 1378
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteCommunicationAllowedStateCallback;
    if-eqz v0, :cond_f

    .line 1379
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0}, Landroid/telephony/satellite/SatelliteManager;->unregisterForCommunicationAllowedStateChanged(Landroid/telephony/satellite/SatelliteCommunicationAllowedStateCallback;)V

    .line 1381
    :cond_f
    return-void
.end method

.method public unregisterForIncomingDatagram(Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteDatagramCallbackWrapper;

    .line 820
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteDatagramCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteDatagramCallback;

    .line 821
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteDatagramCallback;
    if-eqz v0, :cond_f

    .line 822
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0}, Landroid/telephony/satellite/SatelliteManager;->unregisterForIncomingDatagram(Landroid/telephony/satellite/SatelliteDatagramCallback;)V

    .line 824
    :cond_f
    return-void
.end method

.method public unregisterForModemStateChanged(Landroid/telephony/satellite/wrapper/SatelliteModemStateCallbackWrapper;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteModemStateCallbackWrapper;

    .line 783
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteModemStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteModemStateCallback;

    .line 785
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteModemStateCallback;
    if-eqz v0, :cond_f

    .line 786
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0}, Landroid/telephony/satellite/SatelliteManager;->unregisterForModemStateChanged(Landroid/telephony/satellite/SatelliteModemStateCallback;)V

    .line 788
    :cond_f
    return-void
.end method

.method public unregisterForNtnSignalStrengthChanged(Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/NtnSignalStrengthCallbackWrapper;

    .line 1004
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sNtnSignalStrengthCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/NtnSignalStrengthCallback;

    .line 1005
    .local v0, "internalCallback":Landroid/telephony/satellite/NtnSignalStrengthCallback;
    if-eqz v0, :cond_12

    .line 1007
    :try_start_a
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0}, Landroid/telephony/satellite/SatelliteManager;->unregisterForNtnSignalStrengthChanged(Landroid/telephony/satellite/NtnSignalStrengthCallback;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_f} :catch_10

    .line 1010
    goto :goto_12

    .line 1008
    :catch_10
    move-exception v1

    .line 1009
    .local v1, "ex":Ljava/lang/Exception;
    throw v1

    .line 1012
    .end local v1    # "ex":Ljava/lang/Exception;
    :cond_12
    :goto_12
    return-void
.end method

.method public unregisterForProvisionStateChanged(Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteProvisionStateCallbackWrapper;

    .line 733
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteProvisionStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 734
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteProvisionStateCallback;

    .line 735
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteProvisionStateCallback;
    if-eqz v0, :cond_f

    .line 736
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0}, Landroid/telephony/satellite/SatelliteManager;->unregisterForProvisionStateChanged(Landroid/telephony/satellite/SatelliteProvisionStateCallback;)V

    .line 738
    :cond_f
    return-void
.end method

.method public unregisterForSupportedStateChanged(Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;)V
    .registers 4
    .param p1, "callback"    # Landroid/telephony/satellite/wrapper/SatelliteSupportedStateCallbackWrapper;

    .line 1345
    sget-object v0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->sSatelliteSupportedStateCallbackWrapperMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1346
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteSupportedStateCallback;

    .line 1347
    .local v0, "internalCallback":Landroid/telephony/satellite/SatelliteSupportedStateCallback;
    if-eqz v0, :cond_f

    .line 1348
    iget-object v1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->mSatelliteManager:Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v1, v0}, Landroid/telephony/satellite/SatelliteManager;->unregisterForSupportedStateChanged(Landroid/telephony/satellite/SatelliteSupportedStateCallback;)V

    .line 1350
    :cond_f
    return-void
.end method
