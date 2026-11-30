.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RequestReassignment"
.end annotation


# instance fields
.field public final mNetworkRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

.field public final mNewNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field public final mNewNetworkRequest:Landroid/net/NetworkRequest;

.field public final mOldNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field public final mOldNetworkRequest:Landroid/net/NetworkRequest;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/NetworkRequest;Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 6

    .line 12569
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12570
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNetworkRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    .line 12571
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mOldNetworkRequest:Landroid/net/NetworkRequest;

    .line 12572
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNewNetworkRequest:Landroid/net/NetworkRequest;

    .line 12573
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mOldNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 12574
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNewNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 12578
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNewNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_5

    goto :goto_10

    .line 12579
    :cond_5
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNetworkRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    .line 12580
    :goto_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v0, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " : "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12581
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mOldNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    const-string v2, "null"

    if-eqz v0, :cond_30

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v0}, Landroid/net/Network;->getNetId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_31

    :cond_30
    move-object v0, v2

    :goto_31
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " \u2192 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12582
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNewNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    if-eqz p0, :cond_47

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p0}, Landroid/net/Network;->getNetId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_47
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
