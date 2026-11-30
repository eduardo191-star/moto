.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.source "MdnsInetAddressRecord.java"


# instance fields
.field private inet4Address:Ljava/net/Inet4Address;

.field private inet6Address:Ljava/net/Inet6Address;


# direct methods
.method public constructor <init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 5

    .line 57
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;IZ)V
    .registers 13

    if-eqz p3, :cond_6

    const p3, 0x8000

    goto :goto_7

    :cond_6
    const/4 p3, 0x0

    :goto_7
    or-int/lit8 v3, p3, 0x1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .line 61
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;JZJLjava/net/InetAddress;)V
    .registers 19

    move-object/from16 v9, p7

    .line 68
    instance-of v10, v9, Ljava/net/Inet4Address;

    if-eqz v10, :cond_9

    const/4 v0, 0x1

    :goto_7
    move v2, v0

    goto :goto_c

    :cond_9
    const/16 v0, 0x1c

    goto :goto_7

    :goto_c
    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move v6, p4

    move-wide/from16 v7, p5

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    if-eqz v10, :cond_1e

    .line 71
    move-object v1, v9

    check-cast v1, Ljava/net/Inet4Address;

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    return-void

    .line 73
    :cond_1e
    move-object v1, v9

    check-cast v1, Ljava/net/Inet6Address;

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 150
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 154
    :cond_a
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    .line 155
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    .line 156
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v0

    :cond_27
    return v2
.end method

.method public getInet4Address()Ljava/net/Inet4Address;
    .registers 1

    .line 86
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    return-object p0
.end method

.method public getInet6Address()Ljava/net/Inet6Address;
    .registers 1

    .line 80
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 140
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    .line 141
    invoke-static {v1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    .line 142
    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 4

    .line 92
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v0

    const/16 v1, 0x1c

    if-ne v0, v1, :cond_b

    const/16 v0, 0x10

    goto :goto_c

    :cond_b
    const/4 v0, 0x4

    .line 95
    :goto_c
    new-array v0, v0, [B

    .line 96
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readBytes([B)V

    .line 98
    :try_start_11
    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p1

    .line 99
    instance-of v0, p1, Ljava/net/Inet4Address;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 100
    check-cast p1, Ljava/net/Inet4Address;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    .line 101
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    return-void

    .line 102
    :cond_21
    instance-of v0, p1, Ljava/net/Inet6Address;

    if-eqz v0, :cond_2c

    .line 103
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    .line 104
    check-cast p1, Ljava/net/Inet6Address;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    return-void

    .line 106
    :cond_2c
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    .line 107
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;
    :try_end_30
    .catch Ljava/net/UnknownHostException; {:try_start_11 .. :try_end_30} :catch_30

    :catch_30
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 130
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 131
    const-string v0, "A"

    goto :goto_c

    .line 130
    :cond_a
    const-string v0, "AAAA"

    .line 133
    :goto_c
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    filled-new-array {v0, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%s: Inet4Address: %s Inet6Address: %s"

    invoke-static {v1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 3

    .line 117
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet4Address:Ljava/net/Inet4Address;

    if-eqz v0, :cond_9

    .line 118
    invoke-virtual {v0}, Ljava/net/Inet4Address;->getAddress()[B

    move-result-object p0

    goto :goto_13

    .line 119
    :cond_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;->inet6Address:Ljava/net/Inet6Address;

    if-eqz p0, :cond_12

    .line 120
    invoke-virtual {p0}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object p0

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    if-eqz p0, :cond_18

    .line 123
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeBytes([B)V

    :cond_18
    return-void
.end method
