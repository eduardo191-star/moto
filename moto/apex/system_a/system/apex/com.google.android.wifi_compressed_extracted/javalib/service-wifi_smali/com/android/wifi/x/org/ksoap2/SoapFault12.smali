.class public Lcom/android/wifi/x/org/ksoap2/SoapFault12;
.super Lcom/android/wifi/x/org/ksoap2/SoapFault;
.source "SoapFault12.java"


# static fields
.field private static final serialVersionUID:J = 0xf7121L


# instance fields
.field public Code:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

.field public Detail:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

.field public Node:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

.field public Reason:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

.field public Role:Lcom/android/wifi/x/org/ksoap2/kdom/Node;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 55
    invoke-direct {p0}, Lcom/android/wifi/x/org/ksoap2/SoapFault;-><init>()V

    .line 56
    iput p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault;->version:I

    return-void
.end method

.method private parseSelf(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 10

    const/4 v0, 0x2

    .line 71
    const-string v1, "http://www.w3.org/2003/05/soap-envelope"

    const-string v2, "Fault"

    invoke-interface {p1, v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 73
    :goto_8
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v0, :cond_b1

    .line 74
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 75
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v5

    .line 76
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 77
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Code"

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_35

    .line 78
    new-instance v6, Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    invoke-direct {v6}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;-><init>()V

    iput-object v6, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Code:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    .line 79
    invoke-virtual {v6, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_a0

    .line 80
    :cond_35
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Reason"

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_50

    .line 81
    new-instance v6, Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    invoke-direct {v6}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;-><init>()V

    iput-object v6, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Reason:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    .line 82
    invoke-virtual {v6, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_a0

    .line 83
    :cond_50
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Node"

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6b

    .line 84
    new-instance v6, Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    invoke-direct {v6}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;-><init>()V

    iput-object v6, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Node:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    .line 85
    invoke-virtual {v6, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_a0

    .line 86
    :cond_6b
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Role"

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_86

    .line 87
    new-instance v6, Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    invoke-direct {v6}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;-><init>()V

    iput-object v6, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Role:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    .line 88
    invoke-virtual {v6, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_a0

    .line 89
    :cond_86
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Detail"

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a5

    .line 90
    new-instance v6, Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    invoke-direct {v6}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;-><init>()V

    iput-object v6, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Detail:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    .line 91
    invoke-virtual {v6, p1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 96
    :goto_a0
    invoke-interface {p1, v4, v5, v3}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_8

    .line 93
    :cond_a5
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "unexpected tag:"

    invoke-virtual {p1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 98
    :cond_b1
    invoke-interface {p1, v4, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .registers 3

    .line 139
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Reason:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    const-string v0, "http://www.w3.org/2003/05/soap-envelope"

    const-string v1, "Text"

    invoke-virtual {p0, v0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getText(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 5

    .line 62
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->parseSelf(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 64
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Code:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    const-string v0, "Value"

    const-string v1, "http://www.w3.org/2003/05/soap-envelope"

    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getText(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault;->faultcode:Ljava/lang/String;

    .line 65
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Reason:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    const-string v2, "Text"

    invoke-virtual {p1, v1, v2}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getText(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault;->faultstring:Ljava/lang/String;

    .line 66
    iget-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Detail:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault;->detail:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    const/4 p1, 0x0

    .line 67
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault;->faultactor:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 144
    iget-object v0, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Reason:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    const-string v1, "Text"

    const-string v2, "http://www.w3.org/2003/05/soap-envelope"

    invoke-virtual {v0, v2, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getText(I)Ljava/lang/String;

    move-result-object v0

    .line 145
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/SoapFault12;->Code:Lcom/android/wifi/x/org/ksoap2/kdom/Node;

    const-string v3, "Value"

    invoke-virtual {p0, v2, v3}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getElement(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/org/ksoap2/kdom/Element;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/ksoap2/kdom/Node;->getText(I)Ljava/lang/String;

    move-result-object p0

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Code: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", Reason: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
