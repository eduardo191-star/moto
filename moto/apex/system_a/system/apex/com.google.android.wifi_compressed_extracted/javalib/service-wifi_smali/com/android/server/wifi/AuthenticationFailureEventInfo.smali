.class public Lcom/android/server/wifi/AuthenticationFailureEventInfo;
.super Ljava/lang/Object;
.source "AuthenticationFailureEventInfo.java"


# instance fields
.field public final bssid:Landroid/net/MacAddress;

.field public final errorCode:I

.field public final reasonCode:I

.field public final ssid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/net/MacAddress;II)V
    .registers 5

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->ssid:Ljava/lang/String;

    .line 36
    iput-object p2, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->bssid:Landroid/net/MacAddress;

    .line 37
    iput p3, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->reasonCode:I

    .line 38
    iput p4, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->errorCode:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 59
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 61
    :cond_a
    check-cast p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;

    .line 63
    iget v1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->reasonCode:I

    iget v3, p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->reasonCode:I

    if-ne v1, v3, :cond_2d

    iget v1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->errorCode:I

    iget v3, p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->errorCode:I

    if-ne v1, v3, :cond_2d

    iget-object v1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->ssid:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->ssid:Ljava/lang/String;

    .line 65
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object p0, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->bssid:Landroid/net/MacAddress;

    iget-object p1, p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->bssid:Landroid/net/MacAddress;

    .line 66
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2d

    return v0

    :cond_2d
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 53
    iget-object v0, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->ssid:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->bssid:Landroid/net/MacAddress;

    iget v2, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->reasonCode:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->errorCode:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ssid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    iget-object v1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    const-string v1, " bssid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->bssid:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 46
    const-string v1, " reasonCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->reasonCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 47
    const-string v1, " errorCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->errorCode:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
