.class public Lcom/android/server/wifi/SupplicantEventInfo;
.super Ljava/lang/Object;
.source "SupplicantEventInfo.java"


# instance fields
.field public final bssid:Landroid/net/MacAddress;

.field public final eventCode:I

.field public final reasonString:Ljava/lang/String;


# direct methods
.method constructor <init>(ILandroid/net/MacAddress;Ljava/lang/String;)V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, "SupplicantEventInfo"

    if-nez p2, :cond_11

    .line 34
    const-string p2, "Null BSSID provided"

    invoke-static {v0, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    sget-object p2, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantEventInfo;->bssid:Landroid/net/MacAddress;

    goto :goto_13

    .line 37
    :cond_11
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantEventInfo;->bssid:Landroid/net/MacAddress;

    :goto_13
    if-nez p3, :cond_1f

    .line 40
    const-string p2, "Null reason string provided"

    invoke-static {v0, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    const-string p2, "unknown"

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantEventInfo;->reasonString:Ljava/lang/String;

    goto :goto_21

    .line 43
    :cond_1f
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantEventInfo;->reasonString:Ljava/lang/String;

    .line 45
    :goto_21
    iput p1, p0, Lcom/android/server/wifi/SupplicantEventInfo;->eventCode:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " eventCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    iget v1, p0, Lcom/android/server/wifi/SupplicantEventInfo;->eventCode:I

    .line 55
    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->supplicantEventCodeToString(I)Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    const-string v1, " bssid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantEventInfo;->bssid:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 57
    const-string v1, " reasonString: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantEventInfo;->reasonString:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
