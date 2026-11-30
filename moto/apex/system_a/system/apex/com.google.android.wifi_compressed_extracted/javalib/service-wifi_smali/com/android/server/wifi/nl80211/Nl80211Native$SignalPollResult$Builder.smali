.class public Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;
.super Ljava/lang/Object;
.source "Nl80211Native.java"


# instance fields
.field private mAssociationFrequencyMHz:I

.field private mCurrentRssiDbm:I

.field private mRxBitrateMbps:I

.field private mTxBitrateMbps:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 631
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;
    .registers 7

    .line 673
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;

    iget v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mCurrentRssiDbm:I

    iget v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mTxBitrateMbps:I

    iget v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mRxBitrateMbps:I

    iget v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mAssociationFrequencyMHz:I

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;-><init>(IIIILcom/android/server/wifi/nl80211/Nl80211Native-IA;)V

    return-object v0
.end method

.method public setAssociationFrequencyMHz(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;
    .registers 2

    .line 665
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mAssociationFrequencyMHz:I

    return-object p0
.end method

.method public setCurrentRssiDbm(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;
    .registers 2

    .line 641
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mCurrentRssiDbm:I

    return-object p0
.end method

.method public setRxBitrateMbps(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;
    .registers 2

    .line 657
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mRxBitrateMbps:I

    return-object p0
.end method

.method public setTxBitrateMbps(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;
    .registers 2

    .line 649
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->mTxBitrateMbps:I

    return-object p0
.end method
