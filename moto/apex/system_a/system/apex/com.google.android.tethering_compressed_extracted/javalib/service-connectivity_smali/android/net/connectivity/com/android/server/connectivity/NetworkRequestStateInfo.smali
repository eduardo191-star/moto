.class Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;
.super Ljava/lang/Object;
.source "NetworkRequestStateInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;
    }
.end annotation


# instance fields
.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

.field private final mNetworkRequest:Landroid/net/NetworkRequest;

.field private mNetworkRequestDurationMillis:I

.field private final mNetworkRequestReceivedTime:J

.field private mNetworkRequestState:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;


# direct methods
.method constructor <init>(Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

    .line 45
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    .line 46
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;->getElapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestReceivedTime:J

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestDurationMillis:I

    .line 48
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;->RECEIVED:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestState:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;)V
    .registers 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

    .line 53
    new-instance v0, Landroid/net/NetworkRequest;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    invoke-direct {v0, v1}, Landroid/net/NetworkRequest;-><init>(Landroid/net/NetworkRequest;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    .line 54
    iget-wide v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestReceivedTime:J

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestReceivedTime:J

    .line 55
    iget v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestDurationMillis:I

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestDurationMillis:I

    .line 57
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestState:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestState:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    return-void
.end method


# virtual methods
.method public getNetCapabilityInternet()Z
    .registers 2

    .line 93
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method public getNetCapabilityNotMetered()Z
    .registers 2

    .line 89
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method public getNetworkRequestDurationMillis()I
    .registers 1

    .line 97
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestDurationMillis:I

    return p0
.end method

.method public getNetworkRequestStateStatsType()I
    .registers 2

    .line 67
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestState:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;->RECEIVED:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 69
    :cond_8
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;->REMOVED:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    if-ne p0, v0, :cond_e

    const/4 p0, 0x2

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public getPackageUid()I
    .registers 1

    .line 81
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    iget-object p0, p0, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getRequestorUid()I

    move-result p0

    return p0
.end method

.method public getRequestId()I
    .registers 1

    .line 77
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    iget p0, p0, Landroid/net/NetworkRequest;->requestId:I

    return p0
.end method

.method public getTransportTypes()I
    .registers 3

    .line 85
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequest:Landroid/net/NetworkRequest;

    iget-object p0, p0, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/BitUtils;->packBits([I)J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public setNetworkRequestRemoved()V
    .registers 5

    .line 61
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;->REMOVED:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestState:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$NetworkRequestState;

    .line 62
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

    .line 63
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestReceivedTime:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->mNetworkRequestDurationMillis:I

    return-void
.end method
