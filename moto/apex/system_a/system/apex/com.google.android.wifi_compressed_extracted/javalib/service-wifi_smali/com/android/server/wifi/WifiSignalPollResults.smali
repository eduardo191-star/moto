.class public Lcom/android/server/wifi/WifiSignalPollResults;
.super Ljava/lang/Object;
.source "WifiSignalPollResults.java"


# static fields
.field public static TAG:Ljava/lang/String; = "WifiSignalPollResults"


# instance fields
.field private mBestLinkId:I

.field private mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

.field private mEntries:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>()V
    .registers 8

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mBestLinkId:I

    .line 38
    new-instance v1, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/16 v3, -0x7f

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;-><init>(IIIII)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    return-void
.end method


# virtual methods
.method public addEntry(IIIII)V
    .registers 13

    .line 94
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0xf

    if-le v0, v1, :cond_12

    .line 95
    sget-object p0, Lcom/android/server/wifi/WifiSignalPollResults;->TAG:Ljava/lang/String;

    const-string p1, "addEntry: failed, reached maximum entries 15"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 99
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    iget v1, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mBestLinkId:I

    .line 100
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 99
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget v0, v0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->currentRssiDbm:I

    if-le p2, v0, :cond_2e

    .line 101
    :cond_2c
    iput p1, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mBestLinkId:I

    .line 104
    :cond_2e
    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;-><init>(IIIII)V

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getFrequency()I
    .registers 3

    .line 175
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    iget v1, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mBestLinkId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->frequencyMHz:I

    return p0
.end method

.method public getFrequency(I)I
    .registers 3

    .line 185
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->frequencyMHz:I

    return p0
.end method

.method public getRssi()I
    .registers 3

    .line 117
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    iget v1, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mBestLinkId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->currentRssiDbm:I

    return p0
.end method

.method public getRssi(I)I
    .registers 3

    .line 127
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->currentRssiDbm:I

    return p0
.end method

.method public getRxLinkSpeed()I
    .registers 3

    .line 155
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    iget v1, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mBestLinkId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->rxBitrateMbps:I

    return p0
.end method

.method public getRxLinkSpeed(I)I
    .registers 3

    .line 165
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->rxBitrateMbps:I

    return p0
.end method

.method public getTxLinkSpeed()I
    .registers 3

    .line 136
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    iget v1, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mBestLinkId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->txBitrateMbps:I

    return p0
.end method

.method public getTxLinkSpeed(I)I
    .registers 3

    .line 146
    iget-object v0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mDefault:Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;

    iget p0, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->txBitrateMbps:I

    return p0
.end method

.method public isAvailable(I)Z
    .registers 2

    .line 195
    iget-object p0, p0, Lcom/android/server/wifi/WifiSignalPollResults;->mEntries:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
