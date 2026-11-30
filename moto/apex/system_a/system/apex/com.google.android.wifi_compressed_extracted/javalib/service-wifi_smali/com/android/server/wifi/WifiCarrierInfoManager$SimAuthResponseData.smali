.class public Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"


# instance fields
.field public response:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 1527
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1528
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;->type:Ljava/lang/String;

    .line 1529
    iput-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;->response:Ljava/lang/String;

    return-void
.end method
