.class Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;
.source "LazyEncodedSequence.java"


# instance fields
.field private encoded:[B


# direct methods
.method constructor <init>([B)V
    .registers 2

    .line 18
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;-><init>()V

    if-eqz p1, :cond_8

    .line 25
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->encoded:[B

    return-void

    .line 22
    :cond_8
    const-string p0, "\'encoded\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private declared-synchronized force()V
    .registers 5

    const-string v0, "malformed ASN.1: "

    monitor-enter p0

    .line 141
    :try_start_3
    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->encoded:[B

    if-eqz v1, :cond_35

    .line 143
    new-instance v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;

    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->encoded:[B

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;-><init>([BZ)V
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_20

    .line 146
    :try_start_f
    invoke-virtual {v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;->readVector()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;

    move-result-object v2

    .line 147
    invoke-virtual {v1}, Ljava/io/FilterInputStream;->close()V

    .line 149
    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->takeElements()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v1

    iput-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    const/4 v1, 0x0

    .line 150
    iput-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->encoded:[B
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_1f} :catch_22
    .catchall {:try_start_f .. :try_end_1f} :catchall_20

    goto :goto_35

    :catchall_20
    move-exception v0

    goto :goto_37

    :catch_22
    move-exception v1

    .line 154
    :try_start_23
    new-instance v2, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_35
    .catchall {:try_start_23 .. :try_end_35} :catchall_20

    .line 157
    :cond_35
    :goto_35
    monitor-exit p0

    return-void

    :goto_37
    :try_start_37
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_20

    throw v0
.end method

.method private declared-synchronized getContents()[B
    .registers 2

    monitor-enter p0

    .line 161
    :try_start_1
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->encoded:[B
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method


# virtual methods
.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    .line 95
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->getContents()[B

    move-result-object v0

    if-eqz v0, :cond_c

    const/16 p0, 0x30

    .line 98
    invoke-virtual {p1, p2, p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZI[B)V

    return-void

    .line 102
    :cond_c
    invoke-super {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    return-void
.end method

.method encodedLength(Z)I
    .registers 3

    .line 84
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->getContents()[B

    move-result-object v0

    if-eqz v0, :cond_c

    .line 87
    array-length p0, v0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0

    .line 90
    :cond_c
    invoke-super {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result p0

    return p0
.end method

.method public getObjectAt(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 2

    .line 30
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->force()V

    .line 32
    invoke-super {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 48
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->force()V

    .line 50
    invoke-super {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->hashCode()I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 55
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->force()V

    .line 57
    invoke-super {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 62
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->force()V

    .line 64
    invoke-super {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result p0

    return p0
.end method

.method toASN1BitString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
    .registers 1

    .line 107
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toASN1BitString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    move-result-object p0

    return-object p0
.end method

.method toASN1External()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;
    .registers 1

    .line 112
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toASN1External()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;

    move-result-object p0

    return-object p0
.end method

.method toASN1OctetString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
    .registers 1

    .line 117
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toASN1OctetString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object p0

    return-object p0
.end method

.method toASN1Set()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;
    .registers 1

    .line 122
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toASN1Set()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;

    move-result-object p0

    return-object p0
.end method

.method declared-synchronized toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    monitor-enter p0

    .line 127
    :try_start_1
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->force()V

    .line 129
    invoke-super {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method declared-synchronized toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    monitor-enter p0

    .line 134
    :try_start_1
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LazyEncodedSequence;->force()V

    .line 136
    invoke-super {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method
