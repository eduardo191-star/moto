.class public Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;
.super Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
.source "DnsHttpsRecord.java"


# static fields
.field public static final blacklist DEFAULT_PORT_VALUE:I = -0x1

.field public static final blacklist ZERO_LENGTH_TARGET_NAME:Ljava/lang/String; = "."


# instance fields
.field private final blacklist mSvcParams:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/connectivity/com/android/net/module/util/SvcParam;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSvcPriority:I

.field private final blacklist mTargetName:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(ILjava/nio/ByteBuffer;)V
    .registers 11
    .param p1, "rType"    # I
    .param p2, "buff"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 93
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;-><init>(ILjava/nio/ByteBuffer;)V

    .line 83
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    .line 95
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->nsType:I

    const/16 v1, 0x41

    if-ne v0, v1, :cond_dc

    .line 99
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->nsClass:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c1

    .line 103
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->getRR()[B

    move-result-object v0

    .line 104
    .local v0, "rdata":[B
    if-eqz v0, :cond_b9

    array-length v2, v0

    if-eqz v2, :cond_b9

    .line 108
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 109
    .local v2, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    invoke-static {v3}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v3

    iput v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcPriority:I

    .line 112
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 114
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    if-nez v3, :cond_3e

    .line 115
    const-string v1, "."

    iput-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    goto :goto_48

    .line 117
    :cond_3e
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 118
    const/4 v3, 0x0

    invoke-static {v2, v3, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacketUtils$DnsRecordParser;->parseName(Ljava/nio/ByteBuffer;IZ)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    .line 122
    :goto_48
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xff

    if-gt v1, v3, :cond_9a

    .line 129
    const/4 v1, -0x1

    .line 131
    .local v1, "previousKey":I
    :goto_53
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_99

    .line 132
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->parseSvcParam(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    move-result-object v3

    .line 133
    .local v3, "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result v4

    .line 134
    .local v4, "key":I
    iget-object v5, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->contains(I)Z

    move-result v5

    if-nez v5, :cond_7a

    .line 138
    if-le v4, v1, :cond_72

    .line 143
    iget-object v5, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    invoke-virtual {v5, v4, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 144
    move v1, v4

    .line 145
    .end local v3    # "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .end local v4    # "key":I
    goto :goto_53

    .line 139
    .restart local v3    # "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .restart local v4    # "key":I
    :cond_72
    new-instance v5, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string v6, "Invalid DnsHttpsRecord: keys must be in increasing order"

    invoke-direct {v5, v6}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 135
    :cond_7a
    new-instance v5, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid DnsHttpsRecord: key "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " is repeated"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 146
    .end local v3    # "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .end local v4    # "key":I
    :cond_99
    return-void

    .line 123
    .end local v1    # "previousKey":I
    :cond_9a
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to parse HTTPS target name, name size is too long: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    .line 125
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 105
    .end local v2    # "buf":Ljava/nio/ByteBuffer;
    :cond_b9
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string v2, "HTTPS rdata is empty"

    invoke-direct {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 100
    .end local v0    # "rdata":[B
    :cond_c1
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "incorrect nsClass: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->nsClass:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_dc
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "incorrect nsType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->nsType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist getAlpnIds()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 194
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    .line 195
    .local v0, "svcParamAlpn":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    if-eqz v0, :cond_1c

    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;

    if-nez v1, :cond_10

    goto :goto_1c

    .line 198
    :cond_10
    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;->getValue()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 196
    :cond_1c
    :goto_1c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public blacklist getDohPath()Ljava/lang/String;
    .registers 3

    .line 275
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    .line 276
    .local v0, "svcParamDohPath":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    if-eqz v0, :cond_18

    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;

    if-nez v1, :cond_10

    goto :goto_18

    .line 279
    :cond_10
    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;->getValue()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 277
    :cond_18
    :goto_18
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getEchConfigList()[B
    .registers 3

    .line 252
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;

    .line 253
    .local v0, "sp":Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;->getValue()[B

    move-result-object v1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    return-object v1
.end method

.method public blacklist getIpv4Hints()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 234
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    .line 235
    .local v0, "svcParamIpv4Hint":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    if-eqz v0, :cond_1c

    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;

    if-nez v1, :cond_10

    goto :goto_1c

    .line 238
    :cond_10
    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;->getValue()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 236
    :cond_1c
    :goto_1c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public blacklist getIpv6Hints()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 262
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    .line 263
    .local v0, "svcParamIpv6Hint":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    if-eqz v0, :cond_1c

    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;

    if-nez v1, :cond_10

    goto :goto_1c

    .line 266
    :cond_10
    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;->getValue()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 264
    :cond_1c
    :goto_1c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public blacklist getMandatory()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 185
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getOwnerName()Ljava/lang/String;
    .registers 2

    .line 175
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->dName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPort()I
    .registers 3

    .line 221
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    .line 222
    .local v0, "svcParamPort":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    if-eqz v0, :cond_1c

    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;

    if-nez v1, :cond_10

    goto :goto_1c

    .line 225
    :cond_10
    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;->getValue()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    .line 223
    :cond_1c
    :goto_1c
    const/4 v1, -0x1

    return v1
.end method

.method public blacklist getPriority()I
    .registers 2

    .line 154
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcPriority:I

    return v0
.end method

.method public blacklist getTargetName()Ljava/lang/String;
    .registers 2

    .line 165
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist isNoDefaultAlpn()Z
    .registers 3

    .line 207
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    .line 208
    .local v0, "svcParamNoDefaultAlpn":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    if-eqz v0, :cond_12

    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamNoDefaultAlpn;

    if-nez v1, :cond_10

    goto :goto_12

    .line 212
    :cond_10
    const/4 v1, 0x1

    return v1

    .line 210
    :cond_12
    :goto_12
    const/4 v1, 0x0

    return v1
.end method
