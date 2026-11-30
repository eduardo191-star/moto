.class public final Landroid/net/http/internal/org/chromium/base/Token;
.super Landroid/net/http/internal/org/chromium/base/TokenBase;
.source "Token.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation runtime Lcom/google/errorprone/annotations/DoNotMock;
    value = "This is a simple value object."
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/Token$Natives;
    }
.end annotation


# static fields
.field private static final blacklist KEY_HIGH:Ljava/lang/String; = "high"

.field private static final blacklist KEY_LOW:Ljava/lang/String; = "low"


# direct methods
.method public constructor blacklist <init>(JJ)V
    .registers 5
    .param p1, "high"    # J
    .param p3, "low"    # J

    .line 43
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/http/internal/org/chromium/base/TokenBase;-><init>(JJ)V

    .line 44
    return-void
.end method

.method public static blacklist createRandom()Landroid/net/http/internal/org/chromium/base/Token;
    .registers 1

    .line 31
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TokenJni;->get()Landroid/net/http/internal/org/chromium/base/Token$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/Token$Natives;->createRandom()Landroid/net/http/internal/org/chromium/base/Token;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist maybeCreateFromBundle(Landroid/os/Bundle;)Landroid/net/http/internal/org/chromium/base/Token;
    .registers 6
    .param p0, "bundle"    # Landroid/os/Bundle;

    .line 83
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 84
    :cond_4
    const-string v1, "high"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string v2, "low"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_15

    goto :goto_23

    .line 85
    :cond_15
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Token;

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/net/http/internal/org/chromium/base/Token;-><init>(JJ)V

    return-object v0

    .line 84
    :cond_23
    :goto_23
    return-object v0
.end method


# virtual methods
.method public blacklist getHigh()J
    .registers 3

    .line 53
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/Token;->mHigh:J

    return-wide v0
.end method

.method public blacklist getLow()J
    .registers 3

    .line 58
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/Token;->mLow:J

    return-wide v0
.end method

.method public blacklist isZero()Z
    .registers 5

    .line 48
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/Token;->mHigh:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_10

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/Token;->mLow:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public blacklist toBundle()Landroid/os/Bundle;
    .registers 5

    .line 72
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 73
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "high"

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/Token;->getHigh()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 74
    const-string v1, "low"

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/Token;->getLow()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 75
    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 63
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/Token;->mHigh:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/base/Token;->mLow:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%016X%016X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
