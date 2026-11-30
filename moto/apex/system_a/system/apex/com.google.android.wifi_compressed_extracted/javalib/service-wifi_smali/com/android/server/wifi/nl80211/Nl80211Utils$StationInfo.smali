.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field public final rxBitrate100Kbps:I

.field public final signalDbm:I

.field public final txBitrate100Kbps:I

.field public final txFailed:I

.field public final txPackets:I


# direct methods
.method private constructor <init>(IIIII)V
    .registers 6

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 359
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txPackets:I

    .line 360
    iput p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txFailed:I

    .line 361
    iput p3, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->signalDbm:I

    .line 362
    iput p4, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txBitrate100Kbps:I

    .line 363
    iput p5, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->rxBitrate100Kbps:I

    return-void
.end method

.method synthetic constructor <init>(IIIIILcom/android/server/wifi/nl80211/Nl80211Utils-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;-><init>(IIIII)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_33

    .line 369
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_33

    .line 370
    :cond_12
    check-cast p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;

    .line 371
    iget v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txPackets:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txPackets:I

    if-ne v2, v3, :cond_33

    iget v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txFailed:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txFailed:I

    if-ne v2, v3, :cond_33

    iget v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->signalDbm:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->signalDbm:I

    if-ne v2, v3, :cond_33

    iget v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txBitrate100Kbps:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txBitrate100Kbps:I

    if-ne v2, v3, :cond_33

    iget p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->rxBitrate100Kbps:I

    iget p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->rxBitrate100Kbps:I

    if-ne p0, p1, :cond_33

    return v0

    :cond_33
    :goto_33
    return v1
.end method

.method public hashCode()I
    .registers 5

    .line 380
    iget v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txPackets:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txFailed:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->signalDbm:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txBitrate100Kbps:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->rxBitrate100Kbps:I

    .line 381
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 380
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
