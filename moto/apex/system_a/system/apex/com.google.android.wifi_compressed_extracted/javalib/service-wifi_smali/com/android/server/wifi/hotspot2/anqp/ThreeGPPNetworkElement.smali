.class public Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "ThreeGPPNetworkElement.java"


# static fields
.field public static final GUD_VERSION_1:I


# instance fields
.field private final mNetworks:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3

    .line 51
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQP3GPPNetwork:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 52
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->mNetworks:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;
    .registers 5

    .line 66
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-nez v0, :cond_4f

    .line 72
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 73
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-ne v0, v1, :cond_2f

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 80
    :cond_19
    :goto_19
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 81
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;

    move-result-object v1

    if-eqz v1, :cond_19

    .line 83
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 86
    :cond_29
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;-><init>(Ljava/util/List;)V

    return-object p0

    .line 74
    :cond_2f
    new-instance v1, Ljava/net/ProtocolException;

    .line 75
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Mismatch length and buffer size: length="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " bufferSize="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 68
    :cond_4f
    const-string p0, "Unsupported GUD version: "

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 98
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 101
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;

    .line 102
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->mNetworks:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->mNetworks:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getNetworks()Ljava/util/List;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->mNetworks:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->mNetworks:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ThreeGPPNetwork{mNetworks="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->mNetworks:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
