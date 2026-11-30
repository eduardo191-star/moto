.class Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
.super Ljava/lang/Object;
.source "NetworkCapabilitiesWrapper.java"


# instance fields
.field private final blacklist mNetworkCapabilities:J

.field private final blacklist mTransportTypes:J

.field private final blacklist mWrapped:Landroid/net/NetworkCapabilities;


# direct methods
.method constructor blacklist <init>(Landroid/net/NetworkCapabilities;)V
    .registers 4
    .param p1, "other"    # Landroid/net/NetworkCapabilities;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mWrapped:Landroid/net/NetworkCapabilities;

    .line 36
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mNetworkCapabilities:J

    .line 37
    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mTransportTypes:J

    .line 38
    return-void
.end method

.method constructor blacklist <init>([I[I)V
    .registers 5
    .param p1, "networkCapabilities"    # [I
    .param p2, "transportTypes"    # [I

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->packIntoLong([I)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mNetworkCapabilities:J

    .line 30
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->packIntoLong([I)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mTransportTypes:J

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mWrapped:Landroid/net/NetworkCapabilities;

    .line 32
    return-void
.end method

.method private static blacklist packIntoLong([I)J
    .registers 8
    .param p0, "bits"    # [I

    .line 64
    const-wide/16 v0, 0x0

    .line 65
    .local v0, "packed":J
    array-length v2, p0

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_f

    aget v4, p0, v3

    .line 66
    .local v4, "b":I
    const-wide/16 v5, 0x1

    shl-long/2addr v5, v4

    or-long/2addr v0, v5

    .line 65
    .end local v4    # "b":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 68
    :cond_f
    return-wide v0
.end method


# virtual methods
.method public blacklist hasCapability(I)Z
    .registers 6
    .param p1, "capability"    # I

    .line 41
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mWrapped:Landroid/net/NetworkCapabilities;

    if-eqz v0, :cond_b

    .line 42
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mWrapped:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    return v0

    .line 46
    :cond_b
    if-ltz p1, :cond_1f

    const/16 v0, 0x40

    if-ge p1, v0, :cond_1f

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mNetworkCapabilities:J

    const-wide/16 v2, 0x1

    shl-long/2addr v2, p1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1f

    const/4 v0, 0x1

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    :goto_20
    return v0
.end method

.method public blacklist hasTransport(I)Z
    .registers 7
    .param p1, "transportType"    # I

    .line 52
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mWrapped:Landroid/net/NetworkCapabilities;

    if-eqz v0, :cond_b

    .line 53
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mWrapped:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    return v0

    .line 55
    :cond_b
    if-ltz p1, :cond_1f

    const/16 v0, 0x40

    if-ge p1, v0, :cond_1f

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->mTransportTypes:J

    const/4 v2, 0x1

    shl-int v3, v2, p1

    int-to-long v3, v3

    and-long/2addr v0, v3

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v2, 0x0

    :goto_20
    return v2
.end method
