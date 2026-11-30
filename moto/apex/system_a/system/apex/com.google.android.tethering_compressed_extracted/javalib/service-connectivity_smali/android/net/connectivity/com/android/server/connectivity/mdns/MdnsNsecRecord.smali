.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.source "MdnsNsecRecord.java"


# instance fields
.field private mNextDomain:[Ljava/lang/String;

.field private mTypes:[I


# direct methods
.method public constructor <init>([Ljava/lang/String;JZJ[Ljava/lang/String;[I)V
    .registers 19

    move-object/from16 v0, p8

    const/16 v3, 0x2f

    const/4 v4, 0x1

    move-object v1, p0

    move-object v2, p1

    move-wide v5, p2

    move v7, p4

    move-wide v8, p5

    .line 48
    invoke-direct/range {v1 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    move-object/from16 p1, p7

    .line 49
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mNextDomain:[Ljava/lang/String;

    .line 50
    array-length p1, v0

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    .line 51
    invoke-static {p1}, Ljava/util/Arrays;->sort([I)V

    .line 52
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V
    .registers 5

    const/16 v0, 0x2f

    .line 43
    invoke-direct {p0, p1, v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V

    return-void
.end method

.method private readTypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)[I
    .registers 11

    .line 71
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, -0x1

    .line 73
    :goto_6
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->getRemaining()I

    move-result v1

    if-lez v1, :cond_79

    .line 74
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt8()I

    move-result v1

    if-le v1, v0, :cond_5d

    .line 80
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readUInt8()I

    move-result v0

    const/16 v2, 0x20

    if-gt v0, v2, :cond_49

    if-lez v0, :cond_49

    .line 84
    new-array v2, v0, [B

    .line 85
    invoke-virtual {p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readBytes([B)V

    const/4 v3, 0x0

    move v4, v3

    :goto_23
    if-ge v4, v0, :cond_47

    .line 88
    aget-byte v5, v2, v4

    move v6, v3

    :goto_28
    const/16 v7, 0x8

    if-ge v6, v7, :cond_44

    rsub-int/lit8 v7, v6, 0x7

    const/4 v8, 0x1

    shl-int v7, v8, v7

    and-int/2addr v7, v5

    if-eqz v7, :cond_41

    mul-int/lit16 v7, v1, 0x100

    mul-int/lit8 v8, v4, 0x8

    add-int/2addr v7, v8

    add-int/2addr v7, v6

    .line 91
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_41
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    :cond_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_47
    move v0, v1

    goto :goto_6

    .line 82
    :cond_49
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Invalid bitmap length: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 76
    :cond_5d
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Unordered block number: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " after "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 97
    :cond_79
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p0

    return-object p0
.end method

.method private writeTypeBlock(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;III)V
    .registers 11

    .line 136
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    aget v0, v0, p2

    div-int/lit16 v0, v0, 0x100

    .line 137
    new-array v1, p4, [B

    :goto_8
    if-gt p2, p3, :cond_22

    .line 139
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    aget v2, v2, p2

    rem-int/lit16 v2, v2, 0x100

    .line 140
    div-int/lit8 v3, v2, 0x8

    aget-byte v4, v1, v3

    rem-int/lit8 v2, v2, 0x8

    rsub-int/lit8 v2, v2, 0x7

    const/4 v5, 0x1

    shl-int v2, v5, v2

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v1, v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_8

    .line 142
    :cond_22
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt8(I)V

    .line 143
    invoke-virtual {p1, p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeUInt8(I)V

    .line 144
    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeBytes([B)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 165
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 169
    :cond_a
    invoke-super {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mNextDomain:[Ljava/lang/String;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mNextDomain:[Ljava/lang/String;

    .line 170
    invoke-static {v1, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    .line 172
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p0

    if-eqz p0, :cond_27

    return v0

    :cond_27
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 155
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mNextDomain:[Ljava/lang/String;

    .line 156
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsLabelsUpperCase([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    .line 157
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 155
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 3

    .line 65
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;->readLabels()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mNextDomain:[Ljava/lang/String;

    .line 66
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->readTypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)[I

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NSEC: NextDomain: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "."

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mNextDomain:[Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Types "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    .line 150
    invoke-static {p0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 9

    .line 104
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mNextDomain:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;->writeLabels([Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v0

    move v3, v2

    move v4, v3

    .line 112
    :goto_a
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->mTypes:[I

    array-length v6, v5

    if-ge v2, v6, :cond_2c

    .line 113
    aget v5, v5, v2

    div-int/lit16 v6, v5, 0x100

    .line 114
    rem-int/lit16 v5, v5, 0x100

    .line 117
    div-int/lit8 v5, v5, 0x8

    if-ltz v1, :cond_22

    if-eq v6, v1, :cond_22

    add-int/lit8 v1, v2, -0x1

    .line 121
    invoke-direct {p0, p1, v3, v1, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->writeTypeBlock(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;III)V

    move v4, v0

    move v3, v2

    :cond_22
    add-int/lit8 v5, v5, 0x1

    .line 125
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v2, v2, 0x1

    move v1, v6

    goto :goto_a

    :cond_2c
    if-ltz v1, :cond_34

    .line 130
    array-length v0, v5

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0, p1, v3, v0, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsNsecRecord;->writeTypeBlock(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;III)V

    :cond_34
    return-void
.end method
