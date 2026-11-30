.class public Lcom/android/wifi/x/org/ksoap2/kdom/Node;
.super Ljava/lang/Object;
.source "Node.java"


# instance fields
.field protected children:Ljava/util/Vector;

.field protected types:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addChild(IILjava/lang/Object;)V
    .registers 5

    .line 51
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->children:Ljava/util/Vector;

    if-nez v0, :cond_15

    .line 54
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->children:Ljava/util/Vector;

    .line 55
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->types:Ljava/lang/StringBuffer;

    :cond_15
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2b

    .line 59
    instance-of v0, p3, Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    if-eqz v0, :cond_23

    .line 62
    move-object v0, p3

    check-cast v0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->setParent(Lcom/android/wifi/x/org/ksoap2/kdom/Node;)V

    goto :goto_2f

    .line 60
    :cond_23
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Element obj expected)"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 64
    :cond_2b
    instance-of v0, p3, Ljava/lang/String;

    if-eqz v0, :cond_3b

    .line 67
    :goto_2f
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->children:Ljava/util/Vector;

    invoke-virtual {v0, p3, p1}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 68
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->types:Ljava/lang/StringBuffer;

    int-to-char p2, p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    return-void

    .line 65
    :cond_3b
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "String expected"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addChild(ILjava/lang/Object;)V
    .registers 4

    .line 74
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getChildCount()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->addChild(IILjava/lang/Object;)V

    return-void
.end method

.method public createElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;
    .registers 3

    .line 87
    new-instance p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    invoke-direct {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;-><init>()V

    if-nez p1, :cond_9

    .line 88
    const-string p1, ""

    :cond_9
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->namespace:Ljava/lang/String;

    .line 89
    iput-object p2, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getChild(I)Ljava/lang/Object;
    .registers 2

    .line 98
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->children:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getChildCount()I
    .registers 1

    .line 104
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->children:Ljava/util/Vector;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result p0

    return p0
.end method

.method public getElement(I)Lcom/android/wifi/x/org/ksoap2/kdom/Element;
    .registers 2

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getChild(I)Ljava/lang/Object;

    move-result-object p0

    .line 112
    instance-of p1, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    if-eqz p1, :cond_b

    check-cast p0, Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method public getElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;
    .registers 8

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->indexOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 122
    invoke-virtual {p0, p1, p2, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->indexOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_16

    if-eq v1, v2, :cond_11

    goto :goto_16

    .line 133
    :cond_11
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(I)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object p0

    return-object p0

    .line 125
    :cond_16
    :goto_16
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Element {"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v0, v2, :cond_2f

    .line 130
    const-string p1, " not found in "

    goto :goto_31

    :cond_2f
    const-string p1, " more than once in "

    :goto_31
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getText(I)Ljava/lang/String;
    .registers 3

    .line 176
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->isText(I)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getChild(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method public getType(I)I
    .registers 2

    .line 183
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->types:Ljava/lang/StringBuffer;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result p0

    return p0
.end method

.method public indexOf(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 201
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getChildCount()I

    move-result v0

    :goto_4
    if-ge p3, v0, :cond_26

    .line 205
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(I)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object v1

    if-eqz v1, :cond_23

    .line 208
    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    if-eqz p1, :cond_22

    .line 209
    invoke-virtual {v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    :cond_22
    return p3

    :cond_23
    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    :cond_26
    const/4 p0, -0x1

    return p0
.end method

.method public isText(I)Z
    .registers 2

    .line 216
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getType(I)I

    move-result p0

    const/4 p1, 0x4

    if-eq p0, p1, :cond_10

    const/4 p1, 0x7

    if-eq p0, p1, :cond_10

    const/4 p1, 0x5

    if-ne p0, p1, :cond_e

    goto :goto_10

    :cond_e
    const/4 p0, 0x0

    return p0

    :cond_10
    :goto_10
    const/4 p0, 0x1

    return p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 6

    const/4 v0, 0x0

    .line 230
    :cond_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_46

    const/4 v3, 0x2

    if-eq v1, v3, :cond_33

    const/4 v3, 0x3

    if-eq v1, v3, :cond_46

    .line 257
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    if-eqz v2, :cond_20

    if-ne v1, v3, :cond_18

    const/4 v1, 0x4

    .line 260
    :cond_18
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2

    .line 258
    invoke-virtual {p0, v1, v2}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->addChild(ILjava/lang/Object;)V

    goto :goto_2f

    :cond_20
    if-ne v1, v3, :cond_2f

    .line 262
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2f

    .line 263
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v3, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->addChild(ILjava/lang/Object;)V

    .line 265
    :cond_2f
    :goto_2f
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    goto :goto_47

    .line 239
    :cond_33
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v1

    .line 240
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 238
    invoke-virtual {p0, v1, v2}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->createElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object v1

    .line 242
    invoke-virtual {p0, v3, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->addChild(ILjava/lang/Object;)V

    .line 247
    invoke-virtual {v1, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_47

    :cond_46
    move v0, v2

    :goto_47
    if-eqz v0, :cond_1

    return-void
.end method

.method public writeChildren(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 6

    .line 318
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->children:Ljava/util/Vector;

    if-nez v0, :cond_5

    goto :goto_5f

    .line 321
    :cond_5
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_5f

    .line 324
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getType(I)I

    move-result v2

    .line 325
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->children:Ljava/util/Vector;

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    packed-switch v2, :pswitch_data_60

    .line 360
    :pswitch_19
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Illegal type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 356
    :pswitch_2d
    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlSerializer;->docdecl(Ljava/lang/String;)V

    goto :goto_5c

    .line 344
    :pswitch_33
    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlSerializer;->comment(Ljava/lang/String;)V

    goto :goto_5c

    .line 352
    :pswitch_39
    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlSerializer;->processingInstruction(Ljava/lang/String;)V

    goto :goto_5c

    .line 336
    :pswitch_3f
    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlSerializer;->ignorableWhitespace(Ljava/lang/String;)V

    goto :goto_5c

    .line 348
    :pswitch_45
    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlSerializer;->entityRef(Ljava/lang/String;)V

    goto :goto_5c

    .line 340
    :pswitch_4b
    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlSerializer;->cdsect(Ljava/lang/String;)V

    goto :goto_5c

    .line 332
    :pswitch_51
    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_5c

    .line 328
    :pswitch_57
    check-cast v3, Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    invoke-virtual {v3, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Element;->write(Lorg/xmlpull/v1/XmlSerializer;)V

    :goto_5c
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_5f
    :goto_5f
    return-void

    :pswitch_data_60
    .packed-switch 0x2
        :pswitch_57
        :pswitch_19
        :pswitch_51
        :pswitch_4b
        :pswitch_45
        :pswitch_3f
        :pswitch_39
        :pswitch_33
        :pswitch_2d
    .end packed-switch
.end method
