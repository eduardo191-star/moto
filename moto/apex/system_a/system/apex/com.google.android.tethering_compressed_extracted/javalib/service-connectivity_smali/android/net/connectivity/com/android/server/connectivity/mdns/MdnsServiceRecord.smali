.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.source "MdnsServiceRecord.java"


# instance fields
.field private serviceHost:[Ljava/lang/String;

.field private servicePort:I

.field private servicePriority:I

.field private serviceWeight:I


# direct methods
.method public constructor <init>([Ljava/lang/String;JZJIII[Ljava/lang/String;)V
    .registers 20

    const/16 v2, 0x21

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move v6, p4

    move-wide v7, p5

    .line 58
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    move/from16 p1, p7

    .line 60
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    move/from16 p1, p8

    .line 61
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    move/from16 p1, p9

    .line 62
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    move-object/from16 p1, p10

    .line 63
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 5

    const/16 v0, 0x21

    .line 46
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

    const/16 v2, 0x21

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 50
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 160
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 163
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    .line 165
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    iget v3, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    if-ne p1, v3, :cond_30

    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    iget v3, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    if-ne p1, v3, :cond_30

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    .line 168
    invoke-static {p1, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_30

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    iget p1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    if-ne p0, p1, :cond_30

    return v0

    :cond_30
    return v2
.end method

.method public getServiceHost()[Ljava/lang/String;
    .registers 1

    .line 73
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    return-object p0
.end method

.method public getServicePort()I
    .registers 1

    .line 68
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    return p0
.end method

.method public getServicePriority()I
    .registers 1

    .line 78
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    return p0
.end method

.method public getServiceWeight()I
    .registers 1

    .line 83
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 149
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    .line 150
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    .line 151
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsLabelsUpperCase([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    .line 152
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 150
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 3

    .line 122
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    .line 123
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    .line 124
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    .line 125
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readLabels()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 138
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    .line 141
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->labelsToString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    .line 142
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    .line 143
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    .line 144
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 138
    const-string v1, "SRV: %s:%d (prio=%d, weight=%d)"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 3

    .line 130
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePriority:I

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 131
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceWeight:I

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 132
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->servicePort:I

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt16(I)V

    .line 133
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->serviceHost:[Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeLabels([Ljava/lang/String;)V

    return-void
.end method
