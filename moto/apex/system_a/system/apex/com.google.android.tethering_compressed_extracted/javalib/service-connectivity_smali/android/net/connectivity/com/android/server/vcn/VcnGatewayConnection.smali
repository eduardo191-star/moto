.class public Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.super Landroid/net/connectivity/com/android/internal/util/StateMachine;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnUnderlyingNetworkControllerCallback;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnConnectivityDiagnosticsCallback;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSessionLostInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventIkeConnectionInfoChangedInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventTransformCreatedInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDataStallSuspectedInfo;,
        Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;
    }
.end annotation


# static fields
.field static final DISCONNECT_REQUEST_ALARM:Ljava/lang/String;

.field static final DUMMY_ADDR:Ljava/net/InetAddress;

.field private static final EVENT_DATA_STALL_SUSPECTED:I = 0xd

.field private static final EVENT_DISCONNECT_REQUESTED:I = 0x7

.field private static final EVENT_IKE_CONNECTION_INFO_CHANGED:I = 0xc

.field private static final EVENT_MIGRATION_COMPLETED:I = 0xb

.field private static final EVENT_RETRY_TIMEOUT_EXPIRED:I = 0x2

.field private static final EVENT_SAFE_MODE_TIMEOUT_EXCEEDED:I = 0xa

.field private static final EVENT_SESSION_CLOSED:I = 0x4

.field private static final EVENT_SESSION_LOST:I = 0x3

.field private static final EVENT_SETUP_COMPLETED:I = 0x6

.field private static final EVENT_SUBSCRIPTIONS_CHANGED:I = 0x9

.field private static final EVENT_TEARDOWN_TIMEOUT_EXPIRED:I = 0x8

.field private static final EVENT_TRANSFORM_CREATED:I = 0x5

.field private static final EVENT_UNDERLYING_NETWORK_CHANGED:I = 0x1

.field private static final MERGED_CAPABILITIES:[I

.field static final NETWORK_INFO_EXTRA_INFO:Ljava/lang/String; = "VCN"

.field static final NETWORK_INFO_NETWORK_TYPE_STRING:Ljava/lang/String; = "MOBILE"

.field static final NETWORK_LOSS_DISCONNECT_TIMEOUT_SECONDS:I = 0x1e

.field static final RETRY_TIMEOUT_ALARM:Ljava/lang/String;

.field static final SAFEMODE_TIMEOUT_ALARM:Ljava/lang/String;

.field static final SAFEMODE_TIMEOUT_SECONDS:I = 0x1e

.field private static final TAG:Ljava/lang/String; = "VcnGatewayConnection"

.field static final TEARDOWN_TIMEOUT_ALARM:Ljava/lang/String;

.field static final TEARDOWN_TIMEOUT_SECONDS:I = 0x5


# instance fields
.field private mChildConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

.field final mConnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;

.field final mConnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;

.field private final mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

.field private final mConnectivityDiagnosticsCallback:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnConnectivityDiagnosticsCallback;

.field private final mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mCurrentToken:I

.field private final mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

.field private mDisconnectRequestAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

.field final mDisconnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;

.field final mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

.field private mFailedAttempts:I

.field private final mGatewayStatusCallback:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

.field private final mId:I

.field private mIkeConnectionInfo:Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

.field private mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

.field private final mIpSecManager:Landroid/net/IpSecManager;

.field private mIsInSafeMode:Z

.field private final mIsMobileDataEnabled:Z

.field private mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

.field private mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

.field private mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

.field private mRetryTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

.field final mRetryTimeoutState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;

.field private mSafeModeTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

.field private final mSubscriptionGroup:Landroid/os/ParcelUuid;

.field private mTeardownReason:I

.field private mTeardownTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

.field private mTunnelIface:Landroid/net/IpSecManager$IpSecTunnelInterface;

.field private mUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

.field private final mUnderlyingNetworkController:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

.field private final mUnderlyingNetworkControllerCallback:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnUnderlyingNetworkControllerCallback;

.field private final mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

.field private final mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

.field private final mWakeLock:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;


# direct methods
.method public static synthetic $r8$lambda$C6JgALDIEnXQlIOJj-Fwtqpep8g(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->lambda$createScheduledAlarm$0(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mChildConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/VcnGatewayConnectionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectivityManager(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ConnectivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentToken(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFailedAttempts(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mFailedAttempts:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmGatewayStatusCallback(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mGatewayStatusCallback:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIkeConnectionInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ipsec/ike/IkeSessionConnectionInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeConnectionInfo:Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpSecManager(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIpSecManager:Landroid/net/IpSecManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsInSafeMode(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsInSafeMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsMobileDataEnabled(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsMobileDataEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsQuitting(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/util/OneWayBoolean;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscriptionGroup(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/os/ParcelUuid;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTunnelIface:Landroid/net/IpSecManager$IpSecTunnelInterface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUnderlyingNetworkController(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlyingNetworkController:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mChildConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmFailedAttempts(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mFailedAttempts:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIkeConnectionInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeConnectionInfo:Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsInSafeMode(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsInSafeMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSafeModeTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/internal/util/WakeupMessage;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSafeModeTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/IpSecManager$IpSecTunnelInterface;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTunnelIface:Landroid/net/IpSecManager$IpSecTunnelInterface;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuildOpportunisticChildParams(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ipsec/ike/ChildSessionParams;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildOpportunisticChildParams()Landroid/net/ipsec/ike/ChildSessionParams;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcancelDisconnectRequestAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelDisconnectRequestAlarm()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelRetryTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelRetryTimeoutAlarm()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelSafeModeAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelSafeModeAlarm()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelTeardownTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelTeardownTimeoutAlarm()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchildOpened(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->childOpened(ILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchildTransformCreated(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/IpSecTransform;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->childTransformCreated(ILandroid/net/IpSecTransform;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mikeConnectionInfoChanged(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/ipsec/ike/IkeSessionConnectionInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->ikeConnectionInfoChanged(ILandroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logDbg(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logInfo(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logInfo(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogVdbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logWtf(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmarkQuitting(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->markQuitting(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeReleaseWakeLock(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->maybeReleaseWakeLock()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmigrationCompleted(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/IpSecTransform;Landroid/net/IpSecTransform;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->migrationCompleted(ILandroid/net/IpSecTransform;Landroid/net/IpSecTransform;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendMessageAndAcquireWakeLock(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendMessageAndAcquireWakeLock(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msessionClosed(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sessionClosed(ILjava/lang/Exception;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msessionLost(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sessionLost(ILjava/lang/Exception;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDisconnectRequestAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->setDisconnectRequestAlarm()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRetryTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->setRetryTimeoutAlarm(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTeardownTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->setTeardownTimeoutAlarm()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 182
    const-class v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 200
    const-string v1, "192.0.2.0"

    invoke-static {v1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    sput-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->DUMMY_ADDR:Ljava/net/InetAddress;

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_TEARDOWN_TIMEOUT_ALARM"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TEARDOWN_TIMEOUT_ALARM:Ljava/lang/String;

    .line 206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_DISCONNECT_REQUEST_ALARM"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->DISCONNECT_REQUEST_ALARM:Ljava/lang/String;

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_RETRY_TIMEOUT_ALARM"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->RETRY_TIMEOUT_ALARM:Ljava/lang/String;

    .line 212
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_SAFEMODE_TIMEOUT_ALARM"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->SAFEMODE_TIMEOUT_ALARM:Ljava/lang/String;

    const/16 v0, 0x12

    const/16 v1, 0x19

    const/16 v2, 0x25

    const/16 v3, 0x14

    const/16 v4, 0xb

    .line 214
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->MERGED_CAPABILITIES:[I

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;Z)V
    .registers 15

    .line 806
    new-instance v7, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    invoke-direct {v7}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;ZLandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;ZLandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v5, p2

    move-object/from16 v1, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v6, p7

    .line 825
    sget-object v7, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    const-string v8, "Missing vcnContext"

    invoke-static {v2, v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object v8

    invoke-direct {v0, v7, v8}, Landroid/net/connectivity/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 634
    new-instance v8, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;

    const/4 v9, 0x0

    invoke-direct {v8, v0, v9}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    iput-object v8, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;

    .line 638
    new-instance v10, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-direct {v10, v0, v9}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    iput-object v10, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    .line 642
    new-instance v11, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;

    invoke-direct {v11, v0, v9}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    iput-object v11, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;

    .line 646
    new-instance v12, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;

    invoke-direct {v12, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    iput-object v12, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;

    .line 650
    new-instance v13, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;

    invoke-direct {v13, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    iput-object v13, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mRetryTimeoutState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;

    .line 670
    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v14

    iput v14, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mId:I

    .line 676
    iput-object v9, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTunnelIface:Landroid/net/IpSecManager$IpSecTunnelInterface;

    .line 705
    new-instance v15, Landroid/net/vcn/util/OneWayBoolean;

    invoke-direct {v15}, Landroid/net/vcn/util/OneWayBoolean;-><init>()V

    iput-object v15, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

    const/4 v15, 0x1

    .line 713
    iput v15, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownReason:I

    const/4 v15, 0x0

    .line 723
    iput-boolean v15, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsInSafeMode:Z

    const/4 v9, -0x1

    .line 745
    iput v9, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    .line 753
    iput v15, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mFailedAttempts:I

    .line 826
    iput-object v2, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 827
    const-string v9, "Missing subscriptionGroup"

    invoke-static {v5, v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v9, v5

    check-cast v9, Landroid/os/ParcelUuid;

    iput-object v5, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 828
    const-string v9, "Missing connectionConfig"

    invoke-static {v3, v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v9, v3

    check-cast v9, Landroid/net/vcn/VcnGatewayConnectionConfig;

    iput-object v3, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 829
    const-string v9, "Missing gatewayStatusCallback"

    .line 830
    invoke-static {v4, v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v4, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    iput-object v4, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mGatewayStatusCallback:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    move/from16 v4, p6

    .line 831
    iput-boolean v4, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsMobileDataEnabled:Z

    .line 832
    const-string v4, "Missing deps"

    invoke-static {v6, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object v6, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    .line 833
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->newVcnMetrics()Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v4

    iput-object v4, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    .line 835
    const-string v4, "Missing snapshot"

    invoke-static {v1, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 837
    new-instance v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnUnderlyingNetworkControllerCallback;

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnUnderlyingNetworkControllerCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlyingNetworkControllerCallback:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnUnderlyingNetworkControllerCallback;

    .line 840
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v9, 0x1

    invoke-virtual {v6, v4, v9, v7}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->newWakeLock(Landroid/content/Context;ILjava/lang/String;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;

    move-result-object v4

    iput-object v4, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mWakeLock:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;

    .line 842
    iget-object v6, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-object v7, v1

    move v4, v14

    move-object/from16 v1, p7

    .line 843
    invoke-virtual/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->newUnderlyingNetworkController(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnGatewayConnectionConfig;ILandroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlyingNetworkController:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    .line 850
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/net/IpSecManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/IpSecManager;

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIpSecManager:Landroid/net/IpSecManager;

    .line 851
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 853
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/net/ConnectivityDiagnosticsManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityDiagnosticsManager;

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    .line 855
    new-instance v2, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnConnectivityDiagnosticsCallback;

    const/4 v4, 0x0

    invoke-direct {v2, v0, v4}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnConnectivityDiagnosticsCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    iput-object v2, v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectivityDiagnosticsCallback:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnConnectivityDiagnosticsCallback;

    .line 857
    invoke-virtual {v3, v15}, Landroid/net/vcn/VcnGatewayConnectionConfig;->hasGatewayOption(I)Z

    move-result v3

    if-eqz v3, :cond_106

    .line 859
    new-instance v3, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v3}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 860
    invoke-virtual {v3, v15}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v3

    .line 861
    new-instance v4, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    new-instance v5, Landroid/os/Handler;

    .line 863
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v4, v5}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    .line 861
    invoke-virtual {v1, v3, v4, v2}, Landroid/net/ConnectivityDiagnosticsManager;->registerConnectivityDiagnosticsCallback(Landroid/net/NetworkRequest;Ljava/util/concurrent/Executor;Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;)V

    .line 867
    :cond_106
    invoke-virtual {v0, v8}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->addState(Landroid/net/connectivity/com/android/internal/util/State;)V

    .line 868
    invoke-virtual {v0, v10}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->addState(Landroid/net/connectivity/com/android/internal/util/State;)V

    .line 869
    invoke-virtual {v0, v11}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->addState(Landroid/net/connectivity/com/android/internal/util/State;)V

    .line 870
    invoke-virtual {v0, v12}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->addState(Landroid/net/connectivity/com/android/internal/util/State;)V

    .line 871
    invoke-virtual {v0, v13}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->addState(Landroid/net/connectivity/com/android/internal/util/State;)V

    .line 873
    invoke-virtual {v0, v8}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->setInitialState(Landroid/net/connectivity/com/android/internal/util/State;)V

    .line 874
    invoke-virtual {v0, v15}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->setDbg(Z)V

    .line 875
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->start()V

    return-void
.end method

.method private acquireWakeLock()V
    .registers 3

    .line 1010
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 1012
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

    invoke-virtual {v0}, Landroid/net/vcn/util/OneWayBoolean;->getValue()Z

    move-result v0

    if-nez v0, :cond_25

    .line 1013
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mWakeLock:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;->acquire()V

    .line 1015
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wakelock acquired: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mWakeLock:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method private buildChildParams()Landroid/net/ipsec/ike/ChildSessionParams;
    .registers 1

    .line 2804
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getTunnelConnectionParams()Landroid/net/ipsec/ike/IkeTunnelConnectionParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/ipsec/ike/IkeTunnelConnectionParams;->getTunnelModeChildSessionParams()Landroid/net/ipsec/ike/TunnelModeChildSessionParams;

    move-result-object p0

    return-object p0
.end method

.method private buildIkeParams(Landroid/net/Network;)Landroid/net/ipsec/ike/IkeSessionParams;
    .registers 3

    .line 2795
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 2796
    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getTunnelConnectionParams()Landroid/net/ipsec/ike/IkeTunnelConnectionParams;

    move-result-object p0

    .line 2797
    new-instance v0, Landroid/net/ipsec/ike/IkeSessionParams$Builder;

    .line 2798
    invoke-virtual {p0}, Landroid/net/ipsec/ike/IkeTunnelConnectionParams;->getIkeSessionParams()Landroid/net/ipsec/ike/IkeSessionParams;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/net/ipsec/ike/IkeSessionParams$Builder;-><init>(Landroid/net/ipsec/ike/IkeSessionParams;)V

    .line 2799
    invoke-virtual {v0, p1}, Landroid/net/ipsec/ike/IkeSessionParams$Builder;->setNetwork(Landroid/net/Network;)Landroid/net/ipsec/ike/IkeSessionParams$Builder;

    .line 2800
    invoke-virtual {v0}, Landroid/net/ipsec/ike/IkeSessionParams$Builder;->build()Landroid/net/ipsec/ike/IkeSessionParams;

    move-result-object p0

    return-object p0
.end method

.method static buildNetworkCapabilities(Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Z)Landroid/net/NetworkCapabilities;
    .registers 10

    .line 2334
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v1, 0x0

    .line 2336
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    const/16 v2, 0x1c

    .line 2337
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    const/16 v2, 0x15

    .line 2338
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 2341
    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getAllExposedCapabilities()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1b
    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez p2, :cond_35

    const/16 v4, 0xc

    if-eq v3, v4, :cond_1b

    const/4 v4, 0x2

    if-ne v3, v4, :cond_35

    goto :goto_1b

    .line 2348
    :cond_35
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_1b

    :cond_39
    if-eqz p1, :cond_f7

    .line 2352
    iget-object p2, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 2355
    sget-object v2, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->MERGED_CAPABILITIES:[I

    array-length v3, v2

    move v4, v1

    :goto_41
    if-ge v4, v3, :cond_51

    aget v5, v2, v4

    .line 2356
    invoke-virtual {p2, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_4e

    .line 2357
    invoke-virtual {v0, v5}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    :cond_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    .line 2362
    :cond_51
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getAdministratorUids()[I

    move-result-object v2

    .line 2363
    invoke-static {v2}, Ljava/util/Arrays;->sort([I)V

    .line 2366
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v3

    const/4 v4, 0x1

    if-lez v3, :cond_7a

    .line 2368
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v3

    .line 2367
    invoke-static {v2, v3}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v3

    if-gez v3, :cond_7a

    .line 2369
    array-length v3, v2

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    .line 2370
    array-length v3, v2

    sub-int/2addr v3, v4

    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v5

    aput v5, v2, v3

    .line 2371
    invoke-static {v2}, Ljava/util/Arrays;->sort([I)V

    .line 2377
    :cond_7a
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->setOwnerUid(I)Landroid/net/NetworkCapabilities$Builder;

    .line 2378
    array-length v3, v2

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    .line 2379
    array-length v3, v2

    sub-int/2addr v3, v4

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v5

    aput v5, v2, v3

    .line 2380
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->setAdministratorUids([I)Landroid/net/NetworkCapabilities$Builder;

    .line 2382
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getLinkUpstreamBandwidthKbps()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    .line 2383
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getLinkDownstreamBandwidthKbps()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    .line 2386
    invoke-virtual {p2, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-eqz v2, :cond_c1

    .line 2387
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v2

    instance-of v2, v2, Landroid/net/wifi/WifiInfo;

    if-eqz v2, :cond_c1

    .line 2388
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/WifiInfo;

    .line 2389
    new-instance v1, Landroid/net/vcn/VcnTransportInfo;

    .line 2392
    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getMinUdpPort4500NatTimeoutSeconds()I

    move-result p0

    invoke-direct {v1, p2, p0}, Landroid/net/vcn/VcnTransportInfo;-><init>(Landroid/net/wifi/WifiInfo;I)V

    .line 2389
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_ed

    .line 2393
    :cond_c1
    invoke-virtual {p2, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_e6

    .line 2394
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v1

    instance-of v1, v1, Landroid/net/TelephonyNetworkSpecifier;

    if-eqz v1, :cond_e6

    .line 2396
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p2

    check-cast p2, Landroid/net/TelephonyNetworkSpecifier;

    .line 2397
    new-instance v1, Landroid/net/vcn/VcnTransportInfo;

    .line 2399
    invoke-virtual {p2}, Landroid/net/TelephonyNetworkSpecifier;->getSubscriptionId()I

    move-result p2

    .line 2400
    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getMinUdpPort4500NatTimeoutSeconds()I

    move-result p0

    invoke-direct {v1, p2, p0}, Landroid/net/vcn/VcnTransportInfo;-><init>(II)V

    .line 2397
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_ed

    .line 2402
    :cond_e6
    sget-object p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    const-string p2, "Unknown transport type or missing TransportInfo/NetworkSpecifier for non-null underlying network"

    invoke-static {p0, p2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2407
    :goto_ed
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkCapabilities$Builder;->setUnderlyingNetworks(Ljava/util/List;)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_103

    .line 2409
    :cond_f7
    sget-object p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    const-string p2, "No underlying network while building network capabilities"

    invoke-static {p0, p2, p1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2415
    :goto_103
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private buildOpportunisticChildParams()Landroid/net/ipsec/ike/ChildSessionParams;
    .registers 4

    .line 2808
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 2809
    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getTunnelConnectionParams()Landroid/net/ipsec/ike/IkeTunnelConnectionParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/ipsec/ike/IkeTunnelConnectionParams;->getTunnelModeChildSessionParams()Landroid/net/ipsec/ike/TunnelModeChildSessionParams;

    move-result-object p0

    .line 2811
    new-instance v0, Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;

    invoke-direct {v0}, Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;-><init>()V

    .line 2813
    invoke-virtual {p0}, Landroid/net/ipsec/ike/ChildSessionParams;->getChildSaProposals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ipsec/ike/ChildSaProposal;

    .line 2814
    invoke-virtual {v0, v2}, Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;->addChildSaProposal(Landroid/net/ipsec/ike/ChildSaProposal;)Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;

    goto :goto_17

    .line 2817
    :cond_27
    invoke-virtual {p0}, Landroid/net/ipsec/ike/ChildSessionParams;->getInboundTrafficSelectors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ipsec/ike/IkeTrafficSelector;

    .line 2818
    invoke-virtual {v0, v2}, Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;->addInboundTrafficSelectors(Landroid/net/ipsec/ike/IkeTrafficSelector;)Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;

    goto :goto_2f

    .line 2821
    :cond_3f
    invoke-virtual {p0}, Landroid/net/ipsec/ike/ChildSessionParams;->getOutboundTrafficSelectors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_47
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ipsec/ike/IkeTrafficSelector;

    .line 2822
    invoke-virtual {v0, v2}, Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;->addOutboundTrafficSelectors(Landroid/net/ipsec/ike/IkeTrafficSelector;)Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;

    goto :goto_47

    .line 2826
    :cond_57
    invoke-virtual {p0}, Landroid/net/ipsec/ike/ChildSessionParams;->getHardLifetimeSeconds()I

    move-result v1

    invoke-virtual {p0}, Landroid/net/ipsec/ike/ChildSessionParams;->getSoftLifetimeSeconds()I

    move-result p0

    .line 2825
    invoke-virtual {v0, v1, p0}, Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;->setLifetimeSeconds(II)Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;

    .line 2828
    invoke-virtual {v0}, Landroid/net/ipsec/ike/TunnelModeChildSessionParams$Builder;->build()Landroid/net/ipsec/ike/TunnelModeChildSessionParams;

    move-result-object p0

    return-object p0
.end method

.method private cancelDisconnectRequestAlarm()V
    .registers 4

    .line 1242
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cancelling alarm to disconnect due to underlying network loss; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1247
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectRequestAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_1d

    .line 1248
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->cancel()V

    const/4 v0, 0x0

    .line 1249
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectRequestAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    .line 1253
    :cond_1d
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;

    const-string v1, "Underlying Network lost"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;-><init>(Ljava/lang/String;Z)V

    const/4 v1, 0x7

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->removeEqualMessages(ILjava/lang/Object;)V

    return-void
.end method

.method private cancelRetryTimeoutAlarm()V
    .registers 3

    .line 1275
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cancel retry alarm; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1277
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mRetryTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_1d

    .line 1278
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->cancel()V

    const/4 v0, 0x0

    .line 1279
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mRetryTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    :cond_1d
    const/4 v0, 0x2

    .line 1282
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->removeEqualMessages(I)V

    return-void
.end method

.method private cancelSafeModeAlarm()V
    .registers 3

    .line 1328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cancel safe mode alarm; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1330
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSafeModeTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_1d

    .line 1331
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->cancel()V

    const/4 v0, 0x0

    .line 1332
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSafeModeTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    :cond_1d
    const/16 v0, 0xa

    .line 1335
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->removeEqualMessages(I)V

    return-void
.end method

.method private cancelTeardownTimeoutAlarm()V
    .registers 3

    .line 1205
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cancelling teardown timeout alarm; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1207
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_1d

    .line 1208
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->cancel()V

    const/4 v0, 0x0

    .line 1209
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    :cond_1d
    const/16 v0, 0x8

    .line 1213
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->removeEqualMessages(I)V

    return-void
.end method

.method private childOpened(ILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V
    .registers 4

    .line 1445
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V

    const/4 p2, 0x6

    invoke-direct {p0, p2, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V

    return-void
.end method

.method private childTransformCreated(ILandroid/net/IpSecTransform;I)V
    .registers 5

    .line 1438
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventTransformCreatedInfo;

    invoke-direct {v0, p3, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventTransformCreatedInfo;-><init>(ILandroid/net/IpSecTransform;)V

    const/4 p2, 0x5

    invoke-direct {p0, p2, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V

    return-void
.end method

.method private createScheduledAlarm(Ljava/lang/String;Landroid/os/Message;J)Landroid/net/connectivity/com/android/internal/util/WakeupMessage;
    .registers 9

    .line 1162
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_12

    .line 1164
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    const-string p2, "Attempted to schedule alarm after StateMachine has quit"

    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logWarn(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0

    .line 1175
    :cond_12
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    new-instance v3, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/os/Message;)V

    .line 1176
    invoke-virtual {v1, v2, v0, p1, v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->newWakeupMessage(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    move-result-object p1

    .line 1181
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->getElapsedRealTime()J

    move-result-wide v0

    add-long/2addr v0, p3

    invoke-virtual {p1, v0, v1}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->schedule(J)V

    return-object p1
.end method

.method public static getSafeModeTimeoutMs(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/os/ParcelUuid;)J
    .registers 5

    .line 1312
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->isInTestMode()Z

    move-result p0

    if-eqz p0, :cond_9

    const/16 p0, 0xa

    goto :goto_b

    :cond_9
    const/16 p0, 0x1e

    .line 1316
    :goto_b
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getCarrierConfigForSubGrp(Landroid/os/ParcelUuid;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 1320
    const-string p2, "android.net.vcn.key_safe_mode_timeout_sec_int"

    .line 1321
    invoke-virtual {p1, p2, p0}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 1324
    :cond_17
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private getTagLogPrefix()Ljava/lang/String;
    .registers 3

    .line 2617
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[ "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private ikeConnectionInfoChanged(ILandroid/net/ipsec/ike/IkeSessionConnectionInfo;)V
    .registers 4

    .line 1411
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventIkeConnectionInfoChangedInfo;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventIkeConnectionInfoChangedInfo;-><init>(Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    const/16 p2, 0xc

    invoke-direct {p0, p2, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V

    return-void
.end method

.method private static isIkeAuthFailure(Ljava/lang/Exception;)Z
    .registers 3

    .line 1362
    instance-of v0, p0, Landroid/net/ipsec/ike/exceptions/IkeProtocolException;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1366
    :cond_6
    check-cast p0, Landroid/net/ipsec/ike/exceptions/IkeProtocolException;

    invoke-virtual {p0}, Landroid/net/ipsec/ike/exceptions/IkeProtocolException;->getErrorType()I

    move-result p0

    const/16 v0, 0x18

    if-ne p0, v0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    return v1
.end method

.method private synthetic lambda$createScheduledAlarm$0(Landroid/os/Message;)V
    .registers 2

    .line 1180
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(Landroid/os/Message;)V

    return-void
.end method

.method private logDbg(Ljava/lang/String;)V
    .registers 4

    .line 2627
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logInfo(Ljava/lang/String;)V
    .registers 5

    .line 2635
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2636
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[INFO] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getTagLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logInfo(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6

    .line 2640
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2641
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[INFO] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getTagLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logVdbg(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method private logWarn(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6

    .line 2650
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2651
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[WARN] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getTagLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logWtf(Ljava/lang/String;)V
    .registers 4

    .line 2665
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2666
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[WTF ] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .line 2670
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2671
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[WTF ] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private markQuitting(I)V
    .registers 3

    .line 1156
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

    invoke-virtual {v0}, Landroid/net/vcn/util/OneWayBoolean;->setTrue()V

    .line 1157
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownReason:I

    return-void
.end method

.method private maybeReleaseWakeLock()V
    .registers 2

    .line 1034
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 1035
    invoke-virtual {v0}, Landroid/os/Handler;->hasMessagesOrCallbacks()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_e

    :cond_d
    return-void

    .line 1036
    :cond_e
    :goto_e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->releaseWakeLock()V

    return-void
.end method

.method private migrationCompleted(ILandroid/net/IpSecTransform;Landroid/net/IpSecTransform;)V
    .registers 5

    .line 1430
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;

    invoke-direct {v0, p2, p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;-><init>(Landroid/net/IpSecTransform;Landroid/net/IpSecTransform;)V

    const/16 p2, 0xb

    invoke-direct {p0, p2, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V

    return-void
.end method

.method private notifyStatusCallbackForSessionClosed(Ljava/lang/Exception;)V
    .registers 6

    .line 1375
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->isIkeAuthFailure(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1377
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1378
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    goto :goto_59

    .line 1379
    :cond_14
    instance-of v0, p1, Landroid/net/ipsec/ike/exceptions/IkeInternalException;

    if-eqz v0, :cond_30

    .line 1380
    invoke-virtual {p1}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Ljava/io/IOException;

    if-eqz v0, :cond_30

    .line 1382
    const-class v0, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1383
    invoke-virtual {p1}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    goto :goto_59

    .line 1386
    :cond_30
    const-class v0, Ljava/lang/RuntimeException;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1387
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1389
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " with message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1391
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 1394
    :goto_59
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Encountered error; code="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", exceptionClass="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", exceptionMessage="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logDbg(Ljava/lang/String;)V

    .line 1402
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mGatewayStatusCallback:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 1403
    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getGatewayConnectionName()Ljava/lang/String;

    move-result-object p0

    .line 1402
    invoke-interface {v2, p0, v1, v0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;->onGatewayConnectionError(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private releaseWakeLock()V
    .registers 3

    .line 1020
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 1022
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mWakeLock:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;->release()V

    .line 1024
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wakelock released: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mWakeLock:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnWakeLock;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    return-void
.end method

.method private removeEqualMessages(I)V
    .registers 3

    const/4 v0, 0x0

    .line 1135
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->removeEqualMessages(ILjava/lang/Object;)V

    return-void
.end method

.method private removeEqualMessages(ILjava/lang/Object;)V
    .registers 4

    .line 1147
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 1149
    invoke-virtual {v0, p1, p2}, Landroid/os/Handler;->removeEqualMessages(ILjava/lang/Object;)V

    .line 1152
    :cond_9
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->maybeReleaseWakeLock()V

    return-void
.end method

.method private sendMessageAndAcquireWakeLock(II)V
    .registers 3

    .line 1097
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->acquireWakeLock()V

    .line 1098
    invoke-super {p0, p1, p2}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method private sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V
    .registers 5

    .line 1106
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->acquireWakeLock()V

    const/high16 v0, -0x80000000

    .line 1107
    invoke-super {p0, p1, p2, v0, p3}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method private sendMessageAndAcquireWakeLock(Landroid/os/Message;)V
    .registers 2

    .line 1124
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->acquireWakeLock()V

    .line 1125
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private sessionClosed(ILjava/lang/Exception;)V
    .registers 3

    if-eqz p2, :cond_5

    .line 1419
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->notifyStatusCallbackForSessionClosed(Ljava/lang/Exception;)V

    .line 1424
    :cond_5
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sessionLostWithoutCallback(ILjava/lang/Exception;)V

    const/4 p2, 0x4

    .line 1425
    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(II)V

    return-void
.end method

.method private sessionLost(ILjava/lang/Exception;)V
    .registers 8

    if-eqz p2, :cond_36

    .line 1348
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mGatewayStatusCallback:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 1349
    invoke-virtual {v1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getGatewayConnectionName()Ljava/lang/String;

    move-result-object v1

    const-class v2, Ljava/lang/RuntimeException;

    .line 1351
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Received "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1353
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " with message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1355
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 1348
    invoke-interface {v0, v1, v4, v2, v3}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;->onGatewayConnectionError(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 1358
    :cond_36
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sessionLostWithoutCallback(ILjava/lang/Exception;)V

    return-void
.end method

.method private sessionLostWithoutCallback(ILjava/lang/Exception;)V
    .registers 4

    .line 1339
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSessionLostInfo;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSessionLostInfo;-><init>(Ljava/lang/Exception;)V

    const/4 p2, 0x3

    invoke-direct {p0, p2, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V

    return-void
.end method

.method private setDisconnectRequestAlarm()V
    .registers 5

    .line 1217
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting alarm to disconnect due to underlying network loss; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1223
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectRequestAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_18

    return-void

    .line 1227
    :cond_18
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;

    const-string v1, "Underlying Network lost"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;-><init>(Ljava/lang/String;Z)V

    const/4 v1, 0x7

    const/high16 v3, -0x80000000

    .line 1228
    invoke-virtual {p0, v1, v3, v2, v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1234
    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->DISCONNECT_REQUEST_ALARM:Ljava/lang/String;

    const-wide/16 v2, 0x7530

    .line 1235
    invoke-direct {p0, v1, v0, v2, v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->createScheduledAlarm(Ljava/lang/String;Landroid/os/Message;J)Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectRequestAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    return-void
.end method

.method private setRetryTimeoutAlarm(J)V
    .registers 5

    .line 1260
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting retry alarm; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1264
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mRetryTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_2a

    .line 1265
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mRetryTimeoutAlarm should be null before being set; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logWtf(Ljava/lang/String;)V

    :cond_2a
    const/4 v0, 0x2

    .line 1270
    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    .line 1271
    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->RETRY_TIMEOUT_ALARM:Ljava/lang/String;

    invoke-direct {p0, v1, v0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->createScheduledAlarm(Ljava/lang/String;Landroid/os/Message;J)Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mRetryTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    return-void
.end method

.method private setTeardownTimeoutAlarm()V
    .registers 5

    .line 1186
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting teardown timeout alarm; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1190
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_2a

    .line 1191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mTeardownTimeoutAlarm should be null before being set; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logWtf(Ljava/lang/String;)V

    :cond_2a
    const/16 v0, 0x8

    .line 1196
    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    .line 1197
    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TEARDOWN_TIMEOUT_ALARM:Ljava/lang/String;

    const-wide/16 v2, 0x1388

    .line 1198
    invoke-direct {p0, v1, v0, v2, v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->createScheduledAlarm(Ljava/lang/String;Landroid/os/Message;J)Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    return-void
.end method


# virtual methods
.method buildConnectedLinkProperties(Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)Landroid/net/LinkProperties;
    .registers 12

    .line 2426
    invoke-virtual {p1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getTunnelConnectionParams()Landroid/net/ipsec/ike/IkeTunnelConnectionParams;

    move-result-object v0

    .line 2427
    new-instance v1, Landroid/net/LinkProperties;

    invoke-direct {v1}, Landroid/net/LinkProperties;-><init>()V

    .line 2429
    invoke-virtual {p2}, Landroid/net/IpSecManager$IpSecTunnelInterface;->getInterfaceName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/net/LinkProperties;->setInterfaceName(Ljava/lang/String;)V

    .line 2430
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;->getInternalAddresses()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_18
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/LinkAddress;

    .line 2431
    invoke-virtual {v1, v2}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    goto :goto_18

    .line 2433
    :cond_28
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;->getInternalDnsServers()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_30
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_40

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/net/InetAddress;

    .line 2434
    invoke-virtual {v1, p3}, Landroid/net/LinkProperties;->addDnsServer(Ljava/net/InetAddress;)Z

    goto :goto_30

    .line 2437
    :cond_40
    new-instance p2, Landroid/net/RouteInfo;

    new-instance p3, Landroid/net/IpPrefix;

    sget-object v2, Ljava/net/Inet4Address;->ANY:Ljava/net/InetAddress;

    const/4 v3, 0x0

    invoke-direct {p3, v2, v3}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    const/4 v2, 0x0

    const/4 v4, 0x1

    invoke-direct {p2, p3, v2, v2, v4}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;I)V

    invoke-virtual {v1, p2}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    .line 2439
    new-instance p2, Landroid/net/RouteInfo;

    new-instance p3, Landroid/net/IpPrefix;

    sget-object v5, Ljava/net/Inet6Address;->ANY:Ljava/net/InetAddress;

    invoke-direct {p3, v5, v3}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    invoke-direct {p2, p3, v2, v2, v4}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;I)V

    invoke-virtual {v1, p2}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    if-eqz p4, :cond_86

    .line 2444
    iget-object p2, p4, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->linkProperties:Landroid/net/LinkProperties;

    .line 2446
    invoke-virtual {p2}, Landroid/net/LinkProperties;->getTcpBufferSizes()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/net/LinkProperties;->setTcpBufferSizes(Ljava/lang/String;)V

    .line 2447
    invoke-virtual {p2}, Landroid/net/LinkProperties;->getMtu()I

    move-result p3

    if-nez p3, :cond_84

    .line 2452
    invoke-virtual {p2}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_84

    .line 2453
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    invoke-virtual {p2}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->getUnderlyingIfaceMtu(Ljava/lang/String;)I

    move-result p0

    move v3, p0

    goto :goto_92

    :cond_84
    move v3, p3

    goto :goto_92

    .line 2456
    :cond_86
    sget-object p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2}, Ljava/lang/IllegalStateException;-><init>()V

    const-string p3, "No underlying network while building link properties"

    invoke-static {p0, p3, p2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2463
    :goto_92
    invoke-virtual {v0}, Landroid/net/ipsec/ike/IkeTunnelConnectionParams;->getTunnelModeChildSessionParams()Landroid/net/ipsec/ike/TunnelModeChildSessionParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/ipsec/ike/TunnelModeChildSessionParams;->getSaProposals()Ljava/util/List;

    move-result-object p0

    .line 2464
    invoke-virtual {p1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getMaxMtu()I

    move-result p1

    .line 2466
    invoke-virtual {p5}, Landroid/net/ipsec/ike/IkeSessionConnectionInfo;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object p2

    instance-of p2, p2, Ljava/net/Inet4Address;

    .line 2462
    invoke-static {p0, p1, v3, p2}, Landroid/net/vcn/util/MtuUtils;->getMtu(Ljava/util/List;IIZ)I

    move-result p0

    .line 2461
    invoke-virtual {v1, p0}, Landroid/net/LinkProperties;->setMtu(I)V

    return-object v1
.end method

.method buildIkeSession(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;
    .registers 9

    .line 2833
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    .line 2835
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 2837
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildIkeParams(Landroid/net/Network;)Landroid/net/ipsec/ike/IkeSessionParams;

    move-result-object v3

    .line 2838
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildChildParams()Landroid/net/ipsec/ike/ChildSessionParams;

    move-result-object v4

    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;

    invoke-direct {v5, p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V

    new-instance v6, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;

    invoke-direct {v6, p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V

    .line 2835
    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->newIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/ipsec/ike/IkeSessionParams;Landroid/net/ipsec/ike/ChildSessionParams;Landroid/net/ipsec/ike/IkeSessionCallback;Landroid/net/ipsec/ike/ChildSessionCallback;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object p0

    return-object p0
.end method

.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    .line 2682
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 2684
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VcnGatewayConnection ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    invoke-virtual {v1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getGatewayConnectionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "):"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2685
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2687
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Current state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2689
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getCurrentState()Landroid/net/connectivity/com/android/internal/util/IState;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_34

    move-object v1, v2

    goto :goto_40

    .line 2691
    :cond_34
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getCurrentState()Landroid/net/connectivity/com/android/internal/util/IState;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    :goto_40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2687
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2692
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsQuitting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

    invoke-virtual {v1}, Landroid/net/vcn/util/OneWayBoolean;->getValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2693
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsInSafeMode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsInSafeMode:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2694
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2695
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mFailedAttempts: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mFailedAttempts:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2696
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mNetworkAgent.getNetwork(): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2698
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    if-nez v1, :cond_a6

    goto :goto_aa

    :cond_a6
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object v2

    :goto_aa
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2696
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2699
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2701
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlyingNetworkController:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 2702
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2704
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    if-nez v0, :cond_c9

    .line 2705
    const-string p0, "mIkeSession: null"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_e8

    .line 2707
    :cond_c9
    const-string v0, "mIkeSession:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2711
    :try_start_ce
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_d3} :catch_d4

    goto :goto_e8

    :catch_d4
    move-exception p0

    .line 2713
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to dump IkeSession: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2717
    :goto_e8
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method getConnectivityDiagnosticsCallback()Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;
    .registers 1

    .line 2732
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectivityDiagnosticsCallback:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnConnectivityDiagnosticsCallback;

    return-object p0
.end method

.method getIkeConnectionInfo()Landroid/net/ipsec/ike/IkeSessionConnectionInfo;
    .registers 1

    .line 2747
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeConnectionInfo:Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    return-object p0
.end method

.method getIkeSession()Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;
    .registers 1

    .line 2768
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    return-object p0
.end method

.method public getLogPrefix()Ljava/lang/String;
    .registers 4

    .line 2608
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 2609
    invoke-static {v1}, Landroid/net/vcn/util/LogUtils;->getHashedSubscriptionGroup(Landroid/os/ParcelUuid;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 2611
    invoke-virtual {v2}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getGatewayConnectionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getNetworkAgent()Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;
    .registers 1

    .line 2778
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    return-object p0
.end method

.method getTeardownReason()I
    .registers 1

    .line 2758
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownReason:I

    return p0
.end method

.method getUnderlyingNetwork()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;
    .registers 1

    .line 2737
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    return-object p0
.end method

.method getUnderlyingNetworkControllerCallback()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;
    .registers 1

    .line 2727
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlyingNetworkControllerCallback:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnUnderlyingNetworkControllerCallback;

    return-object p0
.end method

.method public isInSafeMode()Z
    .registers 2

    .line 881
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 883
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsInSafeMode:Z

    return p0
.end method

.method isQuitting()Z
    .registers 1

    .line 2752
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

    invoke-virtual {p0}, Landroid/net/vcn/util/OneWayBoolean;->getValue()Z

    move-result p0

    return p0
.end method

.method protected onQuitting()V
    .registers 5

    .line 899
    const-string v0, "Quitting VcnGatewayConnection"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logInfo(Ljava/lang/String;)V

    .line 901
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 902
    const-string v0, "NetworkAgent was non-null in onQuitting"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logWtf(Ljava/lang/String;)V

    .line 903
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mId:I

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getIdentityHashCode()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logVcnNetworkNotConnected(II)V

    .line 904
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->unregister()V

    .line 905
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    .line 908
    :cond_23
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    if-eqz v0, :cond_33

    .line 909
    const-string v0, "IkeSession was non-null in onQuitting"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logWtf(Ljava/lang/String;)V

    .line 910
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->kill()V

    .line 911
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    .line 915
    :cond_33
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTunnelIface:Landroid/net/IpSecManager$IpSecTunnelInterface;

    if-eqz v0, :cond_3a

    .line 916
    invoke-virtual {v0}, Landroid/net/IpSecManager$IpSecTunnelInterface;->close()V

    .line 919
    :cond_3a
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->releaseWakeLock()V

    .line 921
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelTeardownTimeoutAlarm()V

    .line 922
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelDisconnectRequestAlarm()V

    .line 923
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelRetryTimeoutAlarm()V

    .line 924
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->cancelSafeModeAlarm()V

    .line 926
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlyingNetworkController:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->teardown()V

    .line 928
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mGatewayStatusCallback:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;->onQuit()V

    .line 930
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mId:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTeardownReason:I

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logVcnGatewayTeardown(II)V

    .line 931
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectivityDiagnosticsCallback:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnConnectivityDiagnosticsCallback;

    invoke-virtual {v0, p0}, Landroid/net/ConnectivityDiagnosticsManager;->unregisterConnectivityDiagnosticsCallback(Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;)V

    return-void
.end method

.method sendDisconnectRequestedAndAcquireWakelock(Ljava/lang/String;Z)V
    .registers 4

    .line 2788
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;-><init>(Ljava/lang/String;Z)V

    const/4 p1, 0x7

    const/high16 p2, -0x80000000

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(IILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;)V

    return-void
.end method

.method setIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;)V
    .registers 2

    .line 2773
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIkeSession:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    return-void
.end method

.method setNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;)V
    .registers 2

    .line 2783
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mNetworkAgent:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    return-void
.end method

.method setQuitting()V
    .registers 1

    .line 2763
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mIsQuitting:Landroid/net/vcn/util/OneWayBoolean;

    invoke-virtual {p0}, Landroid/net/vcn/util/OneWayBoolean;->setTrue()V

    return-void
.end method

.method setSafeModeAlarm()V
    .registers 6

    .line 1287
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    invoke-virtual {v0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->isSafeModeEnabled()Z

    move-result v0

    if-nez v0, :cond_e

    .line 1288
    const-string v0, "setSafeModeAlarm: safe mode disabled"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    return-void

    .line 1292
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting safe mode alarm; mCurrentToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mCurrentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logVdbg(Ljava/lang/String;)V

    .line 1295
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSafeModeTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_26

    return-void

    :cond_26
    const/16 v0, 0xa

    const/high16 v1, -0x80000000

    .line 1299
    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v0

    .line 1300
    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->SAFEMODE_TIMEOUT_ALARM:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 1304
    invoke-static {v2, v3, v4}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getSafeModeTimeoutMs(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/os/ParcelUuid;)J

    move-result-wide v2

    .line 1301
    invoke-direct {p0, v1, v0, v2, v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->createScheduledAlarm(Ljava/lang/String;Landroid/os/Message;J)Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mSafeModeTimeoutAlarm:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    return-void
.end method

.method setTunnelInterface(Landroid/net/IpSecManager$IpSecTunnelInterface;)V
    .registers 2

    .line 2722
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mTunnelIface:Landroid/net/IpSecManager$IpSecTunnelInterface;

    return-void
.end method

.method setUnderlyingNetwork(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)V
    .registers 2

    .line 2742
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    return-void
.end method

.method public teardownAsynchronously()V
    .registers 3

    .line 892
    const-string v0, "Triggering async teardown"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->logDbg(Ljava/lang/String;)V

    .line 893
    const-string v0, "teardown() called on VcnTunnel"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendDisconnectRequestedAndAcquireWakelock(Ljava/lang/String;Z)V

    return-void
.end method

.method public updateSubscriptionSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 3

    .line 942
    const-string v0, "Missing snapshot"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 943
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 945
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 946
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mUnderlyingNetworkController:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->updateSubscriptionSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    const/16 p1, 0x9

    const/high16 v0, -0x80000000

    .line 948
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendMessageAndAcquireWakeLock(II)V

    return-void
.end method
