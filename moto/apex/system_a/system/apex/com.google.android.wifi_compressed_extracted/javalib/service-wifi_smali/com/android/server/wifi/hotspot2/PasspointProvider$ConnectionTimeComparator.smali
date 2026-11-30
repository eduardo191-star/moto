.class public Lcom/android/server/wifi/hotspot2/PasspointProvider$ConnectionTimeComparator;
.super Ljava/lang/Object;
.source "PasspointProvider.java"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/server/wifi/hotspot2/PasspointProvider;Lcom/android/server/wifi/hotspot2/PasspointProvider;)I
    .registers 5

    .line 142
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getMostRecentConnectionTime()J

    move-result-wide p0

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getMostRecentConnectionTime()J

    move-result-wide v0

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-gez p0, :cond_11

    const/4 p0, -0x1

    return p0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 140
    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    check-cast p2, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider$ConnectionTimeComparator;->compare(Lcom/android/server/wifi/hotspot2/PasspointProvider;Lcom/android/server/wifi/hotspot2/PasspointProvider;)I

    move-result p0

    return p0
.end method
