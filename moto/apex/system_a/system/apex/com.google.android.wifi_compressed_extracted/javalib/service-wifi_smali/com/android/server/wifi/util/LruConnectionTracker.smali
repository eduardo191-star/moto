.class public Lcom/android/server/wifi/util/LruConnectionTracker;
.super Ljava/lang/Object;
.source "LruConnectionTracker.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mList:Lcom/android/server/wifi/util/LruList;


# direct methods
.method public constructor <init>(ILandroid/content/Context;)V
    .registers 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Lcom/android/server/wifi/util/LruList;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/util/LruList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/util/LruConnectionTracker;->mList:Lcom/android/server/wifi/util/LruList;

    .line 35
    iput-object p2, p0, Lcom/android/server/wifi/util/LruConnectionTracker;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public addNetwork(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 49
    iget-object p0, p0, Lcom/android/server/wifi/util/LruConnectionTracker;->mList:Lcom/android/server/wifi/util/LruList;

    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/LruList;->add(Ljava/lang/Object;)V

    return-void
.end method

.method public getAgeIndexOfNetwork(Landroid/net/wifi/WifiConfiguration;)I
    .registers 2

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/util/LruConnectionTracker;->mList:Lcom/android/server/wifi/util/LruList;

    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/LruList;->indexOf(Ljava/lang/Object;)I

    move-result p0

    if-gez p0, :cond_f

    const p0, 0x7fffffff

    :cond_f
    return p0
.end method

.method public isMostRecentlyConnected(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 3

    .line 41
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/LruConnectionTracker;->getAgeIndexOfNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result p1

    iget-object p0, p0, Lcom/android/server/wifi/util/LruConnectionTracker;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f05006a

    .line 42
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-ge p1, p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public removeNetwork(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 56
    iget-object p0, p0, Lcom/android/server/wifi/util/LruConnectionTracker;->mList:Lcom/android/server/wifi/util/LruList;

    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/LruList;->remove(Ljava/lang/Object;)V

    return-void
.end method
