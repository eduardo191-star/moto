.class public final Lcom/android/server/wifi/nl80211/PnoSettings;
.super Ljava/lang/Object;
.source "PnoSettings.java"


# instance fields
.field private mIntervalMs:J

.field private mMin2gRssi:I

.field private mMin5gRssi:I

.field private mMin6gRssi:I

.field private mPnoNetworks:Ljava/util/List;

.field private mScanIntervalMultiplier:I

.field private mScanIterations:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mPnoNetworks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 186
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/nl80211/PnoSettings;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 189
    :cond_a
    check-cast p1, Lcom/android/server/wifi/nl80211/PnoSettings;

    .line 193
    iget-wide v3, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mIntervalMs:J

    iget-wide v5, p1, Lcom/android/server/wifi/nl80211/PnoSettings;->mIntervalMs:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_3d

    iget v1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin2gRssi:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin2gRssi:I

    if-ne v1, v3, :cond_3d

    iget v1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin5gRssi:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin5gRssi:I

    if-ne v1, v3, :cond_3d

    iget v1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin6gRssi:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin6gRssi:I

    if-ne v1, v3, :cond_3d

    iget v1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIterations:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIterations:I

    if-ne v1, v3, :cond_3d

    iget v1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIntervalMultiplier:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIntervalMultiplier:I

    if-ne v1, v3, :cond_3d

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mPnoNetworks:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/PnoSettings;->mPnoNetworks:Ljava/util/List;

    .line 199
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3d

    return v0

    :cond_3d
    return v2
.end method

.method public getIntervalMillis()J
    .registers 3

    .line 55
    iget-wide v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mIntervalMs:J

    return-wide v0
.end method

.method public getMin2gRssiDbm()I
    .registers 1

    .line 74
    iget p0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin2gRssi:I

    return p0
.end method

.method public getMin5gRssiDbm()I
    .registers 1

    .line 94
    iget p0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin5gRssi:I

    return p0
.end method

.method public getMin6gRssiDbm()I
    .registers 1

    .line 114
    iget p0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin6gRssi:I

    return p0
.end method

.method public getPnoNetworks()Ljava/util/List;
    .registers 1

    .line 169
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mPnoNetworks:Ljava/util/List;

    return-object p0
.end method

.method public getScanIntervalMultiplier()I
    .registers 1

    .line 151
    iget p0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIntervalMultiplier:I

    return p0
.end method

.method public getScanIterations()I
    .registers 1

    .line 133
    iget p0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIterations:I

    return p0
.end method

.method public hashCode()I
    .registers 10

    .line 204
    iget-wide v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mIntervalMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin2gRssi:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin5gRssi:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin6gRssi:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIterations:I

    .line 205
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v0, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIntervalMultiplier:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v8, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mPnoNetworks:Ljava/util/List;

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 204
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public setIntervalMillis(J)V
    .registers 3

    .line 64
    iput-wide p1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mIntervalMs:J

    return-void
.end method

.method public setMin2gRssiDbm(I)V
    .registers 2

    .line 84
    iput p1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin2gRssi:I

    return-void
.end method

.method public setMin5gRssiDbm(I)V
    .registers 2

    .line 104
    iput p1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin5gRssi:I

    return-void
.end method

.method public setMin6gRssiDbm(I)V
    .registers 2

    .line 124
    iput p1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mMin6gRssi:I

    return-void
.end method

.method public setPnoNetworks(Ljava/util/List;)V
    .registers 2

    .line 180
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mPnoNetworks:Ljava/util/List;

    return-void
.end method

.method public setScanIntervalMultiplier(I)V
    .registers 2

    .line 160
    iput p1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIntervalMultiplier:I

    return-void
.end method

.method public setScanIterations(I)V
    .registers 2

    .line 142
    iput p1, p0, Lcom/android/server/wifi/nl80211/PnoSettings;->mScanIterations:I

    return-void
.end method

.method public toWificondPnoSettings()Landroid/net/wifi/nl80211/PnoSettings;
    .registers 6

    .line 212
    new-instance v0, Landroid/net/wifi/nl80211/PnoSettings;

    invoke-direct {v0}, Landroid/net/wifi/nl80211/PnoSettings;-><init>()V

    .line 214
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/PnoSettings;->getIntervalMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/nl80211/PnoSettings;->setIntervalMillis(J)V

    .line 215
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/PnoSettings;->getMin2gRssiDbm()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setMin2gRssiDbm(I)V

    .line 216
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/PnoSettings;->getMin5gRssiDbm()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setMin5gRssiDbm(I)V

    .line 217
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/PnoSettings;->getMin6gRssiDbm()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setMin6gRssiDbm(I)V

    .line 218
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_35

    .line 219
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/PnoSettings;->getScanIterations()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setScanIterations(I)V

    .line 220
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/PnoSettings;->getScanIntervalMultiplier()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setScanIntervalMultiplier(I)V

    .line 223
    :cond_35
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 224
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/PnoSettings;->getPnoNetworks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_42
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/PnoNetwork;

    .line 225
    new-instance v3, Landroid/net/wifi/nl80211/PnoNetwork;

    invoke-direct {v3}, Landroid/net/wifi/nl80211/PnoNetwork;-><init>()V

    .line 227
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoNetwork;->getSsid()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/nl80211/PnoNetwork;->setSsid([B)V

    .line 228
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoNetwork;->isHidden()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/nl80211/PnoNetwork;->setHidden(Z)V

    .line 229
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoNetwork;->getFrequenciesMhz()[I

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/net/wifi/nl80211/PnoNetwork;->setFrequenciesMhz([I)V

    .line 230
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_42

    .line 232
    :cond_6c
    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setPnoNetworks(Ljava/util/List;)V

    return-object v0
.end method
