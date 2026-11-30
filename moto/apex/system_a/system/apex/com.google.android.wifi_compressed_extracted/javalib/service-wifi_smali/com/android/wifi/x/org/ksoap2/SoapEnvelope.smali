.class public abstract Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;
.super Ljava/lang/Object;
.source "SoapEnvelope.java"


# instance fields
.field public bodyIn:Ljava/lang/Object;

.field public bodyOut:Ljava/lang/Object;

.field public enc:Ljava/lang/String;

.field public encodingStyle:Ljava/lang/String;

.field public env:Ljava/lang/String;

.field public headerIn:[Lcom/android/wifi/x/org/ksoap2/kdom/Element;

.field public headerOut:[Lcom/android/wifi/x/org/ksoap2/kdom/Element;

.field public ns:Ljava/lang/String;

.field public version:I

.field public xsd:Ljava/lang/String;

.field public xsi:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    iput p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->version:I

    const/16 v0, 0x64

    if-ne p1, v0, :cond_12

    .line 116
    const-string v0, "http://www.w3.org/1999/XMLSchema-instance"

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    .line 117
    const-string v0, "http://www.w3.org/1999/XMLSchema"

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsd:Ljava/lang/String;

    goto :goto_1a

    .line 119
    :cond_12
    const-string v0, "http://www.w3.org/2001/XMLSchema-instance"

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsi:Ljava/lang/String;

    .line 120
    const-string v0, "http://www.w3.org/2001/XMLSchema"

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->xsd:Ljava/lang/String;

    :goto_1a
    const/16 v0, 0x78

    if-ge p1, v0, :cond_27

    .line 123
    const-string p1, "http://schemas.xmlsoap.org/soap/encoding/"

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    .line 124
    const-string p1, "http://schemas.xmlsoap.org/soap/envelope/"

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    goto :goto_2f

    .line 126
    :cond_27
    const-string p1, "http://www.w3.org/2003/05/soap-encoding"

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->enc:Ljava/lang/String;

    .line 127
    const-string p1, "http://www.w3.org/2003/05/soap-envelope"

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    .line 130
    :goto_2f
    const-string p1, "http://www.wi-fi.org/specifications/hotspot2dot0/v1.0/spp"

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->ns:Ljava/lang/String;

    return-void
.end method

.method public static stringToBoolean(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 68
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 69
    const-string v1, "1"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "true"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    goto :goto_1e

    :cond_1d
    return v0

    :cond_1e
    :goto_1e
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 8

    .line 135
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 136
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    const/4 v1, 0x2

    const-string v2, "Envelope"

    invoke-interface {p1, v1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    const-string v3, "encodingStyle"

    invoke-interface {p1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->encodingStyle:Ljava/lang/String;

    .line 138
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 139
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v4, 0x3

    if-ne v0, v1, :cond_42

    .line 140
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v0

    iget-object v5, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 141
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v5, "Header"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 142
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->parseHeader(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 143
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, v4, v0, v5}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 146
    :cond_42
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    const-string v5, "Body"

    invoke-interface {p1, v1, v0, v5}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->encodingStyle:Ljava/lang/String;

    .line 148
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->parseBody(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 149
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, v4, v0, v5}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 151
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, v4, p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public abstract parseBody(Lorg/xmlpull/v1/XmlPullParser;)V
.end method

.method public parseHeader(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 7

    .line 156
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 158
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;-><init>()V

    .line 159
    invoke-virtual {v0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    const/4 p1, 0x0

    move v1, p1

    move v2, v1

    .line 161
    :goto_e
    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_1f

    .line 162
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(I)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object v3

    if-eqz v3, :cond_1c

    add-int/lit8 v2, v2, 0x1

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 167
    :cond_1f
    new-array v1, v2, [Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    iput-object v1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->headerIn:[Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move v1, p1

    .line 169
    :goto_24
    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getChildCount()I

    move-result v2

    if-ge p1, v2, :cond_3a

    .line 170
    invoke-virtual {v0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(I)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object v2

    if-eqz v2, :cond_37

    .line 172
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->headerIn:[Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    add-int/lit8 v4, v1, 0x1

    aput-object v2, v3, v1

    move v1, v4

    :cond_37
    add-int/lit8 p1, p1, 0x1

    goto :goto_24

    :cond_3a
    return-void
.end method

.method public setOutputSoapObject(Ljava/lang/Object;)V
    .registers 2

    .line 245
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyOut:Ljava/lang/Object;

    return-void
.end method

.method public write(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 5

    .line 205
    const-string v0, "soap"

    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v0, "spp"

    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->ns:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    const-string v1, "Envelope"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 209
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    const-string v2, "Header"

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 210
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->writeHeader(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 211
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 212
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    const-string v2, "Body"

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 213
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->writeBody(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 214
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 215
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->env:Ljava/lang/String;

    invoke-interface {p1, p0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public abstract writeBody(Lorg/xmlpull/v1/XmlSerializer;)V
.end method

.method public writeHeader(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 5

    .line 222
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->headerOut:[Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    if-eqz v0, :cond_12

    const/4 v0, 0x0

    .line 223
    :goto_5
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->headerOut:[Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    array-length v2, v1

    if-ge v0, v2, :cond_12

    .line 224
    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->write(Lorg/xmlpull/v1/XmlSerializer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_12
    return-void
.end method
