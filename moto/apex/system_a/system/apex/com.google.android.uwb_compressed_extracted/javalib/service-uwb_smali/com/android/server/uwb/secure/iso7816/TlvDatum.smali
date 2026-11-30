.class public Lcom/android/server/uwb/secure/iso7816/TlvDatum;
.super Ljava/lang/Object;
.source "TlvDatum.java"


# instance fields
.field public final subTlvData:Ljava/util/Map;

.field public final tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field public final value:[B


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;Lcom/android/server/uwb/secure/iso7816/TlvDatum;)V
    .registers 3

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 83
    invoke-virtual {p2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->toBytes()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    .line 84
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->subTlvData:Ljava/util/Map;

    .line 85
    iget-object p0, p2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    filled-new-array {p2}, [Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;Ljava/util/Map;)V
    .registers 5

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 66
    iput-object p2, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->subTlvData:Ljava/util/Map;

    const/4 p1, 0x0

    .line 68
    new-array p1, p1, [B

    .line 69
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_12
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 70
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    .line 71
    invoke-virtual {v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->toBytes()[B

    move-result-object v1

    filled-new-array {p1, v1}, [[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object p1

    goto :goto_28

    .line 75
    :cond_41
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V
    .registers 3

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 93
    iput-object p2, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    .line 94
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->subTlvData:Ljava/util/Map;

    return-void
.end method

.method private static lengthToBytes(II)[B
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_8d

    const/4 v2, 0x2

    if-eq p0, v2, :cond_80

    const/4 v3, 0x3

    if-eq p0, v3, :cond_6b

    const/4 v4, 0x4

    if-eq p0, v4, :cond_4e

    const/4 v5, 0x5

    if-ne p0, v5, :cond_35

    shr-int/lit8 p0, p1, 0x18

    .line 155
    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p0

    shr-int/lit8 v6, p1, 0x10

    .line 156
    invoke-static {v6}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result v6

    shr-int/lit8 v7, p1, 0x8

    .line 157
    invoke-static {v7}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result v7

    .line 158
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p1

    new-array v5, v5, [B

    const/16 v8, -0x7c

    aput-byte v8, v5, v0

    aput-byte p0, v5, v1

    aput-byte v6, v5, v2

    aput-byte v7, v5, v3

    aput-byte p1, v5, v4

    return-object v5

    .line 162
    :cond_35
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "length of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " not supported"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4e
    shr-int/lit8 p0, p1, 0x10

    .line 147
    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p0

    shr-int/lit8 v5, p1, 0x8

    .line 148
    invoke-static {v5}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result v5

    .line 149
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p1

    new-array v4, v4, [B

    const/16 v6, -0x7d

    aput-byte v6, v4, v0

    aput-byte p0, v4, v1

    aput-byte v5, v4, v2

    aput-byte p1, v4, v3

    return-object v4

    :cond_6b
    shr-int/lit8 p0, p1, 0x8

    .line 140
    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p0

    .line 141
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p1

    new-array v3, v3, [B

    const/16 v4, -0x7e

    aput-byte v4, v3, v0

    aput-byte p0, v3, v1

    aput-byte p1, v3, v2

    return-object v3

    .line 135
    :cond_80
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p0

    new-array p1, v2, [B

    const/16 v2, -0x7f

    aput-byte v2, p1, v0

    aput-byte p0, p1, v1

    return-object p1

    .line 131
    :cond_8d
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedIntToByte(I)B

    move-result p0

    new-array p1, v1, [B

    aput-byte p0, p1, v0

    return-object p1
.end method


# virtual methods
.method public toBytes()[B
    .registers 6

    .line 112
    iget-object v0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    array-length v0, v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    cmp-long v0, v0, v2

    if-lez v0, :cond_22

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The length of data is over limit for tag: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TlvDatum"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    :cond_22
    iget-object v0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    array-length v1, v0

    int-to-long v1, v1

    const-wide/32 v3, 0xffffff

    cmp-long v1, v1, v3

    if-lez v1, :cond_2f

    const/4 v1, 0x5

    goto :goto_4f

    .line 117
    :cond_2f
    array-length v1, v0

    int-to-long v1, v1

    const-wide/32 v3, 0xffff

    cmp-long v1, v1, v3

    if-lez v1, :cond_3a

    const/4 v1, 0x4

    goto :goto_4f

    .line 119
    :cond_3a
    array-length v1, v0

    int-to-long v1, v1

    const-wide/16 v3, 0xff

    cmp-long v1, v1, v3

    if-lez v1, :cond_44

    const/4 v1, 0x3

    goto :goto_4f

    .line 121
    :cond_44
    array-length v1, v0

    int-to-long v1, v1

    const-wide/16 v3, 0x7f

    cmp-long v1, v1, v3

    if-lez v1, :cond_4e

    const/4 v1, 0x2

    goto :goto_4f

    :cond_4e
    const/4 v1, 0x1

    .line 125
    :goto_4f
    iget-object v2, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object v2, v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    array-length v0, v0

    invoke-static {v1, v0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->lengthToBytes(II)[B

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    filled-new-array {v2, v0, p0}, [[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 169
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 170
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 172
    iget-object v2, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->tag:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object v2, v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;->literalValue:[B

    .line 173
    invoke-static {v2}, Lcom/android/server/uwb/util/Hex;->encode([B)Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-static {p0}, Lcom/android/server/uwb/util/Hex;->encode([B)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 172
    const-string v2, "TlvDatum : TAG=[%s], VALUE=[%s]"

    invoke-virtual {v1, v2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 175
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
