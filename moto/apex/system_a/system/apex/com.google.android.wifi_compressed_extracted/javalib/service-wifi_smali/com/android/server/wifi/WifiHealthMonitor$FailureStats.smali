.class public Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"


# instance fields
.field private final mCount:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 648
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x7

    .line 649
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->mCount:[I

    return-void
.end method


# virtual methods
.method clear()V
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x7

    if-ge v1, v2, :cond_c

    .line 652
    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->mCount:[I

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_c
    return-void
.end method

.method getCount(I)I
    .registers 2

    .line 657
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->mCount:[I

    aget p0, p0, p1

    return p0
.end method

.method incrementCount(I)V
    .registers 3

    .line 665
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->mCount:[I

    aget v0, p0, p1

    add-int/lit8 v0, v0, 0x1

    aput v0, p0, p1

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 670
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x7

    if-ge v1, v2, :cond_2b

    .line 672
    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->mCount:[I

    aget v2, v2, v1

    if-nez v2, :cond_10

    goto :goto_28

    .line 673
    :cond_10
    sget-object v2, Lcom/android/server/wifi/WifiHealthMonitor;->FAILURE_REASON_NAME:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiHealthMonitor$FailureStats;->mCount:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 675
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
