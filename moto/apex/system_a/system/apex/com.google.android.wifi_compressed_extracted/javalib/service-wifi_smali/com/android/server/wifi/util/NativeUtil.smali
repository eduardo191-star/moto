.class public abstract Lcom/android/server/wifi/util/NativeUtil;
.super Ljava/lang/Object;
.source "NativeUtil.java"


# static fields
.field public static final ANY_MAC_BYTES:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x6

    .line 47
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/wifi/util/NativeUtil;->ANY_MAC_BYTES:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static addEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static byteArrayFromArrayList(Ljava/util/ArrayList;)[B
    .registers 7

    .line 338
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    .line 340
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_c
    if-ge v3, v1, :cond_20

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/Byte;

    add-int/lit8 v5, v2, 0x1

    .line 341
    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    aput-byte v4, v0, v2

    move v2, v5

    goto :goto_c

    :cond_20
    return-object v0
.end method

.method public static byteArrayToArrayList([B)Ljava/util/ArrayList;
    .registers 5

    .line 327
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 328
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    aget-byte v3, p0, v2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    .line 329
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_15
    return-object v0
.end method

.method public static bytesToHexOrQuotedString(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 4

    .line 273
    const-string v0, "\""

    if-eqz p0, :cond_3a

    .line 276
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v1

    const/4 v2, 0x0

    .line 278
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_35

    .line 279
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object p0

    .line 281
    :try_start_19
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    .line 282
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_34
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_19 .. :try_end_34} :catch_35

    return-object p0

    .line 286
    :catch_35
    :cond_35
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 274
    :cond_3a
    const-string p0, "null ssid bytes"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 3

    .line 299
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->hexOrQuotedStringToBytes(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    .line 300
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_d

    return-object p0

    .line 301
    :cond_d
    const-string v0, "ssid bytes size out of range: "

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-static {v0, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static encodeSsid(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 3

    .line 317
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_d

    .line 320
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->bytesToHexOrQuotedString(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 318
    :cond_d
    const-string v0, "ssid bytes size out of range: "

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-static {v0, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMacAddressOrNull(Ljava/lang/String;)Landroid/net/MacAddress;
    .registers 2

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 148
    :cond_4
    :try_start_4
    invoke-static {p0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    return-object v0
.end method

.method public static getOptimalGroupCiphersForConfig(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;)Ljava/util/BitSet;
    .registers 3

    .line 428
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/NativeUtil;->isPskSaeParamsMergeable(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiGlobals;)Z

    move-result p2

    if-eqz p2, :cond_27

    const/4 p1, 0x2

    .line 429
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p1

    .line 430
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupCiphers()Ljava/util/BitSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    const/4 p2, 0x4

    .line 431
    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    .line 432
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getAllowedGroupCiphers()Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    .line 431
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    :cond_27
    return-object p1
.end method

.method public static getOptimalPairwiseCiphersForConfig(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;)Ljava/util/BitSet;
    .registers 3

    .line 447
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/NativeUtil;->isPskSaeParamsMergeable(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiGlobals;)Z

    move-result p2

    if-eqz p2, :cond_27

    const/4 p1, 0x2

    .line 448
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p1

    .line 449
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedPairwiseCiphers()Ljava/util/BitSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    const/4 p2, 0x4

    .line 450
    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    .line 451
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getAllowedPairwiseCiphers()Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    .line 450
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    :cond_27
    return-object p1
.end method

.method public static getOptimalPmfSettingForConfig(Landroid/net/wifi/WifiConfiguration;ZLcom/android/server/wifi/WifiGlobals;)Z
    .registers 5

    .line 404
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/NativeUtil;->isPskSaeParamsMergeable(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiGlobals;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_8

    return v0

    :cond_8
    const/4 p2, 0x3

    .line 407
    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 408
    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_2c

    const/16 p2, 0x9

    .line 409
    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 410
    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    .line 411
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_2c

    return v0

    :cond_2c
    return p1
.end method

.method public static hexOrQuotedStringToBytes(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 5

    if-eqz p0, :cond_30

    .line 253
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_27

    const/4 v2, 0x0

    .line 254
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x22

    if-ne v2, v3, :cond_27

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_27

    .line 255
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 256
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    .line 258
    :cond_27
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    .line 251
    :cond_30
    const-string p0, "null string"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static hexStringFromByteArray([B)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_10

    .line 369
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 367
    :cond_10
    const-string p0, "null hex bytes"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static hexStringToByteArray(Ljava/lang/String;)[B
    .registers 2

    if-eqz p0, :cond_c

    .line 356
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/wifi/util/HexEncoding;->decode([CZ)[B

    move-result-object p0

    return-object p0

    .line 354
    :cond_c
    const-string p0, "null hex string"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static isEapol4WayHandshakeFailureDueToWrongPassword(Landroid/net/wifi/WifiConfiguration;ZI)Z
    .registers 5

    .line 462
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    .line 463
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForWapiPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    if-nez p0, :cond_e

    return v1

    :cond_e
    if-eqz p1, :cond_15

    const/16 p0, 0x11

    if-ne p2, p0, :cond_15

    return v1

    :cond_15
    if-nez p1, :cond_1b

    const/4 p0, 0x5

    if-ne p2, p0, :cond_1b

    return v1

    :cond_1b
    const/4 p0, 0x1

    return p0
.end method

.method private static isPskSaeParamsMergeable(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiGlobals;)Z
    .registers 4

    const/4 v0, 0x2

    .line 483
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 484
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2a

    const/4 v0, 0x4

    .line 485
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 486
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 487
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeOffloadEnabled()Z

    move-result p0

    if-eqz p0, :cond_2a

    const/4 p0, 0x1

    return p0

    :cond_2a
    const/4 p0, 0x0

    return p0
.end method

.method public static macAddressFromByteArray([B)Ljava/lang/String;
    .registers 5

    if-eqz p0, :cond_39

    .line 165
    array-length v0, p0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_31

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 169
    :goto_e
    array-length v2, p0

    if-ge v1, v2, :cond_28

    if-eqz v1, :cond_18

    .line 170
    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    :cond_18
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {p0, v1, v3}, Landroid/net/wifi/util/HexEncoding;->encode([BII)[C

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 173
    :cond_28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 166
    :cond_31
    const-string v0, "invalid macArray length: "

    array-length p0, p0

    invoke-static {v0, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 163
    :cond_39
    const-string p0, "null mac bytes"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static macAddressToByteArray(Ljava/lang/String;)[B
    .registers 3

    .line 129
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    const-string v0, "any"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_34

    .line 130
    :cond_f
    const-string v0, ":"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 131
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_29

    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/wifi/util/HexEncoding;->decode([CZ)[B

    move-result-object p0

    return-object p0

    .line 132
    :cond_29
    const-string v0, "invalid mac string length: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_34
    :goto_34
    sget-object p0, Lcom/android/server/wifi/util/NativeUtil;->ANY_MAC_BYTES:[B

    return-object p0
.end method

.method public static macAddressToLong([B)Ljava/lang/Long;
    .registers 3

    if-eqz p0, :cond_24

    .line 204
    array-length v0, p0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1d

    .line 209
    :try_start_6
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    array-length p0, p0

    .line 208
    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_15
    .catch Ljava/nio/BufferUnderflowException; {:try_start_6 .. :try_end_15} :catch_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_15} :catch_16

    return-object p0

    .line 211
    :catch_16
    const-string p0, "invalid macArray"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_1b
    const/4 p0, 0x0

    return-object p0

    .line 205
    :cond_1d
    const-string v0, "invalid macArray length: "

    array-length p0, p0

    invoke-static {v0, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    goto :goto_1b

    .line 202
    :cond_24
    const-string p0, "null mac bytes"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_1b
.end method

.method public static removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 222
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1c

    const/4 v1, 0x0

    .line 224
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_1c

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v2, :cond_1c

    .line 225
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1c
    return-object p0
.end method

.method public static stringFromByteArray([B)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_8

    .line 117
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([B)V

    return-object v0

    .line 115
    :cond_8
    const-string p0, "null byte array"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static stringFromByteArrayList(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 6

    if-eqz p0, :cond_29

    .line 85
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [B

    .line 87
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_21

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/Byte;

    .line 88
    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    aput-byte v4, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 91
    :cond_21
    new-instance p0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    .line 83
    :cond_29
    const-string p0, "null byte array list"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static stringToByteArray(Ljava/lang/String;)[B
    .registers 2

    if-eqz p0, :cond_9

    .line 104
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0

    .line 102
    :cond_9
    const-string p0, "null string"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static stringToByteArrayList(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 3

    if-eqz p0, :cond_27

    .line 64
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 66
    :try_start_8
    invoke-static {p0}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v0, v0, [B

    .line 68
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 69
    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p0
    :try_end_1d
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_8 .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    move-exception p0

    .line 71
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "cannot be utf-8 encoded"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 61
    :cond_27
    const-string p0, "null string"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static wpsDevTypeStringFromByteArray([B)Ljava/lang/String;
    .registers 6

    if-eqz p0, :cond_51

    .line 377
    array-length v0, p0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_51

    const/4 v0, 0x0

    .line 382
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/2addr v0, v1

    const/4 v2, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v0, v2

    .line 383
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x2

    const/4 v4, 0x6

    invoke-static {p0, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([C)V

    .line 384
    aget-byte v3, p0, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v1, v3, 0x8

    const/4 v3, 0x7

    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v1

    .line 385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 378
    :cond_51
    const-string p0, "Device type array must be non-null and 8 bytes long"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
