.class Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;
.super Ljava/lang/Object;
.source "BackgroundScanScheduler.java"


# instance fields
.field public bucketId:I

.field private final mChannelCollection:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

.field private final mScanSettingsList:Ljava/util/List;

.field public period:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;I)V
    .registers 4

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mScanSettingsList:Ljava/util/List;

    .line 137
    iput p2, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->period:I

    const/4 p2, 0x0

    .line 138
    iput p2, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->bucketId:I

    .line 139
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 140
    invoke-static {p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/ChannelHelper;->createChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mChannelCollection:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;)V
    .registers 4

    .line 147
    iget v0, p2, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->period:I

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;-><init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;I)V

    .line 148
    invoke-virtual {p2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getSettingsList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 149
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mScanSettingsList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1f
    return-void
.end method


# virtual methods
.method public addSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 3

    .line 163
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mChannelCollection:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannels(Landroid/net/wifi/WifiScanner$ScanSettings;)V

    .line 164
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mScanSettingsList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public createBucketSettings(II)Lcom/android/server/wifi/WifiNative$BucketSettings;
    .registers 10

    .line 197
    iput p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->bucketId:I

    const/4 v0, 0x4

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 203
    :goto_6
    iget-object v4, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mScanSettingsList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_4f

    .line 204
    iget-object v4, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mScanSettingsList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 205
    iget v5, v4, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    and-int/lit8 v6, v5, 0x4

    if-nez v6, :cond_1e

    and-int/lit8 v0, v0, -0x5

    :cond_1e
    and-int/lit8 v6, v5, 0x1

    if-eqz v6, :cond_24

    or-int/lit8 v0, v0, 0x1

    :cond_24
    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_2a

    or-int/lit8 v0, v0, 0x2

    :cond_2a
    if-nez v1, :cond_4c

    .line 219
    iget v5, v4, Landroid/net/wifi/WifiScanner$ScanSettings;->maxPeriodInMs:I

    if-eqz v5, :cond_4c

    iget v6, v4, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    if-eq v5, v6, :cond_4c

    .line 224
    invoke-static {}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$sfgetNUM_OF_REGULAR_BUCKETS()I

    move-result v2

    invoke-static {v6, v2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$smfindBestRegularBucketIndex(II)I

    move-result v2

    .line 226
    invoke-static {}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$sfgetPREDEFINED_BUCKET_PERIODS()[I

    move-result-object v3

    aget v2, v3, v2

    iput v2, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->period:I

    .line 227
    iget v3, v4, Landroid/net/wifi/WifiScanner$ScanSettings;->maxPeriodInMs:I

    if-ge v3, v2, :cond_49

    goto :goto_4a

    :cond_49
    move v2, v3

    .line 230
    :goto_4a
    iget v3, v4, Landroid/net/wifi/WifiScanner$ScanSettings;->stepCount:I

    :cond_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 234
    :cond_4f
    new-instance v1, Lcom/android/server/wifi/WifiNative$BucketSettings;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNative$BucketSettings;-><init>()V

    .line 235
    iput p1, v1, Lcom/android/server/wifi/WifiNative$BucketSettings;->bucket:I

    .line 236
    iput v0, v1, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    .line 237
    iget p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->period:I

    iput p1, v1, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    .line 238
    iput v2, v1, Lcom/android/server/wifi/WifiNative$BucketSettings;->max_period_ms:I

    .line 239
    iput v3, v1, Lcom/android/server/wifi/WifiNative$BucketSettings;->step_count:I

    .line 240
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mChannelCollection:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    invoke-virtual {p0, v1, p2}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->fillBucketSettings(Lcom/android/server/wifi/WifiNative$BucketSettings;I)V

    return-object v1
.end method

.method public getChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;
    .registers 1

    .line 190
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mChannelCollection:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    return-object p0
.end method

.method public getSettingsList()Ljava/util/List;
    .registers 1

    .line 179
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mScanSettingsList:Ljava/util/List;

    return-object p0
.end method

.method public updateChannelCollection()V
    .registers 4

    .line 183
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mChannelCollection:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->clear()V

    .line 184
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mScanSettingsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 185
    iget-object v2, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->mChannelCollection:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannels(Landroid/net/wifi/WifiScanner$ScanSettings;)V

    goto :goto_b

    :cond_1d
    return-void
.end method
