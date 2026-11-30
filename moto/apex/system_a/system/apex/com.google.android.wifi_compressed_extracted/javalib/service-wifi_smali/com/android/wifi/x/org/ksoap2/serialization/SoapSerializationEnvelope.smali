.class public Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;
.super Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;
.source "SoapSerializationEnvelope.java"


# static fields
.field static final DEFAULT_MARSHAL:Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;


# instance fields
.field protected addAdornments:Z

.field public avoidExceptionForUnknownProperty:Z

.field protected classToQName:Ljava/util/Hashtable;

.field public dotNet:Z

.field idMap:Ljava/util/Hashtable;

.field public implicitTypes:Z

.field multiRef:Ljava/util/Vector;

.field public properties:Ljava/util/Hashtable;

.field protected qNameToClass:Ljava/util/Hashtable;

.field public skipNullProperties:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 53
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/DM;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/DM;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->DEFAULT_MARSHAL:Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    .line 110
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;-><init>(I)V

    .line 62
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->properties:Ljava/util/Hashtable;

    .line 93
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->qNameToClass:Ljava/util/Hashtable;

    .line 99
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->classToQName:Ljava/util/Hashtable;

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addAdornments:Z

    .line 106
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->idMap:Ljava/util/Hashtable;

    .line 111
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    const-string v0, "Array"

    sget-object v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->VECTOR_CLASS:Ljava/lang/Class;

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    .line 112
    sget-object p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->DEFAULT_MARSHAL:Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;

    invoke-interface {p1, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;->register(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V

    return-void
.end method

.method private getIndex(Ljava/lang/String;II)I
    .registers 5

    if-nez p1, :cond_3

    goto :goto_1d

    .line 340
    :cond_3
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, p2

    const/4 v0, 0x3

    if-ge p0, v0, :cond_c

    goto :goto_1d

    :cond_c
    add-int/lit8 p2, p2, 0x1

    .line 341
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    .line 340
    invoke-virtual {p1, p2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1c} :catch_1d

    return p0

    :catch_1d
    :goto_1d
    return p3
.end method

.method private writeAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;)V
    .registers 7

    .line 671
    invoke-interface {p2}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->getAttributeCount()I

    move-result p0

    const/4 v0, 0x0

    :goto_5
    if-ge v0, p0, :cond_2e

    .line 673
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 674
    invoke-interface {p2, v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->getAttributeInfo(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    .line 675
    invoke-interface {p2, v0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->getAttribute(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    .line 676
    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2b

    .line 677
    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getNamespace()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v3

    .line 678
    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 677
    invoke-interface {p1, v2, v3, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_2e
    return-void
.end method

.method private writeInnerText(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V
    .registers 3

    .line 762
    instance-of p0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    if-eqz p0, :cond_13

    .line 764
    check-cast p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    invoke-interface {p2}, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;->getInnerText()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 769
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->cdsect(Ljava/lang/String;)V

    :cond_13
    return-void
.end method


# virtual methods
.method public addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V
    .registers 5

    const/4 v0, 0x0

    .line 598
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;)V

    return-void
.end method

.method public addMapping(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;)V
    .registers 9

    .line 588
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->qNameToClass:Ljava/util/Hashtable;

    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez p4, :cond_c

    move-object v3, p3

    goto :goto_d

    :cond_c
    move-object v3, p4

    .line 589
    :goto_d
    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 591
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->classToQName:Ljava/util/Hashtable;

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p1, p2, v2, p4}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected getIdFromHref(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p0, 0x1

    .line 394
    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getInfo(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 4

    if-nez p1, :cond_11

    .line 559
    instance-of p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-nez p1, :cond_10

    instance-of p1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    if-eqz p1, :cond_b

    goto :goto_10

    .line 562
    :cond_b
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    goto :goto_11

    :cond_10
    :goto_10
    move-object p1, p2

    .line 565
    :cond_11
    :goto_11
    instance-of p2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const/4 v0, 0x0

    if-eqz p2, :cond_25

    .line 566
    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 567
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getNamespace()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1, v0, v0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 569
    :cond_25
    instance-of p2, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    if-eqz p2, :cond_3a

    .line 570
    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    .line 571
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->getNamespace()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->getName()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->DEFAULT_MARSHAL:Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;

    filled-new-array {p0, p1, v0, p2}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 573
    :cond_3a
    instance-of p2, p1, Ljava/lang/Class;

    if-eqz p2, :cond_53

    sget-object p2, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_CLASS:Ljava/lang/Class;

    if-eq p1, p2, :cond_53

    .line 574
    iget-object p2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->classToQName:Ljava/util/Hashtable;

    check-cast p1, Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    if-eqz p1, :cond_53

    return-object p1

    .line 579
    :cond_53
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsd:Ljava/lang/String;

    const-string p1, "anyType"

    filled-new-array {p0, p1, v0, v0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public parseBody(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 11

    const/4 v0, 0x0

    .line 143
    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyIn:Ljava/lang/Object;

    .line 144
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 145
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3c

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 146
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Fault"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 148
    iget v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->version:I

    const/16 v1, 0x78

    if-ge v0, v1, :cond_31

    .line 149
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/SoapFault;

    invoke-direct {v1, v0}, Lcom/android/wifi/x/org/ksoap2/SoapFault;-><init>(I)V

    goto :goto_36

    .line 151
    :cond_31
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/SoapFault12;

    invoke-direct {v1, v0}, Lcom/android/wifi/x/org/ksoap2/SoapFault12;-><init>(I)V

    .line 153
    :goto_36
    invoke-virtual {v1, p1}, Lcom/android/wifi/x/org/ksoap2/SoapFault;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 154
    iput-object v1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyIn:Ljava/lang/Object;

    return-void

    .line 156
    :cond_3c
    :goto_3c
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-ne v0, v1, :cond_70

    .line 157
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    const-string v2, "root"

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 159
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_TYPE:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v8}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->read(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;

    move-result-object p0

    .line 161
    const-string p1, "1"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_68

    iget-object p1, v2, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyIn:Ljava/lang/Object;

    if-nez p1, :cond_6a

    .line 162
    :cond_68
    iput-object p0, v2, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyIn:Ljava/lang/Object;

    .line 164
    :cond_6a
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-object p0, v2

    move-object p1, v3

    goto :goto_3c

    :cond_70
    return-void
.end method

.method public read(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;
    .registers 14

    .line 406
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 407
    const-string v1, "href"

    const/4 v2, 0x0

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    if-eqz v1, :cond_43

    if-eqz p2, :cond_3b

    .line 413
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getIdFromHref(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 414
    iget-object p5, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->idMap:Ljava/util/Hashtable;

    invoke-virtual {p5, p4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    if-eqz p5, :cond_20

    .line 415
    instance-of p6, p5, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;

    if-eqz p6, :cond_33

    .line 416
    :cond_20
    new-instance p6, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;

    invoke-direct {p6}, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;-><init>()V

    .line 417
    check-cast p5, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;

    iput-object p5, p6, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;->next:Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;

    .line 418
    iput-object p2, p6, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;->obj:Ljava/lang/Object;

    .line 419
    iput p3, p6, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;->index:I

    .line 420
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->idMap:Ljava/util/Hashtable;

    invoke-virtual {p0, p4, p6}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p5, v2

    .line 423
    :cond_33
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 424
    invoke-interface {p1, v3, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_ca

    .line 411
    :cond_3b
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "href at root level?!?"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 426
    :cond_43
    iget-object p2, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    const-string p3, "nil"

    invoke-interface {p1, p2, p3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 427
    const-string p3, "id"

    invoke-interface {p1, v2, p3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p2, :cond_5b

    .line 429
    iget-object p2, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    const-string v1, "null"

    invoke-interface {p1, p2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_5b
    if-eqz p2, :cond_6b

    .line 431
    invoke-static {p2}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->stringToBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6b

    .line 433
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 434
    invoke-interface {p1, v3, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    move-object p5, v2

    goto :goto_c5

    .line 436
    :cond_6b
    iget-object p2, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    const-string v1, "type"

    invoke-interface {p1, p2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-eqz p2, :cond_92

    const/16 p4, 0x3a

    .line 438
    invoke-virtual {p2, p4}, Ljava/lang/String;->indexOf(I)I

    move-result p4

    add-int/lit8 p5, p4, 0x1

    .line 439
    invoke-virtual {p2, p5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p5

    const/4 v5, -0x1

    if-ne p4, v5, :cond_89

    .line 440
    const-string p4, ""

    goto :goto_8d

    :cond_89
    invoke-virtual {p2, v1, p4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p4

    .line 441
    :goto_8d
    invoke-interface {p1, p4}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    goto :goto_b6

    :cond_92
    if-nez p5, :cond_b6

    if-nez p4, :cond_b6

    .line 443
    iget-object p4, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    const-string p5, "arrayType"

    invoke-interface {p1, p4, p5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_a5

    .line 444
    iget-object p4, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    .line 445
    const-string p5, "Array"

    goto :goto_b6

    .line 447
    :cond_a5
    iget-object p4, p6, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    invoke-virtual {p0, p4, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getInfo(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p4

    .line 448
    aget-object p5, p4, v1

    check-cast p5, Ljava/lang/String;

    .line 449
    aget-object p4, p4, v4

    check-cast p4, Ljava/lang/String;

    move-object v6, p5

    move-object p5, p4

    move-object p4, v6

    :cond_b6
    :goto_b6
    if-nez p2, :cond_ba

    .line 454
    iput-boolean v4, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    .line 456
    :cond_ba
    invoke-virtual {p0, p1, p4, p5, p6}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->readInstance(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_c4

    .line 458
    invoke-virtual {p0, p1, p4, p5}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->readUnknown(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    :cond_c4
    move-object p5, p2

    :goto_c5
    if-eqz p3, :cond_ca

    .line 463
    invoke-virtual {p0, p3, p5}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->resolveReference(Ljava/lang/String;Ljava/lang/Object;)V

    .line 468
    :cond_ca
    :goto_ca
    invoke-interface {p1, v3, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    return-object p5
.end method

.method public readInstance(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;
    .registers 9

    .line 499
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->qNameToClass:Ljava/util/Hashtable;

    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    const/4 v2, 0x0

    invoke-direct {v1, p2, p3, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_f

    return-object v2

    .line 503
    :cond_f
    instance-of v1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;

    if-eqz v1, :cond_1a

    .line 504
    check-cast v0, Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;->readInstance(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 505
    :cond_1a
    instance-of v1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-eqz v1, :cond_25

    .line 506
    check-cast v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->newInstance()Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    move-result-object p2

    goto :goto_36

    .line 507
    :cond_25
    const-class v1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-ne v0, v1, :cond_30

    .line 508
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-direct {v0, p2, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object p2, v0

    goto :goto_36

    .line 511
    :cond_30
    :try_start_30
    check-cast v0, Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p2
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_36} :catch_bd

    .line 516
    :goto_36
    instance-of p3, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    if-eqz p3, :cond_6b

    .line 517
    move-object p3, p2

    check-cast p3, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    .line 518
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_42
    if-ge v1, v0, :cond_6b

    .line 521
    new-instance v2, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 522
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setName(Ljava/lang/String;)V

    .line 523
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setValue(Ljava/lang/Object;)V

    .line 524
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setNamespace(Ljava/lang/String;)V

    .line 525
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeType(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setType(Ljava/lang/Object;)V

    .line 527
    invoke-interface {p3, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->setAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    .line 533
    :cond_6b
    instance-of p3, p2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-eqz p3, :cond_76

    .line 534
    move-object p3, p2

    check-cast p3, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-virtual {p0, p1, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->readSerializable(Lorg/xmlpull/v1/XmlPullParser;Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)V

    return-object p2

    .line 535
    :cond_76
    instance-of p3, p2, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    if-eqz p3, :cond_98

    .line 537
    instance-of p3, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    if-eqz p3, :cond_91

    .line 538
    move-object p3, p2

    check-cast p3, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    .line 539
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_8c

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p4

    goto :goto_8e

    :cond_8c
    const-string p4, ""

    .line 538
    :goto_8e
    invoke-interface {p3, p4}, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;->setInnerText(Ljava/lang/Object;)V

    .line 541
    :cond_91
    move-object p3, p2

    check-cast p3, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    invoke-virtual {p0, p1, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->readSerializable(Lorg/xmlpull/v1/XmlPullParser;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    return-object p2

    .line 542
    :cond_98
    instance-of p3, p2, Ljava/util/Vector;

    if-eqz p3, :cond_a5

    .line 543
    move-object p3, p2

    check-cast p3, Ljava/util/Vector;

    iget-object p4, p4, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-virtual {p0, p1, p3, p4}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->readVector(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Vector;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    return-object p2

    .line 545
    :cond_a5
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "no deserializer for "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_bd
    move-exception p0

    .line 513
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected readSerializable(Lorg/xmlpull/v1/XmlPullParser;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V
    .registers 13

    .line 188
    const-string v0, ""

    .line 190
    :try_start_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-result v1
    :try_end_6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_6} :catch_7

    goto :goto_21

    .line 192
    :catch_7
    instance-of v1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    if-eqz v1, :cond_1d

    .line 193
    move-object v1, p2

    check-cast v1, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    .line 194
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    goto :goto_1a

    :cond_19
    move-object v2, v0

    .line 193
    :goto_1a
    invoke-interface {v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;->setInnerText(Ljava/lang/Object;)V

    .line 196
    :cond_1d
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-result v1

    :goto_21
    const/4 v2, 0x3

    if-eq v1, v2, :cond_10e

    .line 199
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    .line 200
    iget-boolean v1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    if-eqz v1, :cond_30

    instance-of v1, p2, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-nez v1, :cond_35

    :cond_30
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object p0, v8

    goto :goto_52

    .line 246
    :cond_35
    move-object v1, p2

    check-cast v1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 247
    invoke-interface {p2}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getPropertyCount()I

    move-result v6

    .line 248
    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getNamespace()Ljava/lang/String;

    move-result-object v7

    sget-object v9, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_TYPE:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    .line 247
    invoke-virtual/range {v3 .. v9}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->read(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;

    move-result-object p0

    .line 246
    invoke-virtual {v1, v2, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    goto/16 :goto_e8

    .line 201
    :goto_52
    new-instance v9, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v9}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    .line 202
    invoke-interface {v5}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getPropertyCount()I

    move-result p1

    const/4 p2, 0x0

    move v1, p2

    move v6, v1

    :goto_5e
    if-ge v6, p1, :cond_97

    if-nez v1, :cond_97

    .line 206
    invoke-virtual {v9}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->clear()V

    .line 207
    iget-object v7, v3, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->properties:Ljava/util/Hashtable;

    invoke-interface {v5, v6, v7, v9}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getPropertyInfo(ILjava/util/Hashtable;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 209
    iget-object v7, v9, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    invoke-virtual {p0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_76

    iget-object v7, v9, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    if-eqz v7, :cond_8a

    :cond_76
    iget-object v7, v9, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    .line 210
    invoke-virtual {p0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_94

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v9, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_94

    :cond_8a
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 213
    invoke-virtual/range {v3 .. v9}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->read(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v5, v6, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->setProperty(ILjava/lang/Object;)V

    const/4 v1, 0x1

    :cond_94
    add-int/lit8 v6, v6, 0x1

    goto :goto_5e

    :cond_97
    if-nez v1, :cond_b4

    .line 218
    iget-boolean p1, v3, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->avoidExceptionForUnknownProperty:Z

    if-eqz p1, :cond_ae

    .line 220
    :cond_9d
    :goto_9d
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-ne p1, v2, :cond_9d

    .line 221
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p1

    .line 220
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e8

    goto :goto_9d

    .line 225
    :cond_ae
    const-string p1, "Unknown Property: "

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtilHelper$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 228
    :cond_b4
    instance-of p0, v5, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    if-eqz p0, :cond_e8

    .line 229
    move-object p0, v5

    check-cast p0, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    .line 230
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result p1

    :goto_bf
    if-ge p2, p1, :cond_e8

    .line 232
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 233
    invoke-interface {v4, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setName(Ljava/lang/String;)V

    .line 234
    invoke-interface {v4, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setValue(Ljava/lang/Object;)V

    .line 235
    invoke-interface {v4, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setNamespace(Ljava/lang/String;)V

    .line 236
    invoke-interface {v4, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeType(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setType(Ljava/lang/Object;)V

    .line 237
    invoke-interface {p0, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;->setAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_bf

    .line 251
    :cond_e8
    :goto_e8
    :try_start_e8
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-result p0
    :try_end_ec
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e8 .. :try_end_ec} :catch_ee

    :goto_ec
    move v1, p0

    goto :goto_109

    .line 253
    :catch_ee
    instance-of p0, v5, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    if-eqz p0, :cond_104

    .line 254
    move-object p2, v5

    check-cast p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;

    .line 255
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_100

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    goto :goto_101

    :cond_100
    move-object p0, v0

    .line 254
    :goto_101
    invoke-interface {p2, p0}, Lcom/android/wifi/x/org/ksoap2/serialization/HasInnerText;->setInnerText(Ljava/lang/Object;)V

    .line 257
    :cond_104
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-result p0

    goto :goto_ec

    :goto_109
    move-object p0, v3

    move-object p1, v4

    move-object p2, v5

    goto/16 :goto_21

    :cond_10e
    move-object v4, p1

    const/4 p0, 0x0

    .line 261
    invoke-interface {v4, v2, p0, p0}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected readSerializable(Lorg/xmlpull/v1/XmlPullParser;Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)V
    .registers 6

    const/4 v0, 0x0

    .line 175
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 176
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v1

    .line 177
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 178
    invoke-virtual {p2, v1, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 180
    :cond_15
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->readSerializable(Lorg/xmlpull/v1/XmlPullParser;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    return-void
.end method

.method protected readUnknown(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 17

    move-object/from16 v2, p3

    .line 274
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    .line 275
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v8

    .line 278
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    .line 279
    :goto_11
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v6

    if-ge v5, v6, :cond_3e

    .line 281
    new-instance v6, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v6}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 282
    invoke-interface {p1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setName(Ljava/lang/String;)V

    .line 283
    invoke-interface {p1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setValue(Ljava/lang/Object;)V

    .line 284
    invoke-interface {p1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setNamespace(Ljava/lang/String;)V

    .line 285
    invoke-interface {p1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeType(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->setType(Ljava/lang/Object;)V

    .line 286
    invoke-virtual {v3, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 289
    :cond_3e
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 292
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    const/4 v6, 0x4

    const/4 v9, 0x3

    if-ne v5, v6, :cond_69

    .line 293
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    .line 294
    new-instance v6, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;

    invoke-direct {v6, p2, v2, v5}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    move v10, v4

    .line 298
    :goto_53
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v11

    if-ge v10, v11, :cond_65

    .line 299
    invoke-virtual {v3, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-virtual {v6, v11}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_53

    .line 301
    :cond_65
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_8d

    .line 302
    :cond_69
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    const/4 v6, 0x0

    if-ne v5, v9, :cond_8c

    .line 303
    new-instance v5, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-direct {v5, p2, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move v10, v4

    .line 306
    :goto_76
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v11

    if-ge v10, v11, :cond_88

    .line 307
    invoke-virtual {v3, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-virtual {v5, v11}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_76

    :cond_88
    move-object v12, v6

    move-object v6, v5

    move-object v5, v12

    goto :goto_8d

    :cond_8c
    move-object v5, v6

    .line 312
    :goto_8d
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v10

    const/4 v11, 0x2

    if-ne v10, v11, :cond_e7

    if-eqz v5, :cond_a9

    .line 313
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_a1

    goto :goto_a9

    .line 314
    :cond_a1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Malformed input: Mixed content"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 316
    :cond_a9
    :goto_a9
    new-instance v5, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    invoke-direct {v5, p2, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    :goto_ae
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v4, v0, :cond_c0

    .line 320
    invoke-virtual {v3, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-virtual {v5, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->addAttribute(Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_ae

    .line 323
    :cond_c0
    :goto_c0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-eq v0, v9, :cond_e5

    .line 324
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v10

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v11

    .line 325
    invoke-virtual {v5}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyCount()I

    move-result v3

    move-object v2, v5

    const/4 v5, 0x0

    sget-object v6, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_TYPE:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->read(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;

    move-result-object v3

    .line 324
    invoke-virtual {v2, v10, v11, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->addProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 327
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-object v5, v2

    goto :goto_c0

    :cond_e5
    move-object v2, v5

    move-object v6, v2

    .line 331
    :cond_e7
    invoke-interface {p1, v9, v8, v7}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    return-object v6
.end method

.method protected readVector(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Vector;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    .registers 15

    .line 352
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v0

    .line 354
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    const-string v2, "arrayType"

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_43

    const/16 v0, 0x3a

    .line 356
    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 357
    const-string v5, "["

    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    add-int/lit8 v6, v0, 0x1

    .line 358
    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/4 v7, -0x1

    if-ne v0, v7, :cond_29

    .line 359
    const-string v0, ""

    goto :goto_2d

    :cond_29
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 360
    :goto_2d
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 361
    invoke-direct {p0, v1, v5, v7}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getIndex(Ljava/lang/String;II)I

    move-result v1

    if-eq v1, v7, :cond_3f

    .line 363
    invoke-virtual {p2, v1}, Ljava/util/Vector;->setSize(I)V

    move-object v8, v0

    move v0, v1

    move v1, v2

    :goto_3d
    move-object v9, v6

    goto :goto_46

    :cond_3f
    move-object v8, v0

    move v0, v1

    move v1, v4

    goto :goto_3d

    :cond_43
    move-object v8, v3

    move-object v9, v8

    move v1, v4

    :goto_46
    if-nez p3, :cond_4a

    .line 368
    sget-object p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_TYPE:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    :cond_4a
    move-object v10, p3

    .line 370
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 371
    iget-object p3, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    const-string v4, "offset"

    invoke-interface {p1, p3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3, v2, v2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getIndex(Ljava/lang/String;II)I

    move-result p3

    .line 372
    :goto_5a
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    const/4 v5, 0x3

    if-eq v4, v5, :cond_8a

    .line 374
    iget-object v4, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    const-string v5, "position"

    invoke-interface {p1, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v2, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getIndex(Ljava/lang/String;II)I

    move-result v7

    if-eqz v1, :cond_77

    if-lt v7, v0, :cond_77

    add-int/lit8 p3, v7, 0x1

    .line 377
    invoke-virtual {p2, p3}, Ljava/util/Vector;->setSize(I)V

    move v0, p3

    :cond_77
    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    .line 380
    invoke-virtual/range {v4 .. v10}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->read(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Ljava/lang/Object;

    move-result-object p0

    move-object p1, v5

    invoke-virtual {v6, p0, v7}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    add-int/lit8 p3, v7, 0x1

    .line 382
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-object p0, v4

    move-object p2, v6

    goto :goto_5a

    .line 384
    :cond_8a
    invoke-interface {p1, v5, v3, v3}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected resolveReference(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 473
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->idMap:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 474
    instance-of v1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;

    if-eqz v1, :cond_26

    .line 475
    check-cast v0, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;

    .line 477
    :cond_c
    iget-object v1, v0, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;->obj:Ljava/lang/Object;

    instance-of v2, v1, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    if-eqz v2, :cond_1a

    .line 478
    check-cast v1, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    iget v2, v0, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;->index:I

    invoke-interface {v1, v2, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->setProperty(ILjava/lang/Object;)V

    goto :goto_21

    .line 480
    :cond_1a
    check-cast v1, Ljava/util/Vector;

    iget v2, v0, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;->index:I

    invoke-virtual {v1, p2, v2}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 482
    :goto_21
    iget-object v0, v0, Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;->next:Lcom/android/wifi/x/org/ksoap2/serialization/FwdRef;

    if-nez v0, :cond_c

    goto :goto_28

    :cond_26
    if-nez v0, :cond_2e

    .line 488
    :goto_28
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->idMap:Ljava/util/Hashtable;

    invoke-virtual {p0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 486
    :cond_2e
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "double ID"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setAddAdornments(Z)V
    .registers 2

    .line 126
    iput-boolean p1, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addAdornments:Z

    return-void
.end method

.method protected writeArrayListBody(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/ArrayList;)V
    .registers 14

    .line 822
    move-object v0, p2

    check-cast v0, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    .line 823
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    .line 824
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, p2, :cond_a4

    .line 830
    invoke-interface {v0, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getProperty(I)Ljava/lang/Object;

    move-result-object v4

    .line 832
    iget-object v5, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->properties:Ljava/util/Hashtable;

    invoke-interface {v0, v3, v5, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getPropertyInfo(ILjava/util/Hashtable;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 834
    instance-of v5, v4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const/4 v6, 0x1

    if-nez v5, :cond_43

    .line 836
    iget v5, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    and-int/2addr v5, v6

    if-nez v5, :cond_a0

    .line 837
    invoke-interface {v0, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getProperty(I)Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_2d

    .line 838
    iget-boolean v4, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->skipNullProperties:Z

    if-nez v4, :cond_a0

    :cond_2d
    sget-object v4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->NullSkip:Ljava/lang/Object;

    if-eq v5, v4, :cond_a0

    .line 840
    iget-object v4, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    invoke-interface {p1, v4, v6}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 841
    invoke-virtual {p0, p1, v5, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeProperty(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 842
    iget-object v4, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    iget-object v5, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    invoke-interface {p1, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_a0

    .line 848
    :cond_43
    check-cast v4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const/4 v5, 0x0

    .line 850
    invoke-virtual {p0, v5, v4}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getInfo(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    .line 851
    aget-object v7, v5, v2

    check-cast v7, Ljava/lang/String;

    .line 852
    aget-object v7, v5, v6

    check-cast v7, Ljava/lang/String;

    .line 855
    iget-object v8, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    if-eqz v8, :cond_5f

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5f

    .line 856
    iget-object v8, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    goto :goto_63

    .line 858
    :cond_5f
    aget-object v8, v5, v6

    check-cast v8, Ljava/lang/String;

    .line 862
    :goto_63
    iget-object v9, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    if-eqz v9, :cond_70

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_70

    .line 863
    iget-object v5, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    goto :goto_74

    .line 865
    :cond_70
    aget-object v5, v5, v2

    check-cast v5, Ljava/lang/String;

    .line 868
    :goto_74
    invoke-interface {p1, v5, v8}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 869
    iget-boolean v9, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    if-nez v9, :cond_9a

    .line 870
    invoke-interface {p1, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->getPrefix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    .line 871
    iget-object v9, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "type"

    invoke-interface {p1, v9, v7, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 873
    :cond_9a
    invoke-virtual {p0, p1, v4}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeObjectBodyWithAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    .line 874
    invoke-interface {p1, v5, v8}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_a0
    :goto_a0
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_e

    .line 877
    :cond_a4
    invoke-direct {p0, p1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeInnerText(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    return-void
.end method

.method public writeArrayListBodyWithAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V
    .registers 4

    .line 685
    instance-of v0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    if-eqz v0, :cond_a

    .line 686
    move-object v0, p2

    check-cast v0, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    invoke-direct {p0, p1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;)V

    .line 688
    :cond_a
    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeArrayListBody(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/ArrayList;)V

    return-void
.end method

.method public writeBody(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 10

    .line 647
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyOut:Ljava/lang/Object;

    if-eqz v0, :cond_6e

    .line 648
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->multiRef:Ljava/util/Vector;

    .line 649
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyOut:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 650
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyOut:Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getInfo(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 652
    iget-boolean v2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->dotNet:Z

    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_20

    move-object v2, v3

    goto :goto_24

    :cond_20
    aget-object v2, v0, v4

    check-cast v2, Ljava/lang/String;

    :goto_24
    const/4 v5, 0x1

    aget-object v6, v0, v5

    check-cast v6, Ljava/lang/String;

    invoke-interface {p1, v2, v6}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 655
    iget-boolean v2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->dotNet:Z

    if-eqz v2, :cond_39

    .line 656
    aget-object v2, v0, v4

    check-cast v2, Ljava/lang/String;

    const-string v6, "xmlns"

    invoke-interface {p1, v1, v6, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 659
    :cond_39
    iget-boolean v2, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->addAdornments:Z

    if-eqz v2, :cond_55

    const/4 v2, 0x2

    .line 660
    aget-object v2, v0, v2

    if-nez v2, :cond_45

    const-string v2, "o0"

    goto :goto_47

    :cond_45
    check-cast v2, Ljava/lang/String;

    :goto_47
    const-string v6, "id"

    invoke-interface {p1, v1, v6, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 661
    iget-object v2, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    const-string v6, "root"

    const-string v7, "1"

    invoke-interface {p1, v2, v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 663
    :cond_55
    iget-object v2, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyOut:Ljava/lang/Object;

    const/4 v6, 0x3

    aget-object v6, v0, v6

    invoke-virtual {p0, p1, v2, v1, v6}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeElement(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;Ljava/lang/Object;)V

    .line 664
    iget-boolean p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->dotNet:Z

    if-eqz p0, :cond_62

    goto :goto_67

    :cond_62
    aget-object p0, v0, v4

    move-object v3, p0

    check-cast v3, Ljava/lang/String;

    :goto_67
    aget-object p0, v0, v5

    check-cast p0, Ljava/lang/String;

    invoke-interface {p1, v3, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_6e
    return-void
.end method

.method protected writeElement(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;Ljava/lang/Object;)V
    .registers 5

    if-eqz p4, :cond_8

    .line 803
    check-cast p4, Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;

    invoke-interface {p4, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/Marshal;->writeInstance(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;)V

    return-void

    .line 804
    :cond_8
    instance-of p4, p2, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    if-nez p4, :cond_31

    sget-object p4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->NullNilElement:Ljava/lang/Object;

    if-eq p2, p4, :cond_31

    sget-object p4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->NullSkip:Ljava/lang/Object;

    if-ne p2, p4, :cond_15

    goto :goto_31

    .line 811
    :cond_15
    instance-of p4, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    if-eqz p4, :cond_1f

    .line 812
    check-cast p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;)V

    return-void

    .line 813
    :cond_1f
    instance-of p4, p2, Ljava/util/Vector;

    if-eqz p4, :cond_2b

    .line 814
    check-cast p2, Ljava/util/Vector;

    iget-object p3, p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->elementType:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeVectorBody(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Vector;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    return-void

    .line 816
    :cond_2b
    const-string p0, "Cannot serialize: "

    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtilHelper$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 806
    :cond_31
    :goto_31
    instance-of p3, p2, Ljava/util/ArrayList;

    if-eqz p3, :cond_3b

    .line 807
    check-cast p2, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeArrayListBodyWithAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    return-void

    .line 809
    :cond_3b
    check-cast p2, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeObjectBodyWithAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    return-void
.end method

.method public writeObjectBody(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V
    .registers 14

    .line 704
    invoke-interface {p2}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getPropertyCount()I

    move-result v0

    .line 705
    new-instance v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v3, v0, :cond_a1

    .line 711
    invoke-interface {p2, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getProperty(I)Ljava/lang/Object;

    move-result-object v4

    .line 713
    iget-object v5, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->properties:Ljava/util/Hashtable;

    invoke-interface {p2, v3, v5, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getPropertyInfo(ILjava/util/Hashtable;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 715
    instance-of v5, v4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const/4 v6, 0x1

    if-nez v5, :cond_40

    .line 717
    iget v5, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->flags:I

    and-int/2addr v5, v6

    if-nez v5, :cond_9d

    .line 718
    invoke-interface {p2, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;->getProperty(I)Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_2a

    .line 719
    iget-boolean v4, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->skipNullProperties:Z

    if-nez v4, :cond_9d

    :cond_2a
    sget-object v4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->NullSkip:Ljava/lang/Object;

    if-eq v5, v4, :cond_9d

    .line 721
    iget-object v4, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    invoke-interface {p1, v4, v6}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 722
    invoke-virtual {p0, p1, v5, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeProperty(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 723
    iget-object v4, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    iget-object v5, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    invoke-interface {p1, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_9d

    .line 728
    :cond_40
    check-cast v4, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    const/4 v5, 0x0

    .line 730
    invoke-virtual {p0, v5, v4}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getInfo(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    .line 731
    aget-object v7, v5, v2

    check-cast v7, Ljava/lang/String;

    .line 732
    aget-object v7, v5, v6

    check-cast v7, Ljava/lang/String;

    .line 735
    iget-object v8, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    if-eqz v8, :cond_5c

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5c

    .line 736
    iget-object v8, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    goto :goto_60

    .line 738
    :cond_5c
    aget-object v8, v5, v6

    check-cast v8, Ljava/lang/String;

    .line 742
    :goto_60
    iget-object v9, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    if-eqz v9, :cond_6d

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_6d

    .line 743
    iget-object v5, v1, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    goto :goto_71

    .line 745
    :cond_6d
    aget-object v5, v5, v2

    check-cast v5, Ljava/lang/String;

    .line 748
    :goto_71
    invoke-interface {p1, v5, v8}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 749
    iget-boolean v9, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    if-nez v9, :cond_97

    .line 750
    invoke-interface {p1, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->getPrefix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    .line 751
    iget-object v9, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "type"

    invoke-interface {p1, v9, v7, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 753
    :cond_97
    invoke-virtual {p0, p1, v4}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeObjectBodyWithAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    .line 754
    invoke-interface {p1, v5, v8}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_9d
    :goto_9d
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_b

    .line 757
    :cond_a1
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeInnerText(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    return-void
.end method

.method public writeObjectBodyWithAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V
    .registers 4

    .line 693
    instance-of v0, p2, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    if-eqz v0, :cond_a

    .line 694
    move-object v0, p2

    check-cast v0, Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;

    invoke-direct {p0, p1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeAttributes(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/HasAttributes;)V

    .line 696
    :cond_a
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeObjectBody(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/wifi/x/org/ksoap2/serialization/KvmSerializable;)V

    return-void
.end method

.method protected writeProperty(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    .registers 9

    if-eqz p2, :cond_8b

    .line 778
    sget-object v0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapPrimitive;->NullNilElement:Ljava/lang/Object;

    if-ne p2, v0, :cond_8

    goto/16 :goto_8b

    :cond_8
    const/4 v0, 0x0

    .line 782
    invoke-virtual {p0, v0, p2}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getInfo(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 783
    iget-boolean v2, p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->multiRef:Z

    const/4 v3, 0x2

    if-nez v2, :cond_51

    aget-object v2, v1, v3

    if-eqz v2, :cond_17

    goto :goto_51

    .line 791
    :cond_17
    iget-boolean v0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    if-eqz v0, :cond_23

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v2, p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    if-eq v0, v2, :cond_4a

    :cond_23
    const/4 v0, 0x0

    .line 792
    aget-object v0, v1, v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->getPrefix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 793
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v1, v2

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "type"

    invoke-interface {p1, v3, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_4a
    const/4 v0, 0x3

    .line 795
    aget-object v0, v1, v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeElement(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;Ljava/lang/Object;)V

    return-void

    .line 784
    :cond_51
    :goto_51
    iget-object p3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->multiRef:Ljava/util/Vector;

    invoke-virtual {p3, p2}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result p3

    const/4 v2, -0x1

    if-ne p3, v2, :cond_65

    .line 786
    iget-object p3, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->multiRef:Ljava/util/Vector;

    invoke-virtual {p3}, Ljava/util/Vector;->size()I

    move-result p3

    .line 787
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->multiRef:Ljava/util/Vector;

    invoke-virtual {p0, p2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 789
    :cond_65
    aget-object p0, v1, v3

    if-nez p0, :cond_78

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "#o"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_73
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_85

    :cond_78
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "#"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p2, v1, v3

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_73

    :goto_85
    const-string p2, "href"

    invoke-interface {p1, v0, p2, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 779
    :cond_8b
    :goto_8b
    iget-object p2, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    iget p0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->version:I

    const/16 p3, 0x78

    if-lt p0, p3, :cond_96

    const-string p0, "nil"

    goto :goto_98

    :cond_96
    const-string p0, "null"

    :goto_98
    const-string p3, "true"

    invoke-interface {p1, p2, p0, p3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method protected writeVectorBody(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Vector;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    .registers 15

    .line 885
    const-string v0, "item"

    const/4 v1, 0x0

    if-nez p3, :cond_a

    .line 886
    sget-object p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->OBJECT_TYPE:Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    :cond_7
    move-object v2, v0

    move-object v0, v1

    goto :goto_10

    .line 888
    :cond_a
    iget-object v2, p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->name:Ljava/lang/String;

    if-eqz v2, :cond_7

    .line 890
    iget-object v0, p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->namespace:Ljava/lang/String;

    .line 894
    :goto_10
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v3

    .line 895
    iget-object v4, p3, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->type:Ljava/lang/Object;

    invoke-virtual {p0, v4, v1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->getInfo(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 899
    iget-boolean v4, p0, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->implicitTypes:Z

    const-string v5, "]"

    const-string v6, "["

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v4, :cond_53

    .line 900
    iget-object v4, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v1, v8

    check-cast v10, Ljava/lang/String;

    .line 901
    invoke-interface {p1, v10, v8}, Lorg/xmlpull/v1/XmlSerializer;->getPrefix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, v1, v7

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 900
    const-string v9, "arrayType"

    invoke-interface {p1, v4, v9, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_59

    :cond_53
    if-nez v0, :cond_59

    .line 906
    aget-object v0, v1, v8

    check-cast v0, Ljava/lang/String;

    :cond_59
    :goto_59
    move v1, v8

    move v4, v1

    :goto_5b
    if-ge v1, v3, :cond_8e

    .line 912
    invoke-virtual {p2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_65

    move v4, v7

    goto :goto_8b

    .line 915
    :cond_65
    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    if-eqz v4, :cond_81

    .line 917
    iget-object v4, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "position"

    invoke-interface {p1, v4, v10, v9}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move v4, v8

    .line 920
    :cond_81
    invoke-virtual {p2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p0, p1, v9, p3}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;->writeProperty(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/Object;Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 921
    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :goto_8b
    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    :cond_8e
    return-void
.end method
