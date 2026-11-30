.class Lcom/android/server/wifi/ScanDetailCache$2;
.super Ljava/lang/Object;
.source "ScanDetailCache.java"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ScanDetailCache;)V
    .registers 2

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 8

    .line 170
    check-cast p1, Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p0

    .line 171
    check-cast p2, Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p1

    .line 172
    iget-wide v0, p0, Landroid/net/wifi/ScanResult;->seen:J

    iget-wide v2, p1, Landroid/net/wifi/ScanResult;->seen:J

    cmp-long p2, v0, v2

    const/4 v0, -0x1

    if-lez p2, :cond_16

    return v0

    .line 175
    :cond_16
    iget-wide v1, p0, Landroid/net/wifi/ScanResult;->seen:J

    iget-wide v3, p1, Landroid/net/wifi/ScanResult;->seen:J

    cmp-long p2, v1, v3

    const/4 v1, 0x1

    if-gez p2, :cond_20

    return v1

    .line 178
    :cond_20
    iget p2, p0, Landroid/net/wifi/ScanResult;->level:I

    iget v2, p1, Landroid/net/wifi/ScanResult;->level:I

    if-le p2, v2, :cond_27

    return v0

    :cond_27
    if-ge p2, v2, :cond_2a

    return v1

    .line 184
    :cond_2a
    iget-object p0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
