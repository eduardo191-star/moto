.class public Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "DomainNameElement.java"


# instance fields
.field private final mDomains:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3

    .line 45
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPDomName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 46
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->mDomains:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;
    .registers 3

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 58
    :goto_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 60
    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-static {p0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readStringWithByteLength(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 63
    :cond_15
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;-><init>(Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 75
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 78
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;

    .line 79
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->mDomains:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->mDomains:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getDomains()Ljava/util/List;
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->mDomains:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 84
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->mDomains:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DomainName{mDomains="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->mDomains:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
