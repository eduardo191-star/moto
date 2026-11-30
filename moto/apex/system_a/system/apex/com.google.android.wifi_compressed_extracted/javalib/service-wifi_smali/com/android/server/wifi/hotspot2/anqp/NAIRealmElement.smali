.class public Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "NAIRealmElement.java"


# instance fields
.field private final mRealmDataList:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3

    .line 43
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPNAIRealm:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 44
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->mRealmDataList:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;
    .registers 4

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 57
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 58
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v2, 0x2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v1

    long-to-int v1, v1

    const v2, 0xffff

    and-int/2addr v1, v2

    :goto_17
    if-lez v1, :cond_23

    .line 61
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 65
    :cond_23
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;-><init>(Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 77
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 80
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;

    .line 81
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->mRealmDataList:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->mRealmDataList:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getRealmDataList()Ljava/util/List;
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->mRealmDataList:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 86
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->mRealmDataList:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NAIRealmElement{mRealmDataList="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->mRealmDataList:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
