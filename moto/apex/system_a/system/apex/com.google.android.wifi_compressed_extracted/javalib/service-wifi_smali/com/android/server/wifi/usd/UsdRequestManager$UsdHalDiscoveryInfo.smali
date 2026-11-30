.class public final Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;
.super Ljava/lang/Object;
.source "UsdRequestManager.java"


# instance fields
.field public final isFsdEnabled:Z

.field public final matchFilter:[B

.field public final ownId:I

.field public final peerId:I

.field public peerMacAddress:Landroid/net/MacAddress;

.field public final serviceProtoType:I

.field public final serviceSpecificInfo:[B


# direct methods
.method public constructor <init>(IILandroid/net/MacAddress;[BIZ[BLcom/android/server/wifi/usd/UsdRequestManager$UsdHalProximityRangingProtocolInfo;Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDeviceIdentityKey;)V
    .registers 10

    .line 407
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 408
    iput p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    .line 409
    iput p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->peerId:I

    .line 410
    iput-object p3, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->peerMacAddress:Landroid/net/MacAddress;

    .line 411
    iput-object p4, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->serviceSpecificInfo:[B

    .line 412
    iput p5, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->serviceProtoType:I

    .line 413
    iput-boolean p6, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->isFsdEnabled:Z

    .line 414
    iput-object p7, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->matchFilter:[B

    return-void
.end method
