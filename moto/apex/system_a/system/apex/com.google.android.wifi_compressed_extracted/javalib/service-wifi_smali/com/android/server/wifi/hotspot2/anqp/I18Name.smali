.class public Lcom/android/server/wifi/hotspot2/anqp/I18Name;
.super Ljava/lang/Object;
.source "I18Name.java"


# static fields
.field public static final LANGUAGE_CODE_LENGTH:I = 0x3

.field public static final MINIMUM_LENGTH:I = 0x3


# instance fields
.field private final mLanguage:Ljava/lang/String;

.field private final mLocale:Ljava/util/Locale;

.field private final mText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Locale;Ljava/lang/String;)V
    .registers 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLanguage:Ljava/lang/String;

    .line 53
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLocale:Ljava/util/Locale;

    .line 54
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mText:Ljava/lang/String;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/I18Name;
    .registers 5

    .line 67
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x3

    if-lt v0, v1, :cond_41

    .line 75
    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/ByteBufferReader;->readString(Ljava/nio/ByteBuffer;ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    .line 76
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 80
    :try_start_13
    new-instance v3, Ljava/util/Locale$Builder;

    invoke-direct {v3}, Ljava/util/Locale$Builder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/util/Locale$Builder;->setLanguage(Ljava/lang/String;)Ljava/util/Locale$Builder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale$Builder;->build()Ljava/util/Locale;

    move-result-object v3
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_20} :catch_2d

    sub-int/2addr v0, v1

    .line 85
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readString(Ljava/nio/ByteBuffer;ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    .line 87
    new-instance v0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    invoke-direct {v0, v2, v3, p0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;-><init>(Ljava/lang/String;Ljava/util/Locale;Ljava/lang/String;)V

    return-object v0

    .line 82
    :catch_2d
    new-instance p0, Ljava/net/ProtocolException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid language: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 71
    :cond_41
    const-string p0, "Invalid length: "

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

    .line 107
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 111
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    .line 112
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLanguage:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLanguage:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mText:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mText:Ljava/lang/String;

    .line 113
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getLanguage()Ljava/lang/String;
    .registers 1

    .line 91
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLanguage:Ljava/lang/String;

    return-object p0
.end method

.method public getLocale()Ljava/util/Locale;
    .registers 1

    .line 95
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLocale:Ljava/util/Locale;

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .registers 1

    .line 99
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mText:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 118
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLanguage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 119
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mText:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->mLocale:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
