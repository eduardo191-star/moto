.class Lcom/android/wifi/x/org/ksoap2/serialization/DM;
.super Ljava/lang/Object;
.source "DM.java"

# interfaces
.implements Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public readInstance(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;
    .registers 5

    .line 38
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    .line 39
    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 p2, 0x62

    if-eq p1, p2, :cond_34

    const/16 p2, 0x69

    if-eq p1, p2, :cond_2a

    const/16 p2, 0x6c

    if-eq p1, p2, :cond_20

    const/16 p2, 0x73

    if-ne p1, p2, :cond_1a

    return-object p0

    .line 49
    :cond_1a
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    .line 45
    :cond_20
    new-instance p1, Ljava/lang/Long;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p2

    invoke-direct {p1, p2, p3}, Ljava/lang/Long;-><init>(J)V

    return-object p1

    .line 43
    :cond_2a
    new-instance p1, Ljava/lang/Integer;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {p1, p0}, Ljava/lang/Integer;-><init>(I)V

    return-object p1

    .line 47
    :cond_34
    new-instance p1, Ljava/lang/Boolean;

    invoke-static {p0}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->stringToBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-direct {p1, p0}, Ljava/lang/Boolean;-><init>(Z)V

    return-object p1
.end method

.method public register(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V
    .registers 5

    .line 105
    iget-object v0, p1, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsd:Ljava/lang/String;

    const-string v1, "int"

    sget-object v2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->INTEGER_CLASS:Ljava/lang/Class;

    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;)V

    .line 106
    iget-object v0, p1, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsd:Ljava/lang/String;

    const-string v1, "long"

    sget-object v2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->LONG_CLASS:Ljava/lang/Class;

    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;)V

    .line 107
    iget-object v0, p1, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsd:Ljava/lang/String;

    const-string v1, "string"

    sget-object v2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->STRING_CLASS:Ljava/lang/Class;

    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;)V

    .line 108
    iget-object v0, p1, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsd:Ljava/lang/String;

    const-string v1, "boolean"

    sget-object v2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->BOOLEAN_CLASS:Ljava/lang/Class;

    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;)V

    return-void
.end method

.method public writeInstance(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;)V
    .registers 10

    .line 60
    instance-of p0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;

    const-string v0, ""

    const/4 v1, 0x0

    if-eqz p0, :cond_44

    .line 61
    move-object p0, p2

    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;

    .line 62
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeCount()I

    move-result v2

    :goto_e
    if-ge v1, v2, :cond_85

    .line 64
    new-instance v3, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 65
    invoke-virtual {p0, v1, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeInfo(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    .line 67
    :try_start_18
    invoke-virtual {p0, v1, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttribute(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1b} :catch_1c

    goto :goto_20

    :catch_1c
    move-exception v4

    .line 69
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    .line 71
    :goto_20
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_41

    .line 72
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getNamespace()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v5

    .line 73
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_3d

    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3e

    :cond_3d
    move-object v3, v0

    .line 72
    :goto_3e
    invoke-interface {p1, v4, v5, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 77
    :cond_44
    instance-of p0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    if-eqz p0, :cond_85

    .line 78
    move-object p0, p2

    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    .line 79
    invoke-interface {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->getAttributeCount()I

    move-result v2

    :goto_4f
    if-ge v1, v2, :cond_85

    .line 81
    new-instance v3, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 82
    invoke-interface {p0, v1, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->getAttributeInfo(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    .line 84
    :try_start_59
    invoke-interface {p0, v1, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->getAttribute(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_5c} :catch_5d

    goto :goto_61

    :catch_5d
    move-exception v4

    .line 86
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    .line 88
    :goto_61
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_82

    .line 89
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getNamespace()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v5

    .line 90
    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_7e

    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_7f

    :cond_7e
    move-object v3, v0

    .line 89
    :goto_7f
    invoke-interface {p1, v4, v5, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_82
    add-int/lit8 v1, v1, 0x1

    goto :goto_4f

    .line 99
    :cond_85
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
