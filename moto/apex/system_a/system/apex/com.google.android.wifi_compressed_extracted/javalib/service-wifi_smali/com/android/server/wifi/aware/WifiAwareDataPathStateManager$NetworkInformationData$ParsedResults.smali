.class Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;
.super Ljava/lang/Object;
.source "WifiAwareDataPathStateManager.java"


# instance fields
.field public ipv6Override:[B

.field public port:I

.field public transportProtocol:I


# direct methods
.method constructor <init>(II[B)V
    .registers 4

    .line 1873
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1874
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->port:I

    .line 1875
    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->transportProtocol:I

    .line 1876
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->ipv6Override:[B

    return-void
.end method
