.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;
.super Ljava/lang/Object;
.source "MdnsServiceCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CachedService"
.end annotation


# instance fields
.field mFirstQueryTimeAfterLastUpdate:J

.field final mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

.field mServiceExpired:Z


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 4

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    const/4 p1, 0x0

    .line 106
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mServiceExpired:Z

    const-wide/16 v0, -0x1

    .line 107
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mFirstQueryTimeAfterLastUpdate:J

    return-void
.end method


# virtual methods
.method isServiceQueriedAfterLastUpdate(J)Z
    .registers 7

    .line 111
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mFirstQueryTimeAfterLastUpdate:J

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-eqz p0, :cond_11

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x7d0

    cmp-long p0, p1, v0

    if-ltz p0, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method
