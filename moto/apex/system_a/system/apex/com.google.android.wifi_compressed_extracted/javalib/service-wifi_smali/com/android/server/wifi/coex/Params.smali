.class public Lcom/android/server/wifi/coex/Params;
.super Ljava/lang/Object;
.source "Params.java"


# instance fields
.field private defaultChannels:Lcom/android/server/wifi/coex/DefaultChannels;

.field private harmonicParams2g:Lcom/android/server/wifi/coex/HarmonicParams;

.field private harmonicParams5g:Lcom/android/server/wifi/coex/HarmonicParams;

.field private intermodParams2g:Lcom/android/server/wifi/coex/IntermodParams;

.field private intermodParams5g:Lcom/android/server/wifi/coex/IntermodParams;

.field private neighborThresholds:Lcom/android/server/wifi/coex/NeighborThresholds;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/Params;
    .registers 5

    .line 102
    new-instance v0, Lcom/android/server/wifi/coex/Params;

    invoke-direct {v0}, Lcom/android/server/wifi/coex/Params;-><init>()V

    .line 104
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 106
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_82

    if-eq v1, v3, :cond_82

    .line 108
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 109
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 110
    const-string v2, "neighborThresholds"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 111
    invoke-static {p0}, Lcom/android/server/wifi/coex/NeighborThresholds;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/NeighborThresholds;

    move-result-object v1

    .line 112
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Params;->setNeighborThresholds(Lcom/android/server/wifi/coex/NeighborThresholds;)V

    goto :goto_8

    .line 113
    :cond_2e
    const-string v2, "harmonicParams2g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 114
    invoke-static {p0}, Lcom/android/server/wifi/coex/HarmonicParams;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/HarmonicParams;

    move-result-object v1

    .line 115
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Params;->setHarmonicParams2g(Lcom/android/server/wifi/coex/HarmonicParams;)V

    goto :goto_8

    .line 116
    :cond_3e
    const-string v2, "harmonicParams5g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 117
    invoke-static {p0}, Lcom/android/server/wifi/coex/HarmonicParams;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/HarmonicParams;

    move-result-object v1

    .line 118
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Params;->setHarmonicParams5g(Lcom/android/server/wifi/coex/HarmonicParams;)V

    goto :goto_8

    .line 119
    :cond_4e
    const-string v2, "intermodParams2g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5e

    .line 120
    invoke-static {p0}, Lcom/android/server/wifi/coex/IntermodParams;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/IntermodParams;

    move-result-object v1

    .line 121
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Params;->setIntermodParams2g(Lcom/android/server/wifi/coex/IntermodParams;)V

    goto :goto_8

    .line 122
    :cond_5e
    const-string v2, "intermodParams5g"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 123
    invoke-static {p0}, Lcom/android/server/wifi/coex/IntermodParams;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/IntermodParams;

    move-result-object v1

    .line 124
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Params;->setIntermodParams5g(Lcom/android/server/wifi/coex/IntermodParams;)V

    goto :goto_8

    .line 125
    :cond_6e
    const-string v2, "defaultChannels"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7e

    .line 126
    invoke-static {p0}, Lcom/android/server/wifi/coex/DefaultChannels;->read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/wifi/coex/DefaultChannels;

    move-result-object v1

    .line 127
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/Params;->setDefaultChannels(Lcom/android/server/wifi/coex/DefaultChannels;)V

    goto :goto_8

    .line 129
    :cond_7e
    invoke-static {p0}, Lcom/android/server/wifi/coex/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_82
    if-ne v1, v3, :cond_85

    return-object v0

    .line 133
    :cond_85
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "Params is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getDefaultChannels()Lcom/android/server/wifi/coex/DefaultChannels;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/android/server/wifi/coex/Params;->defaultChannels:Lcom/android/server/wifi/coex/DefaultChannels;

    return-object p0
.end method

.method public getHarmonicParams2g()Lcom/android/server/wifi/coex/HarmonicParams;
    .registers 1

    .line 27
    iget-object p0, p0, Lcom/android/server/wifi/coex/Params;->harmonicParams2g:Lcom/android/server/wifi/coex/HarmonicParams;

    return-object p0
.end method

.method public getHarmonicParams5g()Lcom/android/server/wifi/coex/HarmonicParams;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/server/wifi/coex/Params;->harmonicParams5g:Lcom/android/server/wifi/coex/HarmonicParams;

    return-object p0
.end method

.method public getIntermodParams2g()Lcom/android/server/wifi/coex/IntermodParams;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/android/server/wifi/coex/Params;->intermodParams2g:Lcom/android/server/wifi/coex/IntermodParams;

    return-object p0
.end method

.method public getNeighborThresholds()Lcom/android/server/wifi/coex/NeighborThresholds;
    .registers 1

    .line 12
    iget-object p0, p0, Lcom/android/server/wifi/coex/Params;->neighborThresholds:Lcom/android/server/wifi/coex/NeighborThresholds;

    return-object p0
.end method

.method public setDefaultChannels(Lcom/android/server/wifi/coex/DefaultChannels;)V
    .registers 2

    .line 98
    iput-object p1, p0, Lcom/android/server/wifi/coex/Params;->defaultChannels:Lcom/android/server/wifi/coex/DefaultChannels;

    return-void
.end method

.method public setHarmonicParams2g(Lcom/android/server/wifi/coex/HarmonicParams;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lcom/android/server/wifi/coex/Params;->harmonicParams2g:Lcom/android/server/wifi/coex/HarmonicParams;

    return-void
.end method

.method public setHarmonicParams5g(Lcom/android/server/wifi/coex/HarmonicParams;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/android/server/wifi/coex/Params;->harmonicParams5g:Lcom/android/server/wifi/coex/HarmonicParams;

    return-void
.end method

.method public setIntermodParams2g(Lcom/android/server/wifi/coex/IntermodParams;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/android/server/wifi/coex/Params;->intermodParams2g:Lcom/android/server/wifi/coex/IntermodParams;

    return-void
.end method

.method public setIntermodParams5g(Lcom/android/server/wifi/coex/IntermodParams;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lcom/android/server/wifi/coex/Params;->intermodParams5g:Lcom/android/server/wifi/coex/IntermodParams;

    return-void
.end method

.method public setNeighborThresholds(Lcom/android/server/wifi/coex/NeighborThresholds;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/android/server/wifi/coex/Params;->neighborThresholds:Lcom/android/server/wifi/coex/NeighborThresholds;

    return-void
.end method
