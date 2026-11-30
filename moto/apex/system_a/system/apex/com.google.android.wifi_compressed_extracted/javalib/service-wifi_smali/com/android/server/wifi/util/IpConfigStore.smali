.class public abstract Lcom/android/server/wifi/util/IpConfigStore;
.super Ljava/lang/Object;
.source "IpConfigStore.java"


# direct methods
.method protected static loge(Ljava/lang/String;)V
    .registers 3

    .line 258
    const-string v0, "IpConfigStore"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static parseProxyExclusionListString(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    if-nez p0, :cond_5

    .line 251
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 253
    :cond_5
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static readIpAndProxyConfigurations(Ljava/io/InputStream;)Landroid/util/SparseArray;
    .registers 5

    .line 71
    invoke-static {p0}, Lcom/android/server/wifi/util/IpConfigStore;->readIpConfigurations(Ljava/io/InputStream;)Landroid/util/ArrayMap;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 76
    :cond_8
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    const/4 v1, 0x0

    .line 77
    :goto_e
    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_2e

    .line 78
    invoke-virtual {p0, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 79
    invoke-virtual {p0, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/IpConfiguration;

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_2e
    return-object v0
.end method

.method public static readIpConfigurations(Ljava/io/InputStream;)Landroid/util/ArrayMap;
    .registers 19

    .line 88
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    const/4 v2, 0x0

    .line 91
    :try_start_6
    new-instance v3, Ljava/io/DataInputStream;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_d
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_d} :catch_2ac
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_d} :catch_2a9
    .catchall {:try_start_6 .. :try_end_d} :catchall_2a6

    .line 93
    :try_start_d
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v4
    :try_end_11
    .catch Ljava/io/EOFException; {:try_start_d .. :try_end_11} :catch_155
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_11} :catch_151
    .catchall {:try_start_d .. :try_end_11} :catchall_14d

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eq v4, v6, :cond_2e

    if-eq v4, v5, :cond_2e

    if-eq v4, v7, :cond_2e

    .line 95
    :try_start_1a
    const-string v0, "Bad version on IP configuration file, ignore read"

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_1f
    .catch Ljava/io/EOFException; {:try_start_1a .. :try_end_1f} :catch_2b
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1f} :catch_27
    .catchall {:try_start_1a .. :try_end_1f} :catchall_23

    .line 240
    :try_start_1f
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_22

    :catch_22
    return-object v2

    :catchall_23
    move-exception v0

    move-object v2, v3

    goto/16 :goto_2c9

    :catch_27
    move-exception v0

    move-object v2, v3

    goto/16 :goto_2ae

    :catch_2b
    move-object v2, v3

    goto/16 :goto_2cf

    .line 102
    :cond_2e
    :goto_2e
    :try_start_2e
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->DHCP:Landroid/net/IpConfiguration$IpAssignment;

    .line 103
    sget-object v8, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    .line 104
    new-instance v9, Landroid/net/StaticIpConfiguration$Builder;

    invoke-direct {v9}, Landroid/net/StaticIpConfiguration$Builder;-><init>()V

    .line 105
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const/4 v11, -0x1

    move-object v13, v2

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move v12, v11

    move-object v11, v8

    move-object v8, v0

    .line 113
    :goto_45
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0
    :try_end_49
    .catch Ljava/io/EOFException; {:try_start_2e .. :try_end_49} :catch_155
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_49} :catch_151
    .catchall {:try_start_2e .. :try_end_49} :catchall_14d

    .line 115
    :try_start_49
    const-string v5, "id"

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_4f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_49 .. :try_end_4f} :catch_62
    .catch Ljava/io/EOFException; {:try_start_49 .. :try_end_4f} :catch_155
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4f} :catch_151
    .catchall {:try_start_49 .. :try_end_4f} :catchall_14d

    if-eqz v5, :cond_6e

    if-ge v4, v6, :cond_69

    .line 117
    :try_start_53
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 118
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_5b
    move-object v13, v0

    :goto_5c
    move-object/from16 v17, v3

    move v5, v6

    :goto_5f
    const/4 v6, 0x2

    goto/16 :goto_288

    :catch_62
    move-exception v0

    move-object/from16 v17, v3

    move v5, v6

    :goto_66
    const/4 v6, 0x2

    goto/16 :goto_291

    .line 120
    :cond_69
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0
    :try_end_6d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_53 .. :try_end_6d} :catch_62
    .catch Ljava/io/EOFException; {:try_start_53 .. :try_end_6d} :catch_2b
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_6d} :catch_27
    .catchall {:try_start_53 .. :try_end_6d} :catchall_23

    goto :goto_5b

    .line 122
    :cond_6e
    :try_start_6e
    const-string v5, "ipAssignment"

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_74
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6e .. :try_end_74} :catch_62
    .catch Ljava/io/EOFException; {:try_start_6e .. :try_end_74} :catch_155
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_74} :catch_151
    .catchall {:try_start_6e .. :try_end_74} :catchall_14d

    if-eqz v5, :cond_80

    .line 123
    :try_start_76
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/IpConfiguration$IpAssignment;->valueOf(Ljava/lang/String;)Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0
    :try_end_7e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_76 .. :try_end_7e} :catch_62
    .catch Ljava/io/EOFException; {:try_start_76 .. :try_end_7e} :catch_2b
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_7e} :catch_27
    .catchall {:try_start_76 .. :try_end_7e} :catchall_23

    move-object v8, v0

    goto :goto_5c

    .line 124
    :cond_80
    :try_start_80
    const-string v5, "linkAddress"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_86
    .catch Ljava/lang/IllegalArgumentException; {:try_start_80 .. :try_end_86} :catch_62
    .catch Ljava/io/EOFException; {:try_start_80 .. :try_end_86} :catch_155
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_86} :catch_151
    .catchall {:try_start_80 .. :try_end_86} :catchall_14d

    if-eqz v5, :cond_ae

    .line 125
    :try_start_88
    new-instance v0, Landroid/net/LinkAddress;

    .line 126
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    invoke-direct {v0, v5, v6}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 127
    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    instance-of v5, v5, Ljava/net/Inet4Address;

    if-eqz v5, :cond_aa

    .line 128
    invoke-virtual {v9, v0}, Landroid/net/StaticIpConfiguration$Builder;->setIpAddress(Landroid/net/LinkAddress;)Landroid/net/StaticIpConfiguration$Builder;
    :try_end_a4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_88 .. :try_end_a4} :catch_a5
    .catch Ljava/io/EOFException; {:try_start_88 .. :try_end_a4} :catch_2b
    .catch Ljava/io/IOException; {:try_start_88 .. :try_end_a4} :catch_27
    .catchall {:try_start_88 .. :try_end_a4} :catchall_23

    goto :goto_aa

    :catch_a5
    move-exception v0

    move-object/from16 v17, v3

    const/4 v5, 0x3

    goto :goto_66

    :cond_aa
    :goto_aa
    move-object/from16 v17, v3

    const/4 v5, 0x3

    goto :goto_5f

    .line 130
    :cond_ae
    :try_start_ae
    const-string v5, "gateway"

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_b4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ae .. :try_end_b4} :catch_a5
    .catch Ljava/io/EOFException; {:try_start_ae .. :try_end_b4} :catch_155
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b4} :catch_151
    .catchall {:try_start_ae .. :try_end_b4} :catchall_14d

    if-eqz v5, :cond_162

    if-ne v4, v7, :cond_c8

    .line 135
    :try_start_b8
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 136
    invoke-virtual {v9, v0}, Landroid/net/StaticIpConfiguration$Builder;->setGateway(Ljava/net/InetAddress;)Landroid/net/StaticIpConfiguration$Builder;
    :try_end_c3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b8 .. :try_end_c3} :catch_a5
    .catch Ljava/io/EOFException; {:try_start_b8 .. :try_end_c3} :catch_2b
    .catch Ljava/io/IOException; {:try_start_b8 .. :try_end_c3} :catch_27
    .catchall {:try_start_b8 .. :try_end_c3} :catchall_23

    move-object/from16 v17, v3

    move-object v3, v2

    goto/16 :goto_18a

    .line 138
    :cond_c8
    :try_start_c8
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v0
    :try_end_cc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c8 .. :try_end_cc} :catch_15d
    .catch Ljava/io/EOFException; {:try_start_c8 .. :try_end_cc} :catch_155
    .catch Ljava/io/IOException; {:try_start_c8 .. :try_end_cc} :catch_151
    .catchall {:try_start_c8 .. :try_end_cc} :catchall_14d

    if-ne v0, v7, :cond_e0

    .line 139
    :try_start_ce
    new-instance v0, Landroid/net/LinkAddress;

    .line 140
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    .line 141
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    invoke-direct {v0, v5, v6}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V
    :try_end_df
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ce .. :try_end_df} :catch_a5
    .catch Ljava/io/EOFException; {:try_start_ce .. :try_end_df} :catch_2b
    .catch Ljava/io/IOException; {:try_start_ce .. :try_end_df} :catch_27
    .catchall {:try_start_ce .. :try_end_df} :catchall_23

    goto :goto_e1

    :cond_e0
    move-object v0, v2

    .line 143
    :goto_e1
    :try_start_e1
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v5
    :try_end_e5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e1 .. :try_end_e5} :catch_15d
    .catch Ljava/io/EOFException; {:try_start_e1 .. :try_end_e5} :catch_155
    .catch Ljava/io/IOException; {:try_start_e1 .. :try_end_e5} :catch_151
    .catchall {:try_start_e1 .. :try_end_e5} :catchall_14d

    if-ne v5, v7, :cond_f0

    .line 144
    :try_start_e7
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5
    :try_end_ef
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e7 .. :try_end_ef} :catch_a5
    .catch Ljava/io/EOFException; {:try_start_e7 .. :try_end_ef} :catch_2b
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_ef} :catch_27
    .catchall {:try_start_e7 .. :try_end_ef} :catchall_23

    goto :goto_f1

    :cond_f0
    move-object v5, v2

    .line 146
    :goto_f1
    :try_start_f1
    new-instance v6, Landroid/net/RouteInfo;
    :try_end_f3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f1 .. :try_end_f3} :catch_15d
    .catch Ljava/io/EOFException; {:try_start_f1 .. :try_end_f3} :catch_155
    .catch Ljava/io/IOException; {:try_start_f1 .. :try_end_f3} :catch_151
    .catchall {:try_start_f1 .. :try_end_f3} :catchall_14d

    if-nez v0, :cond_f9

    move-object/from16 v17, v3

    move-object v3, v2

    goto :goto_10a

    .line 147
    :cond_f9
    :try_start_f9
    new-instance v2, Landroid/net/IpPrefix;

    .line 148
    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v7

    invoke-virtual {v0}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v0

    invoke-direct {v2, v7, v0}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V
    :try_end_106
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f9 .. :try_end_106} :catch_158
    .catch Ljava/io/EOFException; {:try_start_f9 .. :try_end_106} :catch_155
    .catch Ljava/io/IOException; {:try_start_f9 .. :try_end_106} :catch_151
    .catchall {:try_start_f9 .. :try_end_106} :catchall_14d

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v7, 0x1

    :goto_10a
    :try_start_10a
    invoke-direct {v6, v2, v5, v3, v7}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;I)V

    .line 150
    invoke-virtual {v6}, Landroid/net/RouteInfo;->isDefaultRoute()Z

    move-result v0

    if-eqz v0, :cond_138

    .line 151
    invoke-virtual {v6}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_138

    .line 153
    invoke-virtual {v9, v5}, Landroid/net/StaticIpConfiguration$Builder;->setGateway(Ljava/net/InetAddress;)Landroid/net/StaticIpConfiguration$Builder;

    goto/16 :goto_18a

    :catchall_124
    move-exception v0

    :goto_125
    move-object/from16 v2, v17

    goto/16 :goto_2c9

    :catch_129
    move-exception v0

    :goto_12a
    move-object/from16 v2, v17

    goto/16 :goto_2ae

    :catch_12e
    :goto_12e
    move-object/from16 v2, v17

    goto/16 :goto_2cf

    :catch_132
    move-exception v0

    :goto_133
    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    goto/16 :goto_291

    .line 155
    :cond_138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non-IPv4 default or duplicate route: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V

    goto :goto_18a

    :catchall_14d
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_125

    :catch_151
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_12a

    :catch_155
    move-object/from16 v17, v3

    goto :goto_12e

    :catch_158
    move-exception v0

    move-object/from16 v17, v3

    const/4 v3, 0x0

    goto :goto_133

    :catch_15d
    move-exception v0

    move-object/from16 v17, v3

    move-object v3, v2

    goto :goto_133

    :cond_162
    move-object/from16 v17, v3

    move-object v3, v2

    .line 158
    const-string v2, "dns"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_179

    .line 159
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18a

    .line 160
    :cond_179
    const-string v2, "proxySettings"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18f

    .line 161
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/IpConfiguration$ProxySettings;->valueOf(Ljava/lang/String;)Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v0

    move-object v11, v0

    :goto_18a
    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    goto/16 :goto_288

    .line 162
    :cond_18f
    const-string v2, "proxyHost"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19d

    .line 163
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    move-object v14, v0

    goto :goto_18a

    .line 164
    :cond_19d
    const-string v2, "proxyPort"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1ab

    .line 165
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    move v12, v0

    goto :goto_18a

    .line 166
    :cond_1ab
    const-string v2, "proxyPac"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1ba

    .line 167
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_18a

    .line 168
    :cond_1ba
    const-string v2, "exclusionList"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c8

    .line 169
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    goto :goto_18a

    .line 170
    :cond_1c8
    const-string v2, "eos"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_1ce
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10a .. :try_end_1ce} :catch_132
    .catch Ljava/io/EOFException; {:try_start_10a .. :try_end_1ce} :catch_12e
    .catch Ljava/io/IOException; {:try_start_10a .. :try_end_1ce} :catch_129
    .catchall {:try_start_10a .. :try_end_1ce} :catchall_124

    if-eqz v2, :cond_26c

    .line 180
    :try_start_1d0
    invoke-virtual {v9, v10}, Landroid/net/StaticIpConfiguration$Builder;->setDnsServers(Ljava/lang/Iterable;)Landroid/net/StaticIpConfiguration$Builder;

    .line 181
    invoke-virtual {v9}, Landroid/net/StaticIpConfiguration$Builder;->build()Landroid/net/StaticIpConfiguration;

    move-result-object v0

    if-eqz v13, :cond_261

    .line 183
    new-instance v2, Landroid/net/IpConfiguration;

    invoke-direct {v2}, Landroid/net/IpConfiguration;-><init>()V

    .line 184
    invoke-virtual {v1, v13, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    sget-object v5, Lcom/android/server/wifi/util/IpConfigStore$1;->$SwitchMap$android$net$IpConfiguration$IpAssignment:[I

    invoke-virtual {v8}, Landroid/net/IpConfiguration$IpAssignment;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v7, 0x1

    if-eq v5, v7, :cond_20c

    const/4 v6, 0x2

    if-eq v5, v6, :cond_208

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1fd

    .line 199
    const-string v0, "Ignore invalid ip assignment while reading."

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 200
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->UNASSIGNED:Landroid/net/IpConfiguration$IpAssignment;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    goto :goto_212

    .line 195
    :cond_1fd
    const-string v0, "BUG: Found UNASSIGNED IP on file, use DHCP"

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 196
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->DHCP:Landroid/net/IpConfiguration$IpAssignment;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    goto :goto_212

    .line 192
    :cond_208
    invoke-virtual {v2, v8}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    goto :goto_212

    .line 188
    :cond_20c
    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setStaticIpConfiguration(Landroid/net/StaticIpConfiguration;)V

    .line 189
    invoke-virtual {v2, v8}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 204
    :goto_212
    sget-object v0, Lcom/android/server/wifi/util/IpConfigStore$1;->$SwitchMap$android$net$IpConfiguration$ProxySettings:[I

    invoke-virtual {v11}, Landroid/net/IpConfiguration$ProxySettings;->ordinal()I

    move-result v5

    aget v0, v0, v5

    const/4 v7, 0x1

    if-eq v0, v7, :cond_250

    const/4 v6, 0x2

    if-eq v0, v6, :cond_240

    const/4 v5, 0x3

    if-eq v0, v5, :cond_23c

    const/4 v8, 0x4

    if-eq v0, v8, :cond_231

    .line 226
    const-string v0, "Ignore invalid proxy settings while reading"

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 227
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->UNASSIGNED:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    goto :goto_264

    .line 222
    :cond_231
    const-string v0, "BUG: Found UNASSIGNED proxy on file, use NONE"

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 223
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    goto :goto_264

    .line 219
    :cond_23c
    invoke-virtual {v2, v11}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    goto :goto_264

    :cond_240
    const/4 v5, 0x3

    .line 214
    invoke-static/range {v16 .. v16}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Landroid/net/ProxyInfo;->buildPacProxy(Landroid/net/Uri;)Landroid/net/ProxyInfo;

    move-result-object v0

    .line 215
    invoke-virtual {v2, v11}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 216
    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    goto :goto_264

    :cond_250
    const/4 v5, 0x3

    const/4 v6, 0x2

    .line 208
    invoke-static {v15}, Lcom/android/server/wifi/util/IpConfigStore;->parseProxyExclusionListString(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 206
    invoke-static {v14, v12, v0}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v0

    .line 209
    invoke-virtual {v2, v11}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 210
    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V
    :try_end_260
    .catch Ljava/io/EOFException; {:try_start_1d0 .. :try_end_260} :catch_12e
    .catch Ljava/io/IOException; {:try_start_1d0 .. :try_end_260} :catch_129
    .catchall {:try_start_1d0 .. :try_end_260} :catchall_124

    goto :goto_264

    :cond_261
    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    :goto_264
    move v2, v6

    move v6, v5

    move v5, v2

    move-object v2, v3

    move-object/from16 v3, v17

    goto/16 :goto_2e

    :cond_26c
    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    .line 173
    :try_start_26f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignore unknown key "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "while reading"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_288
    .catch Ljava/lang/IllegalArgumentException; {:try_start_26f .. :try_end_288} :catch_290
    .catch Ljava/io/EOFException; {:try_start_26f .. :try_end_288} :catch_12e
    .catch Ljava/io/IOException; {:try_start_26f .. :try_end_288} :catch_129
    .catchall {:try_start_26f .. :try_end_288} :catchall_124

    :goto_288
    move v2, v6

    move v6, v5

    move v5, v2

    move-object/from16 v3, v17

    const/4 v2, 0x0

    goto/16 :goto_45

    :catch_290
    move-exception v0

    .line 176
    :goto_291
    :try_start_291
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignore invalid address while reading"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_2a5
    .catch Ljava/io/EOFException; {:try_start_291 .. :try_end_2a5} :catch_12e
    .catch Ljava/io/IOException; {:try_start_291 .. :try_end_2a5} :catch_129
    .catchall {:try_start_291 .. :try_end_2a5} :catchall_124

    goto :goto_288

    :catchall_2a6
    move-exception v0

    const/4 v2, 0x0

    goto :goto_2c9

    :catch_2a9
    move-exception v0

    const/4 v2, 0x0

    goto :goto_2ae

    :catch_2ac
    const/4 v2, 0x0

    goto :goto_2cf

    .line 236
    :goto_2ae
    :try_start_2ae
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error parsing configuration: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/util/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_2c2
    .catchall {:try_start_2ae .. :try_end_2c2} :catchall_2c8

    if-eqz v2, :cond_2d2

    .line 240
    :goto_2c4
    :try_start_2c4
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2c7
    .catch Ljava/lang/Exception; {:try_start_2c4 .. :try_end_2c7} :catch_2d2

    goto :goto_2d2

    :catchall_2c8
    move-exception v0

    :goto_2c9
    if-eqz v2, :cond_2ce

    :try_start_2cb
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2ce
    .catch Ljava/lang/Exception; {:try_start_2cb .. :try_end_2ce} :catch_2ce

    .line 243
    :catch_2ce
    :cond_2ce
    throw v0

    :goto_2cf
    if-eqz v2, :cond_2d2

    goto :goto_2c4

    :catch_2d2
    :cond_2d2
    :goto_2d2
    return-object v1
.end method
