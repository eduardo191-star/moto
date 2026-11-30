.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;
.super Ljava/lang/Object;
.source "NetworkOffer.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;


# instance fields
.field public final callback:Landroid/net/connectivity/android/net/INetworkOfferCallback;

.field public final caps:Landroid/net/NetworkCapabilities;

.field private final mCurrentlyNeeded:Ljava/util/Set;

.field public final providerId:I

.field public final score:Landroid/net/connectivity/com/android/server/connectivity/FullScore;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/FullScore;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/android/net/INetworkOfferCallback;I)V
    .registers 6

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    .line 65
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->score:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    .line 66
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p2

    check-cast p1, Landroid/net/NetworkCapabilities;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->caps:Landroid/net/NetworkCapabilities;

    .line 67
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p3, Landroid/net/connectivity/android/net/INetworkOfferCallback;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->callback:Landroid/net/connectivity/android/net/INetworkOfferCallback;

    .line 68
    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->providerId:I

    return-void
.end method


# virtual methods
.method public getCapsNoCopy()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 82
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->caps:Landroid/net/NetworkCapabilities;

    return-object p0
.end method

.method public getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 1

    .line 75
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->score:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    return-object p0
.end method

.method public migrateFrom(Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;)V
    .registers 4

    .line 155
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->callback:Landroid/net/connectivity/android/net/INetworkOfferCallback;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/INetworkOfferCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->callback:Landroid/net/connectivity/android/net/INetworkOfferCallback;

    invoke-interface {v1}, Landroid/net/connectivity/android/net/INetworkOfferCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 159
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 160
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 156
    :cond_1f
    const-string p0, "Can only migrate from a previous version of the same offer"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public neededFor(Landroid/net/NetworkRequest;)Z
    .registers 2

    .line 126
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public notifyUnneeded()V
    .registers 4

    .line 137
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkRequest;

    .line 138
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->callback:Landroid/net/connectivity/android/net/INetworkOfferCallback;

    invoke-interface {v2, v1}, Landroid/net/connectivity/android/net/INetworkOfferCallback;->onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_17} :catch_18

    goto :goto_6

    .line 143
    :catch_18
    :cond_18
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public onNetworkNeeded(Landroid/net/NetworkRequest;)V
    .registers 3

    .line 90
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 93
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 95
    :try_start_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->callback:Landroid/net/connectivity/android/net/INetworkOfferCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetworkOfferCallback;->onNetworkNeeded(Landroid/net/NetworkRequest;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_12

    :catch_12
    return-void

    .line 91
    :cond_13
    const-string p0, "Network already needed"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    .registers 3

    .line 109
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 112
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 114
    :try_start_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->callback:Landroid/net/connectivity/android/net/INetworkOfferCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetworkOfferCallback;->onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_12

    :catch_12
    return-void

    .line 110
    :cond_13
    const-string p0, "Network already unneeded"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 166
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->mCurrentlyNeeded:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkRequest;

    .line 167
    iget v2, v2, Landroid/net/NetworkRequest;->requestId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 169
    :cond_21
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NetworkOffer [ Provider Id ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->providerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->score:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " Caps "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;->caps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " Needed by "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
