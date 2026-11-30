.class public Landroid/net/wifi/WifiUriParser;
.super Ljava/lang/Object;
.source "WifiUriParser.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field static final blacklist DELIMITER_QR_CODE:Ljava/lang/String; = ";"

.field static final blacklist PREFIX_DPP:Ljava/lang/String; = "DPP:"

.field static final blacklist PREFIX_DPP_INFORMATION:Ljava/lang/String; = "I:"

.field static final blacklist PREFIX_DPP_PUBLIC_KEY:Ljava/lang/String; = "K:"

.field static final blacklist PREFIX_ZXING_HIDDEN_SSID:Ljava/lang/String; = "H:"

.field static final blacklist PREFIX_ZXING_PASSWORD:Ljava/lang/String; = "P:"

.field static final blacklist PREFIX_ZXING_SECURITY:Ljava/lang/String; = "T:"

.field static final blacklist PREFIX_ZXING_SSID:Ljava/lang/String; = "S:"

.field static final blacklist PREFIX_ZXING_TRANSITION_DISABLE:Ljava/lang/String; = "R:"

.field static final blacklist PREFIX_ZXING_WIFI_NETWORK_CONFIG:Ljava/lang/String; = "WIFI:"

.field static final blacklist SCHEME_DPP:Ljava/lang/String; = "DPP"

.field static final blacklist SCHEME_ZXING_WIFI_NETWORK_CONFIG:Ljava/lang/String; = "WIFI"

.field private static final blacklist SECURITY_ADB:Ljava/lang/String; = "ADB"

.field static final blacklist SECURITY_NO_PASSWORD:Ljava/lang/String; = "nopass"

.field static final blacklist SECURITY_SAE:Ljava/lang/String; = "SAE"

.field static final blacklist SECURITY_WEP:Ljava/lang/String; = "WEP"

.field static final blacklist SECURITY_WPA_PSK:Ljava/lang/String; = "WPA"

.field static final blacklist TAG:Ljava/lang/String; = "WifiUriParser"

.field static final blacklist URI_DELIMITER_CHAR:C = ';'


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist addQuotation(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "input"    # Ljava/lang/String;

    .line 267
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 268
    const-string v0, ""

    return-object v0

    .line 271
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 272
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static blacklist generateWifiConfiguration(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIZ)Landroid/net/wifi/WifiConfiguration;
    .registers 11
    .param p0, "security"    # Ljava/lang/String;
    .param p1, "ssid"    # Ljava/lang/String;
    .param p2, "preSharedKey"    # Ljava/lang/String;
    .param p3, "hiddenSsid"    # Z
    .param p4, "networkId"    # I
    .param p5, "isTransitionDisabled"    # Z

    .line 298
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 299
    .local v0, "wifiConfiguration":Landroid/net/wifi/WifiConfiguration;
    invoke-static {p1}, Landroid/net/wifi/WifiUriParser;->addQuotation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 300
    iput-boolean p3, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 301
    iput p4, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 303
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-nez v1, :cond_c4

    const-string v1, "nopass"

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    goto/16 :goto_c4

    .line 313
    :cond_22
    const-string v1, "WEP"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_53

    .line 314
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 317
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    .line 318
    .local v1, "length":I
    const/16 v2, 0xa

    if-eq v1, v2, :cond_3d

    const/16 v2, 0x1a

    if-eq v1, v2, :cond_3d

    const/16 v2, 0x3a

    if-ne v1, v2, :cond_4a

    .line 319
    :cond_3d
    const-string v2, "[0-9A-Fa-f]*"

    invoke-virtual {p2, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 320
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object p2, v2, v4

    goto :goto_52

    .line 322
    :cond_4a
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    invoke-static {p2}, Landroid/net/wifi/WifiUriParser;->addQuotation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    .line 324
    .end local v1    # "length":I
    :goto_52
    goto :goto_bb

    :cond_53
    const-string v1, "WPA"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_8a

    .line 325
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 326
    .local v1, "securityParamsList":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/SecurityParams;>;"
    invoke-static {v3}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v3

    .line 328
    .local v3, "scannedSecurityParam":Landroid/net/wifi/SecurityParams;
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 329
    if-eqz p5, :cond_75

    .line 330
    invoke-virtual {v3, v4}, Landroid/net/wifi/SecurityParams;->setEnabled(Z)V

    .line 331
    nop

    .line 332
    invoke-static {v2}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v2

    .line 331
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 335
    :cond_75
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    .line 337
    const-string v2, "[0-9A-Fa-f]{64}"

    invoke-virtual {p2, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_83

    .line 338
    iput-object p2, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_89

    .line 340
    :cond_83
    invoke-static {p2}, Landroid/net/wifi/WifiUriParser;->addQuotation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 342
    .end local v1    # "securityParamsList":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/SecurityParams;>;"
    .end local v3    # "scannedSecurityParam":Landroid/net/wifi/SecurityParams;
    :goto_89
    goto :goto_bb

    :cond_8a
    const-string v1, "SAE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a2

    .line 343
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 344
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_bb

    .line 345
    invoke-static {p2}, Landroid/net/wifi/WifiUriParser;->addQuotation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_bb

    .line 347
    :cond_a2
    const-string v1, "ADB"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_bc

    .line 348
    const-string v1, "WifiUriParser"

    const-string v2, "Security key: ADB, the ssid and passphrase should NOT add quotation"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 350
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_bb

    .line 351
    iput-object p2, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 357
    :cond_bb
    :goto_bb
    return-object v0

    .line 354
    :cond_bc
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unsupported security"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 304
    :cond_c4
    :goto_c4
    new-array v1, v3, [Landroid/net/wifi/SecurityParams;

    .line 306
    invoke-static {v4}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v3

    aput-object v3, v1, v4

    .line 308
    const/4 v3, 0x6

    invoke-static {v3}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v3

    aput-object v3, v1, v2

    .line 305
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 304
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    .line 310
    return-object v0
.end method

.method private static blacklist getKeyValueList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .param p0, "uri"    # Ljava/lang/String;
    .param p1, "prefixUri"    # Ljava/lang/String;
    .param p2, "delimiter"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 220
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 223
    .local v0, "keyValueString":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(?<!\\\\)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p2}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 225
    .local v1, "regex":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist getValueOrNull(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "prefix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 229
    .local p0, "keyValueList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 230
    .local v1, "keyValue":Ljava/lang/String;
    invoke-static {v1}, Landroid/net/wifi/WifiUriParser$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 231
    .local v2, "strippedKeyValue":Ljava/lang/String;
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 232
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 234
    .end local v1    # "keyValue":Ljava/lang/String;
    .end local v2    # "strippedKeyValue":Ljava/lang/String;
    :cond_23
    goto :goto_4

    .line 236
    :cond_24
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist getZxingUriElement(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;
    .registers 8
    .param p0, "uriSubString"    # Ljava/lang/String;
    .param p1, "prefixString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 184
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 185
    .local v1, "numberOfCharHandled":I
    const/4 v2, 0x0

    .line 186
    .local v2, "isPreviousCharEscaped":Z
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    .local v3, "i":I
    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_37

    .line 187
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 188
    .local v4, "ch":C
    add-int/lit8 v1, v1, 0x1

    .line 189
    const/16 v5, 0x5c

    if-ne v4, v5, :cond_24

    .line 190
    if-eqz v2, :cond_22

    .line 192
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 193
    const/4 v2, 0x0

    .line 194
    goto :goto_34

    .line 196
    :cond_22
    const/4 v2, 0x1

    goto :goto_34

    .line 197
    :cond_24
    const/16 v5, 0x3b

    if-ne v4, v5, :cond_30

    .line 198
    if-nez v2, :cond_2b

    .line 199
    goto :goto_37

    .line 201
    :cond_2b
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 202
    const/4 v2, 0x0

    goto :goto_34

    .line 204
    :cond_30
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 205
    const/4 v2, 0x0

    .line 186
    .end local v4    # "ch":C
    :goto_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 208
    .end local v3    # "i":I
    :cond_37
    :goto_37
    new-instance v3, Landroid/util/Pair;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3
.end method

.method private static blacklist isValidConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .param p0, "security"    # Ljava/lang/String;
    .param p1, "ssid"    # Ljava/lang/String;
    .param p2, "preSharedKey"    # Ljava/lang/String;

    .line 277
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_16

    const-string v0, "nopass"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 278
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 279
    return v1

    .line 283
    :cond_16
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 284
    return v1

    .line 287
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method public static whitelist parseUri(Ljava/lang/String;)Landroid/net/wifi/UriParserResults;
    .registers 3
    .param p0, "uri"    # Ljava/lang/String;

    .line 93
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 97
    const-string v0, "DPP:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 98
    invoke-static {p0}, Landroid/net/wifi/WifiUriParser;->parseWifiDppUri(Ljava/lang/String;)Landroid/net/wifi/UriParserResults;

    move-result-object v0

    return-object v0

    .line 99
    :cond_13
    const-string v0, "WIFI:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 100
    invoke-static {p0}, Landroid/net/wifi/WifiUriParser;->parseZxingWifiUriParser(Ljava/lang/String;)Landroid/net/wifi/UriParserResults;

    move-result-object v0

    return-object v0

    .line 102
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupport scheme (Not start with DPP:/WIFI:)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 94
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Empty Wifi Uri"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist parseWifiDppUri(Ljava/lang/String;)Landroid/net/wifi/UriParserResults;
    .registers 7
    .param p0, "uri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 109
    const-string v0, "DPP:"

    const-string v1, ";"

    invoke-static {p0, v0, v1}, Landroid/net/wifi/WifiUriParser;->getKeyValueList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 111
    .local v0, "keyValueList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "K:"

    invoke-static {v0, v1}, Landroid/net/wifi/WifiUriParser;->getValueOrNull(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 112
    .local v1, "publicKey":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_22

    .line 116
    const-string v2, "I:"

    invoke-static {v0, v2}, Landroid/net/wifi/WifiUriParser;->getValueOrNull(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 118
    .local v2, "information":Ljava/lang/String;
    new-instance v3, Landroid/net/wifi/UriParserResults;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct {v3, v4, v1, v2, v5}, Landroid/net/wifi/UriParserResults;-><init>(ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)V

    return-object v3

    .line 113
    .end local v2    # "information":Ljava/lang/String;
    :cond_22
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Invalid format, publicKey is empty"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static blacklist parseZxingWifiUriParser(Ljava/lang/String;)Landroid/net/wifi/UriParserResults;
    .registers 15
    .param p0, "uri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 124
    const/4 v0, 0x0

    .line 125
    .local v0, "config":Landroid/net/wifi/WifiConfiguration;
    const/4 v1, 0x0

    .line 126
    .local v1, "security":Ljava/lang/String;
    const/4 v2, 0x0

    .line 127
    .local v2, "ssid":Ljava/lang/String;
    const/4 v3, 0x0

    .line 128
    .local v3, "password":Ljava/lang/String;
    const/4 v4, 0x0

    .line 129
    .local v4, "hiddenSsidString":Ljava/lang/String;
    const/4 v5, 0x0

    .line 130
    .local v5, "transitionDisabledValue":Ljava/lang/String;
    const-string v6, "WIFI:"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 132
    .local v6, "wifiQr":Ljava/lang/String;
    const/4 v7, 0x0

    move-object v8, v1

    move-object v9, v2

    move-object v10, v3

    .line 133
    .end local v1    # "security":Ljava/lang/String;
    .end local v2    # "ssid":Ljava/lang/String;
    .end local v3    # "password":Ljava/lang/String;
    .local v7, "start":I
    .local v8, "security":Ljava/lang/String;
    .local v9, "ssid":Ljava/lang/String;
    .local v10, "password":Ljava/lang/String;
    :goto_14
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v7, v1, :cond_105

    .line 134
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 135
    .local v1, "value":Ljava/lang/String;
    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 136
    .local v2, "ch":C
    const-string v3, "S:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_44

    .line 137
    invoke-static {v1, v3}, Landroid/net/wifi/WifiUriParser;->getZxingUriElement(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v11

    .line 138
    .local v11, "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v12, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v9, v12

    check-cast v9, Ljava/lang/String;

    .line 139
    iget-object v12, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/2addr v12, v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v12, v3

    move v7, v12

    .end local v7    # "start":I
    .local v12, "start":I
    goto/16 :goto_103

    .line 140
    .end local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v12    # "start":I
    .restart local v7    # "start":I
    :cond_44
    const-string v3, "T:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_66

    .line 141
    invoke-static {v1, v3}, Landroid/net/wifi/WifiUriParser;->getZxingUriElement(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v11

    .line 142
    .restart local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v12, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v12

    check-cast v8, Ljava/lang/String;

    .line 143
    iget-object v12, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/2addr v12, v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v12, v3

    move v7, v12

    .end local v7    # "start":I
    .restart local v12    # "start":I
    goto/16 :goto_103

    .line 144
    .end local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v12    # "start":I
    .restart local v7    # "start":I
    :cond_66
    const-string v3, "P:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_88

    .line 145
    invoke-static {v1, v3}, Landroid/net/wifi/WifiUriParser;->getZxingUriElement(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v11

    .line 146
    .restart local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v12, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v10, v12

    check-cast v10, Ljava/lang/String;

    .line 147
    iget-object v12, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/2addr v12, v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v12, v3

    move v7, v12

    .end local v7    # "start":I
    .restart local v12    # "start":I
    goto/16 :goto_103

    .line 148
    .end local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v12    # "start":I
    .restart local v7    # "start":I
    :cond_88
    const-string v3, "H:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_a9

    .line 149
    invoke-static {v1, v3}, Landroid/net/wifi/WifiUriParser;->getZxingUriElement(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v11

    .line 150
    .restart local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v12, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v4, v12

    check-cast v4, Ljava/lang/String;

    .line 151
    iget-object v12, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/2addr v12, v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v12, v3

    move v7, v12

    .end local v7    # "start":I
    .restart local v12    # "start":I
    goto :goto_103

    .line 152
    .end local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v12    # "start":I
    .restart local v7    # "start":I
    :cond_a9
    const-string v3, "R:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_ca

    .line 153
    invoke-static {v1, v3}, Landroid/net/wifi/WifiUriParser;->getZxingUriElement(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v11

    .line 154
    .restart local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v12, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v5, v12

    check-cast v5, Ljava/lang/String;

    .line 155
    iget-object v12, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/2addr v12, v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v12, v3

    move v7, v12

    .end local v7    # "start":I
    .restart local v12    # "start":I
    goto :goto_103

    .line 156
    .end local v11    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v12    # "start":I
    .restart local v7    # "start":I
    :cond_ca
    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v3

    if-nez v3, :cond_101

    const/16 v3, 0x3b

    if-ne v2, v3, :cond_d5

    goto :goto_101

    .line 160
    :cond_d5
    const-string v3, ""

    invoke-static {v1, v3}, Landroid/net/wifi/WifiUriParser;->getZxingUriElement(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v3

    .line 161
    .local v3, "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    iget-object v11, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    .line 162
    .local v11, "unsupportedUriPrefix":Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "UnsupportedUriPrefix Found:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "WifiUriParser"

    invoke-static {v13, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    iget-object v12, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/2addr v7, v12

    goto :goto_103

    .line 158
    .end local v3    # "zxingUriElement":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/String;>;"
    .end local v11    # "unsupportedUriPrefix":Ljava/lang/String;
    :cond_101
    :goto_101
    add-int/lit8 v7, v7, 0x1

    .line 165
    .end local v1    # "value":Ljava/lang/String;
    .end local v2    # "ch":C
    :goto_103
    goto/16 :goto_14

    .line 166
    :cond_105
    const-string v1, "true"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    .line 167
    .local v11, "hiddenSsid":Z
    const-string v1, "1"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    .line 168
    .local v13, "isTransitionDisabled":Z
    invoke-static {v8, v9, v10}, Landroid/net/wifi/WifiUriParser;->isValidConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11c

    .line 169
    const/4 v12, -0x1

    invoke-static/range {v8 .. v13}, Landroid/net/wifi/WifiUriParser;->generateWifiConfiguration(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIZ)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 174
    :cond_11c
    if-eqz v0, :cond_126

    .line 177
    new-instance v1, Landroid/net/wifi/UriParserResults;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3, v0}, Landroid/net/wifi/UriParserResults;-><init>(ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)V

    return-object v1

    .line 175
    :cond_126
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid format, can\'t generate WifiConfiguration"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static blacklist removeBackSlash(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "input"    # Ljava/lang/String;

    .line 241
    if-nez p0, :cond_4

    .line 242
    const/4 v0, 0x0

    return-object v0

    .line 245
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 246
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 247
    .local v1, "backSlash":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_29

    .line 248
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 249
    .local v3, "ch":C
    const/16 v4, 0x5c

    if-eq v3, v4, :cond_1e

    .line 250
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 251
    const/4 v1, 0x0

    goto :goto_26

    .line 253
    :cond_1e
    if-eqz v1, :cond_25

    .line 254
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 255
    const/4 v1, 0x0

    .line 256
    goto :goto_26

    .line 259
    :cond_25
    const/4 v1, 0x1

    .line 247
    .end local v3    # "ch":C
    :goto_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 263
    .end local v2    # "i":I
    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
