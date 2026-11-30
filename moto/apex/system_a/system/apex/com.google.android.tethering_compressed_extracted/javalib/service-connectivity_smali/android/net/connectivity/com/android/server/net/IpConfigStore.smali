.class public Landroid/net/connectivity/com/android/server/net/IpConfigStore;
.super Ljava/lang/Object;
.source "IpConfigStore.java"


# instance fields
.field protected final mWriter:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;


# direct methods
.method public static synthetic $r8$lambda$jSEsHsQQLIBA2R_jwflWxD910tc(Landroid/util/ArrayMap;Ljava/io/DataOutputStream;)V
    .registers 5

    const/4 v0, 0x3

    .line 207
    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    const/4 v0, 0x0

    .line 208
    :goto_5
    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 209
    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/IpConfiguration;

    invoke-static {p1, v1, v2}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->writeConfig(Ljava/io/DataOutputStream;Ljava/lang/String;Landroid/net/IpConfiguration;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1d
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 76
    new-instance v0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;-><init>()V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;-><init>(Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;)V
    .registers 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->mWriter:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;

    return-void
.end method

.method protected static loge(Ljava/lang/String;)V
    .registers 2

    .line 443
    const-string v0, "IpConfigStore"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static readIpConfigurations(Ljava/io/InputStream;)Landroid/util/ArrayMap;
    .registers 19

    .line 266
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    const/4 v2, 0x0

    .line 269
    :try_start_6
    new-instance v3, Ljava/io/DataInputStream;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_d
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_d} :catch_288
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_d} :catch_285
    .catchall {:try_start_6 .. :try_end_d} :catchall_282

    .line 271
    :try_start_d
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eq v4, v6, :cond_2e

    if-eq v4, v5, :cond_2e

    if-eq v4, v7, :cond_2e

    .line 273
    const-string v0, "Bad version on IP configuration file, ignore read"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_1f
    .catch Ljava/io/EOFException; {:try_start_d .. :try_end_1f} :catch_2b
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_1f} :catch_27
    .catchall {:try_start_d .. :try_end_1f} :catchall_23

    .line 434
    :try_start_1f
    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_22

    :catch_22
    return-object v2

    :catchall_23
    move-exception v0

    move-object v2, v3

    goto/16 :goto_2a5

    :catch_27
    move-exception v0

    move-object v2, v3

    goto/16 :goto_28a

    :catch_2b
    move-object v2, v3

    goto/16 :goto_2ab

    .line 280
    :cond_2e
    :goto_2e
    :try_start_2e
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->DHCP:Landroid/net/IpConfiguration$IpAssignment;

    .line 281
    sget-object v8, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    .line 282
    new-instance v9, Landroid/net/StaticIpConfiguration;

    invoke-direct {v9}, Landroid/net/StaticIpConfiguration;-><init>()V

    .line 290
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, -0x1

    move-object v12, v2

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move-object/from16 v17, v16

    move v11, v10

    move-object v10, v8

    move-object v8, v0

    .line 293
    :goto_48
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0
    :try_end_4c
    .catch Ljava/io/EOFException; {:try_start_2e .. :try_end_4c} :catch_2b
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_4c} :catch_27
    .catchall {:try_start_2e .. :try_end_4c} :catchall_23

    .line 295
    :try_start_4c
    const-string v2, "id"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_69

    if-ge v4, v6, :cond_64

    .line 297
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 298
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_5e
    move-object v14, v0

    goto/16 :goto_269

    :catch_61
    move-exception v0

    goto/16 :goto_26d

    .line 300
    :cond_64
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    goto :goto_5e

    .line 302
    :cond_69
    const-string v2, "ipAssignment"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7c

    .line 303
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/IpConfiguration$IpAssignment;->valueOf(Ljava/lang/String;)Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    move-object v8, v0

    goto/16 :goto_269

    .line 304
    :cond_7c
    const-string v2, "linkAddress"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_82
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4c .. :try_end_82} :catch_61
    .catch Ljava/io/EOFException; {:try_start_4c .. :try_end_82} :catch_2b
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_82} :catch_27
    .catchall {:try_start_4c .. :try_end_82} :catchall_23

    if-eqz v2, :cond_bc

    .line 305
    :try_start_84
    new-instance v0, Landroid/net/LinkAddress;

    .line 307
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    .line 308
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    invoke-direct {v0, v2, v6}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 309
    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    instance-of v2, v2, Ljava/net/Inet4Address;

    if-eqz v2, :cond_a1

    if-nez v13, :cond_a1

    move-object v13, v0

    goto :goto_b5

    .line 313
    :cond_a1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Non-IPv4 or duplicate address: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    :goto_b5
    const/4 v6, 0x3

    goto/16 :goto_269

    :catch_b8
    move-exception v0

    const/4 v6, 0x3

    goto/16 :goto_26d

    .line 315
    :cond_bc
    const-string v2, "gateway"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_143

    if-ne v4, v7, :cond_eb

    .line 320
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    if-nez v12, :cond_d2

    move-object v12, v0

    goto :goto_b5

    .line 324
    :cond_d2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Duplicate gateway: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    goto :goto_b5

    .line 327
    :cond_eb
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    if-ne v0, v7, :cond_103

    .line 328
    new-instance v0, Landroid/net/LinkAddress;

    .line 330
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    .line 331
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    invoke-direct {v0, v2, v6}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    goto :goto_104

    :cond_103
    const/4 v0, 0x0

    .line 333
    :goto_104
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    if-ne v2, v7, :cond_113

    .line 334
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    goto :goto_114

    :cond_113
    const/4 v2, 0x0

    :goto_114
    if-nez v0, :cond_117

    goto :goto_127

    .line 341
    :cond_117
    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    instance-of v6, v6, Ljava/net/Inet4Address;

    if-eqz v6, :cond_129

    .line 342
    invoke-virtual {v0}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v6

    if-nez v6, :cond_129

    if-nez v12, :cond_129

    :goto_127
    move-object v12, v2

    goto :goto_b5

    .line 345
    :cond_129
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Non-IPv4 default or duplicate route: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 345
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    goto/16 :goto_b5

    .line 349
    :cond_143
    const-string v2, "dns"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_158

    .line 350
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b5

    .line 351
    :cond_158
    const-string v2, "proxySettings"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16b

    .line 352
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/IpConfiguration$ProxySettings;->valueOf(Ljava/lang/String;)Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v0

    move-object v10, v0

    goto/16 :goto_b5

    .line 353
    :cond_16b
    const-string v2, "proxyHost"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17a

    .line 354
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    goto/16 :goto_b5

    .line 355
    :cond_17a
    const-string v2, "proxyPort"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_189

    .line 356
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    move v11, v0

    goto/16 :goto_b5

    .line 357
    :cond_189
    const-string v2, "proxyPac"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_199

    .line 358
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    goto/16 :goto_b5

    .line 359
    :cond_199
    const-string v2, "exclusionList"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a9

    .line 360
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    goto/16 :goto_b5

    .line 361
    :cond_1a9
    const-string v2, "eos"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_1af
    .catch Ljava/lang/IllegalArgumentException; {:try_start_84 .. :try_end_1af} :catch_b8
    .catch Ljava/io/EOFException; {:try_start_84 .. :try_end_1af} :catch_2b
    .catch Ljava/io/IOException; {:try_start_84 .. :try_end_1af} :catch_27
    .catchall {:try_start_84 .. :try_end_1af} :catchall_23

    if-eqz v2, :cond_24f

    .line 371
    :try_start_1b1
    new-instance v0, Landroid/net/StaticIpConfiguration$Builder;

    invoke-direct {v0}, Landroid/net/StaticIpConfiguration$Builder;-><init>()V

    .line 372
    invoke-virtual {v0, v13}, Landroid/net/StaticIpConfiguration$Builder;->setIpAddress(Landroid/net/LinkAddress;)Landroid/net/StaticIpConfiguration$Builder;

    move-result-object v0

    .line 373
    invoke-virtual {v0, v12}, Landroid/net/StaticIpConfiguration$Builder;->setGateway(Ljava/net/InetAddress;)Landroid/net/StaticIpConfiguration$Builder;

    move-result-object v0

    .line 374
    invoke-virtual {v0, v9}, Landroid/net/StaticIpConfiguration$Builder;->setDnsServers(Ljava/lang/Iterable;)Landroid/net/StaticIpConfiguration$Builder;

    move-result-object v0

    .line 375
    invoke-virtual {v0}, Landroid/net/StaticIpConfiguration$Builder;->build()Landroid/net/StaticIpConfiguration;

    move-result-object v0

    if-eqz v14, :cond_24b

    .line 378
    new-instance v2, Landroid/net/IpConfiguration;

    invoke-direct {v2}, Landroid/net/IpConfiguration;-><init>()V

    .line 379
    invoke-virtual {v1, v14, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    sget-object v6, Landroid/net/connectivity/com/android/server/net/IpConfigStore$1;->$SwitchMap$android$net$IpConfiguration$IpAssignment:[I

    invoke-virtual {v8}, Landroid/net/IpConfiguration$IpAssignment;->ordinal()I

    move-result v9

    aget v6, v6, v9

    if-eq v6, v7, :cond_1f9

    if-eq v6, v5, :cond_1f5

    const/4 v9, 0x3

    if-eq v6, v9, :cond_1ea

    .line 394
    const-string v0, "Ignore invalid ip assignment while reading."

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 395
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->UNASSIGNED:Landroid/net/IpConfiguration$IpAssignment;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    goto :goto_1ff

    .line 390
    :cond_1ea
    const-string v0, "BUG: Found UNASSIGNED IP on file, use DHCP"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 391
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->DHCP:Landroid/net/IpConfiguration$IpAssignment;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    goto :goto_1ff

    .line 387
    :cond_1f5
    invoke-virtual {v2, v8}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    goto :goto_1ff

    .line 383
    :cond_1f9
    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setStaticIpConfiguration(Landroid/net/StaticIpConfiguration;)V

    .line 384
    invoke-virtual {v2, v8}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 399
    :goto_1ff
    sget-object v0, Landroid/net/connectivity/com/android/server/net/IpConfigStore$1;->$SwitchMap$android$net$IpConfiguration$ProxySettings:[I

    invoke-virtual {v10}, Landroid/net/IpConfiguration$ProxySettings;->ordinal()I

    move-result v6

    aget v0, v0, v6

    if-eq v0, v7, :cond_23b

    if-eq v0, v5, :cond_22b

    const/4 v6, 0x3

    if-eq v0, v6, :cond_227

    const/4 v8, 0x4

    if-eq v0, v8, :cond_21c

    .line 420
    const-string v0, "Ignore invalid proxy settings while reading"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 421
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->UNASSIGNED:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    goto :goto_24c

    .line 416
    :cond_21c
    const-string v0, "BUG: Found UNASSIGNED proxy on file, use NONE"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 417
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    goto :goto_24c

    .line 413
    :cond_227
    invoke-virtual {v2, v10}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    goto :goto_24c

    :cond_22b
    const/4 v6, 0x3

    .line 408
    invoke-static/range {v17 .. v17}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Landroid/net/ProxyInfo;->buildPacProxy(Landroid/net/Uri;)Landroid/net/ProxyInfo;

    move-result-object v0

    .line 409
    invoke-virtual {v2, v10}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 410
    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    goto :goto_24c

    :cond_23b
    const/4 v6, 0x3

    .line 402
    invoke-static/range {v16 .. v16}, Landroid/net/connectivity/com/android/net/module/util/ProxyUtils;->exclusionStringAsList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 401
    invoke-static {v15, v11, v0}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v0

    .line 403
    invoke-virtual {v2, v10}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 404
    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V
    :try_end_24a
    .catch Ljava/io/EOFException; {:try_start_1b1 .. :try_end_24a} :catch_2b
    .catch Ljava/io/IOException; {:try_start_1b1 .. :try_end_24a} :catch_27
    .catchall {:try_start_1b1 .. :try_end_24a} :catchall_23

    goto :goto_24c

    :cond_24b
    const/4 v6, 0x3

    :goto_24c
    const/4 v2, 0x0

    goto/16 :goto_2e

    :cond_24f
    const/4 v6, 0x3

    .line 364
    :try_start_250
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Ignore unknown key "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "while reading"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_269
    .catch Ljava/lang/IllegalArgumentException; {:try_start_250 .. :try_end_269} :catch_61
    .catch Ljava/io/EOFException; {:try_start_250 .. :try_end_269} :catch_2b
    .catch Ljava/io/IOException; {:try_start_250 .. :try_end_269} :catch_27
    .catchall {:try_start_250 .. :try_end_269} :catchall_23

    :goto_269
    const/4 v2, 0x0

    const/4 v5, 0x2

    goto/16 :goto_48

    .line 367
    :goto_26d
    :try_start_26d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Ignore invalid address while reading"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_281
    .catch Ljava/io/EOFException; {:try_start_26d .. :try_end_281} :catch_2b
    .catch Ljava/io/IOException; {:try_start_26d .. :try_end_281} :catch_27
    .catchall {:try_start_26d .. :try_end_281} :catchall_23

    goto :goto_269

    :catchall_282
    move-exception v0

    const/4 v2, 0x0

    goto :goto_2a5

    :catch_285
    move-exception v0

    const/4 v2, 0x0

    goto :goto_28a

    :catch_288
    const/4 v2, 0x0

    goto :goto_2ab

    .line 430
    :goto_28a
    :try_start_28a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error parsing configuration: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V
    :try_end_29e
    .catchall {:try_start_28a .. :try_end_29e} :catchall_2a4

    if-eqz v2, :cond_2ae

    .line 434
    :goto_2a0
    :try_start_2a0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2a3
    .catch Ljava/lang/Exception; {:try_start_2a0 .. :try_end_2a3} :catch_2ae

    goto :goto_2ae

    :catchall_2a4
    move-exception v0

    :goto_2a5
    if-eqz v2, :cond_2aa

    :try_start_2a7
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2aa
    .catch Ljava/lang/Exception; {:try_start_2a7 .. :try_end_2aa} :catch_2aa

    .line 437
    :catch_2aa
    :cond_2aa
    throw v0

    :goto_2ab
    if-eqz v2, :cond_2ae

    goto :goto_2a0

    :catch_2ae
    :cond_2ae
    :goto_2ae
    return-object v1
.end method

.method public static readIpConfigurations(Ljava/lang/String;)Landroid/util/ArrayMap;
    .registers 3

    .line 220
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_a
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_a} :catch_f

    .line 227
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->readIpConfigurations(Ljava/io/InputStream;)Landroid/util/ArrayMap;

    move-result-object p0

    return-object p0

    :catch_f
    move-exception p0

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error opening configuration file: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 225
    new-instance p0, Landroid/util/ArrayMap;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/util/ArrayMap;-><init>(I)V

    return-object p0
.end method

.method private static writeConfig(Ljava/io/DataOutputStream;Ljava/lang/String;Landroid/net/IpConfiguration;)Z
    .registers 4

    const/4 v0, 0x3

    .line 81
    invoke-static {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->writeConfig(Ljava/io/DataOutputStream;Ljava/lang/String;Landroid/net/IpConfiguration;I)Z

    move-result p0

    return p0
.end method

.method public static writeConfig(Ljava/io/DataOutputStream;Ljava/lang/String;Landroid/net/IpConfiguration;I)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 93
    :try_start_1
    sget-object v1, Landroid/net/connectivity/com/android/server/net/IpConfigStore$1;->$SwitchMap$android$net$IpConfiguration$IpAssignment:[I

    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/IpConfiguration$IpAssignment;->ordinal()I

    move-result v2

    aget v1, v1, v2
    :try_end_d
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_d} :catch_1f

    const-string v2, "ipAssignment"

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-eq v1, v5, :cond_32

    if-eq v1, v3, :cond_22

    if-eq v1, v4, :cond_a4

    .line 127
    :try_start_18
    const-string v1, "Ignore invalid ip assignment while writing"

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    goto/16 :goto_a4

    :catch_1f
    move-exception p1

    goto/16 :goto_14a

    .line 119
    :cond_22
    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    :cond_30
    move v0, v5

    goto :goto_a4

    .line 95
    :cond_32
    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object v1

    if-eqz v1, :cond_30

    .line 99
    invoke-virtual {v1}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v2

    if-eqz v2, :cond_67

    .line 100
    invoke-virtual {v1}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v2

    .line 101
    const-string v6, "linkAddress"

    invoke-virtual {p0, v6}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 102
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 103
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 105
    :cond_67
    invoke-virtual {v1}, Landroid/net/StaticIpConfiguration;->getGateway()Ljava/net/InetAddress;

    move-result-object v2

    if-eqz v2, :cond_83

    .line 106
    const-string v2, "gateway"

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 107
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 108
    invoke-virtual {p0, v5}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 109
    invoke-virtual {v1}, Landroid/net/StaticIpConfiguration;->getGateway()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 111
    :cond_83
    invoke-virtual {v1}, Landroid/net/StaticIpConfiguration;->getDnsServers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 112
    const-string v6, "dns"

    invoke-virtual {p0, v6}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    goto :goto_8b

    .line 131
    :cond_a4
    :goto_a4
    sget-object v1, Landroid/net/connectivity/com/android/server/net/IpConfigStore$1;->$SwitchMap$android$net$IpConfiguration$ProxySettings:[I

    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/IpConfiguration$ProxySettings;->ordinal()I

    move-result v2

    aget v1, v1, v2
    :try_end_b0
    .catch Ljava/lang/NullPointerException; {:try_start_18 .. :try_end_b0} :catch_1f

    const-string v2, "proxySettings"

    if-eq v1, v5, :cond_f4

    if-eq v1, v3, :cond_d1

    if-eq v1, v4, :cond_c1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_131

    .line 165
    :try_start_bb
    const-string v1, "Ignore invalid proxy settings while writing"

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    goto :goto_131

    .line 157
    :cond_c1
    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 158
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    :cond_cf
    :goto_cf
    move v0, v5

    goto :goto_131

    .line 149
    :cond_d1
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    .line 150
    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 151
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 152
    const-string v2, "proxyPac"

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 153
    invoke-virtual {v1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    goto :goto_cf

    .line 133
    :cond_f4
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    .line 135
    invoke-virtual {v1}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object v3

    .line 134
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/ProxyUtils;->exclusionListAsString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 136
    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 137
    invoke-virtual {p2}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 138
    const-string v2, "proxyHost"

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 139
    invoke-virtual {v1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 140
    const-string v2, "proxyPort"

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 141
    invoke-virtual {v1}, Landroid/net/ProxyInfo;->getPort()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    if-eqz v3, :cond_cf

    .line 143
    const-string v1, "exclusionList"

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0, v3}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    goto :goto_cf

    :cond_131
    :goto_131
    if-eqz v0, :cond_15e

    .line 170
    const-string v1, "id"

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    if-ge p3, v4, :cond_146

    .line 172
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    goto :goto_15e

    .line 174
    :cond_146
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V
    :try_end_149
    .catch Ljava/lang/NullPointerException; {:try_start_bb .. :try_end_149} :catch_1f

    goto :goto_15e

    .line 178
    :goto_14a
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Failure in writing "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->loge(Ljava/lang/String;)V

    .line 180
    :cond_15e
    :goto_15e
    const-string p1, "eos"

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    return v0
.end method


# virtual methods
.method public writeIpConfigurations(Ljava/lang/String;Landroid/util/ArrayMap;)V
    .registers 4

    .line 206
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->mWriter:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;

    new-instance v0, Landroid/net/connectivity/com/android/server/net/IpConfigStore$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/net/IpConfigStore$$ExternalSyntheticLambda0;-><init>(Landroid/util/ArrayMap;)V

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->write(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;)V

    return-void
.end method
