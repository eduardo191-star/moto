.class public final Lcom/motorola/data/event/api/Segment;
.super Ljava/lang/Object;
.source "Segment.java"

# interfaces
.implements Lcom/motorola/data/event/api/IEvent$ISegment;


# instance fields
.field private blacklist _positionedSegAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist _segNVAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist _segSerializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

.field private blacklist _segmentName:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "segmentName"    # Ljava/lang/String;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segmentName:Ljava/lang/String;

    .line 27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/motorola/data/event/api/Segment;->_positionedSegAttributes:Ljava/util/List;

    .line 28
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lcom/motorola/data/event/api/Segment;->_segNVAttributes:Ljava/util/Map;

    .line 29
    sget-object v1, Lcom/motorola/data/event/api/IEvent$Serialization;->NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

    iput-object v1, p0, Lcom/motorola/data/event/api/Segment;->_segSerializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 37
    if-nez p1, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr v0, v1

    if-nez v0, :cond_28

    .line 40
    iput-object p1, p0, Lcom/motorola/data/event/api/Segment;->_segmentName:Ljava/lang/String;

    .line 41
    return-void

    .line 38
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Segment:Segment: segmentName cannot be null or empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 168
    iget-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segSerializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    sget-object v1, Lcom/motorola/data/event/api/IEvent$Serialization;->NAME_VALUE_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    invoke-static {v0, v1}, Lcom/motorola/data/event/api/Utils;->getSerializationType(Lcom/motorola/data/event/api/IEvent$Serialization;Lcom/motorola/data/event/api/IEvent$Serialization;)Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segSerializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 170
    if-eqz p1, :cond_14

    if-eqz p2, :cond_14

    .line 174
    iget-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segNVAttributes:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    return-void

    .line 171
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Segment:setValue: name or value in name-value pair cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist setPositionAttribute(ILjava/lang/Object;)V
    .registers 8
    .param p1, "position"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 273
    iget-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segSerializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    sget-object v1, Lcom/motorola/data/event/api/IEvent$Serialization;->POSITION_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    invoke-static {v0, v1}, Lcom/motorola/data/event/api/Utils;->getSerializationType(Lcom/motorola/data/event/api/IEvent$Serialization;Lcom/motorola/data/event/api/IEvent$Serialization;)Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segSerializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 275
    if-eqz p2, :cond_3c

    .line 278
    const/4 v0, 0x1

    if-lt p1, v0, :cond_34

    .line 284
    add-int/lit8 v0, p1, -0x1

    .line 287
    .local v0, "pos":I
    iget-object v1, p0, Lcom/motorola/data/event/api/Segment;->_positionedSegAttributes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_2e

    .line 289
    iget-object v1, p0, Lcom/motorola/data/event/api/Segment;->_positionedSegAttributes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int v1, v0, v1

    .line 290
    .local v1, "numInsert":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_22
    if-gt v2, v1, :cond_2e

    .line 291
    iget-object v3, p0, Lcom/motorola/data/event/api/Segment;->_positionedSegAttributes:Ljava/util/List;

    const-string v4, ""

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 290
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 294
    .end local v1    # "numInsert":I
    .end local v2    # "i":I
    :cond_2e
    iget-object v1, p0, Lcom/motorola/data/event/api/Segment;->_positionedSegAttributes:Ljava/util/List;

    invoke-interface {v1, v0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 279
    .end local v0    # "pos":I
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Segment:setValue: position to be inserted in has to be 1 or higher"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 276
    :cond_3c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Segment:setValue: value in name-value pair cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist getNVAttributes()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segNVAttributes:Ljava/util/Map;

    return-object v0
.end method

.method public blacklist getPositionBasedAttributes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/motorola/data/event/api/Segment;->_positionedSegAttributes:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getSegmentName()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segmentName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;
    .registers 2

    .line 77
    iget-object v0, p0, Lcom/motorola/data/event/api/Segment;->_segSerializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    return-object v0
.end method

.method public blacklist setValue(ID)V
    .registers 5
    .param p1, "position"    # I
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 222
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setPositionAttribute(ILjava/lang/Object;)V

    .line 223
    return-void
.end method

.method public blacklist setValue(II)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 186
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setPositionAttribute(ILjava/lang/Object;)V

    .line 187
    return-void
.end method

.method public blacklist setValue(IJ)V
    .registers 5
    .param p1, "position"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 198
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setPositionAttribute(ILjava/lang/Object;)V

    .line 199
    return-void
.end method

.method public blacklist setValue(ILjava/lang/String;)V
    .registers 3
    .param p1, "position"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 210
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setPositionAttribute(ILjava/lang/Object;)V

    .line 211
    return-void
.end method

.method public blacklist setValue(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "position"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 251
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setPositionAttribute(ILjava/lang/Object;)V

    .line 252
    return-void
.end method

.method public blacklist setValue(ILjava/util/HashMap;)V
    .registers 3
    .param p1, "position"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 269
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setPositionAttribute(ILjava/lang/Object;)V

    .line 270
    return-void
.end method

.method public blacklist setValue(IZ)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 234
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setPositionAttribute(ILjava/lang/Object;)V

    .line 235
    return-void
.end method

.method public blacklist setValue(Ljava/lang/String;D)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 121
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 122
    return-void
.end method

.method public blacklist setValue(Ljava/lang/String;I)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 99
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 100
    return-void
.end method

.method public blacklist setValue(Ljava/lang/String;J)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 88
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    return-void
.end method

.method public blacklist setValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 110
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 111
    return-void
.end method

.method public blacklist setValue(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 148
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 149
    return-void
.end method

.method public blacklist setValue(Ljava/lang/String;Ljava/util/HashMap;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 164
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 165
    return-void
.end method

.method public blacklist setValue(Ljava/lang/String;Z)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 132
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Segment;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 133
    return-void
.end method
