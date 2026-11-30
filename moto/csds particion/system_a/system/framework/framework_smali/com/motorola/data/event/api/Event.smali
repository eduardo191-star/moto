.class public abstract Lcom/motorola/data/event/api/Event;
.super Ljava/lang/Object;
.source "Event.java"

# interfaces
.implements Lcom/motorola/data/event/api/IEvent;


# instance fields
.field private blacklist _apkName:Ljava/lang/String;

.field private blacklist _apkVerCode:Ljava/lang/String;

.field private blacklist _eventNVAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist _eventName:Ljava/lang/String;

.field private blacklist _eventSegments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/motorola/data/event/api/Segment;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist _headerAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist _positionedEventAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist _serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

.field private blacklist _tag:Ljava/lang/String;

.field private blacklist _timestamp:J

.field private blacklist _timezoneoffset:J

.field private blacklist _userid:Ljava/lang/String;

.field private blacklist _version:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_headerAttributes:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventNVAttributes:Ljava/util/Map;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventSegments:Ljava/util/List;

    .line 30
    sget-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 56
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5d

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5d

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5d

    .line 61
    iput-object p1, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 63
    iput-object p3, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    .line 65
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    iget-wide v2, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    invoke-virtual {v1, v2, v3}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, p0, Lcom/motorola/data/event/api/Event;->_timezoneoffset:J

    .line 66
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    .line 67
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_apkName:Ljava/lang/String;

    .line 68
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_apkVerCode:Ljava/lang/String;

    .line 69
    return-void

    .line 57
    :cond_5d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:Event: tag, event type name, version cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 10
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .param p4, "timestamp"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_headerAttributes:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventNVAttributes:Ljava/util/Map;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventSegments:Ljava/util/List;

    .line 30
    sget-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 88
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5f

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5f

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5f

    const-wide/16 v1, 0x0

    cmp-long v1, p4, v1

    if-eqz v1, :cond_5f

    .line 94
    iput-object p1, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 95
    iput-object p2, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 96
    iput-object p3, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 97
    iput-wide p4, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    .line 98
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    iget-wide v2, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    invoke-virtual {v1, v2, v3}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, p0, Lcom/motorola/data/event/api/Event;->_timezoneoffset:J

    .line 99
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    .line 100
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_apkName:Ljava/lang/String;

    .line 101
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_apkVerCode:Ljava/lang/String;

    .line 102
    return-void

    .line 90
    :cond_5f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:Event: tag, event type name, version cannot be empty and timestamp value cannot be 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .param p4, "timestamp"    # J
    .param p6, "userid"    # Ljava/lang/String;
    .param p7, "apkName"    # Ljava/lang/String;
    .param p8, "apkVerCode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_headerAttributes:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventNVAttributes:Ljava/util/Map;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventSegments:Ljava/util/List;

    .line 30
    sget-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 166
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_70

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_70

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_70

    const-wide/16 v1, 0x0

    cmp-long v1, p4, v1

    if-eqz v1, :cond_70

    invoke-virtual {p7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_70

    invoke-virtual {p8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_70

    .line 173
    if-nez p6, :cond_54

    .line 174
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    goto :goto_56

    .line 176
    :cond_54
    iput-object p6, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    .line 178
    :goto_56
    iput-object p1, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 179
    iput-object p2, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 180
    iput-object p3, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 181
    iput-wide p4, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    .line 182
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    iget-wide v1, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/motorola/data/event/api/Event;->_timezoneoffset:J

    .line 183
    iput-object p7, p0, Lcom/motorola/data/event/api/Event;->_apkName:Ljava/lang/String;

    .line 184
    iput-object p8, p0, Lcom/motorola/data/event/api/Event;->_apkVerCode:Ljava/lang/String;

    .line 185
    return-void

    .line 169
    :cond_70
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:Event: tag, event type name, version,apkName or apkVerCode  string cannot be empty and timestamp value cannot be 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .param p4, "userid"    # Ljava/lang/String;
    .param p5, "apkName"    # Ljava/lang/String;
    .param p6, "apkVerCode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_headerAttributes:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    .line 28
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventNVAttributes:Ljava/util/Map;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventSegments:Ljava/util/List;

    .line 30
    sget-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 124
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6e

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6e

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6e

    invoke-virtual {p5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6e

    invoke-virtual {p6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6e

    .line 130
    if-nez p4, :cond_4e

    .line 131
    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    goto :goto_50

    .line 133
    :cond_4e
    iput-object p4, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    .line 135
    :goto_50
    iput-object p1, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    .line 136
    iput-object p2, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    .line 137
    iput-object p3, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    .line 138
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    .line 139
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    iget-wide v1, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/motorola/data/event/api/Event;->_timezoneoffset:J

    .line 140
    iput-object p5, p0, Lcom/motorola/data/event/api/Event;->_apkName:Ljava/lang/String;

    .line 141
    iput-object p6, p0, Lcom/motorola/data/event/api/Event;->_apkVerCode:Ljava/lang/String;

    .line 142
    return-void

    .line 126
    :cond_6e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:Event: tag, event type name, version,apkName or apkVerCode string cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 525
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    sget-object v1, Lcom/motorola/data/event/api/IEvent$Serialization;->NAME_VALUE_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    invoke-static {v0, v1}, Lcom/motorola/data/event/api/Utils;->getSerializationType(Lcom/motorola/data/event/api/IEvent$Serialization;Lcom/motorola/data/event/api/IEvent$Serialization;)Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 528
    if-eqz p1, :cond_14

    if-eqz p2, :cond_14

    .line 533
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventNVAttributes:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 534
    return-void

    .line 529
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:setValue: name or value in name-value pair cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist setPositionAttribute(ILjava/lang/Object;)V
    .registers 8
    .param p1, "position"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 660
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    sget-object v1, Lcom/motorola/data/event/api/IEvent$Serialization;->POSITION_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    invoke-static {v0, v1}, Lcom/motorola/data/event/api/Utils;->getSerializationType(Lcom/motorola/data/event/api/IEvent$Serialization;Lcom/motorola/data/event/api/IEvent$Serialization;)Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 663
    if-eqz p2, :cond_3c

    .line 667
    const/4 v0, 0x1

    if-lt p1, v0, :cond_34

    .line 673
    add-int/lit8 v0, p1, -0x1

    .line 677
    .local v0, "pos":I
    iget-object v1, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_2e

    .line 680
    iget-object v1, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int v1, v0, v1

    .line 681
    .local v1, "numInsert":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_22
    if-gt v2, v1, :cond_2e

    .line 682
    iget-object v3, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    const-string v4, ""

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 681
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 685
    .end local v1    # "numInsert":I
    .end local v2    # "i":I
    :cond_2e
    iget-object v1, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    invoke-interface {v1, v0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 686
    return-void

    .line 668
    .end local v0    # "pos":I
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:setValue: position to be inserted in has to be 1 or higher"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 664
    :cond_3c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:setValue: value for position based attribute cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist setSerializedSegments(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .registers 10
    .param p1, "serializedValue"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 796
    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/data/event/api/Segment;

    .line 797
    .local v1, "segment":Lcom/motorola/data/event/api/Segment;
    sget-object v2, Lcom/motorola/data/event/api/Event$1;->$SwitchMap$com$motorola$data$event$api$IEvent$Serialization:[I

    invoke-virtual {v1}, Lcom/motorola/data/event/api/Segment;->getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/data/event/api/IEvent$Serialization;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const-string v3, "["

    const-string v4, ";"

    packed-switch v2, :pswitch_data_ea

    goto/16 :goto_e1

    .line 820
    :pswitch_29
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/motorola/data/event/api/Segment;->getSegmentName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 823
    invoke-virtual {v1}, Lcom/motorola/data/event/api/Segment;->getPositionBasedAttributes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :goto_40
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 824
    .local v3, "value":Ljava/lang/Object;
    if-nez v3, :cond_50

    .line 825
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_69

    .line 827
    :cond_50
    invoke-static {v3}, Lcom/motorola/data/event/api/Utils;->getStringValueofObject(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 830
    .local v5, "stringValue":Ljava/lang/String;
    if-eqz v5, :cond_6a

    .line 833
    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_62

    .line 834
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_69

    .line 836
    :cond_62
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 839
    .end local v3    # "value":Ljava/lang/Object;
    .end local v5    # "stringValue":Ljava/lang/String;
    :goto_69
    goto :goto_40

    .line 831
    .restart local v3    # "value":Ljava/lang/Object;
    .restart local v5    # "stringValue":Ljava/lang/String;
    :cond_6a
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v6, "Event:getSerializedSegment Could not convert the input Object to string value for attribute at position:"

    invoke-direct {v4, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 801
    .end local v2    # "i$":Ljava/util/Iterator;
    .end local v3    # "value":Ljava/lang/Object;
    .end local v5    # "stringValue":Ljava/lang/String;
    :pswitch_72
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ID="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/motorola/data/event/api/Segment;->getSegmentName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 804
    invoke-virtual {v1}, Lcom/motorola/data/event/api/Segment;->getNVAttributes()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .restart local v2    # "i$":Ljava/util/Iterator;
    :goto_93
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_df

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 806
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/motorola/data/event/api/Utils;->getStringValueofObject(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 809
    .restart local v5    # "stringValue":Ljava/lang/String;
    if-eqz v5, :cond_c0

    .line 815
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 816
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 817
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "stringValue":Ljava/lang/String;
    goto :goto_93

    .line 810
    .restart local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v5    # "stringValue":Ljava/lang/String;
    :cond_c0
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Event:getSerializedSegment Could not convert the input Object to string value for attribute: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 818
    .end local v2    # "i$":Ljava/util/Iterator;
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "stringValue":Ljava/lang/String;
    :cond_df
    goto :goto_e1

    .line 799
    :pswitch_e0
    nop

    .line 843
    :cond_e1
    :goto_e1
    const-string v2, "]"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 844
    .end local v1    # "segment":Lcom/motorola/data/event/api/Segment;
    goto/16 :goto_8

    .line 845
    .end local v0    # "i$":Ljava/util/Iterator;
    :cond_e8
    return-object p1

    nop

    :pswitch_data_ea
    .packed-switch 0x1
        :pswitch_e0
        :pswitch_72
        :pswitch_29
    .end packed-switch
.end method


# virtual methods
.method public blacklist addSegment(Lcom/motorola/data/event/api/Segment;)V
    .registers 4
    .param p1, "segment"    # Lcom/motorola/data/event/api/Segment;

    .line 695
    if-eqz p1, :cond_8

    .line 700
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventSegments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 701
    return-void

    .line 696
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:addSegment: segment  cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getApkName()Ljava/lang/String;
    .registers 2

    .line 240
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_apkName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getApkVerCode()Ljava/lang/String;
    .registers 2

    .line 251
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_apkVerCode:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getEventName()Ljava/lang/String;
    .registers 2

    .line 260
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getHeaderAttributes()Ljava/util/Map;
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

    .line 305
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_headerAttributes:Ljava/util/Map;

    return-object v0
.end method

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

    .line 273
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventNVAttributes:Ljava/util/Map;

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

    .line 284
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_positionedEventAttributes:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getSegments()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/motorola/data/event/api/Segment;",
            ">;"
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_eventSegments:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;
    .registers 2

    .line 355
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_serializationType:Lcom/motorola/data/event/api/IEvent$Serialization;

    return-object v0
.end method

.method public blacklist getTagName()Ljava/lang/String;
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_tag:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getTimestamp()J
    .registers 3

    .line 202
    iget-wide v0, p0, Lcom/motorola/data/event/api/Event;->_timestamp:J

    return-wide v0
.end method

.method public blacklist getTimezoneOffset()J
    .registers 3

    .line 211
    iget-wide v0, p0, Lcom/motorola/data/event/api/Event;->_timezoneoffset:J

    return-wide v0
.end method

.method public blacklist getUserid()Ljava/lang/String;
    .registers 2

    .line 220
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getVersion()Ljava/lang/String;
    .registers 2

    .line 230
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_version:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist serializeEvent()Ljava/lang/StringBuilder;
    .registers 8

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 713
    .local v0, "serializedValue":Ljava/lang/StringBuilder;
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ID="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getEventName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "ver="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    const-string v1, "time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getTimestamp()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 717
    const-string v1, "timezoneoffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getTimezoneOffset()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 719
    const-string v1, "userid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getUserid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 720
    const-string v1, "apkname="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/motorola/data/event/api/Event;->_apkName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 721
    const-string v1, "apkvercode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/motorola/data/event/api/Event;->_apkVerCode:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 723
    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getHeaderAttributes()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    const-string v3, "="

    if-nez v1, :cond_eb

    .line 724
    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getHeaderAttributes()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_a1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_eb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 726
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/motorola/data/event/api/Utils;->getStringValueofObject(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 729
    .local v5, "stringValue":Ljava/lang/String;
    if-eqz v5, :cond_cc

    .line 735
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 736
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "stringValue":Ljava/lang/String;
    goto :goto_a1

    .line 730
    .restart local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v5    # "stringValue":Ljava/lang/String;
    :cond_cc
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Event:serializeEvent Could not convert the input Object to string value for header attribute: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 740
    .end local v1    # "i$":Ljava/util/Iterator;
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "stringValue":Ljava/lang/String;
    :cond_eb
    sget-object v1, Lcom/motorola/data/event/api/Event$1;->$SwitchMap$com$motorola$data$event$api$IEvent$Serialization:[I

    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v4

    invoke-virtual {v4}, Lcom/motorola/data/event/api/IEvent$Serialization;->ordinal()I

    move-result v4

    aget v1, v1, v4

    packed-switch v1, :pswitch_data_198

    goto/16 :goto_18e

    .line 759
    :pswitch_fc
    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getPositionBasedAttributes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .restart local v1    # "i$":Ljava/util/Iterator;
    :goto_104
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 760
    .local v3, "value":Ljava/lang/Object;
    if-nez v3, :cond_114

    .line 761
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_12d

    .line 763
    :cond_114
    invoke-static {v3}, Lcom/motorola/data/event/api/Utils;->getStringValueofObject(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 765
    .local v4, "stringValue":Ljava/lang/String;
    if-eqz v4, :cond_12e

    .line 768
    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_126

    .line 769
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_12d

    .line 771
    :cond_126
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 774
    .end local v3    # "value":Ljava/lang/Object;
    .end local v4    # "stringValue":Ljava/lang/String;
    :goto_12d
    goto :goto_104

    .line 766
    .restart local v3    # "value":Ljava/lang/Object;
    .restart local v4    # "stringValue":Ljava/lang/String;
    :cond_12e
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v5, "Event:serializeEvent Could not convert the input Object to string value for attribute at position:"

    invoke-direct {v2, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 744
    .end local v1    # "i$":Ljava/util/Iterator;
    .end local v3    # "value":Ljava/lang/Object;
    .end local v4    # "stringValue":Ljava/lang/String;
    :pswitch_136
    invoke-virtual {p0}, Lcom/motorola/data/event/api/Event;->getNVAttributes()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .restart local v1    # "i$":Ljava/util/Iterator;
    :goto_142
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 745
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/motorola/data/event/api/Utils;->getStringValueofObject(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 748
    .restart local v5    # "stringValue":Ljava/lang/String;
    if-eqz v5, :cond_16d

    .line 754
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 755
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 756
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "stringValue":Ljava/lang/String;
    goto :goto_142

    .line 749
    .restart local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v5    # "stringValue":Ljava/lang/String;
    :cond_16d
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Event:serializeEvent Could not convert the input Object to string value for attribute: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 757
    .end local v1    # "i$":Ljava/util/Iterator;
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v5    # "stringValue":Ljava/lang/String;
    :cond_18c
    goto :goto_18e

    .line 742
    :pswitch_18d
    nop

    .line 779
    :cond_18e
    :goto_18e
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 782
    invoke-direct {p0, v0}, Lcom/motorola/data/event/api/Event;->setSerializedSegments(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 784
    return-object v0

    nop

    :pswitch_data_198
    .packed-switch 0x1
        :pswitch_18d
        :pswitch_136
        :pswitch_fc
    .end packed-switch
.end method

.method public blacklist setApkName(Ljava/lang/String;)V
    .registers 2
    .param p1, "apkName"    # Ljava/lang/String;

    .line 334
    iput-object p1, p0, Lcom/motorola/data/event/api/Event;->_apkName:Ljava/lang/String;

    .line 335
    return-void
.end method

.method public blacklist setApkVerCode(Ljava/lang/String;)V
    .registers 2
    .param p1, "apkVerCode"    # Ljava/lang/String;

    .line 345
    iput-object p1, p0, Lcom/motorola/data/event/api/Event;->_apkVerCode:Ljava/lang/String;

    .line 346
    return-void
.end method

.method public blacklist setHeaderAttribute(Ljava/lang/String;J)V
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 390
    if-eqz p1, :cond_1a

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-eqz v0, :cond_1a

    .line 394
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_headerAttributes:Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    return-void

    .line 391
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:setHeaderAttribute: Header name or value field cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setHeaderAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 370
    if-eqz p1, :cond_18

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    if-eqz p2, :cond_18

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 375
    iget-object v0, p0, Lcom/motorola/data/event/api/Event;->_headerAttributes:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    return-void

    .line 372
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Event:setHeaderAttribute: Header name or value field cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setTimezoneOffset(J)V
    .registers 3
    .param p1, "offset"    # J

    .line 314
    iput-wide p1, p0, Lcom/motorola/data/event/api/Event;->_timezoneoffset:J

    .line 315
    return-void
.end method

.method public blacklist setUserid(Ljava/lang/String;)V
    .registers 2
    .param p1, "userid"    # Ljava/lang/String;

    .line 324
    iput-object p1, p0, Lcom/motorola/data/event/api/Event;->_userid:Ljava/lang/String;

    .line 325
    return-void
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

    .line 601
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setPositionAttribute(ILjava/lang/Object;)V

    .line 602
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

    .line 550
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setPositionAttribute(ILjava/lang/Object;)V

    .line 551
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

    .line 567
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setPositionAttribute(ILjava/lang/Object;)V

    .line 568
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

    .line 584
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Event;->setPositionAttribute(ILjava/lang/Object;)V

    .line 585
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

    .line 636
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Event;->setPositionAttribute(ILjava/lang/Object;)V

    .line 637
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

    .line 656
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Event;->setPositionAttribute(ILjava/lang/Object;)V

    .line 657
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

    .line 618
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setPositionAttribute(ILjava/lang/Object;)V

    .line 619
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

    .line 466
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 467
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

    .line 430
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 431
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

    .line 412
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 413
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

    .line 448
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Event;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 449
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

    .line 501
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Event;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 502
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

    .line 521
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1, p2}, Lcom/motorola/data/event/api/Event;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 522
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

    .line 484
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/motorola/data/event/api/Event;->setNVAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 485
    return-void
.end method
