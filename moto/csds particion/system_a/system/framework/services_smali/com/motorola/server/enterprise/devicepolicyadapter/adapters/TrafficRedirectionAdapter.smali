.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;
.super Ljava/lang/Object;
.source "TrafficRedirectionAdapter.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 13
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;->mContext:Landroid/content/Context;

    .line 19
    return-void
.end method

.method private getNetworkPolicyManager()Landroid/net/NetworkPolicyManager;
    .registers 3

    .line 36
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/NetworkPolicyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkPolicyManager;

    return-object v0
.end method


# virtual methods
.method public getServiceProxyName()Ljava/lang/String;
    .registers 2

    .line 32
    const-string v0, "motoproxyd"

    return-object v0
.end method

.method public redirectTcpTraffic(ZLjava/lang/String;I[II)V
    .registers 13
    .param p1, "state"    # Z
    .param p2, "hostString"    # Ljava/lang/String;
    .param p3, "port"    # I
    .param p4, "uidList"    # [I
    .param p5, "userId"    # I

    .line 23
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;->getNetworkPolicyManager()Landroid/net/NetworkPolicyManager;

    move-result-object v6

    .line 24
    .local v6, "networkPolicyManager":Landroid/net/NetworkPolicyManager;
    if-nez v6, :cond_e

    .line 25
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;->TAG:Ljava/lang/String;

    const-string v1, "NetworkPolicyManager instance null. Occurs only on emulator environment"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    return-void

    .line 28
    :cond_e
    move-object v0, v6

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/net/NetworkPolicyManager;->redirectTcpTraffic(ZLjava/lang/String;I[II)V

    .line 29
    return-void
.end method
