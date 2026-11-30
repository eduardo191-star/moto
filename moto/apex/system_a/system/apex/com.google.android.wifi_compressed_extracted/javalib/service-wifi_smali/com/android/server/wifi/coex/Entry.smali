.class public Lcom/android/server/wifi/coex/Entry;
.super Ljava/lang/Object;
.source "Entry.java"


# instance fields
.field private band:Ljava/lang/Integer;

.field private override:Lcom/android/server/wifi/coex/Override;

.field private params:Lcom/android/server/wifi/coex/Params;

.field private powerCapDbm:Ljava/lang/Integer;

.field private rat:Lcom/android/server/wifi/coex/RatType;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Entry;
    .registers 5

    .line 92
    new-instance v0, Lcom/android/server/wifi/coex/Entry;

    invoke-direct {v0}, Lcom/android/server/wifi/coex/Entry;-><init>()V

    .line 94
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 96
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_7e

    if-eq v1, v3, :cond_7e

    .line 98
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 99
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 100
    const-string v2, "rat"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 101
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 102
    invoke-static {v1}, Lcom/android/server/wifi/coex/RatType;->fromString(Ljava/lang/String;)Lcom/android/server/wifi/coex/RatType;

    move-result-object v1

    .line 103
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Entry;->setRat(Lcom/android/server/wifi/coex/RatType;)V

    goto :goto_8

    .line 104
    :cond_32
    const-string v2, "band"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 105
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 106
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 107
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Entry;->setBand(I)V

    goto :goto_8

    .line 108
    :cond_46
    const-string v2, "powerCapDbm"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 109
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 110
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 111
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Entry;->setPowerCapDbm(I)V

    goto :goto_8

    .line 112
    :cond_5a
    const-string v2, "params"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 113
    invoke-static {p0}, Lcom/android/server/wifi/coex/Params;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Params;

    move-result-object v1

    .line 114
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Entry;->setParams(Lcom/android/server/wifi/coex/Params;)V

    goto :goto_8

    .line 115
    :cond_6a
    const-string v2, "override"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 116
    invoke-static {p0}, Lcom/android/server/wifi/coex/Override;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Override;

    move-result-object v1

    .line 117
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Entry;->setOverride(Lcom/android/server/wifi/coex/Override;)V

    goto :goto_8

    .line 119
    :cond_7a
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_7e
    if-ne v1, v3, :cond_81

    return-object v0

    .line 123
    :cond_81
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "Entry is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getBand()I
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/android/server/wifi/coex/Entry;->band:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 29
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getOverride()Lcom/android/server/wifi/coex/Override;
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/coex/Entry;->override:Lcom/android/server/wifi/coex/Override;

    return-object p0
.end method

.method public getParams()Lcom/android/server/wifi/coex/Params;
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/server/wifi/coex/Entry;->params:Lcom/android/server/wifi/coex/Params;

    return-object p0
.end method

.method public getPowerCapDbm()I
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/android/server/wifi/coex/Entry;->powerCapDbm:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 47
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getRat()Lcom/android/server/wifi/coex/RatType;
    .registers 1

    .line 11
    iget-object p0, p0, Lcom/android/server/wifi/coex/Entry;->rat:Lcom/android/server/wifi/coex/RatType;

    return-object p0
.end method

.method hasPowerCapDbm()Z
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/android/server/wifi/coex/Entry;->powerCapDbm:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method public setBand(I)V
    .registers 2

    .line 40
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/coex/Entry;->band:Ljava/lang/Integer;

    return-void
.end method

.method public setOverride(Lcom/android/server/wifi/coex/Override;)V
    .registers 2

    .line 88
    iput-object p1, p0, Lcom/android/server/wifi/coex/Entry;->override:Lcom/android/server/wifi/coex/Override;

    return-void
.end method

.method public setParams(Lcom/android/server/wifi/coex/Params;)V
    .registers 2

    .line 73
    iput-object p1, p0, Lcom/android/server/wifi/coex/Entry;->params:Lcom/android/server/wifi/coex/Params;

    return-void
.end method

.method public setPowerCapDbm(I)V
    .registers 2

    .line 58
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/coex/Entry;->powerCapDbm:Ljava/lang/Integer;

    return-void
.end method

.method public setRat(Lcom/android/server/wifi/coex/RatType;)V
    .registers 2

    .line 22
    iput-object p1, p0, Lcom/android/server/wifi/coex/Entry;->rat:Lcom/android/server/wifi/coex/RatType;

    return-void
.end method
