.class public Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;
.super Ljava/lang/Object;
.source "Tables8kGCMMultiplier.java"

# interfaces
.implements Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/GCMMultiplier;


# instance fields
.field private blacklist H:[B

.field private blacklist T:[[[J


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist init([B)V
    .registers 11
    .param p1, "H"    # [B

    .line 18
    iget-object v0, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->T:[[[J

    const/16 v1, 0x10

    const/16 v2, 0x20

    const/4 v3, 0x1

    if-nez v0, :cond_1f

    .line 20
    const/4 v0, 0x3

    new-array v0, v0, [I

    const/4 v4, 0x2

    aput v4, v0, v4

    aput v1, v0, v3

    const/4 v4, 0x0

    aput v2, v0, v4

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[J

    iput-object v0, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->T:[[[J

    goto :goto_28

    .line 22
    :cond_1f
    iget-object v0, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->H:[B

    invoke-static {v0, p1}, Lcom/android/internal/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 24
    return-void

    .line 27
    :cond_28
    :goto_28
    invoke-static {p1}, Lcom/android/internal/org/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->H:[B

    .line 29
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2f
    if-ge v0, v2, :cond_70

    .line 31
    iget-object v4, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->T:[[[J

    aget-object v4, v4, v0

    .line 35
    .local v4, "t":[[J
    if-nez v0, :cond_46

    .line 38
    iget-object v5, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->H:[B

    aget-object v6, v4, v3

    invoke-static {v5, v6}, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/GCMUtil;->asLongs([B[J)V

    .line 39
    aget-object v5, v4, v3

    aget-object v6, v4, v3

    invoke-static {v5, v6}, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/GCMUtil;->multiplyP3([J[J)V

    goto :goto_53

    .line 44
    :cond_46
    iget-object v5, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->T:[[[J

    add-int/lit8 v6, v0, -0x1

    aget-object v5, v5, v6

    aget-object v5, v5, v3

    aget-object v6, v4, v3

    invoke-static {v5, v6}, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/GCMUtil;->multiplyP4([J[J)V

    .line 47
    :goto_53
    const/4 v5, 0x2

    .local v5, "n":I
    :goto_54
    if-ge v5, v1, :cond_6d

    .line 50
    shr-int/lit8 v6, v5, 0x1

    aget-object v6, v4, v6

    aget-object v7, v4, v5

    invoke-static {v6, v7}, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/GCMUtil;->divideP([J[J)V

    .line 53
    aget-object v6, v4, v5

    aget-object v7, v4, v3

    add-int/lit8 v8, v5, 0x1

    aget-object v8, v4, v8

    invoke-static {v6, v7, v8}, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/GCMUtil;->xor([J[J[J)V

    .line 47
    add-int/lit8 v5, v5, 0x2

    goto :goto_54

    .line 29
    .end local v4    # "t":[[J
    .end local v5    # "n":I
    :cond_6d
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 57
    .end local v0    # "i":I
    :cond_70
    return-void
.end method

.method public blacklist multiplyH([B)V
    .registers 15
    .param p1, "x"    # [B

    .line 69
    const-wide/16 v0, 0x0

    .local v0, "z0":J
    const-wide/16 v2, 0x0

    .line 71
    .local v2, "z1":J
    const/16 v4, 0xf

    .local v4, "i":I
    :goto_6
    const/4 v5, 0x0

    if-ltz v4, :cond_35

    .line 73
    iget-object v6, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->T:[[[J

    add-int v7, v4, v4

    const/4 v8, 0x1

    add-int/2addr v7, v8

    aget-object v6, v6, v7

    aget-byte v7, p1, v4

    and-int/lit8 v7, v7, 0xf

    aget-object v6, v6, v7

    .line 74
    .local v6, "u":[J
    iget-object v7, p0, Lcom/android/internal/org/bouncycastle/crypto/modes/gcm/Tables8kGCMMultiplier;->T:[[[J

    add-int v9, v4, v4

    aget-object v7, v7, v9

    aget-byte v9, p1, v4

    and-int/lit16 v9, v9, 0xf0

    ushr-int/lit8 v9, v9, 0x4

    aget-object v7, v7, v9

    .line 76
    .local v7, "v":[J
    aget-wide v9, v6, v5

    aget-wide v11, v7, v5

    xor-long/2addr v9, v11

    xor-long/2addr v0, v9

    .line 77
    aget-wide v9, v6, v8

    aget-wide v11, v7, v8

    xor-long v8, v9, v11

    xor-long/2addr v2, v8

    .line 71
    .end local v6    # "u":[J
    .end local v7    # "v":[J
    add-int/lit8 v4, v4, -0x1

    goto :goto_6

    .line 80
    .end local v4    # "i":I
    :cond_35
    invoke-static {v0, v1, p1, v5}, Lcom/android/internal/org/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    .line 81
    const/16 v4, 0x8

    invoke-static {v2, v3, p1, v4}, Lcom/android/internal/org/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    .line 82
    return-void
.end method
