.class public abstract Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.super Ljava/lang/Object;
.source "ConnectedScoreResult.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract build()Lcom/android/server/wifi/ConnectedScoreResult;
.end method

.method public abstract setAdjustedScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.end method

.method public abstract setIsWifiUsable(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.end method

.method public abstract setScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.end method

.method public abstract setShouldBlockBssid(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.end method

.method public abstract setShouldCheckNud(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.end method

.method public abstract setShouldTriggerScan(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.end method
