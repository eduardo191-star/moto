.class public abstract Lcom/android/wifi/x/android/net/NetworkFactory;
.super Ljava/lang/Object;
.source "NetworkFactory.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field final mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

.field private mRefCount:I


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V
    .registers 6

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 89
    iput v0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mRefCount:I

    .line 64
    iput-object p3, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->LOG_TAG:Ljava/lang/String;

    .line 65
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p3

    if-eqz p3, :cond_16

    .line 66
    new-instance p3, Lcom/android/wifi/x/android/net/NetworkFactoryImpl;

    invoke-direct {p3, p0, p1, p2, p4}, Lcom/android/wifi/x/android/net/NetworkFactoryImpl;-><init>(Lcom/android/wifi/x/android/net/NetworkFactory;Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;)V

    iput-object p3, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    return-void

    .line 68
    :cond_16
    new-instance p3, Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;

    invoke-direct {p3, p0, p1, p2, p4}, Lcom/android/wifi/x/android/net/NetworkFactoryLegacyImpl;-><init>(Lcom/android/wifi/x/android/net/NetworkFactory;Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;)V

    iput-object p3, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    return-void
.end method


# virtual methods
.method public acceptRequest(Landroid/net/NetworkRequest;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 208
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public getProvider()Landroid/net/NetworkProvider;
    .registers 1

    .line 200
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->getProvider()Landroid/net/NetworkProvider;

    move-result-object p0

    return-object p0
.end method

.method protected getRequestCount()I
    .registers 1

    .line 192
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->getRequestCount()I

    move-result p0

    return p0
.end method

.method protected log(Ljava/lang/String;)V
    .registers 2

    .line 204
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected abstract needNetworkFor(Landroid/net/NetworkRequest;)V
.end method

.method public obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
    .registers 5

    .line 80
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method protected final reevaluateAllRequests()V
    .registers 1

    .line 111
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->reevaluateAllRequests()V

    return-void
.end method

.method public register()V
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->LOG_TAG:Ljava/lang/String;

    invoke-interface {v0, p0}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->register(Ljava/lang/String;)V

    return-void
.end method

.method protected abstract releaseNetworkFor(Landroid/net/NetworkRequest;)V
.end method

.method protected releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 147
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public setCapabilityFilter(Landroid/net/NetworkCapabilities;)V
    .registers 2

    .line 187
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->setCapabilityFilter(Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method public setScoreFilter(I)V
    .registers 2

    .line 169
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactoryShim;->setScoreFilter(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactory;->mImpl:Lcom/android/wifi/x/android/net/NetworkFactoryShim;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
