.class public abstract Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;
.super Ljava/lang/Object;
.source "XmlUtil.java"


# direct methods
.method public static parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/util/EncryptedData;
    .registers 10

    const/4 v0, 0x0

    move-object v1, v0

    move-object v2, v1

    .line 1964
    :goto_3
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v3

    if-nez v3, :cond_4c

    const/4 v3, 0x1

    .line 1965
    new-array v3, v3, [Ljava/lang/String;

    .line 1966
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    .line 1967
    aget-object v6, v3, v5

    if-eqz v6, :cond_46

    .line 1970
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    const-string v7, "IV"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_42

    const-string v7, "EncryptedData"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e

    .line 1978
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Unknown value name found: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v3, v5

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiXmlUtil"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1972
    :cond_3e
    move-object v1, v4

    check-cast v1, [B

    goto :goto_3

    .line 1975
    :cond_42
    move-object v2, v4

    check-cast v2, [B

    goto :goto_3

    .line 1968
    :cond_46
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    .line 1982
    :cond_4c
    new-instance p0, Lcom/android/server/wifi/util/EncryptedData;

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/util/EncryptedData;-><init>([B[B)V

    return-object p0
.end method

.method public static parseListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;
    .registers 11

    .line 1995
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1997
    :cond_5
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_5c

    const/4 v1, 0x0

    .line 1998
    const-string v2, "name"

    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    const/4 v3, 0x1

    .line 1999
    new-array v3, v3, [Ljava/lang/String;

    .line 2000
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    .line 2001
    aget-object v6, v3, v5

    const-string v7, "Missing value name"

    if-eqz v6, :cond_58

    .line 2006
    const-string v8, "EncryptedData"

    invoke-virtual {v8, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 2007
    check-cast v4, [B

    .line 2008
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v6

    if-nez v6, :cond_5

    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 2010
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2011
    aget-object v2, v3, v5

    if-eqz v2, :cond_53

    .line 2014
    const-string v3, "IV"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2015
    check-cast v1, [B

    .line 2016
    new-instance v2, Lcom/android/server/wifi/util/EncryptedData;

    invoke-direct {v2, v4, v1}, Lcom/android/server/wifi/util/EncryptedData;-><init>([B[B)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 2012
    :cond_53
    invoke-static {v7}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    :goto_56
    const/4 p0, 0x0

    return-object p0

    .line 2002
    :cond_58
    invoke-static {v7}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    goto :goto_56

    :cond_5c
    return-object v0
.end method

.method public static writeToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/EncryptedData;)V
    .registers 4

    .line 1945
    const-string v0, "EncryptedData"

    .line 1946
    invoke-virtual {p1}, Lcom/android/server/wifi/util/EncryptedData;->getEncryptedData()[B

    move-result-object v1

    .line 1945
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1947
    const-string v0, "IV"

    invoke-virtual {p1}, Lcom/android/server/wifi/util/EncryptedData;->getIv()[B

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
