.class public Landroid/net/connectivity/com/android/server/vcn/VcnContext;
.super Ljava/lang/Object;
.source "VcnContext.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mIsInTestMode:Z

.field private final mLooper:Landroid/os/Looper;

.field private final mVcnNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Z)V
    .registers 6

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const-string v0, "Missing context"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mContext:Landroid/content/Context;

    .line 42
    const-string p1, "Missing looper"

    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p1, p2

    check-cast p1, Landroid/os/Looper;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mLooper:Landroid/os/Looper;

    .line 43
    const-string p1, "Missing networkProvider"

    invoke-static {p3, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p1, p3

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mVcnNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    .line 44
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mIsInTestMode:Z

    return-void
.end method


# virtual methods
.method public ensureRunningOnLooperThread()V
    .registers 2

    .line 72
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne p0, v0, :cond_f

    return-void

    .line 73
    :cond_f
    const-string p0, "Not running on VcnMgmtSvc thread"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .registers 1

    .line 49
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public getLooper()Landroid/os/Looper;
    .registers 1

    .line 54
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mLooper:Landroid/os/Looper;

    return-object p0
.end method

.method public getVcnNetworkProvider()Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;
    .registers 1

    .line 59
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mVcnNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    return-object p0
.end method

.method public isInTestMode()Z
    .registers 1

    .line 63
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->mIsInTestMode:Z

    return p0
.end method
