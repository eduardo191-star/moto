.class public Lcom/android/server/wifi/coex/IntermodParams;
.super Ljava/lang/Object;
.source "IntermodParams.java"


# instance fields
.field private m:Ljava/lang/Integer;

.field private n:Ljava/lang/Integer;

.field private overlap:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/IntermodParams;
    .registers 5

    .line 63
    new-instance v0, Lcom/android/server/wifi/coex/IntermodParams;

    invoke-direct {v0}, Lcom/android/server/wifi/coex/IntermodParams;-><init>()V

    .line 65
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 67
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_5e

    if-eq v1, v3, :cond_5e

    .line 69
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 70
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 71
    const-string v2, "N"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 72
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 73
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 74
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/IntermodParams;->setN(I)V

    goto :goto_8

    .line 75
    :cond_32
    const-string v2, "M"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 76
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 77
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 78
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/IntermodParams;->setM(I)V

    goto :goto_8

    .line 79
    :cond_46
    const-string v2, "overlap"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 80
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 81
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 82
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/IntermodParams;->setOverlap(I)V

    goto :goto_8

    .line 84
    :cond_5a
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_5e
    if-ne v1, v3, :cond_61

    return-object v0

    .line 88
    :cond_61
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "IntermodParams is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getM()I
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/android/server/wifi/coex/IntermodParams;->m:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 30
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getN()I
    .registers 1

    .line 9
    iget-object p0, p0, Lcom/android/server/wifi/coex/IntermodParams;->n:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 12
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getOverlap()I
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/server/wifi/coex/IntermodParams;->overlap:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 48
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public setM(I)V
    .registers 2

    .line 41
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/coex/IntermodParams;->m:Ljava/lang/Integer;

    return-void
.end method

.method public setN(I)V
    .registers 2

    .line 23
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/coex/IntermodParams;->n:Ljava/lang/Integer;

    return-void
.end method

.method public setOverlap(I)V
    .registers 2

    .line 59
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/coex/IntermodParams;->overlap:Ljava/lang/Integer;

    return-void
.end method
