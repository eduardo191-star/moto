.class public Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;
.super Ljava/lang/Object;
.source "WifiScoreCard.java"


# instance fields
.field private final mCount:[I

.field private mRecentCountCode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1951
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xc

    .line 1952
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    const/4 v0, -0x1

    .line 1953
    iput v0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mRecentCountCode:I

    return-void
.end method


# virtual methods
.method public accumulate(II)V
    .registers 4

    .line 2022
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    aget v0, p0, p1

    add-int/2addr v0, p2

    aput v0, p0, p1

    return-void
.end method

.method public accumulateAll(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xc

    if-ge v0, v1, :cond_13

    .line 2034
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    aget v2, v1, v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v3

    add-int/2addr v2, v3

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method public clear()V
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/16 v2, 0xc

    if-ge v1, v2, :cond_d

    .line 1970
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_d
    const/4 v0, -0x1

    .line 1972
    iput v0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mRecentCountCode:I

    return-void
.end method

.method public clearCount(I)V
    .registers 3

    .line 1989
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    const/4 v0, 0x0

    aput v0, p0, p1

    return-void
.end method

.method public copy(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xc

    if-ge v0, v1, :cond_10

    .line 1960
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1962
    :cond_10
    iget p1, p1, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mRecentCountCode:I

    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mRecentCountCode:I

    return-void
.end method

.method public getCount(I)I
    .registers 2

    .line 1981
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    aget p0, p0, p1

    return p0
.end method

.method public getRecentCountCode()I
    .registers 1

    .line 2005
    iget p0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mRecentCountCode:I

    return p0
.end method

.method public incrementCount(I)V
    .registers 4

    .line 1997
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    aget v1, v0, p1

    add-int/lit8 v1, v1, 0x1

    aput v1, v0, p1

    .line 1998
    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mRecentCountCode:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 2040
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/16 v2, 0xc

    if-ge v1, v2, :cond_1d

    .line 2042
    invoke-static {}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$sfgetCONNECTION_CNT_NAME()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2043
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->mCount:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 2045
    :cond_1d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
