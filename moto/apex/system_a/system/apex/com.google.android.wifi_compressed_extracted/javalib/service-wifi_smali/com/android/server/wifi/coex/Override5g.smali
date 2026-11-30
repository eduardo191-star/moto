.class public Lcom/android/server/wifi/coex/Override5g;
.super Ljava/lang/Object;
.source "Override5g.java"


# instance fields
.field private category:Ljava/util/List;

.field private channel:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Override5g;
    .registers 5

    .line 22
    new-instance v0, Lcom/android/server/wifi/coex/Override5g;

    invoke-direct {v0}, Lcom/android/server/wifi/coex/Override5g;-><init>()V

    .line 24
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 26
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_56

    if-eq v1, v3, :cond_56

    .line 28
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 29
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 30
    const-string v2, "category"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 31
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 32
    invoke-static {v1}, Lcom/android/server/wifi/coex/OverrideCategory5g;->fromString(Ljava/lang/String;)Lcom/android/server/wifi/coex/OverrideCategory5g;

    move-result-object v1

    .line 33
    invoke-virtual {v0}, Lcom/android/server/wifi/coex/Override5g;->getCategory()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 34
    :cond_36
    const-string v2, "channel"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    .line 35
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 36
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 37
    invoke-virtual {v0}, Lcom/android/server/wifi/coex/Override5g;->getChannel()Ljava/util/List;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 39
    :cond_52
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_56
    if-ne v1, v3, :cond_59

    return-object v0

    .line 43
    :cond_59
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "Override5g is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getCategory()Ljava/util/List;
    .registers 2

    .line 8
    iget-object v0, p0, Lcom/android/server/wifi/coex/Override5g;->category:Ljava/util/List;

    if-nez v0, :cond_b

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/Override5g;->category:Ljava/util/List;

    .line 11
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/coex/Override5g;->category:Ljava/util/List;

    return-object p0
.end method

.method public getChannel()Ljava/util/List;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/android/server/wifi/coex/Override5g;->channel:Ljava/util/List;

    if-nez v0, :cond_b

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/Override5g;->channel:Ljava/util/List;

    .line 18
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/coex/Override5g;->channel:Ljava/util/List;

    return-object p0
.end method
