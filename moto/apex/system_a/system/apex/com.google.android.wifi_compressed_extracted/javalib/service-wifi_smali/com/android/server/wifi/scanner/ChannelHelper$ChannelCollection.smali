.class public abstract Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;
.super Ljava/lang/Object;
.source "ChannelHelper.java"


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/scanner/ChannelHelper;)V
    .registers 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract add6GhzPscChannels()V
.end method

.method public abstract addBand(I)V
.end method

.method public abstract addChannel(I)V
.end method

.method public addChannels(Landroid/net/wifi/WifiScanner$ScanSettings;)V
    .registers 5

    .line 154
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v0, :cond_15

    const/4 v0, 0x0

    .line 155
    :goto_5
    iget-object v1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length v2, v1

    if-ge v0, v2, :cond_14

    .line 156
    aget-object v1, v1, v0

    iget v1, v1, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannel(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_14
    return-void

    .line 160
    :cond_15
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 161
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanSettings;->is6GhzPscOnlyEnabled()Z

    move-result v0

    if-eqz v0, :cond_34

    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    invoke-static {v0}, Lcom/android/server/wifi/scanner/ChannelHelper;->is6GhzBandIncluded(I)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 163
    iget p1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    and-int/lit8 p1, p1, -0x9

    .line 164
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addBand(I)V

    .line 165
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->add6GhzPscChannels()V

    return-void

    .line 169
    :cond_34
    iget p1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addBand(I)V

    return-void
.end method

.method public addChannels(Lcom/android/server/wifi/WifiNative$BucketSettings;)V
    .registers 5

    .line 176
    iget v0, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->band:I

    if-nez v0, :cond_15

    const/4 v0, 0x0

    .line 177
    :goto_5
    iget-object v1, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->channels:[Lcom/android/server/wifi/WifiNative$ChannelSettings;

    array-length v2, v1

    if-ge v0, v2, :cond_14

    .line 178
    aget-object v1, v1, v0

    iget v1, v1, Lcom/android/server/wifi/WifiNative$ChannelSettings;->frequency:I

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannel(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_14
    return-void

    .line 181
    :cond_15
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addBand(I)V

    return-void
.end method

.method public abstract clear()V
.end method

.method public abstract containsBand(I)Z
.end method

.method public abstract containsChannel(I)Z
.end method

.method public containsSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 6

    .line 189
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v0, :cond_1b

    const/4 v0, 0x0

    move v1, v0

    .line 190
    :goto_6
    iget-object v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length v3, v2

    if-ge v1, v3, :cond_19

    .line 191
    aget-object v2, v2, v1

    iget v2, v2, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsChannel(I)Z

    move-result v2

    if-nez v2, :cond_16

    return v0

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_19
    const/4 p0, 0x1

    return p0

    .line 197
    :cond_1b
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsBand(I)Z

    move-result p0

    return p0
.end method

.method public abstract fillBucketSettings(Lcom/android/server/wifi/WifiNative$BucketSettings;I)V
.end method

.method public abstract getChannelSet()Ljava/util/Set;
.end method

.method public abstract getContainingChannelsFromBand(I)Ljava/util/Set;
.end method

.method public getContainingChannelsFromSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/util/Set;
    .registers 6

    .line 239
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v0, :cond_2a

    .line 240
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    const/4 v1, 0x0

    .line 241
    :goto_a
    iget-object v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length v3, v2

    if-ge v1, v3, :cond_29

    .line 242
    aget-object v2, v2, v1

    iget v2, v2, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsChannel(I)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 243
    iget-object v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aget-object v2, v2, v1

    iget v2, v2, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_29
    return-object v0

    .line 248
    :cond_2a
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->getContainingChannelsFromBand(I)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public abstract getMissingChannelsFromBand(I)Ljava/util/Set;
.end method

.method public getMissingChannelsFromSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/util/Set;
    .registers 6

    .line 221
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v0, :cond_2a

    .line 222
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    const/4 v1, 0x0

    .line 223
    :goto_a
    iget-object v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length v3, v2

    if-ge v1, v3, :cond_29

    .line 224
    aget-object v2, v2, v1

    iget v2, v2, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsChannel(I)Z

    move-result v2

    if-nez v2, :cond_26

    .line 225
    iget-object v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    aget-object v2, v2, v1

    iget v2, v2, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_29
    return-object v0

    .line 230
    :cond_2a
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->getMissingChannelsFromBand(I)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public abstract getScanFreqs()Ljava/util/Set;
.end method

.method public abstract isEmpty()Z
.end method

.method public abstract partiallyContainsBand(I)Z
.end method

.method public partiallyContainsSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 6

    .line 205
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v0, :cond_1b

    const/4 v0, 0x0

    move v1, v0

    .line 206
    :goto_6
    iget-object v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length v3, v2

    if-ge v1, v3, :cond_1a

    .line 207
    aget-object v2, v2, v1

    iget v2, v2, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsChannel(I)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1a
    return v0

    .line 213
    :cond_1b
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->partiallyContainsBand(I)Z

    move-result p0

    return p0
.end method
