.class public abstract Lcom/android/server/wifi/hotspot2/omadm/DevInfoMo;
.super Ljava/lang/Object;
.source "DevInfoMo.java"


# direct methods
.method public static serializeToXml(Lcom/android/server/wifi/hotspot2/SystemInfo;)Ljava/lang/String;
    .registers 6

    .line 59
    :try_start_0
    new-instance v0, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;

    invoke-direct {v0}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;-><init>()V
    :try_end_5
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_5} :catch_6a

    .line 65
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNewDocument()Lorg/w3c/dom/Document;

    move-result-object v1

    .line 66
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createMgmtTree(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Element;

    move-result-object v2

    .line 67
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->writeVersion(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 68
    const-string v3, "DevInfo"

    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNode(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 69
    const-string v4, "urn:oma:mo:oma-dm-devinfo:1.0"

    invoke-virtual {v0, v1, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForUrn(Lorg/w3c/dom/Document;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v4

    invoke-interface {v3, v4}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 70
    invoke-interface {v2, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 71
    const-string v3, "DevID"

    .line 72
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v3, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 71
    invoke-interface {v2, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 74
    const-string v3, "Man"

    .line 75
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getDeviceManufacturer()Ljava/lang/String;

    move-result-object v4

    .line 74
    invoke-virtual {v0, v1, v3, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 76
    const-string v3, "Mod"

    .line 77
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getDeviceModel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v3, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 76
    invoke-interface {v2, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 78
    const-string v3, "DmV"

    const-string v4, "1.2"

    .line 79
    invoke-virtual {v0, v1, v3, v4}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 78
    invoke-interface {v2, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 80
    const-string v3, "Lang"

    .line 81
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, v3, p0}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->createNodeForValue(Lorg/w3c/dom/Document;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p0

    .line 80
    invoke-interface {v2, p0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 83
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/omadm/MoSerializer;->serialize(Lorg/w3c/dom/Document;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_6a
    move-exception p0

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "failed to create the MoSerializer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DevInfoMo"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
