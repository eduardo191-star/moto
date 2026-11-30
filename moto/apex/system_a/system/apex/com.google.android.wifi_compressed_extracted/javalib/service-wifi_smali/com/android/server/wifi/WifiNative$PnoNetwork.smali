.class public Lcom/android/server/wifi/WifiNative$PnoNetwork;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field public auth_bit_field:B

.field public flags:B

.field public frequencies:[I

.field public ssid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3690
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    if-eqz p1, :cond_35

    .line 3700
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_35

    .line 3703
    :cond_12
    check-cast p1, Lcom/android/server/wifi/WifiNative$PnoNetwork;

    .line 3704
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    iget-byte v2, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->flags:B

    iget-byte v3, p1, Lcom/android/server/wifi/WifiNative$PnoNetwork;->flags:B

    if-ne v2, v3, :cond_35

    iget-byte v2, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->auth_bit_field:B

    iget-byte v3, p1, Lcom/android/server/wifi/WifiNative$PnoNetwork;->auth_bit_field:B

    if-ne v2, v3, :cond_35

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->frequencies:[I

    iget-object p1, p1, Lcom/android/server/wifi/WifiNative$PnoNetwork;->frequencies:[I

    .line 3706
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p0

    if-eqz p0, :cond_35

    return v0

    :cond_35
    :goto_35
    return v1
.end method

.method public hashCode()I
    .registers 4

    .line 3711
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    iget-byte v1, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->flags:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    iget-byte v2, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->auth_bit_field:B

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->frequencies:[I

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method toNl80211NativePnoNetwork()Lcom/android/server/wifi/nl80211/PnoNetwork;
    .registers 4

    .line 3731
    new-instance v0, Lcom/android/server/wifi/nl80211/PnoNetwork;

    invoke-direct {v0}, Lcom/android/server/wifi/nl80211/PnoNetwork;-><init>()V

    .line 3733
    iget-byte v1, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->flags:B

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v2, 0x0

    :goto_d
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/PnoNetwork;->setHidden(Z)V

    .line 3736
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    .line 3737
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v1

    .line 3736
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/PnoNetwork;->setSsid([B)V
    :try_end_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1d} :catch_23

    .line 3742
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->frequencies:[I

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/nl80211/PnoNetwork;->setFrequenciesMhz([I)V

    return-object v0

    :catch_23
    move-exception v0

    .line 3739
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal argument "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiNative"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method toWificondPnoNetwork()Landroid/net/wifi/nl80211/PnoNetwork;
    .registers 4

    .line 3715
    new-instance v0, Landroid/net/wifi/nl80211/PnoNetwork;

    invoke-direct {v0}, Landroid/net/wifi/nl80211/PnoNetwork;-><init>()V

    .line 3717
    iget-byte v1, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->flags:B

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v2, 0x0

    :goto_d
    invoke-virtual {v0, v2}, Landroid/net/wifi/nl80211/PnoNetwork;->setHidden(Z)V

    .line 3720
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    .line 3721
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v1

    .line 3720
    invoke-virtual {v0, v1}, Landroid/net/wifi/nl80211/PnoNetwork;->setSsid([B)V
    :try_end_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1d} :catch_23

    .line 3726
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->frequencies:[I

    invoke-virtual {v0, p0}, Landroid/net/wifi/nl80211/PnoNetwork;->setFrequenciesMhz([I)V

    return-object v0

    :catch_23
    move-exception v0

    .line 3723
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal argument "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiNative"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method
