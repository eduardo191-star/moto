.class public abstract Lcom/android/server/wifi/util/XmlUtil$WifiEnterpriseConfigXmlUtil;
.super Ljava/lang/Object;
.source "XmlUtil.java"


# direct methods
.method public static parseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/WifiEnterpriseConfig;
    .registers 15

    .line 1773
    new-instance v0, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v0}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>()V

    .line 1776
    :cond_5
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtilHelper;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-eqz v1, :cond_30b

    .line 1777
    const-string v1, "name"

    const/4 v2, 0x0

    invoke-interface {p0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Password"

    const-string v4, "password"

    const-string v5, "WifiXmlUtil"

    if-eqz v1, :cond_2c4

    const/4 v1, 0x1

    .line 1779
    new-array v6, v1, [Ljava/lang/String;

    .line 1780
    invoke-static {p0, v6}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x0

    .line 1781
    aget-object v9, v6, v8

    if-eqz v9, :cond_2be

    .line 1784
    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v10, -0x1

    sparse-switch v2, :sswitch_data_30c

    :goto_31
    move v1, v10

    goto/16 :goto_18e

    :sswitch_34
    const-string v1, "Engine"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3d

    goto :goto_31

    :cond_3d
    const/16 v1, 0x1a

    goto/16 :goto_18e

    :sswitch_41
    const-string v1, "CaPath"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    goto :goto_31

    :cond_4a
    const/16 v1, 0x19

    goto/16 :goto_18e

    :sswitch_4e
    const-string v1, "CaCert"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_57

    goto :goto_31

    :cond_57
    const/16 v1, 0x18

    goto/16 :goto_18e

    :sswitch_5b
    const-string v1, "WapiCertSuite"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    goto :goto_31

    :cond_64
    const/16 v1, 0x17

    goto/16 :goto_18e

    :sswitch_68
    const-string v1, "EngineId"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_71

    goto :goto_31

    :cond_71
    const/16 v1, 0x16

    goto/16 :goto_18e

    :sswitch_75
    const-string v1, "TofuDialogState"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7e

    goto :goto_31

    :cond_7e
    const/16 v1, 0x15

    goto/16 :goto_18e

    :sswitch_82
    const-string v1, "MinimumTlsVersion"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8b

    goto :goto_31

    :cond_8b
    const/16 v1, 0x14

    goto/16 :goto_18e

    :sswitch_8f
    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_96

    goto :goto_31

    :cond_96
    const/16 v1, 0x13

    goto/16 :goto_18e

    :sswitch_9a
    const-string v1, "PrivateKeyId"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a3

    goto :goto_31

    :cond_a3
    const/16 v1, 0x12

    goto/16 :goto_18e

    :sswitch_a7
    const-string v1, "KeyChainAlias"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b0

    goto :goto_31

    :cond_b0
    const/16 v1, 0x11

    goto/16 :goto_18e

    :sswitch_b4
    const-string v1, "Realm"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_be

    goto/16 :goto_31

    :cond_be
    const/16 v1, 0x10

    goto/16 :goto_18e

    :sswitch_c2
    const-string v1, "EapMethod"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_cc

    goto/16 :goto_31

    :cond_cc
    const/16 v1, 0xf

    goto/16 :goto_18e

    :sswitch_d0
    const-string v1, "PLMN"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_da

    goto/16 :goto_31

    :cond_da
    const/16 v1, 0xe

    goto/16 :goto_18e

    :sswitch_de
    const-string v1, "Ocsp"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e8

    goto/16 :goto_31

    :cond_e8
    const/16 v1, 0xd

    goto/16 :goto_18e

    :sswitch_ec
    const-string v1, "Identity"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f6

    goto/16 :goto_31

    :cond_f6
    const/16 v1, 0xc

    goto/16 :goto_18e

    :sswitch_fa
    const-string v1, "UserApproveNoCaCert"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_104

    goto/16 :goto_31

    :cond_104
    const/16 v1, 0xb

    goto/16 :goto_18e

    :sswitch_108
    const-string v1, "TrustOnFirstUse"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_112

    goto/16 :goto_31

    :cond_112
    const/16 v1, 0xa

    goto/16 :goto_18e

    :sswitch_116
    const-string v1, "Phase2Method"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_120

    goto/16 :goto_31

    :cond_120
    const/16 v1, 0x9

    goto/16 :goto_18e

    :sswitch_124
    const-string v1, "TofuConnectionState"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12e

    goto/16 :goto_31

    :cond_12e
    const/16 v1, 0x8

    goto :goto_18e

    :sswitch_131
    const-string v1, "AltSubjectMatch"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13b

    goto/16 :goto_31

    :cond_13b
    const/4 v1, 0x7

    goto :goto_18e

    :sswitch_13d
    const-string v1, "AppInstalledPrivateKey"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_147

    goto/16 :goto_31

    :cond_147
    const/4 v1, 0x6

    goto :goto_18e

    :sswitch_149
    const-string v1, "AppInstalledRootCaCert"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_153

    goto/16 :goto_31

    :cond_153
    const/4 v1, 0x5

    goto :goto_18e

    :sswitch_155
    const-string v1, "ClientCert"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15f

    goto/16 :goto_31

    :cond_15f
    const/4 v1, 0x4

    goto :goto_18e

    :sswitch_161
    const-string v1, "SubjectMatch"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16b

    goto/16 :goto_31

    :cond_16b
    const/4 v1, 0x3

    goto :goto_18e

    :sswitch_16d
    const-string v1, "DomSuffixMatch"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_177

    goto/16 :goto_31

    :cond_177
    const/4 v1, 0x2

    goto :goto_18e

    :sswitch_179
    const-string v2, "AnonIdentity"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18e

    goto/16 :goto_31

    :sswitch_183
    const-string v1, "DecoratedIdentityPrefix"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18d

    goto/16 :goto_31

    :cond_18d
    move v1, v8

    :cond_18e
    :goto_18e
    packed-switch v1, :pswitch_data_37a

    .line 1890
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring unknown value name found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v6, v8

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 1817
    :pswitch_1a6
    const-string v1, "engine"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1837
    :pswitch_1af
    const-string v1, "ca_path"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1809
    :pswitch_1b8
    const-string v1, "ca_cert"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1856
    :pswitch_1c1
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setWapiCertSuite(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1821
    :pswitch_1c8
    const-string v1, "engine_id"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1884
    :pswitch_1d1
    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setTofuDialogState(I)V

    goto/16 :goto_5

    .line 1881
    :pswitch_1dc
    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setMinimumTlsVersion(I)V

    goto/16 :goto_5

    .line 1794
    :pswitch_1e7
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v4, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_5

    .line 1797
    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 1801
    const-string v1, "password value not expected"

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 1825
    :pswitch_1ff
    const-string v1, "key_id"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1865
    :pswitch_208
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1866
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setClientKeyPairAlias(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1853
    :pswitch_215
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setRealm(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1844
    :pswitch_21c
    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    goto/16 :goto_5

    .line 1850
    :pswitch_227
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setPlmn(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1841
    :pswitch_22e
    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setOcsp(I)V

    goto/16 :goto_5

    .line 1786
    :pswitch_239
    const-string v1, "identity"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1878
    :pswitch_242
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setUserApproveNoCaCert(Z)V

    goto/16 :goto_5

    .line 1875
    :pswitch_24d
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->enableTrustOnFirstUse(Z)V

    goto/16 :goto_5

    .line 1847
    :pswitch_258
    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    goto/16 :goto_5

    .line 1887
    :pswitch_263
    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setTofuConnectionState(I)V

    goto/16 :goto_5

    .line 1829
    :pswitch_26e
    const-string v1, "altsubject_match"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1862
    :pswitch_277
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->initIsAppInstalledDeviceKeyAndCert(Z)V

    goto/16 :goto_5

    .line 1859
    :pswitch_282
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->initIsAppInstalledCaCert(Z)V

    goto/16 :goto_5

    .line 1805
    :pswitch_28d
    const-string v1, "client_cert"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1813
    :pswitch_296
    const-string v1, "subject_match"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1833
    :pswitch_29f
    const-string v1, "domain_suffix_match"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1790
    :pswitch_2a8
    const-string v1, "anonymous_identity"

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1870
    :pswitch_2b1
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1871
    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setDecoratedIdentityPrefix(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1782
    :cond_2be
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v2

    .line 1894
    :cond_2c4
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_305

    .line 1898
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2de

    .line 1916
    const-string v2, "Ignoring unknown tag name found: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    :cond_2de
    if-eqz p2, :cond_2ff

    if-eqz p3, :cond_2ff

    add-int/lit8 v1, p1, 0x1

    .line 1905
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object v1

    .line 1906
    invoke-virtual {p3, v1}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->decrypt(Lcom/android/server/wifi/util/EncryptedData;)[B

    move-result-object v1

    if-nez v1, :cond_2f5

    .line 1908
    const-string v1, "Decryption of password failed"

    invoke-static {v5, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 1910
    :cond_2f5
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v4, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 1901
    :cond_2ff
    const-string p0, "encrypted password section not expected"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v2

    .line 1896
    :cond_305
    const-string p0, "Unexpected null tag found"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v2

    :cond_30b
    return-object v0

    :sswitch_data_30c
    .sparse-switch
        -0x79681859 -> :sswitch_183
        -0x749da036 -> :sswitch_179
        -0x6951b18e -> :sswitch_16d
        -0x5131bbe7 -> :sswitch_161
        -0x47800f51 -> :sswitch_155
        -0x444bb983 -> :sswitch_149
        -0x413fb2cb -> :sswitch_13d
        -0x238bbfde -> :sswitch_131
        -0x1df55db7 -> :sswitch_124
        -0x1708f608 -> :sswitch_116
        -0x5c7dbf2 -> :sswitch_108
        -0x480803b -> :sswitch_fa
        -0x43d2b22 -> :sswitch_ec
        0x256b51 -> :sswitch_de
        0x25849d -> :sswitch_d0
        0xa89535 -> :sswitch_c2
        0x4b2ea6f -> :sswitch_b4
        0x42d35fae -> :sswitch_a7
        0x4454c437 -> :sswitch_9a
        0x4c641ebb -> :sswitch_8f
        0x56d265eb -> :sswitch_82
        0x5bb9011f -> :sswitch_75
        0x705cdf1d -> :sswitch_68
        0x72052c11 -> :sswitch_5b
        0x77cb97c2 -> :sswitch_4e
        0x77d171c3 -> :sswitch_41
        0x7bfce662 -> :sswitch_34
    .end sparse-switch

    :pswitch_data_37a
    .packed-switch 0x0
        :pswitch_2b1
        :pswitch_2a8
        :pswitch_29f
        :pswitch_296
        :pswitch_28d
        :pswitch_282
        :pswitch_277
        :pswitch_26e
        :pswitch_263
        :pswitch_258
        :pswitch_24d
        :pswitch_242
        :pswitch_239
        :pswitch_22e
        :pswitch_227
        :pswitch_21c
        :pswitch_215
        :pswitch_208
        :pswitch_1ff
        :pswitch_1e7
        :pswitch_1dc
        :pswitch_1d1
        :pswitch_1c8
        :pswitch_1c1
        :pswitch_1b8
        :pswitch_1af
        :pswitch_1a6
    .end packed-switch
.end method

.method private static writePasswordToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-eqz p2, :cond_16

    if-eqz p1, :cond_16

    .line 1679
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->encrypt([B)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object p2

    if-nez p2, :cond_17

    .line 1682
    const-string v0, "WifiXmlUtil"

    const-string v1, "Encryption of password failed"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_17

    :cond_16
    const/4 p2, 0x0

    .line 1686
    :cond_17
    :goto_17
    const-string v0, "Password"

    if-eqz p2, :cond_25

    .line 1687
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 1688
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/EncryptedData;)V

    .line 1689
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void

    .line 1691
    :cond_25
    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static writeToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiEnterpriseConfig;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    .line 1706
    const-string v0, "identity"

    .line 1707
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1706
    const-string v1, "Identity"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1708
    const-string v0, "anonymous_identity"

    .line 1709
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1708
    const-string v1, "AnonIdentity"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1710
    const-string v0, "password"

    .line 1711
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1710
    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil$WifiEnterpriseConfigXmlUtil;->writePasswordToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 1713
    const-string p2, "client_cert"

    .line 1714
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1713
    const-string v0, "ClientCert"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1715
    const-string p2, "ca_cert"

    .line 1716
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1715
    const-string v0, "CaCert"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1717
    const-string p2, "subject_match"

    .line 1718
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1717
    const-string v0, "SubjectMatch"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1719
    const-string p2, "engine"

    .line 1720
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1719
    const-string v0, "Engine"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1721
    const-string p2, "engine_id"

    .line 1722
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1721
    const-string v0, "EngineId"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1723
    const-string p2, "key_id"

    .line 1724
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1723
    const-string v0, "PrivateKeyId"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1725
    const-string p2, "altsubject_match"

    .line 1726
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1725
    const-string v0, "AltSubjectMatch"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1727
    const-string p2, "domain_suffix_match"

    .line 1728
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1727
    const-string v0, "DomSuffixMatch"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1729
    const-string p2, "ca_path"

    .line 1730
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1729
    const-string v0, "CaPath"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1731
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "EapMethod"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1732
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "Phase2Method"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1733
    const-string p2, "PLMN"

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPlmn()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1734
    const-string p2, "Realm"

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getRealm()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1735
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getOcsp()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "Ocsp"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1736
    const-string p2, "WapiCertSuite"

    .line 1737
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getWapiCertSuite()Ljava/lang/String;

    move-result-object v0

    .line 1736
    invoke-static {p0, p2, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1739
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isAppInstalledCaCert()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 1738
    const-string v0, "AppInstalledRootCaCert"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1741
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isAppInstalledDeviceKeyAndCert()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 1740
    const-string v0, "AppInstalledPrivateKey"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1742
    const-string p2, "KeyChainAlias"

    .line 1743
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientKeyPairAliasInternal()Ljava/lang/String;

    move-result-object v0

    .line 1742
    invoke-static {p0, p2, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1744
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p2

    if-eqz p2, :cond_f6

    .line 1745
    const-string p2, "DecoratedIdentityPrefix"

    .line 1746
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getDecoratedIdentityPrefix()Ljava/lang/String;

    move-result-object v0

    .line 1745
    invoke-static {p0, p2, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1749
    :cond_f6
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 1748
    const-string v0, "TrustOnFirstUse"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1751
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isUserApproveNoCaCert()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 1750
    const-string v0, "UserApproveNoCaCert"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1753
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getMinimumTlsVersion()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 1752
    const-string v0, "MinimumTlsVersion"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1755
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getTofuDialogState()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 1754
    const-string v0, "TofuDialogState"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1757
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getTofuConnectionState()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 1756
    const-string p2, "TofuConnectionState"

    invoke-static {p0, p2, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
