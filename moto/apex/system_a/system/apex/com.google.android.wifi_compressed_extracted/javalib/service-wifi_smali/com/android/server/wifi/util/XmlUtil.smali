.class public abstract Lcom/android/server/wifi/util/XmlUtil;
.super Ljava/lang/Object;
.source "XmlUtil.java"


# direct methods
.method static bridge synthetic -$$Nest$smparseVendorDataListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->parseVendorDataListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smreadSoftApPassphraseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/wifi/util/XmlUtil;->readSoftApPassphraseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smwriteSoftApPassphraseToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeSoftApPassphraseToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smwriteVendorDataListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeVendorDataListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    return-void
.end method

.method public static gotoDocumentStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V
    .registers 2

    .line 140
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtilHelper;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    return-void
.end method

.method private static gotoEndTag(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    .line 125
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    :goto_4
    const/4 v1, 0x3

    if-eq v0, v1, :cond_f

    const/4 v1, 0x1

    if-eq v0, v1, :cond_f

    .line 127
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_4

    :cond_f
    return-void
.end method

.method public static gotoNextSectionOrEnd(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;I)Z
    .registers 4

    .line 159
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtilHelper;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_f

    .line 160
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v0

    const/4 p0, 0x1

    return p0

    :cond_f
    return v0
.end method

.method public static gotoNextSectionWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)V
    .registers 3

    .line 210
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 211
    :cond_7
    const-string p0, "Section not found. Expected: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z
    .registers 5

    const/4 v0, 0x1

    .line 183
    new-array v1, v0, [Ljava/lang/String;

    .line 184
    invoke-static {p0, v1, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionOrEnd(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;I)Z

    move-result p0

    const/4 p2, 0x0

    if-eqz p0, :cond_1a

    .line 185
    aget-object p0, v1, p2

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    return v0

    .line 188
    :cond_13
    const-string p0, "Next section name does not match expected name: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0

    :cond_1a
    return p2
.end method

.method public static isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z
    .registers 2

    .line 226
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtilHelper;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z
    .registers 2

    .line 2028
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtilHelper;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result p0

    return p0
.end method

.method private static parseOuiKeyedDataFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/OuiKeyedData;
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    move-object v3, v1

    .line 2708
    :goto_4
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v4

    const-string v5, "WifiXmlUtil"

    if-nez v4, :cond_52

    const/4 v4, 0x1

    .line 2709
    new-array v4, v4, [Ljava/lang/String;

    .line 2710
    invoke-static {p0, v4}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 2711
    aget-object v7, v4, v0

    if-eqz v7, :cond_4c

    .line 2714
    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    const-string v8, "VendorDataOui"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_45

    const-string v8, "PersistableBundle"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3e

    .line 2722
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Unknown value name found: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v4, v0

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 2719
    :cond_3e
    check-cast v6, [B

    invoke-static {v6}, Lcom/android/server/wifi/util/XmlUtil;->readPersistableBundleFromBytes([B)Landroid/os/PersistableBundle;

    move-result-object v3

    goto :goto_4

    .line 2716
    :cond_45
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_4

    .line 2712
    :cond_4c
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v1

    .line 2728
    :cond_52
    :try_start_52
    new-instance p0, Landroid/net/wifi/OuiKeyedData$Builder;

    invoke-direct {p0, v2, v3}, Landroid/net/wifi/OuiKeyedData$Builder;-><init>(ILandroid/os/PersistableBundle;)V

    invoke-virtual {p0}, Landroid/net/wifi/OuiKeyedData$Builder;->build()Landroid/net/wifi/OuiKeyedData;

    move-result-object p0
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_5b} :catch_5c

    return-object p0

    .line 2730
    :catch_5c
    const-string p0, "Unable to build OuiKeyedData"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private static parseVendorDataListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;
    .registers 5

    .line 2671
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2672
    :cond_5
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 2673
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_34

    .line 2677
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v2, "OuiKeyedData"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 2685
    const-string v2, "Ignoring unknown tag found: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiXmlUtil"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_28
    add-int/lit8 v1, p1, 0x1

    .line 2679
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->parseOuiKeyedDataFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/OuiKeyedData;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 2681
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 2675
    :cond_34
    const-string p0, "Unexpected null tag found"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_3b
    return-object v0
.end method

.method public static readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 244
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtilHelper;->readValueXml(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 247
    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil;->gotoEndTag(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object p1
.end method

.method public static readNextValueWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x1

    .line 265
    new-array v0, v0, [Ljava/lang/String;

    .line 266
    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtilHelper;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 267
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    .line 268
    aget-object v2, v0, v1

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    return-object p0

    .line 271
    :cond_14
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    aget-object v0, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Value not found. Expected: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", but got: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readPersistableBundleFromBytes([B)Landroid/os/PersistableBundle;
    .registers 2

    .line 2694
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 2695
    invoke-static {v0}, Landroid/os/PersistableBundle;->readFromStream(Ljava/io/InputStream;)Landroid/os/PersistableBundle;

    move-result-object p0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-object p0

    .line 2697
    :catch_a
    const-string p0, "WifiXmlUtil"

    const-string v0, "Unable to read PersistableBundle from byte[]"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static readSoftApPassphraseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/lang/String;
    .registers 4

    if-eqz p2, :cond_1f

    if-eqz p3, :cond_1f

    add-int/lit8 p1, p1, 0x1

    .line 2611
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object p0

    .line 2612
    invoke-virtual {p3, p0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->decrypt(Lcom/android/server/wifi/util/EncryptedData;)[B

    move-result-object p0

    if-nez p0, :cond_19

    .line 2614
    const-string p0, "WifiXmlUtil"

    const-string p1, "Decryption of passphraseBytes failed"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 2617
    :cond_19
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    return-object p1

    .line 2607
    :cond_1f
    const-string p0, "Encrypted passphraseBytes section not expected"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method public static writeDocumentEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 295
    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 296
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method public static writeDocumentStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .registers 4

    .line 283
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 284
    invoke-interface {p0, v1, p1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public static writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 318
    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public static writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 307
    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public static writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 330
    invoke-static {p2, p1, p0}, Lcom/android/server/wifi/util/XmlUtilHelper;->writeValueXml(Ljava/lang/Object;Ljava/lang/String;Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method

.method private static writeOuiKeyedDataToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/OuiKeyedData;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 2648
    :cond_3
    :try_start_3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2649
    invoke-virtual {p1}, Landroid/net/wifi/OuiKeyedData;->getData()Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/PersistableBundle;->writeToStream(Ljava/io/OutputStream;)V

    .line 2650
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_13} :catch_2e

    .line 2655
    const-string v1, "OuiKeyedData"

    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2656
    invoke-virtual {p1}, Landroid/net/wifi/OuiKeyedData;->getOui()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "VendorDataOui"

    invoke-static {p0, v2, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2657
    const-string p1, "PersistableBundle"

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2658
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void

    .line 2652
    :catch_2e
    const-string p0, "WifiXmlUtil"

    const-string p1, "Unable to write PersistableBundle to byte[]"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static writeSoftApPassphraseToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-eqz p2, :cond_16

    if-eqz p1, :cond_16

    .line 2588
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->encrypt([B)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object p2

    if-nez p2, :cond_17

    .line 2591
    const-string v0, "WifiXmlUtil"

    const-string v1, "Encryption of softAp passphrase failed"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_17

    :cond_16
    const/4 p2, 0x0

    .line 2594
    :cond_17
    :goto_17
    const-string v0, "Passphrase"

    if-eqz p2, :cond_25

    .line 2595
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2596
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/EncryptedData;)V

    .line 2597
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void

    .line 2599
    :cond_25
    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static writeVendorDataListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 4

    if-eqz p1, :cond_25

    .line 2630
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_25

    .line 2633
    :cond_9
    const-string v0, "VendorDataList"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2634
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/OuiKeyedData;

    .line 2635
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeOuiKeyedDataToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/OuiKeyedData;)V

    goto :goto_12

    .line 2637
    :cond_22
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    :cond_25
    :goto_25
    return-void
.end method
