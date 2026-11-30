.class public Lcom/android/server/wifi/WifiNative$PnoSettings;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field public isConnected:Z

.field public min24GHzRssi:I

.field public min5GHzRssi:I

.field public min6GHzRssi:I

.field public networkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

.field public periodInMs:I

.field public scanIntervalMultiplier:I

.field public scanIterations:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3751
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method toNl80211NativePnoSettings()Lcom/android/server/wifi/nl80211/PnoSettings;
    .registers 6

    .line 3788
    new-instance v0, Lcom/android/server/wifi/nl80211/PnoSettings;

    invoke-direct {v0}, Lcom/android/server/wifi/nl80211/PnoSettings;-><init>()V

    .line 3790
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->periodInMs:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/PnoSettings;->setIntervalMillis(J)V

    .line 3791
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min24GHzRssi:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/PnoSettings;->setMin2gRssiDbm(I)V

    .line 3792
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min5GHzRssi:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/PnoSettings;->setMin5gRssiDbm(I)V

    .line 3793
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min6GHzRssi:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/PnoSettings;->setMin6gRssiDbm(I)V

    .line 3794
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->scanIterations:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/PnoSettings;->setScanIterations(I)V

    .line 3795
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->scanIntervalMultiplier:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/PnoSettings;->setScanIntervalMultiplier(I)V

    .line 3797
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3798
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->networkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

    if-eqz p0, :cond_3f

    .line 3799
    array-length v2, p0

    const/4 v3, 0x0

    :goto_2f
    if-ge v3, v2, :cond_3f

    aget-object v4, p0, v3

    .line 3801
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiNative$PnoNetwork;->toNl80211NativePnoNetwork()Lcom/android/server/wifi/nl80211/PnoNetwork;

    move-result-object v4

    if-eqz v4, :cond_3c

    .line 3803
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 3807
    :cond_3f
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/PnoSettings;->setPnoNetworks(Ljava/util/List;)V

    return-object v0
.end method

.method toWificondPnoSettings()Landroid/net/wifi/nl80211/PnoSettings;
    .registers 6

    .line 3762
    new-instance v0, Landroid/net/wifi/nl80211/PnoSettings;

    invoke-direct {v0}, Landroid/net/wifi/nl80211/PnoSettings;-><init>()V

    .line 3764
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->periodInMs:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/nl80211/PnoSettings;->setIntervalMillis(J)V

    .line 3765
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min24GHzRssi:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setMin2gRssiDbm(I)V

    .line 3766
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min5GHzRssi:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setMin5gRssiDbm(I)V

    .line 3767
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min6GHzRssi:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setMin6gRssiDbm(I)V

    .line 3768
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 3769
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->scanIterations:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setScanIterations(I)V

    .line 3770
    iget v1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->scanIntervalMultiplier:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setScanIntervalMultiplier(I)V

    .line 3773
    :cond_2a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3774
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->networkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

    if-eqz p0, :cond_45

    .line 3775
    array-length v2, p0

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v2, :cond_45

    aget-object v4, p0, v3

    .line 3777
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiNative$PnoNetwork;->toWificondPnoNetwork()Landroid/net/wifi/nl80211/PnoNetwork;

    move-result-object v4

    if-eqz v4, :cond_42

    .line 3779
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_42
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    .line 3783
    :cond_45
    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoSettings;->setPnoNetworks(Ljava/util/List;)V

    return-object v0
.end method
