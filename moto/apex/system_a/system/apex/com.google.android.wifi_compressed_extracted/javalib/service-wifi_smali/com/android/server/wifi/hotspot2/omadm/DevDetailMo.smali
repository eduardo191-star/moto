.class public abstract Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;
.super Ljava/lang/Object;
.source "DevDetailMo.java"


# static fields
.field public static final HS20_URN:Ljava/lang/String; = "urn:wfa:mo-ext:hotspot2dot0-devdetail-ext:1.0"

.field public static final URN:Ljava/lang/String; = "urn:oma:mo:oma-dm-devdetail:1.0"

.field private static sAllowToSendImsiImeiInfo:Z

.field private static final sEapMethods:Ljava/util/List;

.field private static final sSupportedOps:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->sSupportedOps:Ljava/util/List;

    .line 105
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->sEapMethods:Ljava/util/List;

    const/16 v2, 0x15

    .line 107
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "MS-CHAP-V2"

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    const-string v3, "MS-CHAP"

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    const-string v3, "PAP"

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v2, 0xd

    .line 111
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v2, 0x12

    .line 112
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v2, 0x17

    .line 113
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v2, 0x32

    .line 114
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    const-string v1, "launchBrowserToURI"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    .line 122
    sput-boolean v0, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->sAllowToSendImsiImeiInfo:Z

    return-void
.end method

.method public static serializeToXml(Landroid/content/Context;Lcom/android/server/wifi/hotspot2/SystemInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 19

    .line 147
    const-string v0, "wlan0"

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 148
    const-string v2, ""

    if-eqz v0, :cond_12

    .line 149
    const-string v3, ":"

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 151
    :cond_12
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    const-string v5, "DevDetailMo"

    if-eqz v3, :cond_21

    .line 152
    const-string v0, "mac address is empty"

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4

    .line 157
    :cond_21
    :try_start_21
    new-instance v3, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;

    invoke-direct {v3}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;-><init>()V
    :try_end_26
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_21 .. :try_end_26} :catch_18b

    .line 164
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNewDocument()Lorg/w3c/dom/Document;

    move-result-object v4

    .line 165
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createMgmtTree(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Element;

    move-result-object v5

    .line 166
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->writeVersion(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Element;

    move-result-object v6

    invoke-interface {v5, v6}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 168
    const-string v6, "DevDetail"

    invoke-virtual {v3, v4, v6}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v6

    .line 171
    const-string v7, "urn:oma:mo:oma-dm-devdetail:1.0"

    invoke-virtual {v3, v4, v7}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForUrn(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v7

    invoke-interface {v6, v7}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 173
    const-string v7, "Ext"

    invoke-virtual {v3, v4, v7}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v7

    .line 175
    const-string v8, "org.wi-fi"

    invoke-virtual {v3, v4, v8}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v8

    .line 176
    const-string v9, "urn:wfa:mo-ext:hotspot2dot0-devdetail-ext:1.0"

    invoke-virtual {v3, v4, v9}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForUrn(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v9

    invoke-interface {v8, v9}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 178
    const-string v9, "Wi-Fi"

    invoke-virtual {v3, v4, v9}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v9

    .line 180
    const-string v10, "EAPMethodList"

    invoke-virtual {v3, v4, v10}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v10

    .line 186
    sget-object v11, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->sEapMethods:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    :goto_6c
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/util/Pair;

    add-int/lit8 v12, v12, 0x1

    .line 187
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v15, "EAPMethod"

    filled-new-array {v15, v14}, [Ljava/lang/Object;

    move-result-object v14

    const-string v15, "%s%02d"

    invoke-static {v15, v14}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 188
    invoke-virtual {v3, v4, v14}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v14

    .line 189
    iget-object v15, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Integer;

    .line 190
    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    const-string v1, "EAPType"

    invoke-virtual {v3, v4, v1, v15}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 189
    invoke-interface {v14, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 191
    iget-object v1, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v1, :cond_ae

    .line 192
    const-string v13, "InnerMethod"

    check-cast v1, Ljava/lang/String;

    .line 193
    invoke-virtual {v3, v4, v13, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 192
    invoke-interface {v14, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 195
    :cond_ae
    invoke-interface {v10, v14}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    move-object/from16 v1, p1

    goto :goto_6c

    .line 198
    :cond_b4
    invoke-interface {v9, v10}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 200
    const-string v1, "ManufacturingCertificate"

    const-string v10, "FALSE"

    invoke-virtual {v3, v4, v1, v10}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v9, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 201
    const-string v1, "ClientTriggerRedirectURI"

    move-object/from16 v10, p2

    invoke-virtual {v3, v4, v1, v10}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v9, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 203
    const-string v1, "Wi-FiMACAddress"

    invoke-virtual {v3, v4, v1, v0}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {v9, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 206
    const-class v0, Landroid/telephony/TelephonyManager;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 208
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 209
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_108

    .line 210
    sget-boolean v1, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->sAllowToSendImsiImeiInfo:Z

    if-eqz v1, :cond_108

    .line 212
    const-string v1, "IMSI"

    invoke-virtual {v3, v4, v1, v0}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {v9, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 213
    const-string v0, "IMEI_MEID"

    .line 214
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v0, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 213
    invoke-interface {v9, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 218
    :cond_108
    const-string v0, "Ops"

    invoke-virtual {v3, v4, v0}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 219
    sget-object v1, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->sSupportedOps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_114
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_128

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 220
    invoke-virtual {v3, v4, v10, v2}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v10

    invoke-interface {v0, v10}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_114

    .line 222
    :cond_128
    invoke-interface {v9, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 223
    invoke-interface {v8, v9}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 224
    invoke-interface {v7, v8}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 225
    invoke-interface {v6, v7}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 227
    const-string v0, "URI"

    invoke-virtual {v3, v4, v0}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 229
    const-string v1, "MaxDepth"

    const-string v2, "32"

    invoke-virtual {v3, v4, v1, v2}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 230
    const-string v1, "MaxTotLen"

    const-string v2, "2048"

    invoke-virtual {v3, v4, v1, v2}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 231
    const-string v1, "MaxSegLen"

    const-string v2, "64"

    invoke-virtual {v3, v4, v1, v2}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 232
    invoke-interface {v6, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 234
    const-string v0, "OEM"

    .line 235
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getDeviceManufacturer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v0, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 234
    invoke-interface {v6, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 236
    const-string v0, "SwV"

    .line 237
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getSoftwareVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v0, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 236
    invoke-interface {v6, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 238
    const-string v0, "LrgOrj"

    const-string v1, "TRUE"

    invoke-virtual {v3, v4, v0, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {v6, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 239
    invoke-interface {v5, v6}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 241
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->serialize(Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_18b
    move-exception v0

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to create the MoSerializer: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v4
.end method

.method public static setAllowToSendImsiImeiInfo(Z)V
    .registers 1

    .line 131
    sput-boolean p0, Lcom/android/server/wifi/hotspot2/omadm/DevDetailMo;->sAllowToSendImsiImeiInfo:Z

    return-void
.end method
