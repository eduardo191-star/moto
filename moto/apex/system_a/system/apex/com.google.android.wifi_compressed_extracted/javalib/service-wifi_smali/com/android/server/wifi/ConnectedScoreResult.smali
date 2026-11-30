.class public abstract Lcom/android/server/wifi/ConnectedScoreResult;
.super Ljava/lang/Object;
.source "ConnectedScoreResult.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/android/server/wifi/ConnectedScoreResult$Builder;
    .registers 2

    .line 78
    new-instance v0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;

    invoke-direct {v0}, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;-><init>()V

    const/4 v1, 0x0

    .line 79
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->setShouldCheckNud(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    .line 80
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setShouldBlockBssid(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    .line 81
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;->setShouldTriggerScan(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract adjustedScore()I
.end method

.method public abstract isWifiUsable()Z
.end method

.method public abstract score()I
.end method

.method public abstract shouldBlockBssid()Z
.end method

.method public abstract shouldCheckNud()Z
.end method

.method public abstract shouldTriggerScan()Z
.end method
