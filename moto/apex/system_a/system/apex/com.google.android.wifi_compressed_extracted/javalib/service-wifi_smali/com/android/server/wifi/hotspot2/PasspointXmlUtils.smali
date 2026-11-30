.class public abstract Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;
.super Ljava/lang/Object;
.source "PasspointXmlUtils.java"


# direct methods
.method private static deserializeAaaServerTrustedNames(Lorg/xmlpull/v1/XmlPullParser;I)[Ljava/lang/String;
    .registers 8

    .line 986
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 987
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_45

    const/4 v1, 0x1

    .line 988
    new-array v1, v1, [Ljava/lang/String;

    .line 989
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 990
    aget-object v5, v1, v3

    if-eqz v5, :cond_3f

    .line 993
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    const-string v2, "FQDN"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_39

    .line 998
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unknown data under AAAServerTrustedNames: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 995
    :cond_39
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 991
    :cond_3f
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v2

    .line 1003
    :cond_45
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_54

    new-array p0, v3, [Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    :cond_54
    return-object v2
.end method

.method private static deserializeCertCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;
    .registers 8

    .line 787
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;-><init>()V

    .line 788
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_53

    const/4 v1, 0x1

    .line 789
    new-array v1, v1, [Ljava/lang/String;

    .line 790
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 791
    aget-object v4, v1, v3

    if-eqz v4, :cond_4c

    .line 794
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    const-string v5, "CertType"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_46

    const-string v5, "CertSHA256Fingerprint"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_40

    .line 802
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unknown value under CertCredential: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 799
    :cond_40
    check-cast v2, [B

    invoke-virtual {v0, v2}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;->setCertSha256Fingerprint([B)V

    goto :goto_5

    .line 796
    :cond_46
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;->setCertType(Ljava/lang/String;)V

    goto :goto_5

    .line 792
    :cond_4c
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_53
    return-object v0
.end method

.method private static deserializeCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential;
    .registers 12

    .line 616
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Credential;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Credential;-><init>()V

    .line 617
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-eqz v1, :cond_111

    .line 618
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->isValueElement(Lorg/xmlpull/v1/XmlPullParser;)Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, -0x1

    const-string v4, "PasspointXmlUtils"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_a8

    .line 620
    new-array v1, v6, [Ljava/lang/String;

    .line 621
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 622
    aget-object v8, v1, v5

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_112

    :goto_29
    move v2, v3

    goto :goto_5f

    :sswitch_2b
    const-string v2, "CreationTime"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    goto :goto_29

    :cond_34
    const/4 v2, 0x4

    goto :goto_5f

    :sswitch_36
    const-string v2, "MinimumTlsVersion"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f

    goto :goto_29

    :cond_3f
    const/4 v2, 0x3

    goto :goto_5f

    :sswitch_41
    const-string v6, "CheckAAAServerCertStatus"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5f

    goto :goto_29

    :sswitch_4a
    const-string v2, "Realm"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_53

    goto :goto_29

    :cond_53
    move v2, v6

    goto :goto_5f

    :sswitch_55
    const-string v2, "ExpirationTime"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5e

    goto :goto_29

    :cond_5e
    move v2, v5

    :cond_5f
    :goto_5f
    packed-switch v2, :pswitch_data_128

    .line 639
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown value under Credential: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v5

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 624
    :pswitch_76
    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/pps/Credential;->setCreationTimeInMillis(J)V

    goto :goto_5

    .line 636
    :pswitch_80
    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setMinimumTlsVersion(I)V

    goto/16 :goto_5

    .line 633
    :pswitch_8b
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setCheckAaaServerCertStatus(Z)V

    goto/16 :goto_5

    .line 630
    :pswitch_96
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Landroid/net/wifi/hotspot2/pps/Credential;->setRealm(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 627
    :pswitch_9d
    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/pps/Credential;->setExpirationTimeInMillis(J)V

    goto/16 :goto_5

    .line 644
    :cond_a8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_136

    :goto_b6
    move v2, v3

    goto :goto_d6

    :sswitch_b8
    const-string v5, "CertCredential"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d6

    goto :goto_b6

    :sswitch_c1
    const-string v2, "SimCredential"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ca

    goto :goto_b6

    :cond_ca
    move v2, v6

    goto :goto_d6

    :sswitch_cc
    const-string v2, "UserCredential"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d5

    goto :goto_b6

    :cond_d5
    move v2, v5

    :cond_d6
    :goto_d6
    packed-switch v2, :pswitch_data_144

    .line 658
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown section under Credential: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 659
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 658
    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    :pswitch_f0
    add-int/lit8 v1, p1, 0x1

    .line 651
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeCertCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object v1

    .line 650
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setCertCredential(Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;)V

    goto/16 :goto_5

    :pswitch_fb
    add-int/lit8 v1, p1, 0x1

    .line 655
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeSimCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object v1

    .line 654
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setSimCredential(Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V

    goto/16 :goto_5

    :pswitch_106
    add-int/lit8 v1, p1, 0x1

    .line 647
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeUserCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object v1

    .line 646
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential;->setUserCredential(Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;)V

    goto/16 :goto_5

    :cond_111
    return-object v0

    :sswitch_data_112
    .sparse-switch
        -0x638f11c4 -> :sswitch_55
        0x4b2ea6f -> :sswitch_4a
        0x2681df32 -> :sswitch_41
        0x56d265eb -> :sswitch_36
        0x6854026c -> :sswitch_2b
    .end sparse-switch

    :pswitch_data_128
    .packed-switch 0x0
        :pswitch_9d
        :pswitch_96
        :pswitch_8b
        :pswitch_80
        :pswitch_76
    .end packed-switch

    :sswitch_data_136
    .sparse-switch
        -0x377c855e -> :sswitch_cc
        0x2fcdd06e -> :sswitch_c1
        0x698fbdbb -> :sswitch_b8
    .end sparse-switch

    :pswitch_data_144
    .packed-switch 0x0
        :pswitch_106
        :pswitch_fb
        :pswitch_f0
    .end packed-switch
.end method

.method private static deserializeHomeSP(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/HomeSp;
    .registers 10

    .line 566
    new-instance v0, Landroid/net/wifi/hotspot2/pps/HomeSp;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/HomeSp;-><init>()V

    .line 567
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_d2

    const/4 v1, 0x1

    .line 568
    new-array v2, v1, [Ljava/lang/String;

    .line 569
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 570
    aget-object v5, v2, v4

    if-eqz v5, :cond_cb

    .line 573
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_d4

    :goto_22
    move v1, v7

    goto :goto_79

    :sswitch_24
    const-string v1, "OtherHomePartners"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_22

    :cond_2d
    const/4 v1, 0x7

    goto :goto_79

    :sswitch_2f
    const-string v1, "HomeNetworkIDs"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    goto :goto_22

    :cond_38
    const/4 v1, 0x6

    goto :goto_79

    :sswitch_3a
    const-string v1, "FriendlyName"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    goto :goto_22

    :cond_43
    const/4 v1, 0x5

    goto :goto_79

    :sswitch_45
    const-string v1, "FQDN"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    goto :goto_22

    :cond_4e
    const/4 v1, 0x4

    goto :goto_79

    :sswitch_50
    const-string v1, "RoamingConsortiumOIs"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    goto :goto_22

    :cond_59
    const/4 v1, 0x3

    goto :goto_79

    :sswitch_5b
    const-string v1, "IconURL"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    goto :goto_22

    :cond_64
    const/4 v1, 0x2

    goto :goto_79

    :sswitch_66
    const-string v6, "MatchAnyOIs"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_79

    goto :goto_22

    :sswitch_6f
    const-string v1, "MatchAllOIs"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_78

    goto :goto_22

    :cond_78
    move v1, v4

    :cond_79
    :goto_79
    packed-switch v1, :pswitch_data_f6

    .line 599
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unknown data under HomeSP: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 596
    :pswitch_93
    check-cast v3, [Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setOtherHomePartners([Ljava/lang/String;)V

    goto/16 :goto_5

    .line 584
    :pswitch_9a
    check-cast v3, Ljava/util/Map;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setHomeNetworkIds(Ljava/util/Map;)V

    goto/16 :goto_5

    .line 578
    :pswitch_a1
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setFriendlyName(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 575
    :pswitch_a8
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setFqdn(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 593
    :pswitch_af
    check-cast v3, [J

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setRoamingConsortiumOis([J)V

    goto/16 :goto_5

    .line 581
    :pswitch_b6
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setIconUrl(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 590
    :pswitch_bd
    check-cast v3, [J

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setMatchAnyOis([J)V

    goto/16 :goto_5

    .line 587
    :pswitch_c4
    check-cast v3, [J

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->setMatchAllOis([J)V

    goto/16 :goto_5

    .line 571
    :cond_cb
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_d2
    return-object v0

    nop

    :sswitch_data_d4
    .sparse-switch
        -0x59b47163 -> :sswitch_6f
        -0x5992598e -> :sswitch_66
        -0x3b19d9ea -> :sswitch_5b
        -0x14ada3e1 -> :sswitch_50
        0x210a95 -> :sswitch_45
        0x2553ddf6 -> :sswitch_3a
        0x505ebc29 -> :sswitch_2f
        0x749ec1ba -> :sswitch_24
    .end sparse-switch

    :pswitch_data_f6
    .packed-switch 0x0
        :pswitch_c4
        :pswitch_bd
        :pswitch_b6
        :pswitch_af
        :pswitch_a8
        :pswitch_a1
        :pswitch_9a
        :pswitch_93
    .end packed-switch
.end method

.method public static deserializePasspointConfiguration(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/PasspointConfiguration;
    .registers 13

    .line 196
    new-instance v0, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;-><init>()V

    .line 197
    :cond_5
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-eqz v1, :cond_2c4

    .line 198
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->isValueElement(Lorg/xmlpull/v1/XmlPullParser;)Z

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, -0x1

    const/4 v6, 0x0

    const-string v7, "PasspointXmlUtils"

    const/4 v8, 0x1

    if-eqz v1, :cond_22f

    .line 200
    new-array v1, v8, [Ljava/lang/String;

    .line 201
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 202
    aget-object v1, v1, v6

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v10

    sparse-switch v10, :sswitch_data_2c6

    :goto_2b
    move v2, v5

    goto/16 :goto_138

    :sswitch_2e
    const-string v2, "TrustRootCertList"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    goto :goto_2b

    :cond_37
    const/16 v2, 0x14

    goto/16 :goto_138

    :sswitch_3b
    const-string v2, "FriendlyNameList"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    goto :goto_2b

    :cond_44
    const/16 v2, 0x13

    goto/16 :goto_138

    :sswitch_48
    const-string v2, "CredentialPriority"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    goto :goto_2b

    :cond_51
    const/16 v2, 0x12

    goto/16 :goto_138

    :sswitch_55
    const-string v2, "IsCarrierMerged"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5e

    goto :goto_2b

    :cond_5e
    const/16 v2, 0x11

    goto/16 :goto_138

    :sswitch_62
    const-string v2, "UsageLimitTimePeriod"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b

    goto :goto_2b

    :cond_6b
    const/16 v2, 0x10

    goto/16 :goto_138

    :sswitch_6f
    const-string v2, "UsageLimitStartTime"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_78

    goto :goto_2b

    :cond_78
    const/16 v2, 0xf

    goto/16 :goto_138

    :sswitch_7c
    const-string v2, "SubscriptionGroup"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85

    goto :goto_2b

    :cond_85
    const/16 v2, 0xe

    goto/16 :goto_138

    :sswitch_89
    const-string v2, "UpdateIdentifier"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_92

    goto :goto_2b

    :cond_92
    const/16 v2, 0xd

    goto/16 :goto_138

    :sswitch_96
    const-string v2, "SubscriptionId"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9f

    goto :goto_2b

    :cond_9f
    const/16 v2, 0xc

    goto/16 :goto_138

    :sswitch_a3
    const-string v2, "IsMacRandomizationEnabled"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ad

    goto/16 :goto_2b

    :cond_ad
    const/16 v2, 0xb

    goto/16 :goto_138

    :sswitch_b1
    const-string v2, "MeteredOverride"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bb

    goto/16 :goto_2b

    :cond_bb
    const/16 v2, 0xa

    goto/16 :goto_138

    :sswitch_bf
    const-string v2, "IsOemPaid"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c9

    goto/16 :goto_2b

    :cond_c9
    const/16 v2, 0x9

    goto/16 :goto_138

    :sswitch_cd
    const-string v2, "AutoJoinEnabled"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d7

    goto/16 :goto_2b

    :cond_d7
    const/16 v2, 0x8

    goto/16 :goto_138

    :sswitch_db
    const-string v2, "UsageLimitTimeLimit"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e5

    goto/16 :goto_2b

    :cond_e5
    const/4 v2, 0x7

    goto :goto_138

    :sswitch_e7
    const-string v2, "SubscriptionCreationTime"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f1

    goto/16 :goto_2b

    :cond_f1
    const/4 v2, 0x6

    goto :goto_138

    :sswitch_f3
    const-string v2, "SubscriptionType"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_fd

    goto/16 :goto_2b

    :cond_fd
    const/4 v2, 0x5

    goto :goto_138

    :sswitch_ff
    const-string v3, "UsageLimitDataLimit"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_138

    goto/16 :goto_2b

    :sswitch_109
    const-string v2, "SubscriptionExpirationTime"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_113

    goto/16 :goto_2b

    :cond_113
    move v2, v3

    goto :goto_138

    :sswitch_115
    const-string v2, "DecoratedIdentityPrefix"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11f

    goto/16 :goto_2b

    :cond_11f
    move v2, v4

    goto :goto_138

    :sswitch_121
    const-string v2, "IsOemPrivate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12b

    goto/16 :goto_2b

    :cond_12b
    move v2, v8

    goto :goto_138

    :sswitch_12d
    const-string v2, "CarrierId"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_137

    goto/16 :goto_2b

    :cond_137
    move v2, v6

    :cond_138
    :goto_138
    packed-switch v2, :pswitch_data_31c

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown value under PasspointConfiguration: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 270
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 269
    invoke-static {v7, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 210
    :pswitch_152
    check-cast v9, Ljava/util/Map;

    invoke-virtual {v0, v9}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setTrustRootCertList(Ljava/util/Map;)V

    goto/16 :goto_5

    .line 234
    :pswitch_159
    check-cast v9, Ljava/util/Map;

    invoke-virtual {v0, v9}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setServiceFriendlyNames(Ljava/util/Map;)V

    goto/16 :goto_5

    .line 207
    :pswitch_160
    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCredentialPriority(I)V

    goto/16 :goto_5

    .line 252
    :pswitch_16b
    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCarrierMerged(Z)V

    goto/16 :goto_5

    .line 222
    :pswitch_176
    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setUsageLimitUsageTimePeriodInMinutes(J)V

    goto/16 :goto_5

    .line 225
    :pswitch_181
    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setUsageLimitStartTimeInMillis(J)V

    goto/16 :goto_5

    .line 266
    :pswitch_18c
    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionGroup(Landroid/os/ParcelUuid;)V

    goto/16 :goto_5

    .line 204
    :pswitch_197
    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setUpdateIdentifier(I)V

    goto/16 :goto_5

    .line 240
    :pswitch_1a2
    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionId(I)V

    goto/16 :goto_5

    .line 246
    :pswitch_1ad
    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setMacRandomizationEnabled(Z)V

    goto/16 :goto_5

    .line 249
    :pswitch_1b8
    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setMeteredOverride(I)V

    goto/16 :goto_5

    .line 255
    :pswitch_1c3
    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setOemPaid(Z)V

    goto/16 :goto_5

    .line 243
    :pswitch_1ce
    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setAutojoinEnabled(Z)V

    goto/16 :goto_5

    .line 231
    :pswitch_1d9
    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setUsageLimitTimeLimitInMinutes(J)V

    goto/16 :goto_5

    .line 213
    :pswitch_1e4
    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionCreationTimeInMillis(J)V

    goto/16 :goto_5

    .line 219
    :pswitch_1ef
    check-cast v9, Ljava/lang/String;

    invoke-virtual {v0, v9}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionType(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 228
    :pswitch_1f6
    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setUsageLimitDataLimit(J)V

    goto/16 :goto_5

    .line 216
    :pswitch_201
    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionExpirationTimeInMillis(J)V

    goto/16 :goto_5

    .line 261
    :pswitch_20c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 262
    check-cast v9, Ljava/lang/String;

    invoke-virtual {v0, v9}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setDecoratedIdentityPrefix(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 258
    :pswitch_219
    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setOemPrivate(Z)V

    goto/16 :goto_5

    .line 237
    :pswitch_224
    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCarrierId(I)V

    goto/16 :goto_5

    .line 274
    :cond_22f
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_34a

    :goto_23d
    move v2, v5

    goto :goto_273

    :sswitch_23f
    const-string v3, "Credential"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_273

    goto :goto_23d

    :sswitch_248
    const-string v2, "SubscriptionUpdate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_251

    goto :goto_23d

    :cond_251
    move v2, v3

    goto :goto_273

    :sswitch_253
    const-string v2, "AAAServerTrustedNames"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25c

    goto :goto_23d

    :cond_25c
    move v2, v4

    goto :goto_273

    :sswitch_25e
    const-string v2, "Policy"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_267

    goto :goto_23d

    :cond_267
    move v2, v8

    goto :goto_273

    :sswitch_269
    const-string v2, "HomeSP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_272

    goto :goto_23d

    :cond_272
    move v2, v6

    :cond_273
    :goto_273
    packed-switch v2, :pswitch_data_360

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown section under PasspointConfiguration: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 294
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-static {v7, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    :pswitch_28d
    add-int/lit8 v1, p1, 0x1

    .line 279
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCredential(Landroid/net/wifi/hotspot2/pps/Credential;)V

    goto/16 :goto_5

    :pswitch_298
    add-int/lit8 v1, p1, 0x1

    .line 286
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeUpdateParameter(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v1

    .line 285
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setSubscriptionUpdate(Landroid/net/wifi/hotspot2/pps/UpdateParameter;)V

    goto/16 :goto_5

    :pswitch_2a3
    add-int/lit8 v1, p1, 0x1

    .line 289
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeAaaServerTrustedNames(Lorg/xmlpull/v1/XmlPullParser;I)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setAaaServerTrustedNames([Ljava/lang/String;)V

    goto/16 :goto_5

    :pswitch_2ae
    add-int/lit8 v1, p1, 0x1

    .line 282
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializePolicy(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Policy;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setPolicy(Landroid/net/wifi/hotspot2/pps/Policy;)V

    goto/16 :goto_5

    :pswitch_2b9
    add-int/lit8 v1, p1, 0x1

    .line 276
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeHomeSP(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setHomeSp(Landroid/net/wifi/hotspot2/pps/HomeSp;)V

    goto/16 :goto_5

    :cond_2c4
    return-object v0

    nop

    :sswitch_data_2c6
    .sparse-switch
        -0x7ebed5ed -> :sswitch_12d
        -0x7e97feea -> :sswitch_121
        -0x79681859 -> :sswitch_115
        -0x6317d347 -> :sswitch_109
        -0x57405f69 -> :sswitch_ff
        -0x50f935e9 -> :sswitch_f3
        -0x426d43d7 -> :sswitch_e7
        -0x3f6844ac -> :sswitch_db
        -0x1f788e98 -> :sswitch_cd
        -0x8c997e7 -> :sswitch_bf
        -0x30d364c -> :sswitch_b1
        0xa805105 -> :sswitch_a3
        0x1c6b5b38 -> :sswitch_96
        0x20c95e72 -> :sswitch_89
        0x31181742 -> :sswitch_7c
        0x408e84b5 -> :sswitch_6f
        0x58fcf948 -> :sswitch_62
        0x66f1a31a -> :sswitch_55
        0x78443b3b -> :sswitch_48
        0x7bcc17b4 -> :sswitch_3b
        0x7eb7ee3c -> :sswitch_2e
    .end sparse-switch

    :pswitch_data_31c
    .packed-switch 0x0
        :pswitch_224
        :pswitch_219
        :pswitch_20c
        :pswitch_201
        :pswitch_1f6
        :pswitch_1ef
        :pswitch_1e4
        :pswitch_1d9
        :pswitch_1ce
        :pswitch_1c3
        :pswitch_1b8
        :pswitch_1ad
        :pswitch_1a2
        :pswitch_197
        :pswitch_18c
        :pswitch_181
        :pswitch_176
        :pswitch_16b
        :pswitch_160
        :pswitch_159
        :pswitch_152
    .end packed-switch

    :sswitch_data_34a
    .sparse-switch
        -0x7ed3d064 -> :sswitch_269
        -0x712d6eae -> :sswitch_25e
        -0x5121a28b -> :sswitch_253
        0x9ad3066 -> :sswitch_248
        0x4e15c477 -> :sswitch_23f
    .end sparse-switch

    :pswitch_data_360
    .packed-switch 0x0
        :pswitch_2b9
        :pswitch_2ae
        :pswitch_2a3
        :pswitch_298
        :pswitch_28d
    .end packed-switch
.end method

.method private static deserializePolicy(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Policy;
    .registers 10

    .line 677
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Policy;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Policy;-><init>()V

    .line 678
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-eqz v1, :cond_113

    .line 679
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->isValueElement(Lorg/xmlpull/v1/XmlPullParser;)Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_a8

    .line 681
    new-array v1, v5, [Ljava/lang/String;

    .line 682
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 683
    aget-object v1, v1, v4

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_114

    :goto_27
    move v2, v3

    goto :goto_68

    :sswitch_29
    const-string v2, "MinRoamingUplinkBandwidth"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    goto :goto_27

    :cond_32
    const/4 v2, 0x5

    goto :goto_68

    :sswitch_34
    const-string v2, "MinRoamingDownlinkBandwidth"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3d

    goto :goto_27

    :cond_3d
    const/4 v2, 0x4

    goto :goto_68

    :sswitch_3f
    const-string v2, "ExcludedSSIDList"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_48

    goto :goto_27

    :cond_48
    const/4 v2, 0x3

    goto :goto_68

    :sswitch_4a
    const-string v4, "MinHomeUplinkBandwidth"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    goto :goto_27

    :sswitch_53
    const-string v2, "MinHomeDownlinkBandwidth"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c

    goto :goto_27

    :cond_5c
    move v2, v5

    goto :goto_68

    :sswitch_5e
    const-string v2, "MaximumBSSLoadValue"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    goto :goto_27

    :cond_67
    move v2, v4

    :cond_68
    :goto_68
    packed-switch v2, :pswitch_data_12e

    goto :goto_5

    .line 694
    :pswitch_6c
    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/pps/Policy;->setMinRoamingUplinkBandwidth(J)V

    goto :goto_5

    .line 691
    :pswitch_76
    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/pps/Policy;->setMinRoamingDownlinkBandwidth(J)V

    goto :goto_5

    .line 697
    :pswitch_80
    check-cast v6, [Ljava/lang/String;

    invoke-virtual {v0, v6}, Landroid/net/wifi/hotspot2/pps/Policy;->setExcludedSsidList([Ljava/lang/String;)V

    goto/16 :goto_5

    .line 688
    :pswitch_87
    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/pps/Policy;->setMinHomeUplinkBandwidth(J)V

    goto/16 :goto_5

    .line 685
    :pswitch_92
    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/pps/Policy;->setMinHomeDownlinkBandwidth(J)V

    goto/16 :goto_5

    .line 700
    :pswitch_9d
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Policy;->setMaximumBssLoadValue(I)V

    goto/16 :goto_5

    .line 705
    :cond_a8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_13e

    :goto_b6
    move v2, v3

    goto :goto_d6

    :sswitch_b8
    const-string v4, "RequiredProtoPortMap"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d6

    goto :goto_b6

    :sswitch_c1
    const-string v2, "PolicyUpdate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ca

    goto :goto_b6

    :cond_ca
    move v2, v5

    goto :goto_d6

    :sswitch_cc
    const-string v2, "RoamingPartnerList"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d5

    goto :goto_b6

    :cond_d5
    move v2, v4

    :cond_d6
    :goto_d6
    packed-switch v2, :pswitch_data_14c

    .line 718
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown section under Policy: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 719
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 718
    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    :pswitch_f2
    add-int/lit8 v1, p1, 0x1

    .line 708
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeProtoPortMap(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Map;

    move-result-object v1

    .line 707
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Policy;->setRequiredProtoPortMap(Ljava/util/Map;)V

    goto/16 :goto_5

    :pswitch_fd
    add-int/lit8 v1, p1, 0x1

    .line 711
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeUpdateParameter(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Policy;->setPolicyUpdate(Landroid/net/wifi/hotspot2/pps/UpdateParameter;)V

    goto/16 :goto_5

    :pswitch_108
    add-int/lit8 v1, p1, 0x1

    .line 715
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializePreferredRoamingPartnerList(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object v1

    .line 714
    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Policy;->setPreferredRoamingPartnerList(Ljava/util/List;)V

    goto/16 :goto_5

    :cond_113
    return-object v0

    :sswitch_data_114
    .sparse-switch
        -0x9f251d7 -> :sswitch_5e
        0xd9b9644 -> :sswitch_53
        0x17d090ab -> :sswitch_4a
        0x318ca2a3 -> :sswitch_3f
        0x696751ae -> :sswitch_34
        0x73481e95 -> :sswitch_29
    .end sparse-switch

    :pswitch_data_12e
    .packed-switch 0x0
        :pswitch_9d
        :pswitch_92
        :pswitch_87
        :pswitch_80
        :pswitch_76
        :pswitch_6c
    .end packed-switch

    :sswitch_data_13e
    .sparse-switch
        -0x7eaff433 -> :sswitch_cc
        -0x65fa0f45 -> :sswitch_c1
        -0x1100308e -> :sswitch_b8
    .end sparse-switch

    :pswitch_data_14c
    .packed-switch 0x0
        :pswitch_108
        :pswitch_fd
        :pswitch_f2
    .end packed-switch
.end method

.method private static deserializePreferredRoamingPartnerList(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;
    .registers 4

    .line 855
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 856
    :goto_5
    const-string v1, "RoamingPartner"

    invoke-static {p0, v1, p1}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_17

    add-int/lit8 v1, p1, 0x1

    .line 858
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializeRoamingPartner(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_17
    return-object v0
.end method

.method private static deserializeProtoPortMap(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Map;
    .registers 5

    .line 965
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 966
    :goto_5
    const-string v1, "ProtoPort"

    invoke-static {p0, v1, p1}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 968
    const-string v1, "Proto"

    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readNextValueWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 969
    const-string v2, "Ports"

    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->readNextValueWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 970
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_24
    return-object v0
.end method

.method private static deserializeRoamingPartner(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;
    .registers 10

    .line 875
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;-><init>()V

    .line 876
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_8e

    const/4 v1, 0x1

    .line 877
    new-array v2, v1, [Ljava/lang/String;

    .line 878
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 879
    aget-object v5, v2, v4

    if-eqz v5, :cond_87

    .line 882
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_90

    :goto_22
    move v1, v7

    goto :goto_4d

    :sswitch_24
    const-string v1, "FQDN"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_22

    :cond_2d
    const/4 v1, 0x3

    goto :goto_4d

    :sswitch_2f
    const-string v1, "Countries"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    goto :goto_22

    :cond_38
    const/4 v1, 0x2

    goto :goto_4d

    :sswitch_3a
    const-string v6, "Priority"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4d

    goto :goto_22

    :sswitch_43
    const-string v1, "FQDNExactMatch"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4c

    goto :goto_22

    :cond_4c
    move v1, v4

    :cond_4d
    :goto_4d
    packed-switch v1, :pswitch_data_a2

    .line 896
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unknown value under RoamingPartner: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 884
    :pswitch_66
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->setFqdn(Ljava/lang/String;)V

    goto :goto_5

    .line 893
    :pswitch_6c
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->setCountries(Ljava/lang/String;)V

    goto :goto_5

    .line 890
    :pswitch_72
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->setPriority(I)V

    goto :goto_5

    .line 887
    :pswitch_7c
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->setFqdnExactMatch(Z)V

    goto/16 :goto_5

    .line 880
    :cond_87
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_8e
    return-object v0

    nop

    :sswitch_data_90
    .sparse-switch
        -0x696fe985 -> :sswitch_43
        -0x419d223c -> :sswitch_3a
        -0x37ee456c -> :sswitch_2f
        0x210a95 -> :sswitch_24
    .end sparse-switch

    :pswitch_data_a2
    .packed-switch 0x0
        :pswitch_7c
        :pswitch_72
        :pswitch_6c
        :pswitch_66
    .end packed-switch
.end method

.method private static deserializeSimCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;
    .registers 8

    .line 821
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;-><init>()V

    .line 822
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_57

    const/4 v1, 0x1

    .line 823
    new-array v1, v1, [Ljava/lang/String;

    .line 824
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 825
    aget-object v4, v1, v3

    if-eqz v4, :cond_50

    .line 828
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    const-string v5, "EAPType"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_46

    const-string v5, "IMSI"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_40

    .line 836
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unknown value under CertCredential: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 830
    :cond_40
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->setImsi(Ljava/lang/String;)V

    goto :goto_5

    .line 833
    :cond_46
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->setEapType(I)V

    goto :goto_5

    .line 826
    :cond_50
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_57
    return-object v0
.end method

.method private static deserializeUpdateParameter(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/UpdateParameter;
    .registers 10

    .line 914
    new-instance v0, Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;-><init>()V

    .line 915
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_d6

    const/4 v1, 0x1

    .line 916
    new-array v2, v1, [Ljava/lang/String;

    .line 917
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 918
    aget-object v5, v2, v4

    if-eqz v5, :cond_cf

    .line 921
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_d8

    :goto_22
    move v1, v7

    goto :goto_79

    :sswitch_24
    const-string v1, "ServerURI"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_22

    :cond_2d
    const/4 v1, 0x7

    goto :goto_79

    :sswitch_2f
    const-string v1, "TrustRootCertURL"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    goto :goto_22

    :cond_38
    const/4 v1, 0x6

    goto :goto_79

    :sswitch_3a
    const-string v1, "Password"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    goto :goto_22

    :cond_43
    const/4 v1, 0x5

    goto :goto_79

    :sswitch_45
    const-string v1, "UpdateInterval"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    goto :goto_22

    :cond_4e
    const/4 v1, 0x4

    goto :goto_79

    :sswitch_50
    const-string v1, "Restriction"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    goto :goto_22

    :cond_59
    const/4 v1, 0x3

    goto :goto_79

    :sswitch_5b
    const-string v1, "Username"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    goto :goto_22

    :cond_64
    const/4 v1, 0x2

    goto :goto_79

    :sswitch_66
    const-string v6, "TrustRootCertSHA256Fingerprint"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_79

    goto :goto_22

    :sswitch_6f
    const-string v1, "UpdateMethod"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_78

    goto :goto_22

    :cond_78
    move v1, v4

    :cond_79
    :goto_79
    packed-switch v1, :pswitch_data_fa

    .line 947
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unknown value under UpdateParameter: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 932
    :pswitch_93
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setServerUri(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 941
    :pswitch_9a
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setTrustRootCertUrl(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 938
    :pswitch_a1
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setBase64EncodedPassword(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 923
    :pswitch_a8
    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setUpdateIntervalInMinutes(J)V

    goto/16 :goto_5

    .line 929
    :pswitch_b3
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setRestriction(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 935
    :pswitch_ba
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setUsername(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 944
    :pswitch_c1
    check-cast v3, [B

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setTrustRootCertSha256Fingerprint([B)V

    goto/16 :goto_5

    .line 926
    :pswitch_c8
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->setUpdateMethod(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 919
    :cond_cf
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_d6
    return-object v0

    nop

    :sswitch_data_d8
    .sparse-switch
        -0x394f30d6 -> :sswitch_6f
        -0x111b64a1 -> :sswitch_66
        -0xbfc130a -> :sswitch_5b
        0x65dbbac -> :sswitch_50
        0x1a2474ce -> :sswitch_45
        0x4c641ebb -> :sswitch_3a
        0x672f5811 -> :sswitch_2f
        0x6bad4f09 -> :sswitch_24
    .end sparse-switch

    :pswitch_data_fa
    .packed-switch 0x0
        :pswitch_c8
        :pswitch_c1
        :pswitch_ba
        :pswitch_b3
        :pswitch_a8
        :pswitch_a1
        :pswitch_9a
        :pswitch_93
    .end packed-switch
.end method

.method private static deserializeUserCredential(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;
    .registers 10

    .line 738
    new-instance v0, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    invoke-direct {v0}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;-><init>()V

    .line 739
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_cc

    const/4 v1, 0x1

    .line 740
    new-array v2, v1, [Ljava/lang/String;

    .line 741
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 742
    aget-object v5, v2, v4

    if-eqz v5, :cond_c5

    .line 745
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_ce

    :goto_22
    move v1, v7

    goto :goto_6e

    :sswitch_24
    const-string v1, "SoftTokenApp"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_22

    :cond_2d
    const/4 v1, 0x6

    goto :goto_6e

    :sswitch_2f
    const-string v1, "Password"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    goto :goto_22

    :cond_38
    const/4 v1, 0x5

    goto :goto_6e

    :sswitch_3a
    const-string v1, "MachineManaged"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    goto :goto_22

    :cond_43
    const/4 v1, 0x4

    goto :goto_6e

    :sswitch_45
    const-string v1, "NonEAPInnerMethod"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    goto :goto_22

    :cond_4e
    const/4 v1, 0x3

    goto :goto_6e

    :sswitch_50
    const-string v1, "AbleToShare"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    goto :goto_22

    :cond_59
    const/4 v1, 0x2

    goto :goto_6e

    :sswitch_5b
    const-string v6, "Username"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6e

    goto :goto_22

    :sswitch_64
    const-string v1, "EAPType"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6d

    goto :goto_22

    :cond_6d
    move v1, v4

    :cond_6e
    :goto_6e
    packed-switch v1, :pswitch_data_ec

    .line 768
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unknown value under UserCredential: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointXmlUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 756
    :pswitch_88
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setSoftTokenApp(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 750
    :pswitch_8f
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setPassword(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 753
    :pswitch_96
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setMachineManaged(Z)V

    goto/16 :goto_5

    .line 765
    :pswitch_a1
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setNonEapInnerMethod(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 759
    :pswitch_a8
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setAbleToShare(Z)V

    goto/16 :goto_5

    .line 747
    :pswitch_b3
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setUsername(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 762
    :pswitch_ba
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->setEapType(I)V

    goto/16 :goto_5

    .line 743
    :cond_c5
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_cc
    return-object v0

    nop

    :sswitch_data_ce
    .sparse-switch
        -0x4a77ab72 -> :sswitch_64
        -0xbfc130a -> :sswitch_5b
        -0x76408b6 -> :sswitch_50
        0xb8d46f0 -> :sswitch_45
        0x3e562178 -> :sswitch_3a
        0x4c641ebb -> :sswitch_2f
        0x5416bbd2 -> :sswitch_24
    .end sparse-switch

    :pswitch_data_ec
    .packed-switch 0x0
        :pswitch_ba
        :pswitch_b3
        :pswitch_a8
        :pswitch_a1
        :pswitch_96
        :pswitch_8f
        :pswitch_88
    .end packed-switch
.end method

.method private static isValueElement(Lorg/xmlpull/v1/XmlPullParser;)Z
    .registers 3

    const/4 v0, 0x0

    .line 1023
    const-string v1, "name"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private static serializeAaaServerTrustedNames(Lorg/xmlpull/v1/XmlSerializer;[Ljava/lang/String;)V
    .registers 7

    if-nez p1, :cond_3

    goto :goto_6

    .line 546
    :cond_3
    array-length v0, p1

    if-nez v0, :cond_7

    :goto_6
    return-void

    .line 548
    :cond_7
    const-string v0, "AAAServerTrustedNames"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 549
    array-length v1, p1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_1a

    aget-object v3, p1, v2

    .line 550
    const-string v4, "FQDN"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 552
    :cond_1a
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializeCertCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 428
    :cond_3
    const-string v0, "CertCredential"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 429
    const-string v1, "CertType"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;->getCertType()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 430
    const-string v1, "CertSHA256Fingerprint"

    .line 431
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;->getCertSha256Fingerprint()[B

    move-result-object p1

    .line 430
    invoke-static {p0, v1, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 432
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializeCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 340
    :cond_3
    const-string v0, "Credential"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 341
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getCreationTimeInMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "CreationTime"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 343
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getExpirationTimeInMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 342
    const-string v2, "ExpirationTime"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 344
    const-string v1, "Realm"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getRealm()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 346
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getCheckAaaServerCertStatus()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 345
    const-string v2, "CheckAAAServerCertStatus"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 348
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getMinimumTlsVersion()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 347
    const-string v2, "MinimumTlsVersion"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 349
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeUserCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;)V

    .line 350
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeCertCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;)V

    .line 351
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeSimCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V

    .line 352
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializeHomeSp(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/HomeSp;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 314
    :cond_3
    const-string v0, "HomeSP"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 315
    const-string v1, "FQDN"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 316
    const-string v1, "FriendlyName"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFriendlyName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 317
    const-string v1, "IconURL"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getIconUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 318
    const-string v1, "HomeNetworkIDs"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getHomeNetworkIds()Ljava/util/Map;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 319
    const-string v1, "MatchAllOIs"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getMatchAllOis()[J

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 320
    const-string v1, "MatchAnyOIs"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getMatchAnyOis()[J

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 321
    const-string v1, "OtherHomePartners"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getOtherHomePartners()[Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 322
    const-string v1, "RoamingConsortiumOIs"

    .line 323
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getRoamingConsortiumOis()[J

    move-result-object p1

    .line 322
    invoke-static {p0, v1, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 324
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method public static serializePasspointConfiguration(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/PasspointConfiguration;)V
    .registers 4

    .line 140
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUpdateIdentifier()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "UpdateIdentifier"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 141
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredentialPriority()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "CredentialPriority"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 142
    const-string v0, "TrustRootCertList"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getTrustRootCertList()Ljava/util/Map;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 144
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionCreationTimeInMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 143
    const-string v1, "SubscriptionCreationTime"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 146
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionExpirationTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 145
    const-string v1, "SubscriptionExpirationTime"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 147
    const-string v0, "SubscriptionType"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionType()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 149
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUsageLimitUsageTimePeriodInMinutes()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 148
    const-string v1, "UsageLimitTimePeriod"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 151
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUsageLimitStartTimeInMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 150
    const-string v1, "UsageLimitStartTime"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 153
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUsageLimitDataLimit()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 152
    const-string v1, "UsageLimitDataLimit"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 155
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUsageLimitTimeLimitInMinutes()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 154
    const-string v1, "UsageLimitTimeLimit"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 156
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeHomeSp(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/HomeSp;)V

    .line 157
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential;)V

    .line 158
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getPolicy()Landroid/net/wifi/hotspot2/pps/Policy;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializePolicy(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Policy;)V

    .line 159
    const-string v0, "SubscriptionUpdate"

    .line 160
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v1

    .line 159
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeUpdateParameter(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Landroid/net/wifi/hotspot2/pps/UpdateParameter;)V

    .line 161
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getServiceFriendlyNames()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_a7

    .line 162
    const-string v0, "FriendlyNameList"

    .line 163
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getServiceFriendlyNames()Ljava/util/Map;

    move-result-object v1

    .line 162
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 165
    :cond_a7
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCarrierId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "CarrierId"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 166
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "SubscriptionId"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 167
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isAutojoinEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "AutoJoinEnabled"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 169
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isMacRandomizationEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 168
    const-string v1, "IsMacRandomizationEnabled"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 170
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getMeteredOverride()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "MeteredOverride"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 171
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isCarrierMerged()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "IsCarrierMerged"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 172
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isOemPaid()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "IsOemPaid"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 173
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isOemPrivate()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "IsOemPrivate"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 174
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v0

    if-eqz v0, :cond_122

    .line 176
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 175
    const-string v1, "SubscriptionGroup"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 178
    :cond_122
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_131

    .line 179
    const-string v0, "DecoratedIdentityPrefix"

    .line 180
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getDecoratedIdentityPrefix()Ljava/lang/String;

    move-result-object v1

    .line 179
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 182
    :cond_131
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getAaaServerTrustedNames()[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeAaaServerTrustedNames(Lorg/xmlpull/v1/XmlSerializer;[Ljava/lang/String;)V

    return-void
.end method

.method private static serializePolicy(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Policy;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 368
    :cond_3
    const-string v0, "Policy"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 370
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getMinHomeDownlinkBandwidth()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 369
    const-string v2, "MinHomeDownlinkBandwidth"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 372
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getMinHomeUplinkBandwidth()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 371
    const-string v2, "MinHomeUplinkBandwidth"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 374
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getMinRoamingDownlinkBandwidth()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 373
    const-string v2, "MinRoamingDownlinkBandwidth"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 376
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getMinRoamingUplinkBandwidth()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 375
    const-string v2, "MinRoamingUplinkBandwidth"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 377
    const-string v1, "ExcludedSSIDList"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getExcludedSsidList()[Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 379
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getMaximumBssLoadValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 378
    const-string v2, "MaximumBSSLoadValue"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 380
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getRequiredProtoPortMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeProtoPortMap(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Map;)V

    .line 381
    const-string v1, "PolicyUpdate"

    .line 382
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getPolicyUpdate()Landroid/net/wifi/hotspot2/pps/UpdateParameter;

    move-result-object v2

    .line 381
    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializeUpdateParameter(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Landroid/net/wifi/hotspot2/pps/UpdateParameter;)V

    .line 383
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Policy;->getPreferredRoamingPartnerList()Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializePreferredRoamingPartnerList(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 384
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializePreferredRoamingPartnerList(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    .line 469
    :cond_3
    const-string v0, "RoamingPartnerList"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 470
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;

    .line 471
    const-string v2, "RoamingPartner"

    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 472
    const-string v3, "FQDN"

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->getFqdn()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v3, v4}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 473
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->getFqdnExactMatch()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "FQDNExactMatch"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 474
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->getPriority()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "Priority"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 475
    const-string v3, "Countries"

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Policy$RoamingPartner;->getCountries()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v3, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 476
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto :goto_c

    .line 478
    :cond_4d
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializeProtoPortMap(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Map;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    .line 524
    :cond_3
    const-string v0, "RequiredProtoPortMap"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 525
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 526
    const-string v2, "ProtoPort"

    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 527
    const-string v3, "Proto"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-static {p0, v3, v4}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 528
    const-string v3, "Ports"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v3, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 529
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto :goto_10

    .line 531
    :cond_37
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializeSimCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 449
    :cond_3
    const-string v0, "SimCredential"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 450
    const-string v1, "IMSI"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 451
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getEapType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "EAPType"

    invoke-static {p0, v1, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 452
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializeUpdateParameter(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Landroid/net/wifi/hotspot2/pps/UpdateParameter;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 496
    :cond_3
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 497
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getUpdateIntervalInMinutes()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "UpdateInterval"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 498
    const-string v0, "UpdateMethod"

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getUpdateMethod()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 499
    const-string v0, "Restriction"

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getRestriction()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 500
    const-string v0, "ServerURI"

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getServerUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 501
    const-string v0, "Username"

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getUsername()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 502
    const-string v0, "Password"

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getBase64EncodedPassword()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 503
    const-string v0, "TrustRootCertURL"

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 504
    const-string v0, "TrustRootCertSHA256Fingerprint"

    .line 505
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/UpdateParameter;->getTrustRootCertSha256Fingerprint()[B

    move-result-object p2

    .line 504
    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 506
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private static serializeUserCredential(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 401
    :cond_3
    const-string v0, "UserCredential"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 402
    const-string v1, "Username"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 403
    const-string v1, "Password"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getPassword()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 404
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getMachineManaged()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "MachineManaged"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 405
    const-string v1, "SoftTokenApp"

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getSoftTokenApp()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 406
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getAbleToShare()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "AbleToShare"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 407
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getEapType()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "EAPType"

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 408
    const-string v1, "NonEAPInnerMethod"

    .line 409
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->getNonEapInnerMethod()Ljava/lang/String;

    move-result-object p1

    .line 408
    invoke-static {p0, v1, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 410
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method
