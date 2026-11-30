.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetworkReassignment"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;
    }
.end annotation


# instance fields
.field private final mReassignments:Ljava/util/ArrayList;


# direct methods
.method static bridge synthetic -$$Nest$mgetReassignment(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->getReassignment(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .registers 2

    .line 12558
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12586
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->mReassignments:Ljava/util/ArrayList;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;-><init>()V

    return-void
.end method

.method private getReassignment(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;
    .registers 4

    .line 12612
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->getRequestReassignments()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;

    .line 12613
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNetworkRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    if-ne p1, v1, :cond_8

    return-object v0

    :cond_19
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method addRequestReassignment(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;)V
    .registers 8

    .line 12593
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 12597
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->mReassignments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_43

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;

    .line 12598
    iget-object v4, v3, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNetworkRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    iget-object v5, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->mNetworkRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    goto :goto_d

    .line 12599
    :cond_22
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Trying to reassign ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "] but already have ["

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 12605
    :cond_43
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->mReassignments:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public debugString()Ljava/lang/String;
    .registers 4

    .line 12629
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkReassignment :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12631
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->mReassignments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    const-string p0, " no changes"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 12632
    :cond_19
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->getRequestReassignments()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_21
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;

    .line 12633
    const-string v2, "\n  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_21

    .line 12635
    :cond_36
    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getRequestReassignments()Ljava/lang/Iterable;
    .registers 1

    .line 12589
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->mReassignments:Ljava/util/ArrayList;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 12619
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "NetReassign ["

    const-string v2, "]"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 12621
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->mReassignments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string p0, "no changes"

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 12622
    :cond_1e
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment;->getRequestReassignments()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_26
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;

    .line 12623
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkReassignment$RequestReassignment;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_26

    .line 12625
    :cond_3a
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
