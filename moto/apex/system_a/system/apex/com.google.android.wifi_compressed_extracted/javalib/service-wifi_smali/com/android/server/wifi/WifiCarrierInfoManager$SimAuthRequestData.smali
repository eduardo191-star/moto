.class public Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"


# instance fields
.field public data:[Ljava/lang/String;

.field public networkId:I

.field public protocol:I

.field public ssid:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;[Ljava/lang/String;)V
    .registers 5

    .line 1508
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1509
    iput p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->networkId:I

    .line 1510
    iput p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->protocol:I

    .line 1511
    iput-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->ssid:Ljava/lang/String;

    .line 1512
    iput-object p4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->data:[Ljava/lang/String;

    return-void
.end method
