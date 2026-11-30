.class public Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;
.super Landroid/net/connectivity/android/net/ip/IpClientCallbacks;
.source "L2capNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/L2capNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "L2capIpClient"
.end annotation


# instance fields
.field private mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

.field private volatile mLinkProperties:Landroid/net/LinkProperties;

.field private final mLogTag:Ljava/lang/String;

.field private final mOnIpClientCreatedCv:Landroid/os/ConditionVariable;

.field private final mOnProvisioningSuccessCv:Landroid/os/ConditionVariable;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 64
    invoke-direct {p0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;-><init>()V

    .line 57
    new-instance v0, Landroid/os/ConditionVariable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mOnIpClientCreatedCv:Landroid/os/ConditionVariable;

    .line 58
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0, v1}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mOnProvisioningSuccessCv:Landroid/os/ConditionVariable;

    .line 65
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mLogTag:Ljava/lang/String;

    .line 66
    invoke-static {p2, p3, p0}, Landroid/net/connectivity/android/net/ip/IpClientUtil;->makeIpClient(Landroid/content/Context;Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V

    return-void
.end method


# virtual methods
.method public onIpClientCreated(Landroid/net/connectivity/android/net/ip/IIpClient;)V
    .registers 4

    .line 71
    new-instance v0, Landroid/net/connectivity/android/net/ip/IpClientManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mLogTag:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Landroid/net/connectivity/android/net/ip/IpClientManager;-><init>(Landroid/net/connectivity/android/net/ip/IIpClient;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    .line 72
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mOnIpClientCreatedCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onProvisioningFailure(Landroid/net/LinkProperties;)V
    .registers 5

    .line 84
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mLogTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to provision l2cap tun: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 85
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mLinkProperties:Landroid/net/LinkProperties;

    .line 86
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mOnProvisioningSuccessCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onProvisioningSuccess(Landroid/net/LinkProperties;)V
    .registers 5

    .line 77
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mLogTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Successfully provisioned l2cap tun: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mLinkProperties:Landroid/net/LinkProperties;

    .line 79
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mOnProvisioningSuccessCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public start()Landroid/net/LinkProperties;
    .registers 3

    .line 96
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mOnIpClientCreatedCv:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    .line 98
    new-instance v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    .line 99
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withoutIPv4()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withIpv6LinkLocalOnly()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withRandomMacAddress()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->build()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    move-result-object v0

    .line 103
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    invoke-virtual {v1, v0}, Landroid/net/connectivity/android/net/ip/IpClientManager;->startProvisioning(Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;)Z

    .line 106
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mOnProvisioningSuccessCv:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    .line 107
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/L2capNetwork$L2capIpClient;->mLinkProperties:Landroid/net/LinkProperties;

    return-object p0
.end method
