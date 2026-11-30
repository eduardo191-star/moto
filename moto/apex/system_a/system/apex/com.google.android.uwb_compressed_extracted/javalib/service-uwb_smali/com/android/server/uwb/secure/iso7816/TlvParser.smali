.class public abstract Lcom/android/server/uwb/secure/iso7816/TlvParser;
.super Ljava/lang/Object;
.source "TlvParser.java"


# direct methods
.method public static synthetic $r8$lambda$rueA8nd5J9vHNpE-1Ijh7FqAL6o(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;)Ljava/util/List;
    .registers 1

    .line 90
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static isConstructedTag(B)Z
    .registers 1

    .line 0
    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static parseOneTlv(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 1

    .line 72
    :try_start_0
    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlv(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseOneTlv([B)Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 2

    .line 133
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;-><init>([B)V

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p0

    return-object p0
.end method

.method private static parseTlv(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;
    .registers 6

    const/4 v0, 0x1

    .line 137
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object v1

    const/4 v2, 0x0

    .line 139
    aget-byte v3, v1, v2

    add-int/2addr v3, v0

    and-int/lit8 v3, v3, 0x1f

    if-nez v3, :cond_19

    .line 140
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object v3

    filled-new-array {v1, v3}, [[B

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object v1

    .line 143
    :cond_19
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object v3

    .line 144
    aget-byte v4, v3, v2

    packed-switch v4, :pswitch_data_64

    goto :goto_39

    :pswitch_23
    const/4 v0, 0x4

    .line 155
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object v3

    goto :goto_39

    :pswitch_29
    const/4 v0, 0x3

    .line 152
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object v3

    goto :goto_39

    :pswitch_2f
    const/4 v0, 0x2

    .line 149
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object v3

    goto :goto_39

    .line 146
    :pswitch_35
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object v3

    .line 159
    :goto_39
    invoke-static {v3}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->arbitraryByteArrayToI32([B)I

    move-result v0

    .line 161
    invoke-static {p0, v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->-$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B

    move-result-object p0

    .line 162
    aget-byte v0, v1, v2

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->isConstructedTag(B)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 163
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    new-instance v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-direct {v2, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>([B)V

    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlvs([B)Ljava/util/Map;

    move-result-object p0

    invoke-direct {v0, v2, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;Ljava/util/Map;)V

    return-object v0

    .line 165
    :cond_58
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    new-instance v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-direct {v2, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>([B)V

    invoke-direct {v0, v2, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    return-object v0

    nop

    :pswitch_data_64
    .packed-switch -0x7f
        :pswitch_35
        :pswitch_2f
        :pswitch_29
        :pswitch_23
    .end packed-switch
.end method

.method public static parseTlvs(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Ljava/util/Map;
    .registers 1

    .line 114
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getResponseData()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlvs([B)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static parseTlvs(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;)Ljava/util/Map;
    .registers 5

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 88
    :goto_5
    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseOneTlv(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 89
    iget-object v2, v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    new-instance v3, Lcom/android/server/uwb/secure/iso7816/TlvParser$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/uwb/secure/iso7816/TlvParser$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 91
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_1c
    return-object v0
.end method

.method public static parseTlvs([B)Ljava/util/Map;
    .registers 2

    .line 124
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;-><init>([B)V

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlvs(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
