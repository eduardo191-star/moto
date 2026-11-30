.class Lcom/android/server/wifi/ScanDetailCache$1;
.super Ljava/lang/Object;
.source "ScanDetailCache.java"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ScanDetailCache;)V
    .registers 2

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 7

    .line 130
    check-cast p1, Lcom/android/server/wifi/ScanDetail;

    .line 131
    check-cast p2, Lcom/android/server/wifi/ScanDetail;

    .line 132
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getSeen()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getSeen()J

    move-result-wide v2

    cmp-long p0, v0, v2

    if-lez p0, :cond_12

    const/4 p0, 0x1

    return p0

    .line 135
    :cond_12
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getSeen()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getSeen()J

    move-result-wide v2

    cmp-long p0, v0, v2

    if-gez p0, :cond_20

    const/4 p0, -0x1

    return p0

    .line 138
    :cond_20
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getBSSIDString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getBSSIDString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
