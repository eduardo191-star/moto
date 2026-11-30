.class public Lcom/android/server/wifi/p2p/ExternalApproverManager;
.super Ljava/lang/Object;
.source "ExternalApproverManager.java"


# instance fields
.field mApproverByAddress:Ljava/util/Map;

.field mApprovers:Ljava/util/Map;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$RLOU8KXCBcXFMaiPC_evDZF5vrs(Landroid/os/IBinder;Ljava/util/Map$Entry;)Z
    .registers 2

    .line 82
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/os/IBinder;

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$UjPBeRnBPQGFacfLuCS6iA1F5M4(Lcom/android/server/wifi/p2p/ExternalApproverManager;Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->lambda$removeAll$1(Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApprovers:Ljava/util/Map;

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApproverByAddress:Ljava/util/Map;

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method private synthetic lambda$removeAll$1(Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;)V
    .registers 3

    .line 130
    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getKey()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getAddress()Landroid/net/MacAddress;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->remove(Landroid/os/IBinder;Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3

    .line 140
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mVerboseLoggingEnabled:Z

    if-nez p0, :cond_5

    return-void

    .line 141
    :cond_5
    const-string p0, "ExternalApproverManager"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 136
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public get(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 90
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApproverByAddress:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    return-object p0
.end method

.method public get(Landroid/os/IBinder;Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    if-nez p2, :cond_7

    return-object v0

    .line 98
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApprovers:Ljava/util/Map;

    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    return-object p0
.end method

.method public get(Landroid/os/IBinder;)Ljava/util/List;
    .registers 3

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 81
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApprovers:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda1;-><init>(Landroid/os/IBinder;)V

    .line 82
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda2;-><init>()V

    .line 83
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 84
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public put(Landroid/os/IBinder;Landroid/net/MacAddress;Landroid/os/Message;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    if-nez p2, :cond_7

    return-object v0

    :cond_7
    if-nez p3, :cond_a

    return-object v0

    .line 61
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApproverByAddress:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    if-eqz v0, :cond_40

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Replace an existing approver: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->logd(Ljava/lang/String;)V

    .line 64
    iget-object v1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApprovers:Ljava/util/Map;

    new-instance v2, Landroid/util/Pair;

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getKey()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getAddress()Landroid/net/MacAddress;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    iget-object v1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApproverByAddress:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    :cond_40
    new-instance v1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    .line 70
    invoke-static {p3}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p3

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;-><init>(Lcom/android/server/wifi/p2p/ExternalApproverManager;Landroid/os/IBinder;Landroid/net/MacAddress;Landroid/os/Message;)V

    .line 71
    iget-object p3, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApprovers:Ljava/util/Map;

    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    iget-object p1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApproverByAddress:Ljava/util/Map;

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Add an approver: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->logd(Ljava/lang/String;)V

    return-object v0
.end method

.method public remove(Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;
    .registers 5

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 104
    :cond_4
    iget-object v0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApproverByAddress:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    if-eqz p1, :cond_20

    .line 106
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApprovers:Ljava/util/Map;

    new-instance v0, Landroid/util/Pair;

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getKey()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->getAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_20
    return-object p1
.end method

.method public remove(Landroid/os/IBinder;Landroid/net/MacAddress;)Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    if-nez p2, :cond_7

    return-object v0

    .line 117
    :cond_7
    iget-object v1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApprovers:Ljava/util/Map;

    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    if-nez p1, :cond_17

    return-object v0

    .line 120
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager;->mApproverByAddress:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public removeAll(Landroid/os/IBinder;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    .line 128
    :cond_3
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->get(Landroid/os/IBinder;)Ljava/util/List;

    move-result-object p1

    .line 129
    new-instance v0, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/p2p/ExternalApproverManager;)V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method
