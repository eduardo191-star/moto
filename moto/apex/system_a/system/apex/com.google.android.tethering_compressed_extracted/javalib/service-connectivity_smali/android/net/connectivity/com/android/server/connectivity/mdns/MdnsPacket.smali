.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
.super Ljava/lang/Object;
.source "MdnsPacket.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;
    }
.end annotation


# instance fields
.field public final additionalRecords:Ljava/util/List;

.field public final answers:Ljava/util/List;

.field public final authorityRecords:Ljava/util/List;

.field public final flags:I

.field public final questions:Ljava/util/List;

.field public final transactionId:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(IILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 7

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->transactionId:I

    .line 59
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->flags:I

    .line 60
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->questions:Ljava/util/List;

    .line 61
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->answers:Ljava/util/List;

    .line 62
    invoke-static {p5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->authorityRecords:Ljava/util/List;

    .line 63
    invoke-static {p6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->additionalRecords:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(ILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 13

    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    .line 50
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(IILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static parse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
    .registers 4

    .line 86
    :try_start_0
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v0

    .line 87
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v1
    :try_end_8
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_8} :catch_d

    .line 92
    invoke-static {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parseRecordsSection(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;II)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move-result-object p0

    return-object p0

    :catch_d
    move-exception p0

    .line 89
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 v1, 0xc

    const-string v2, "Reached the end of the mDNS response unexpectedly."

    invoke-direct {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static parseRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
    .registers 6

    .line 138
    :try_start_0
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readLabels()[Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_c5

    const/16 v1, 0xc

    .line 146
    :try_start_6
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v2
    :try_end_a
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_a} :catch_bc

    const/4 v3, 0x1

    if-eq v2, v3, :cond_ac

    if-eq v2, v1, :cond_9c

    const/16 v1, 0x10

    if-eq v2, v1, :cond_8b

    const/16 v1, 0x19

    if-eq v2, v1, :cond_7a

    const/16 v1, 0x1c

    if-eq v2, v1, :cond_6a

    const/16 v1, 0x21

    if-eq v2, v1, :cond_59

    const/16 v1, 0x2f

    if-eq v2, v1, :cond_48

    const/16 v1, 0xff

    if-eq v2, v1, :cond_37

    .line 228
    :try_start_27
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->skipMdnsRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_2c

    const/4 p0, 0x0

    return-object p0

    :catch_2c
    move-exception p0

    .line 231
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 v0, 0xb

    const-string v1, "Failed to skip mDNS record."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 219
    :cond_37
    :try_start_37
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnyRecord;

    invoke-direct {p1, v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnyRecord;-><init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3c} :catch_3d

    return-object p1

    :catch_3d
    move-exception p0

    .line 221
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 v0, 0xe

    const-string v1, "Failed to read TYPE_ANY record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 210
    :cond_48
    :try_start_48
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;

    invoke-direct {v1, v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;-><init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4d} :catch_4e

    return-object v1

    :catch_4e
    move-exception p0

    .line 212
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 v0, 0xd

    const-string v1, "Failed to read NSEC record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 183
    :cond_59
    :try_start_59
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-direct {v1, v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;-><init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5e} :catch_5f

    return-object v1

    :catch_5f
    move-exception p0

    .line 185
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 v0, 0x8

    const-string v1, "Failed to read SRV record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 164
    :cond_6a
    :try_start_6a
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    invoke-direct {v2, v0, v1, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_6f} :catch_70

    return-object v2

    :catch_70
    move-exception p0

    .line 167
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/4 v0, 0x5

    const-string v1, "Failed to read AAAA record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 201
    :cond_7a
    :try_start_7a
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;

    invoke-direct {v1, v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsKeyRecord;-><init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_7a .. :try_end_7f} :catch_80

    return-object v1

    :catch_80
    move-exception p0

    .line 203
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 v0, 0xf

    const-string v1, "Failed to read KEY record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 192
    :cond_8b
    :try_start_8b
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    invoke-direct {v1, v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;-><init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8b .. :try_end_90} :catch_91

    return-object v1

    :catch_91
    move-exception p0

    .line 194
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 v0, 0xa

    const-string v1, "Failed to read TXT record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 174
    :cond_9c
    :try_start_9c
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    invoke-direct {v1, v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_a1
    .catch Ljava/io/IOException; {:try_start_9c .. :try_end_a1} :catch_a2

    return-object v1

    :catch_a2
    move-exception p0

    .line 176
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/4 v0, 0x6

    const-string v1, "Failed to read PTR record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 155
    :cond_ac
    :try_start_ac
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    invoke-direct {v1, v0, v3, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_b1} :catch_b2

    return-object v1

    :catch_b2
    move-exception p0

    .line 157
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/4 v0, 0x4

    const-string v1, "Failed to read A record from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_bc
    move-exception p0

    .line 148
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const-string v0, "Reached the end of the mDNS response unexpectedly."

    invoke-direct {p1, v1, v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_c5
    move-exception p0

    .line 140
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/4 v0, 0x3

    const-string v1, "Failed to read labels from mDNS response."

    invoke-direct {p1, v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static parseRecords(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;IZ)Ljava/util/ArrayList;
    .registers 6

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p1, :cond_14

    .line 125
    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parseRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 127
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_14
    return-object v0
.end method

.method public static parseRecordsSection(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;II)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
    .registers 15

    .line 103
    :try_start_0
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v0

    .line 104
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v1

    .line 105
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v2

    .line 106
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result v3

    const/4 v4, 0x1

    .line 108
    invoke-static {p0, v0, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parseRecords(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;IZ)Ljava/util/ArrayList;

    move-result-object v8

    const/4 v0, 0x0

    .line 109
    invoke-static {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parseRecords(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;IZ)Ljava/util/ArrayList;

    move-result-object v9

    .line 110
    invoke-static {p0, v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parseRecords(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;IZ)Ljava/util/ArrayList;

    move-result-object v10

    .line 111
    invoke-static {p0, v3, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;->parseRecords(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;IZ)Ljava/util/ArrayList;

    move-result-object v11

    .line 113
    new-instance v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move v7, p1

    move v6, p2

    invoke-direct/range {v5 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(IILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_29
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_29} :catch_2a

    return-object v5

    :catch_2a
    move-exception v0

    move-object p0, v0

    .line 115
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;

    const/16 p2, 0xc

    const-string v0, "Reached the end of the mDNS response unexpectedly."

    invoke-direct {p1, p2, v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static skipMdnsRecord(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 3

    const/4 v0, 0x2

    .line 240
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->skip(I)V

    if-eqz p1, :cond_7

    return-void

    :cond_7
    const/4 p1, 0x4

    .line 243
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->skip(I)V

    .line 244
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt16()I

    move-result p1

    .line 245
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->skip(I)V

    return-void
.end method
