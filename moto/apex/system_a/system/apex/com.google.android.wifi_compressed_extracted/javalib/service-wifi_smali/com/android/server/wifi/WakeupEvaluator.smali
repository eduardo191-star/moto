.class public Lcom/android/server/wifi/WakeupEvaluator;
.super Ljava/lang/Object;
.source "WakeupEvaluator.java"


# instance fields
.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ScoringParams;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/android/server/wifi/WakeupEvaluator;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    return-void
.end method


# virtual methods
.method public findViableNetwork(Ljava/util/Collection;Ljava/util/Collection;)Landroid/net/wifi/ScanResult;
    .registers 7

    .line 50
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    .line 51
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WakeupEvaluator;->isBelowThreshold(Landroid/net/wifi/ScanResult;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_5

    .line 54
    :cond_18
    invoke-static {v1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v0, :cond_2a

    .line 55
    iget v2, v0, Landroid/net/wifi/ScanResult;->level:I

    iget v3, v1, Landroid/net/wifi/ScanResult;->level:I

    if-ge v2, v3, :cond_5

    :cond_2a
    move-object v0, v1

    goto :goto_5

    :cond_2c
    return-object v0
.end method

.method public isBelowThreshold(Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 68
    iget v0, p1, Landroid/net/wifi/ScanResult;->level:I

    iget-object p0, p0, Lcom/android/server/wifi/WakeupEvaluator;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget p1, p1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScoringParams;->getEntryRssi(I)I

    move-result p0

    if-ge v0, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method
