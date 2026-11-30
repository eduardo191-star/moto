.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.source "MdnsPointerRecord.java"


# instance fields
.field private pointer:[Ljava/lang/String;


# direct methods
.method public constructor <init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V
    .registers 17

    const/16 v2, 0xc

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move v6, p4

    move-wide v7, p5

    .line 47
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    move-object/from16 p1, p7

    .line 49
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 5

    const/16 v0, 0xc

    .line 36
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

    const/16 v2, 0xc

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 40
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 91
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 95
    :cond_a
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public getPointer()[Ljava/lang/String;
    .registers 1

    .line 54
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    return-object p0
.end method

.method public getSubtype()Ljava/lang/String;
    .registers 2

    .line 73
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->hasSubtype()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    :cond_c
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasSubtype()Z
    .registers 3

    .line 68
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    if-eqz p0, :cond_14

    array-length v0, p0

    const/4 v1, 0x2

    if-le v0, v1, :cond_14

    const/4 v0, 0x1

    aget-object p0, p0, v0

    const-string v1, "_sub"

    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    return v0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 83
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsLabelsUpperCase([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 2

    .line 59
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readLabels()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PTR: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->name:[Ljava/lang/String;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->labelsToString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->labelsToString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 2

    .line 64
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->pointer:[Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeLabels([Ljava/lang/String;)V

    return-void
.end method
