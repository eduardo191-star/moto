.class Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"


# instance fields
.field public final candidateRssiMap:Ljava/util/Map;

.field public final frequencies:Ljava/util/Set;

.field public final timeSinceBootMs:J


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;JLjava/util/List;)V
    .registers 6

    .line 1112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1113
    iput-wide p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->timeSinceBootMs:J

    if-nez p4, :cond_d

    const/4 p1, 0x0

    .line 1115
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->candidateRssiMap:Ljava/util/Map;

    .line 1116
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->frequencies:Ljava/util/Set;

    return-void

    .line 1118
    :cond_d
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->candidateRssiMap:Ljava/util/Map;

    .line 1119
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->frequencies:Ljava/util/Set;

    .line 1120
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 1121
    iget-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->candidateRssiMap:Ljava/util/Map;

    invoke-interface {p2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p4

    invoke-interface {p2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1122
    iget-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->frequencies:Ljava/util/Set;

    invoke-interface {p2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_4a
    return-void
.end method
