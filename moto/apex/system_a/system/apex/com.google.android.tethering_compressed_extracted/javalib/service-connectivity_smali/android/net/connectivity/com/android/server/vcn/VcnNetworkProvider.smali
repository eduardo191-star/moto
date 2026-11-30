.class public Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;
.super Landroid/net/NetworkProvider;
.source "VcnNetworkProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;,
        Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mListeners:Ljava/util/Set;

.field private final mRequests:Ljava/util/Set;


# direct methods
.method static bridge synthetic -$$Nest$mhandleNetworkRequestWithdrawn(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Landroid/net/NetworkRequest;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->handleNetworkRequestWithdrawn(Landroid/net/NetworkRequest;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleNetworkRequested(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Landroid/net/NetworkRequest;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->handleNetworkRequested(Landroid/net/NetworkRequest;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 63
    const-class v0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 4

    .line 79
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;)V
    .registers 5

    .line 85
    const-string v0, "Missing context"

    .line 86
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    const-string v0, "Missing looper"

    .line 87
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p2

    check-cast v0, Landroid/os/Looper;

    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->TAG:Ljava/lang/String;

    .line 85
    invoke-direct {p0, p1, p2, v0}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    .line 65
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mListeners:Ljava/util/Set;

    .line 76
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mRequests:Ljava/util/Set;

    .line 90
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mContext:Landroid/content/Context;

    .line 91
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mHandler:Landroid/os/Handler;

    .line 92
    const-string p1, "Missing dependencies"

    invoke-static {p3, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;

    return-void
.end method

.method private buildCapabilityFilter()Landroid/net/NetworkCapabilities;
    .registers 3

    .line 118
    new-instance p0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {p0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v0, 0x0

    .line 120
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p0

    const/16 v0, 0xe

    .line 121
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p0

    const/16 v0, 0xd

    .line 122
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p0

    const/16 v0, 0xf

    .line 123
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p0

    const/16 v0, 0x1c

    .line 124
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p0

    .line 126
    sget-object v0, Landroid/net/vcn/VcnGatewayConnectionConfig;->ALLOWED_CAPABILITIES:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 127
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_28

    .line 130
    :cond_3c
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private handleNetworkRequestWithdrawn(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 184
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mRequests:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private handleNetworkRequested(Landroid/net/NetworkRequest;)V
    .registers 4

    .line 170
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mRequests:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 174
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;

    .line 175
    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->notifyListenerForEvent(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;Landroid/net/NetworkRequest;)V

    goto :goto_b

    :cond_1b
    return-void
.end method

.method private notifyListenerForEvent(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;Landroid/net/NetworkRequest;)V
    .registers 3

    .line 162
    invoke-interface {p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;->onNetworkRequested(Landroid/net/NetworkRequest;)V

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 198
    const-string v0, "VcnNetworkProvider:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 201
    const-string v0, "mListeners:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 202
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 203
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;

    .line 204
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_16

    .line 206
    :cond_26
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 207
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 209
    const-string v0, "mRequests:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 210
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 211
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mRequests:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    .line 212
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_3a

    .line 214
    :cond_4a
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 215
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 217
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method public register()V
    .registers 8

    .line 97
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p0}, Landroid/net/ConnectivityManager;->registerNetworkProvider(Landroid/net/NetworkProvider;)I

    .line 98
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mDeps:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;

    .line 100
    invoke-static {}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getNetworkScore()Landroid/net/NetworkScore;

    move-result-object v3

    .line 101
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->buildCapabilityFilter()Landroid/net/NetworkCapabilities;

    move-result-object v4

    new-instance v5, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mHandler:Landroid/os/Handler;

    invoke-direct {v5, v0}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v6, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$1;

    invoke-direct {v6, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$1;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;)V

    move-object v2, p0

    .line 98
    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$Dependencies;->registerNetworkOffer(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Ljava/util/concurrent/Executor;Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    return-void
.end method

.method public registerListener(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V
    .registers 3

    .line 140
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 143
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->resendAllRequests(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V

    return-void
.end method

.method public resendAllRequests(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V
    .registers 4

    .line 155
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mRequests:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkRequest;

    .line 156
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->notifyListenerForEvent(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;Landroid/net/NetworkRequest;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public unregisterListener(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V
    .registers 2

    .line 149
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
