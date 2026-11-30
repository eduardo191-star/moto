.class public Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"


# instance fields
.field public final bssid:Landroid/net/MacAddress;

.field public final networkType:I

.field public final ssid:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/net/MacAddress;I)V
    .registers 4

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->ssid:Ljava/lang/String;

    .line 225
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->bssid:Landroid/net/MacAddress;

    .line 226
    iput p3, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->networkType:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 239
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 242
    :cond_a
    check-cast p1, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    .line 243
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->ssid:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->ssid:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->bssid:Landroid/net/MacAddress;

    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->bssid:Landroid/net/MacAddress;

    .line 244
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->networkType:I

    iget p1, p1, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->networkType:I

    if-ne p0, p1, :cond_27

    return v0

    :cond_27
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 231
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->ssid:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->bssid:Landroid/net/MacAddress;

    iget p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->networkType:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AccessPoint: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->bssid:Landroid/net/MacAddress;

    .line 253
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 254
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->networkType:I

    .line 255
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 256
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
