.class public Lcom/android/wifi/x/org/ksoap2/kdom/Element;
.super Lcom/android/wifi/x/org/ksoap2/kdom/Node;
.source "Element.java"


# instance fields
.field protected attributes:Ljava/util/Vector;

.field protected name:Ljava/lang/String;

.field protected namespace:Ljava/lang/String;

.field protected parent:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

.field protected prefixes:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;-><init>()V

    return-void
.end method


# virtual methods
.method public createElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;
    .registers 4

    .line 68
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->parent:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    if-nez v0, :cond_9

    .line 69
    invoke-super {p0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->createElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object p0

    return-object p0

    .line 70
    :cond_9
    invoke-virtual {v0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->createElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeCount()I
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result p0

    return p0
.end method

.method public getAttributeName(I)Ljava/lang/String;
    .registers 2

    .line 89
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    const/4 p1, 0x1

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getAttributeNamespace(I)Ljava/lang/String;
    .registers 2

    .line 81
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    const/4 p1, 0x0

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getAttributeValue(I)Ljava/lang/String;
    .registers 2

    .line 93
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    const/4 p1, 0x2

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 1

    .line 134
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->namespace:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespacePrefix(I)Ljava/lang/String;
    .registers 2

    .line 159
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->prefixes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    const/4 p1, 0x0

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getNamespaceUri(I)Ljava/lang/String;
    .registers 2

    .line 163
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->prefixes:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    const/4 p1, 0x1

    aget-object p0, p0, p1

    return-object p0
.end method

.method public init()V
    .registers 1

    .line 0
    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 6

    .line 191
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceCount(I)I

    move-result v0

    .line 192
    :goto_a
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceCount(I)I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 193
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceUri(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_22
    const/4 v0, 0x0

    .line 196
    :goto_23
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    if-ge v0, v1, :cond_3b

    .line 197
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v1

    .line 199
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    .line 200
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 197
    invoke-virtual {p0, v1, v2, v3}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 204
    :cond_3b
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->init()V

    .line 206
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->isEmptyElementTag()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 207
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    goto :goto_5a

    .line 209
    :cond_48
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    .line 210
    invoke-super {p0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 212
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getChildCount()I

    move-result v0

    if-nez v0, :cond_5a

    const/4 v0, 0x7

    .line 213
    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->addChild(ILjava/lang/Object;)V

    .line 218
    :cond_5a
    :goto_5a
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getNamespace()Ljava/lang/String;

    move-result-object v0

    .line 219
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x3

    .line 216
    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    return-void
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 228
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    if-nez v0, :cond_b

    .line 229
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    :cond_b
    if-nez p1, :cond_f

    .line 232
    const-string p1, ""

    .line 234
    :cond_f
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 249
    :goto_17
    iget-object v2, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    if-ltz v0, :cond_41

    .line 235
    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 236
    aget-object v3, v2, v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    aget-object v3, v2, v1

    .line 237
    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    if-nez p3, :cond_3a

    .line 240
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->attributes:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Ljava/util/Vector;->removeElementAt(I)V

    return-void

    :cond_3a
    const/4 p0, 0x2

    .line 243
    aput-object p3, v2, p0

    return-void

    :cond_3e
    add-int/lit8 v0, v0, -0x1

    goto :goto_17

    .line 249
    :cond_41
    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object p0

    .line 250
    invoke-virtual {v2, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method protected setParent(Lcom/android/wifi/x/org/ksoap2/kdom/Node;)V
    .registers 2

    .line 293
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->parent:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    return-void
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 260
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->prefixes:Ljava/util/Vector;

    if-nez v0, :cond_b

    .line 261
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->prefixes:Ljava/util/Vector;

    .line 262
    :cond_b
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->prefixes:Ljava/util/Vector;

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public write(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 7

    .line 302
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->prefixes:Ljava/util/Vector;

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    move v0, v1

    .line 303
    :goto_6
    iget-object v2, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->prefixes:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v0, v2, :cond_1c

    .line 304
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getNamespaceUri(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 309
    :cond_1c
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getNamespace()Ljava/lang/String;

    move-result-object v0

    .line 310
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getName()Ljava/lang/String;

    move-result-object v2

    .line 308
    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 312
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getAttributeCount()I

    move-result v0

    :goto_2b
    if-ge v1, v0, :cond_3f

    .line 316
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v2

    .line 317
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 318
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    .line 315
    invoke-interface {p1, v2, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 321
    :cond_3f
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->writeChildren(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 323
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
