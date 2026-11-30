.class public Lcom/android/uwb/ChipGroupInfo;
.super Ljava/lang/Object;
.source "ChipGroupInfo.java"


# instance fields
.field private chip:Ljava/util/List;

.field private sharedLib:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/uwb/ChipGroupInfo;
    .registers 5

    .line 30
    new-instance v0, Lcom/android/uwb/ChipGroupInfo;

    invoke-direct {v0}, Lcom/android/uwb/ChipGroupInfo;-><init>()V

    .line 32
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 34
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_46

    if-eq v1, v3, :cond_46

    .line 36
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 37
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 38
    const-string v2, "sharedLib"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 39
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-virtual {v0, v1}, Lcom/android/uwb/ChipGroupInfo;->setSharedLib(Ljava/lang/String;)V

    goto :goto_8

    .line 42
    :cond_2e
    const-string v2, "chip"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 43
    invoke-static {p0}, Lcom/android/uwb/ChipInfo;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/uwb/ChipInfo;

    move-result-object v1

    .line 44
    invoke-virtual {v0}, Lcom/android/uwb/ChipGroupInfo;->getChip()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 46
    :cond_42
    invoke-static {p0}, Lcom/android/uwb/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_46
    if-ne v1, v3, :cond_49

    return-object v0

    .line 50
    :cond_49
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "ChipGroupInfo is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getChip()Ljava/util/List;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/android/uwb/ChipGroupInfo;->chip:Ljava/util/List;

    if-nez v0, :cond_b

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/uwb/ChipGroupInfo;->chip:Ljava/util/List;

    .line 26
    :cond_b
    iget-object p0, p0, Lcom/android/uwb/ChipGroupInfo;->chip:Ljava/util/List;

    return-object p0
.end method

.method public setSharedLib(Ljava/lang/String;)V
    .registers 2

    .line 19
    iput-object p1, p0, Lcom/android/uwb/ChipGroupInfo;->sharedLib:Ljava/lang/String;

    return-void
.end method
