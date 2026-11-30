.class public Lcom/android/server/wifi/coex/Override;
.super Ljava/lang/Object;
.source "Override.java"


# instance fields
.field private override2g:Lcom/android/server/wifi/coex/Override2g;

.field private override5g:Lcom/android/server/wifi/coex/Override5g;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Override;
    .registers 5

    .line 38
    new-instance v0, Lcom/android/server/wifi/coex/Override;

    invoke-direct {v0}, Lcom/android/server/wifi/coex/Override;-><init>()V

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
    const-string v2, "override2g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 47
    invoke-static {p0}, Lcom/android/server/wifi/coex/Override2g;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Override2g;

    move-result-object v1

    .line 48
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Override;->setOverride2g(Lcom/android/server/wifi/coex/Override2g;)V

    goto :goto_8

    .line 49
    :cond_2e
    const-string v2, "override5g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 50
    invoke-static {p0}, Lcom/android/server/wifi/coex/Override5g;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Override5g;

    move-result-object v1

    .line 51
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Override;->setOverride5g(Lcom/android/server/wifi/coex/Override5g;)V

    goto :goto_8

    .line 53
    :cond_3e
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_42
    if-ne v1, v3, :cond_45

    return-object v0

    .line 57
    :cond_45
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "Override is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getOverride2g()Lcom/android/server/wifi/coex/Override2g;
    .registers 1

    .line 8
    iget-object p0, p0, Lcom/android/server/wifi/coex/Override;->override2g:Lcom/android/server/wifi/coex/Override2g;

    return-object p0
.end method

.method public getOverride5g()Lcom/android/server/wifi/coex/Override5g;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/android/server/wifi/coex/Override;->override5g:Lcom/android/server/wifi/coex/Override5g;

    return-object p0
.end method

.method public setOverride2g(Lcom/android/server/wifi/coex/Override2g;)V
    .registers 2

    .line 19
    iput-object p1, p0, Lcom/android/server/wifi/coex/Override;->override2g:Lcom/android/server/wifi/coex/Override2g;

    return-void
.end method

.method public setOverride5g(Lcom/android/server/wifi/coex/Override5g;)V
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/android/server/wifi/coex/Override;->override5g:Lcom/android/server/wifi/coex/Override5g;

    return-void
.end method
