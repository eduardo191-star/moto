.class public Lcom/android/server/wifi/coex/DefaultChannels;
.super Ljava/lang/Object;
.source "DefaultChannels.java"


# instance fields
.field private default2g:Ljava/lang/Integer;

.field private default5g:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/DefaultChannels;
    .registers 5

    .line 44
    new-instance v0, Lcom/android/server/wifi/coex/DefaultChannels;

    invoke-direct {v0}, Lcom/android/server/wifi/coex/DefaultChannels;-><init>()V

    .line 46
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 48
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_4a

    if-eq v1, v3, :cond_4a

    .line 50
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 51
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 52
    const-string v2, "default2g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 53
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 55
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/DefaultChannels;->setDefault2g(I)V

    goto :goto_8

    .line 56
    :cond_32
    const-string v2, "default5g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    .line 57
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 59
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/DefaultChannels;->setDefault5g(I)V

    goto :goto_8

    .line 61
    :cond_46
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_4a
    if-ne v1, v3, :cond_4d

    return-object v0

    .line 65
    :cond_4d
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "DefaultChannels is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getDefault2g()I
    .registers 1

    .line 8
    iget-object p0, p0, Lcom/android/server/wifi/coex/DefaultChannels;->default2g:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 11
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getDefault5g()I
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/android/server/wifi/coex/DefaultChannels;->default5g:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 29
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method hasDefault2g()Z
    .registers 1

    .line 15
    iget-object p0, p0, Lcom/android/server/wifi/coex/DefaultChannels;->default2g:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method hasDefault5g()Z
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/android/server/wifi/coex/DefaultChannels;->default5g:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method public setDefault2g(I)V
    .registers 2

    .line 22
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/coex/DefaultChannels;->default2g:Ljava/lang/Integer;

    return-void
.end method

.method public setDefault5g(I)V
    .registers 2

    .line 40
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/coex/DefaultChannels;->default5g:Ljava/lang/Integer;

    return-void
.end method
