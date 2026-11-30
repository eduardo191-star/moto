.class public Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;
.super Ljava/lang/Object;
.source "NAIRealmData.java"


# static fields
.field public static final NAI_ENCODING_UTF8_MASK:I = 0x1

.field public static final NAI_REALM_STRING_SEPARATOR:Ljava/lang/String; = ";"


# instance fields
.field private final mEAPMethods:Ljava/util/List;

.field private final mRealms:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mRealms:Ljava/util/List;

    .line 56
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mEAPMethods:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;
    .registers 5

    .line 69
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    long-to-int v0, v0

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_4a

    .line 76
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1d

    .line 80
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    goto :goto_1f

    :cond_1d
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 79
    :goto_1f
    invoke-static {p0, v0}, Lcom/android/server/wifi/ByteBufferReader;->readStringWithByteLength(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    .line 81
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 84
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 85
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_38
    if-lez v1, :cond_44

    .line 87
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_38

    .line 90
    :cond_44
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;

    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object p0

    .line 72
    :cond_4a
    const-string p0, "Invalid data length: "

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

    .line 106
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 109
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;

    .line 110
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mRealms:Ljava/util/List;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mRealms:Ljava/util/List;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mEAPMethods:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mEAPMethods:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getRealms()Ljava/util/List;
    .registers 1

    .line 94
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mRealms:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 115
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mRealms:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mEAPMethods:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NAIRealmElement{mRealms="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mRealms:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " mEAPMethods="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->mEAPMethods:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
