.class public abstract Landroid/net/http/internal/org/chromium/base/TokenBase;
.super Ljava/lang/Object;
.source "TokenBase.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation


# instance fields
.field protected final blacklist mHigh:J

.field protected final blacklist mLow:J


# direct methods
.method protected constructor blacklist <init>(JJ)V
    .registers 5
    .param p1, "high"    # J
    .param p3, "low"    # J

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mHigh:J

    .line 22
    iput-wide p3, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mLow:J

    .line 23
    return-void
.end method

.method private blacklist getHighForSerialization()J
    .registers 3

    .line 27
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mHigh:J

    return-wide v0
.end method

.method private blacklist getLowForSerialization()J
    .registers 3

    .line 32
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mLow:J

    return-wide v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "obj"    # Ljava/lang/Object;

    .line 37
    instance-of v0, p1, Landroid/net/http/internal/org/chromium/base/TokenBase;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 38
    return v1

    .line 40
    :cond_6
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/org/chromium/base/TokenBase;

    .line 41
    .local v0, "other":Landroid/net/http/internal/org/chromium/base/TokenBase;
    iget-wide v2, v0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mHigh:J

    iget-wide v4, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mHigh:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_1a

    iget-wide v2, v0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mLow:J

    iget-wide v4, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mLow:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_1a

    const/4 v1, 0x1

    :cond_1a
    return v1
.end method

.method public whitelist test-api hashCode()I
    .registers 8

    .line 46
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mLow:J

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mLow:J

    const/16 v4, 0x20

    ushr-long/2addr v2, v4

    xor-long/2addr v0, v2

    long-to-int v0, v0

    .line 47
    .local v0, "mLowHash":I
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mHigh:J

    iget-wide v5, p0, Landroid/net/http/internal/org/chromium/base/TokenBase;->mHigh:J

    ushr-long v3, v5, v4

    xor-long/2addr v1, v3

    long-to-int v1, v1

    .line 48
    .local v1, "mHighHash":I
    mul-int/lit8 v2, v0, 0x1f

    add-int/2addr v2, v1

    return v2
.end method
