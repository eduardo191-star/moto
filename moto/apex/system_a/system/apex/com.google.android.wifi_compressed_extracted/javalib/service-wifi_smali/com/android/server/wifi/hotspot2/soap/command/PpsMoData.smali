.class public Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;
.super Ljava/lang/Object;
.source "PpsMoData.java"

# interfaces
.implements Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;


# static fields
.field public static final ADD_MO_COMMAND:Ljava/lang/String; = "addMO"

.field public static final ATTRIBUTE_MANAGEMENT_TREE_URI:Ljava/lang/String; = "managementTreeURI"

.field public static final ATTRIBUTE_MO_URN:Ljava/lang/String; = "moURN"


# instance fields
.field private final mBaseUri:Ljava/lang/String;

.field private final mPpsMoTree:Ljava/lang/String;

.field private final mUrn:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mBaseUri:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mUrn:Ljava/lang/String;

    .line 50
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mPpsMoTree:Ljava/lang/String;

    return-void
.end method

.method public static createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;
    .registers 6

    const/4 v0, 0x0

    .line 60
    const-string v1, "PasspointPpsMoData"

    if-eqz p0, :cond_74

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_c

    goto :goto_74

    .line 65
    :cond_c
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "addMO"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 66
    const-string p0, "the response is not for addMO command"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 70
    :cond_1e
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    if-nez v2, :cond_2c

    .line 71
    const-string p0, "the addMO element is not valid format"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 75
    :cond_2c
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    .line 76
    const-string v2, "managementTreeURI"

    invoke-virtual {p0, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->hasAttribute(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_40

    .line 77
    const-string p0, "managementTreeURI Attribute is missing"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 81
    :cond_40
    const-string v3, "moURN"

    invoke-virtual {p0, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->hasAttribute(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4e

    .line 82
    const-string p0, "moURN Attribute is missing"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 86
    :cond_4e
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_5a

    .line 87
    const-string p0, "PPSMO Tree is missing"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 91
    :cond_5a
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;

    .line 92
    invoke-virtual {p0, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeSafelyAsString(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 93
    invoke-virtual {p0, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeSafelyAsString(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 94
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 61
    :cond_74
    :goto_74
    const-string p0, "command message is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 110
    :cond_8
    instance-of v2, p1, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;

    if-nez v2, :cond_d

    return v1

    .line 111
    :cond_d
    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;

    .line 112
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mBaseUri:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mBaseUri:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2e

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mUrn:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mUrn:Ljava/lang/String;

    .line 113
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2e

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mPpsMoTree:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mPpsMoTree:Ljava/lang/String;

    .line 114
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2e

    return v0

    :cond_2e
    return v1
.end method

.method public getPpsMoTree()Ljava/lang/String;
    .registers 1

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mPpsMoTree:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 119
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mBaseUri:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mUrn:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mPpsMoTree:Ljava/lang/String;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PpsMoData{Base URI: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mBaseUri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MOURN: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mUrn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", PPS MO: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->mPpsMoTree:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
