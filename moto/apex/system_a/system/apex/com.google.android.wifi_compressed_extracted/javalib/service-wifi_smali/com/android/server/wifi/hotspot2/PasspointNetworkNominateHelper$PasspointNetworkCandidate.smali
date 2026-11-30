.class Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;
.super Ljava/lang/Object;
.source "PasspointNetworkNominateHelper.java"


# instance fields
.field mMatchStatus:Lcom/android/server/wifi/hotspot2/PasspointMatch;

.field mProvider:Lcom/android/server/wifi/hotspot2/PasspointProvider;

.field mScanDetail:Lcom/android/server/wifi/ScanDetail;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Lcom/android/server/wifi/hotspot2/PasspointProvider;Lcom/android/server/wifi/hotspot2/PasspointMatch;Lcom/android/server/wifi/ScanDetail;)V
    .registers 5

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mProvider:Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 77
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mMatchStatus:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    .line 78
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;->mScanDetail:Lcom/android/server/wifi/ScanDetail;

    return-void
.end method
