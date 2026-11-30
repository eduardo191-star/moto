.class public final Lcom/motorola/android/checkin/provider/CheckinEventWrapper;
.super Ljava/lang/Object;
.source "CheckinEventWrapper.java"


# instance fields
.field ev:Lcom/motorola/data/event/api/Event;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    .line 46
    new-instance v0, Lcom/motorola/android/provider/CheckinEvent;

    invoke-direct {v0, p1, p2, p3}, Lcom/motorola/android/provider/CheckinEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    .line 47
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 13
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "eventName"    # Ljava/lang/String;
    .param p3, "version"    # Ljava/lang/String;
    .param p4, "timestamp"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    .line 59
    new-instance v0, Lcom/motorola/android/provider/CheckinEvent;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/motorola/android/provider/CheckinEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    iput-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    .line 60
    return-void
.end method


# virtual methods
.method public addSegment(Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;)V
    .registers 4
    .param p1, "segmentWrapper"    # Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;

    .line 194
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {p1}, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->getSegment()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, v1}, Lcom/motorola/data/event/api/Event;->addSegment(Lcom/motorola/data/event/api/Segment;)V

    .line 195
    return-void
.end method

.method public getApkName()Ljava/lang/String;
    .registers 2

    .line 113
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getApkName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getApkVerCode()Ljava/lang/String;
    .registers 2

    .line 122
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getApkVerCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEventName()Ljava/lang/String;
    .registers 2

    .line 131
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getEventName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeaderAttributes()Ljava/util/Map;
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

    .line 185
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getHeaderAttributes()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getNVAttributes()Ljava/util/Map;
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

    .line 154
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getNVAttributes()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getPositionBasedAttributes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getPositionBasedAttributes()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getSegments()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/motorola/data/event/api/Segment;",
            ">;"
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getSegments()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;
    .registers 2

    .line 141
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v0

    return-object v0
.end method

.method public getTagName()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getTagName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTimestamp()J
    .registers 3

    .line 77
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getTimestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTimezoneOffset()J
    .registers 3

    .line 86
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getTimezoneOffset()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUserid()Ljava/lang/String;
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getUserid()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Event;->getVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public publish(Ljava/lang/Object;)V
    .registers 3
    .param p1, "contentResolver"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/Exception;
        }
    .end annotation

    .line 499
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1}, Lcom/motorola/data/event/api/Event;->publish(Ljava/lang/Object;)V

    .line 500
    return-void
.end method

.method public setHeaderAttribute(Ljava/lang/String;J)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 224
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Event;->setHeaderAttribute(Ljava/lang/String;J)V

    .line 225
    return-void
.end method

.method public setHeaderAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setHeaderAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    return-void
.end method

.method public setValue(ID)V
    .registers 5
    .param p1, "position"    # I
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 429
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Event;->setValue(ID)V

    .line 430
    return-void
.end method

.method public setValue(II)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 375
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(II)V

    .line 376
    return-void
.end method

.method public setValue(IJ)V
    .registers 5
    .param p1, "position"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 393
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Event;->setValue(IJ)V

    .line 394
    return-void
.end method

.method public setValue(ILjava/lang/String;)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 411
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(ILjava/lang/String;)V

    .line 412
    return-void
.end method

.method public setValue(ILjava/util/ArrayList;)V
    .registers 4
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
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 466
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(ILjava/util/ArrayList;)V

    .line 467
    return-void
.end method

.method public setValue(ILjava/util/HashMap;)V
    .registers 4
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
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 487
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(ILjava/util/HashMap;)V

    .line 488
    return-void
.end method

.method public setValue(IZ)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 447
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(IZ)V

    .line 448
    return-void
.end method

.method public setValue(Ljava/lang/String;D)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 299
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Event;->setValue(Ljava/lang/String;D)V

    .line 300
    return-void
.end method

.method public setValue(Ljava/lang/String;I)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(Ljava/lang/String;I)V

    .line 262
    return-void
.end method

.method public setValue(Ljava/lang/String;J)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Event;->setValue(Ljava/lang/String;J)V

    .line 244
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 280
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4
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
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 336
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 337
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/util/HashMap;)V
    .registers 4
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
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 357
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 358
    return-void
.end method

.method public setValue(Ljava/lang/String;Z)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinEventWrapper;->ev:Lcom/motorola/data/event/api/Event;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Event;->setValue(Ljava/lang/String;Z)V

    .line 319
    return-void
.end method
