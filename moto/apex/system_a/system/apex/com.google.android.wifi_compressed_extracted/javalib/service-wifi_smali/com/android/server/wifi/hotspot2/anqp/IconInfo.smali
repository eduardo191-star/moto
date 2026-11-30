.class public Lcom/android/server/wifi/hotspot2/anqp/IconInfo;
.super Ljava/lang/Object;
.source "IconInfo.java"


# instance fields
.field private final mFileName:Ljava/lang/String;

.field private final mHeight:I

.field private final mIconType:Ljava/lang/String;

.field private final mLanguage:Ljava/lang/String;

.field private final mWidth:I


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mWidth:I

    .line 52
    iput p2, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mHeight:I

    .line 53
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mLanguage:Ljava/lang/String;

    .line 54
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mIconType:Ljava/lang/String;

    .line 55
    iput-object p5, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mFileName:Ljava/lang/String;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/IconInfo;
    .registers 11

    .line 66
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v2

    long-to-int v2, v2

    const v3, 0xffff

    and-int v5, v2, v3

    .line 68
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    long-to-int v0, v0

    and-int v6, v0, v3

    .line 72
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v1, 0x3

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/ByteBufferReader;->readString(Ljava/nio/ByteBuffer;ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    .line 73
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 76
    invoke-static {p0, v0}, Lcom/android/server/wifi/ByteBufferReader;->readStringWithByteLength(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v8

    .line 77
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 78
    invoke-static {p0, v0}, Lcom/android/server/wifi/ByteBufferReader;->readStringWithByteLength(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v9

    .line 80
    new-instance v4, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;

    invoke-direct/range {v4 .. v9}, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v4
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 108
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 112
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;

    .line 113
    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mWidth:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mWidth:I

    if-ne v1, v3, :cond_37

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mHeight:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mHeight:I

    if-ne v1, v3, :cond_37

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mLanguage:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mLanguage:Ljava/lang/String;

    .line 115
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_37

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mIconType:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mIconType:Ljava/lang/String;

    .line 116
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_37

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mFileName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mFileName:Ljava/lang/String;

    .line 117
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_37

    return v0

    :cond_37
    return v2
.end method

.method public hashCode()I
    .registers 5

    .line 122
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mWidth:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mHeight:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mLanguage:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mIconType:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mFileName:Ljava/lang/String;

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IconInfo{Width="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Language="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mLanguage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", IconType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mIconType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', FileName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
