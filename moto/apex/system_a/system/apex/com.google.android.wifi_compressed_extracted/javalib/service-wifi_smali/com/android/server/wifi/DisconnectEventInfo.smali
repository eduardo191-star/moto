.class public Lcom/android/server/wifi/DisconnectEventInfo;
.super Ljava/lang/Object;
.source "DisconnectEventInfo.java"


# instance fields
.field public final bssid:Ljava/lang/String;

.field public final locallyGenerated:Z

.field public final reasonCode:I

.field public final ssid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 6

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-string v0, "DisconnectEventInfo"

    if-nez p1, :cond_11

    .line 36
    const-string p1, "Null SSID provided"

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    const-string p1, "<unknown ssid>"

    iput-object p1, p0, Lcom/android/server/wifi/DisconnectEventInfo;->ssid:Ljava/lang/String;

    goto :goto_13

    .line 39
    :cond_11
    iput-object p1, p0, Lcom/android/server/wifi/DisconnectEventInfo;->ssid:Ljava/lang/String;

    :goto_13
    if-nez p2, :cond_23

    .line 42
    const-string p1, "Null BSSID provided"

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    sget-object p1, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    goto :goto_25

    .line 45
    :cond_23
    iput-object p2, p0, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    .line 47
    :goto_25
    iput p3, p0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    .line 48
    iput-boolean p4, p0, Lcom/android/server/wifi/DisconnectEventInfo;->locallyGenerated:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 53
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, " ssid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 54
    iget-object v1, p0, Lcom/android/server/wifi/DisconnectEventInfo;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 55
    const-string v1, " bssid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 56
    const-string v1, " reasonCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 57
    const-string v1, " locallyGenerated: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-boolean p0, p0, Lcom/android/server/wifi/DisconnectEventInfo;->locallyGenerated:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
