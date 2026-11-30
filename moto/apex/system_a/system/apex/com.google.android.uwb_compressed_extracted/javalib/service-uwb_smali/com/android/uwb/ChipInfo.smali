.class public Lcom/android/uwb/ChipInfo;
.super Ljava/lang/Object;
.source "ChipInfo.java"


# instance fields
.field private id:Ljava/lang/String;

.field private position:Lcom/android/uwb/Coordinates;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/uwb/ChipInfo;
    .registers 5

    .line 38
    new-instance v0, Lcom/android/uwb/ChipInfo;

    invoke-direct {v0}, Lcom/android/uwb/ChipInfo;-><init>()V

    .line 40
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 42
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_42

    if-eq v1, v3, :cond_42

    .line 44
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 45
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 46
    const-string v2, "id"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 47
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 49
    invoke-virtual {v0, v1}, Lcom/android/uwb/ChipInfo;->setId(Ljava/lang/String;)V

    goto :goto_8

    .line 50
    :cond_2e
    const-string v2, "position"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 51
    invoke-static {p0}, Lcom/android/uwb/Coordinates;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/uwb/Coordinates;

    move-result-object v1

    .line 52
    invoke-virtual {v0, v1}, Lcom/android/uwb/ChipInfo;->setPosition(Lcom/android/uwb/Coordinates;)V

    goto :goto_8

    .line 54
    :cond_3e
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_42
    if-ne v1, v3, :cond_45

    return-object v0

    .line 58
    :cond_45
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "ChipInfo is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .registers 1

    .line 8
    iget-object p0, p0, Lcom/android/uwb/ChipInfo;->id:Ljava/lang/String;

    return-object p0
.end method

.method public getPosition()Lcom/android/uwb/Coordinates;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/android/uwb/ChipInfo;->position:Lcom/android/uwb/Coordinates;

    return-object p0
.end method

.method public setId(Ljava/lang/String;)V
    .registers 2

    .line 19
    iput-object p1, p0, Lcom/android/uwb/ChipInfo;->id:Ljava/lang/String;

    return-void
.end method

.method public setPosition(Lcom/android/uwb/Coordinates;)V
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/android/uwb/ChipInfo;->position:Lcom/android/uwb/Coordinates;

    return-void
.end method
