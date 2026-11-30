.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field private mRxBitrate100Kbps:I

.field private mSignalDbm:I

.field private mTxBitrate100Kbps:I

.field private mTxFailed:I

.field private mTxPackets:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;
    .registers 8

    .line 438
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;

    iget v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mTxPackets:I

    iget v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mTxFailed:I

    iget v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mSignalDbm:I

    iget v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mTxBitrate100Kbps:I

    iget v5, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mRxBitrate100Kbps:I

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;-><init>(IIIIILcom/android/server/wifi/nl80211/Nl80211Utils-IA;)V

    return-object v0
.end method

.method public setRxBitrate100Kbps(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;
    .registers 2

    .line 430
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mRxBitrate100Kbps:I

    return-object p0
.end method

.method public setSignalDbm(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;
    .registers 2

    .line 414
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mSignalDbm:I

    return-object p0
.end method

.method public setTxBitrate100Kbps(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;
    .registers 2

    .line 422
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mTxBitrate100Kbps:I

    return-object p0
.end method

.method public setTxFailed(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;
    .registers 2

    .line 406
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mTxFailed:I

    return-object p0
.end method

.method public setTxPackets(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;
    .registers 2

    .line 398
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->mTxPackets:I

    return-object p0
.end method
