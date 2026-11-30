.class public Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "HSOsuProvidersElement.java"


# static fields
.field public static final MAXIMUM_OSU_SSID_LENGTH:I = 0x20


# instance fields
.field private final mOsuSsid:Landroid/net/wifi/WifiSsid;

.field private final mProviders:Ljava/util/List;


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiSsid;Ljava/util/List;)V
    .registers 4

    .line 55
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSOSUProviders:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 56
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mOsuSsid:Landroid/net/wifi/WifiSsid;

    .line 57
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mProviders:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;
    .registers 5

    .line 70
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x20

    if-gt v0, v1, :cond_30

    .line 74
    new-array v0, v0, [B

    .line 75
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 77
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 78
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_1a
    if-lez v1, :cond_26

    .line 80
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_1a

    .line 84
    :cond_26
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;

    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;-><init>(Landroid/net/wifi/WifiSsid;Ljava/util/List;)V

    return-object p0

    .line 72
    :cond_30
    const-string p0, "Invalid SSID length: "

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 100
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 103
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;

    .line 104
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mOsuSsid:Landroid/net/wifi/WifiSsid;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mOsuSsid:Landroid/net/wifi/WifiSsid;

    if-nez v1, :cond_15

    if-nez v3, :cond_2b

    goto :goto_1b

    :cond_15
    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiSsid;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    :goto_1b
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mProviders:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mProviders:Ljava/util/List;

    if-nez p0, :cond_24

    if-nez p1, :cond_2b

    goto :goto_2a

    .line 106
    :cond_24
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    :goto_2a
    return v0

    :cond_2b
    return v2
.end method

.method public getOsuSsid()Landroid/net/wifi/WifiSsid;
    .registers 1

    .line 88
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mOsuSsid:Landroid/net/wifi/WifiSsid;

    return-object p0
.end method

.method public getProviders()Ljava/util/List;
    .registers 1

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mProviders:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 111
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mOsuSsid:Landroid/net/wifi/WifiSsid;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mProviders:Ljava/util/List;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OSUProviders{mOsuSsid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mOsuSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mProviders="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->mProviders:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
