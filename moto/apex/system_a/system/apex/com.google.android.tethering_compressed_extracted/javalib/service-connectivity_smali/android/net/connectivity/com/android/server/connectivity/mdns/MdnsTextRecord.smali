.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.source "MdnsTextRecord.java"


# instance fields
.field private entries:Ljava/util/List;


# direct methods
.method public constructor <init>([Ljava/lang/String;JZJLjava/util/List;)V
    .registers 17

    const/16 v2, 0x10

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move v6, p4

    move-wide v7, p5

    .line 50
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    move-object/from16 p1, p7

    .line 52
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 5

    const/16 v0, 0x10

    .line 39
    invoke-direct {p0, p1, v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Z)V
    .registers 12

    if-eqz p2, :cond_6

    const p2, 0x8000

    goto :goto_7

    :cond_6
    const/4 p2, 0x0

    :goto_7
    or-int/lit8 v3, p2, 0x1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/16 v2, 0x10

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 43
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    return-void
.end method

.method private isEmpty()Z
    .registers 4

    .line 90
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    const/4 v1, 0x1

    if-eqz v0, :cond_24

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    .line 93
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_23

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_23

    goto :goto_24

    :cond_23
    return v2

    :cond_24
    :goto_24
    return v1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 120
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 123
    :cond_a
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    return v2

    .line 133
    :cond_11
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_21

    move-object v1, p1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_21

    return v0

    .line 136
    :cond_21
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getEntries()Ljava/util/List;
    .registers 1

    .line 66
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 112
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 p0, 0x0

    goto :goto_18

    :cond_e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    :goto_18
    add-int/2addr v0, p0

    return v0
.end method

.method protected readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 4

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    .line 72
    :cond_7
    :goto_7
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->getRemaining()I

    move-result v0

    if-lez v0, :cond_19

    .line 73
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readTextEntry()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 75
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_19
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TXT: {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    if-eqz p0, :cond_24

    .line 101
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    const/16 v2, 0x20

    .line 102
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_f

    .line 105
    :cond_24
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 3

    .line 82
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;->entries:Ljava/util/List;

    if-eqz p0, :cond_18

    .line 83
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    .line 84
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeTextEntry(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;)V

    goto :goto_8

    :cond_18
    return-void
.end method
