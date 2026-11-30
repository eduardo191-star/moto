.class public abstract Lcom/android/server/wifi/hotspot2/ServiceProviderVerifier;
.super Ljava/lang/Object;
.source "ServiceProviderVerifier.java"


# static fields
.field public static final ID_WFA_OID_HOTSPOT_FRIENDLYNAME:Ljava/lang/String; = "1.3.6.1.4.1.40808.1.1.1"


# direct methods
.method private static computeHash([B)[B
    .registers 2

    .line 209
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 210
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getFriendlyName(Ljava/lang/String;)Landroid/util/Pair;
    .registers 5

    .line 222
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x3

    if-ge v0, v2, :cond_f

    goto :goto_2a

    :cond_f
    const/4 v0, 0x0

    .line 227
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 231
    :try_start_14
    new-instance v3, Ljava/util/Locale$Builder;

    invoke-direct {v3}, Ljava/util/Locale$Builder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/util/Locale$Builder;->setLanguage(Ljava/lang/String;)Ljava/util/Locale$Builder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale$Builder;->build()Ljava/util/Locale;

    move-result-object v0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_21} :catch_2a

    .line 237
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 238
    invoke-static {v0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :catch_2a
    :cond_2a
    :goto_2a
    return-object v1
.end method

.method public static getProviderNames(Ljava/security/cert/X509Certificate;)Ljava/util/List;
    .registers 6

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_9

    goto/16 :goto_b1

    .line 103
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getSubjectAlternativeNames()Ljava/util/Collection;

    move-result-object p0

    if-nez p0, :cond_11

    goto/16 :goto_b1

    .line 107
    :cond_11
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_15
    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_15

    .line 110
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2b

    goto :goto_15

    :cond_2b
    const/4 v2, 0x0

    .line 115
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_39

    goto :goto_15

    .line 119
    :cond_39
    invoke-interface {v1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    aget-object v3, v3, v4

    instance-of v3, v3, [B

    if-nez v3, :cond_45

    goto :goto_15

    .line 123
    :cond_45
    invoke-interface {v1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v1

    aget-object v1, v1, v4

    check-cast v1, [B

    .line 124
    new-instance v3, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;

    invoke-direct {v3, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;-><init>([B)V

    invoke-virtual {v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;->readObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v1

    .line 126
    instance-of v3, v1, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    if-nez v3, :cond_5b

    goto :goto_15

    .line 130
    :cond_5b
    check-cast v1, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    .line 131
    invoke-virtual {v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v1

    .line 133
    instance-of v3, v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    if-nez v3, :cond_66

    goto :goto_15

    .line 137
    :cond_66
    check-cast v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    .line 138
    invoke-virtual {v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v2

    .line 140
    instance-of v3, v2, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    if-nez v3, :cond_71

    goto :goto_15

    .line 144
    :cond_71
    invoke-static {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->getInstance(Ljava/lang/Object;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    move-result-object v2

    .line 145
    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "1.3.6.1.4.1.40808.1.1.1"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_82

    goto :goto_15

    .line 149
    :cond_82
    :goto_82
    invoke-virtual {v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v2

    if-ge v4, v2, :cond_15

    .line 150
    invoke-virtual {v1, v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v2

    .line 151
    instance-of v3, v2, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    if-nez v3, :cond_91

    goto :goto_ae

    .line 155
    :cond_91
    check-cast v2, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    .line 156
    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    .line 158
    instance-of v3, v2, Lcom/android/wifi/x/org/bouncycastle/asn1/DERUTF8String;

    if-nez v3, :cond_9c

    goto :goto_ae

    .line 162
    :cond_9c
    check-cast v2, Lcom/android/wifi/x/org/bouncycastle/asn1/DERUTF8String;

    .line 163
    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTF8String;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/ServiceProviderVerifier;->getFriendlyName(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_ae

    .line 165
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_ab} :catch_ac

    goto :goto_ae

    :catch_ac
    move-exception p0

    goto :goto_b2

    :cond_ae
    :goto_ae
    add-int/lit8 v4, v4, 0x1

    goto :goto_82

    :cond_b1
    :goto_b1
    return-object v0

    .line 170
    :goto_b2
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method public static verifyCertFingerprint(Ljava/security/cert/X509Certificate;[B)Z
    .registers 4

    const/4 v0, 0x0

    .line 193
    :try_start_1
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/ServiceProviderVerifier;->computeHash([B)[B

    move-result-object p0

    if-nez p0, :cond_c

    return v0

    .line 195
    :cond_c
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_10} :catch_14

    if-eqz p0, :cond_28

    const/4 p0, 0x1

    return p0

    :catch_14
    move-exception p0

    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "verifyCertFingerprint err:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointServiceProviderVerifier"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    return v0
.end method
