.class public Lcom/android/server/wifi/hotspot2/PasspointProvisioner;
.super Ljava/lang/Object;
.source "PasspointProvisioner.java"


# instance fields
.field private mCallingUid:I

.field private final mContext:Landroid/content/Context;

.field private mCurrentSessionId:I

.field private mLooper:Landroid/os/Looper;

.field private final mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

.field private final mOsuNetworkCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;

.field private final mOsuNetworkConnection:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

.field private final mOsuServerConnection:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

.field private mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

.field private final mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

.field private final mSystemInfo:Lcom/android/server/wifi/hotspot2/SystemInfo;

.field private mVerboseLoggingEnabled:Z

.field private final mWfaKeyStore:Lcom/android/server/wifi/hotspot2/WfaKeyStore;

.field private mWifiManager:Landroid/net/wifi/WifiManager;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method public static synthetic $r8$lambda$18XA7Lb-pMr1qp8rokZo8ZHjiCM(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->lambda$startSubscriptionProvisioning$1(Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_EnmDWeXAIHCsMnSeOl6X2oulKw(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->lambda$init$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mCurrentSessionId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLooper(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/os/Looper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mLooper:Landroid/os/Looper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOsuNetworkCallbacks(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuNetworkCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOsuNetworkConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuNetworkConnection:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOsuServerConnection(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/OsuServerConnection;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuServerConnection:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSystemInfo(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/SystemInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mSystemInfo:Lcom/android/server/wifi/hotspot2/SystemInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiManager(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Landroid/net/wifi/WifiManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentSessionId(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mCurrentSessionId:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiMetrics;)V
    .registers 7

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 90
    iput v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mCurrentSessionId:I

    .line 92
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mVerboseLoggingEnabled:Z

    .line 102
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mContext:Landroid/content/Context;

    .line 103
    invoke-virtual {p3, p1}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makeOsuNetworkConnection(Landroid/content/Context;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuNetworkConnection:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    .line 104
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    .line 105
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuNetworkCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;

    .line 106
    invoke-virtual {p3}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makeOsuServerConnection()Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuServerConnection:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    .line 107
    invoke-virtual {p3}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makeWfaKeyStore()Lcom/android/server/wifi/hotspot2/WfaKeyStore;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mWfaKeyStore:Lcom/android/server/wifi/hotspot2/WfaKeyStore;

    .line 108
    invoke-virtual {p3, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->getSystemInfo(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/hotspot2/SystemInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mSystemInfo:Lcom/android/server/wifi/hotspot2/SystemInfo;

    .line 109
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

    .line 110
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 111
    iput-object p5, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-void
.end method

.method private synthetic lambda$init$0()V
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mWfaKeyStore:Lcom/android/server/wifi/hotspot2/WfaKeyStore;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->load()V

    .line 127
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuServerConnection:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

    const-string v2, "TLS"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->getSSLContext(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mWfaKeyStore:Lcom/android/server/wifi/hotspot2/WfaKeyStore;

    .line 128
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/WfaKeyStore;->get()Ljava/security/KeyStore;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->getTrustManagerFactory(Ljava/security/KeyStore;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object p0

    .line 127
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->init(Ljavax/net/ssl/SSLContext;Ljavax/net/ssl/TrustManagerFactory;)V

    return-void
.end method

.method private synthetic lambda$startSubscriptionProvisioning$1(Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V
    .registers 3

    .line 160
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->startProvisioning(Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V

    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 3

    .line 138
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mVerboseLoggingEnabled:Z

    .line 139
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuNetworkConnection:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->enableVerboseLogging(Z)V

    .line 140
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuServerConnection:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->enableVerboseLogging(Z)V

    return-void
.end method

.method public init(Landroid/os/Looper;)V
    .registers 4

    .line 120
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mLooper:Landroid/os/Looper;

    .line 121
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mContext:Landroid/content/Context;

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 122
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->start(Landroid/os/Handler;)V

    .line 123
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mOsuNetworkConnection:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->init(Landroid/os/Handler;)V

    .line 125
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z
    .registers 5

    .line 155
    iput p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mCallingUid:I

    .line 157
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Provisioning started with "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/OsuProvider;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PasspointProvisioner"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->mProvisioningStateMachine:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0
.end method
