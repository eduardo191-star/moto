.class Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;
.super Ljava/lang/Object;
.source "WifiConfigManager.java"


# instance fields
.field private mOui:[B

.field private mSsid:Landroid/net/wifi/WifiSsid;


# direct methods
.method constructor <init>(Landroid/net/wifi/WifiSsid;[B)V
    .registers 3

    .line 442
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 443
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mSsid:Landroid/net/wifi/WifiSsid;

    .line 444
    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mOui:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 456
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 459
    :cond_a
    check-cast p1, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;

    .line 460
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mSsid:Landroid/net/wifi/WifiSsid;

    iget-object v3, p1, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mSsid:Landroid/net/wifi/WifiSsid;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mOui:[B

    iget-object p1, p1, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mOui:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 449
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mSsid:Landroid/net/wifi/WifiSsid;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;->mOui:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
