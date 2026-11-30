.class public final Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;
.super Ljava/lang/Object;
.source "CheckinSegmentWrapper.java"


# instance fields
.field segment:Lcom/motorola/data/event/api/Segment;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "segmentName"    # Ljava/lang/String;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    .line 40
    new-instance v0, Lcom/motorola/data/event/api/Segment;

    invoke-direct {v0, p1}, Lcom/motorola/data/event/api/Segment;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    .line 41
    return-void
.end method


# virtual methods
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

    .line 61
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Segment;->getNVAttributes()Ljava/util/Map;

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

    .line 65
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Segment;->getPositionBasedAttributes()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getSegment()Ljava/lang/Object;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    return-object v0
.end method

.method public getSegmentName()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Segment;->getSegmentName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0}, Lcom/motorola/data/event/api/Segment;->getSerializationType()Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v0

    return-object v0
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

    .line 213
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Segment;->setValue(ID)V

    .line 214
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

    .line 177
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(II)V

    .line 178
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

    .line 189
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Segment;->setValue(IJ)V

    .line 190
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

    .line 201
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(ILjava/lang/String;)V

    .line 202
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

    .line 241
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(ILjava/util/ArrayList;)V

    .line 242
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

    .line 258
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(ILjava/util/HashMap;)V

    .line 259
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

    .line 224
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(IZ)V

    .line 225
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

    .line 119
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Segment;->setValue(Ljava/lang/String;D)V

    .line 120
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

    .line 93
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(Ljava/lang/String;I)V

    .line 94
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

    .line 82
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/data/event/api/Segment;->setValue(Ljava/lang/String;J)V

    .line 83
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

    .line 106
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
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

    .line 148
    .local p2, "value":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 149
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

    .line 165
    .local p2, "value":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 166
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

    .line 132
    iget-object v0, p0, Lcom/motorola/android/checkin/provider/CheckinSegmentWrapper;->segment:Lcom/motorola/data/event/api/Segment;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/data/event/api/Segment;->setValue(Ljava/lang/String;Z)V

    .line 133
    return-void
.end method
