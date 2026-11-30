.class public Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;
.super Ljava/lang/Object;
.source "OsuProviderInfo.java"


# static fields
.field public static final MINIMUM_LENGTH:I = 0x9


# instance fields
.field private final mFriendlyNames:Ljava/util/Map;

.field private final mIconInfoList:Ljava/util/List;

.field private final mMethodList:Ljava/util/List;

.field private final mNetworkAccessIdentifier:Ljava/lang/String;

.field private final mServerUri:Landroid/net/Uri;

.field private final mServiceDescriptions:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$GMveBcqBsf5Z5bTdw1iNp_qyvig(Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;Lcom/android/server/wifi/hotspot2/anqp/I18Name;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->lambda$new$0(Lcom/android/server/wifi/hotspot2/anqp/I18Name;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Landroid/net/Uri;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V
    .registers 8

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mFriendlyNames:Ljava/util/Map;

    if-eqz p1, :cond_14

    .line 87
    new-instance v0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;)V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 90
    :cond_14
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServerUri:Landroid/net/Uri;

    .line 91
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mMethodList:Ljava/util/List;

    .line 92
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mIconInfoList:Ljava/util/List;

    .line 93
    iput-object p5, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mNetworkAccessIdentifier:Ljava/lang/String;

    .line 94
    iput-object p6, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServiceDescriptions:Ljava/util/List;

    return-void
.end method

.method private static getI18String(Ljava/util/List;)Ljava/lang/String;
    .registers 5

    .line 315
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    .line 316
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 317
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 320
    :cond_27
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_39

    const/4 v0, 0x0

    .line 321
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_39
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getSubBuffer(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;
    .registers 4

    .line 295
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lt v0, p1, :cond_16

    .line 299
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 300
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 302
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0

    .line 296
    :cond_16
    new-instance p0, Ljava/nio/BufferUnderflowException;

    invoke-direct {p0}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p0
.end method

.method private synthetic lambda$new$0(Lcom/android/server/wifi/hotspot2/anqp/I18Name;)V
    .registers 3

    .line 88
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mFriendlyNames:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getLocale()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;
    .registers 12

    .line 108
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v2

    long-to-int v2, v2

    const v3, 0xffff

    and-int/2addr v2, v3

    const/16 v4, 0x9

    if-lt v2, v4, :cond_80

    .line 116
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v4

    long-to-int v0, v4

    and-int/2addr v0, v3

    .line 117
    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getSubBuffer(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 118
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->parseI18Names(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v5

    .line 121
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 122
    invoke-static {p0, v0}, Lcom/android/server/wifi/ByteBufferReader;->readStringWithByteLength(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 125
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 126
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :goto_33
    if-lez v0, :cond_45

    .line 128
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_33

    .line 133
    :cond_45
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 134
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v8

    long-to-int v0, v8

    and-int/2addr v0, v3

    .line 135
    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getSubBuffer(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 136
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 137
    :goto_56
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_64

    .line 138
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/anqp/IconInfo;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/IconInfo;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_56

    .line 142
    :cond_64
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Lcom/android/server/wifi/ByteBufferReader;->readStringWithByteLength(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v9

    .line 145
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 146
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    long-to-int v0, v0

    and-int/2addr v0, v3

    .line 147
    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getSubBuffer(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 148
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->parseI18Names(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v10

    .line 150
    new-instance v4, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;

    invoke-direct/range {v4 .. v10}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;-><init>(Ljava/util/List;Landroid/net/Uri;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V

    return-object v4

    .line 111
    :cond_80
    const-string p0, "Invalid length value: "

    invoke-static {p0, v2}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseI18Names(Ljava/nio/ByteBuffer;)Ljava/util/List;
    .registers 5

    .line 266
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 267
    :goto_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 268
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    move-result-object v1

    .line 271
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getText()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    const/16 v3, 0xfc

    if-gt v2, v3, :cond_22

    .line 276
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 273
    :cond_22
    const-string p0, "I18Name string exceeds the maximum allowed "

    invoke-static {p0, v2}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    :cond_29
    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 223
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 226
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;

    .line 227
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mFriendlyNames:Ljava/util/Map;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mFriendlyNames:Ljava/util/Map;

    if-nez v1, :cond_15

    if-nez v3, :cond_62

    goto :goto_1b

    .line 228
    :cond_15
    invoke-interface {v1, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    :goto_1b
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServerUri:Landroid/net/Uri;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServerUri:Landroid/net/Uri;

    if-nez v1, :cond_24

    if-nez v3, :cond_62

    goto :goto_2a

    .line 230
    :cond_24
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    :goto_2a
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mMethodList:Ljava/util/List;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mMethodList:Ljava/util/List;

    if-nez v1, :cond_33

    if-nez v3, :cond_62

    goto :goto_39

    .line 232
    :cond_33
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    :goto_39
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mIconInfoList:Ljava/util/List;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mIconInfoList:Ljava/util/List;

    if-nez v1, :cond_42

    if-nez v3, :cond_62

    goto :goto_48

    .line 234
    :cond_42
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    :goto_48
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mNetworkAccessIdentifier:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mNetworkAccessIdentifier:Ljava/lang/String;

    .line 235
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_62

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServiceDescriptions:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServiceDescriptions:Ljava/util/List;

    if-nez p0, :cond_5b

    if-nez p1, :cond_62

    goto :goto_61

    .line 237
    :cond_5b
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_62

    :goto_61
    return v0

    :cond_62
    return v2
.end method

.method public getFriendlyNames()Ljava/util/Map;
    .registers 1

    .line 160
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mFriendlyNames:Ljava/util/Map;

    return-object p0
.end method

.method public getMethodList()Ljava/util/List;
    .registers 1

    .line 168
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mMethodList:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getNetworkAccessIdentifier()Ljava/lang/String;
    .registers 1

    .line 176
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mNetworkAccessIdentifier:Ljava/lang/String;

    return-object p0
.end method

.method public getServerUri()Landroid/net/Uri;
    .registers 1

    .line 164
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServerUri:Landroid/net/Uri;

    return-object p0
.end method

.method public getServiceDescription()Ljava/lang/String;
    .registers 1

    .line 215
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServiceDescriptions:Ljava/util/List;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getI18String(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 7

    .line 242
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mFriendlyNames:Ljava/util/Map;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServerUri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mMethodList:Ljava/util/List;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mIconInfoList:Ljava/util/List;

    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mNetworkAccessIdentifier:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServiceDescriptions:Ljava/util/List;

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OsuProviderInfo{mFriendlyNames="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mFriendlyNames:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mServerUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServerUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMethodList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mMethodList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIconInfoList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mIconInfoList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mNetworkAccessIdentifier="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mNetworkAccessIdentifier:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mServiceDescriptions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->mServiceDescriptions:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
