.class public final Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;
.super Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
.source "DnsSvcbRecord.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private final blacklist mAllSvcParams:Landroid/util/SparseArray;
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
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(ILjava/nio/ByteBuffer;)V
    .registers 10
    .param p1, "rType"    # I
    .param p2, "buff"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
        }
    .end annotation

    .line 73
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;-><init>(ILjava/nio/ByteBuffer;)V

    .line 67
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    .line 74
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->nsType:I

    const/16 v1, 0x40

    if-ne v0, v1, :cond_ef

    .line 77
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->nsClass:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d4

    .line 82
    const/4 v0, 0x0

    if-nez p1, :cond_1f

    .line 83
    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mSvcPriority:I

    .line 84
    const-string v0, ""

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mTargetName:Ljava/lang/String;

    .line 85
    return-void

    .line 88
    :cond_1f
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->getRR()[B

    move-result-object v1

    .line 89
    .local v1, "rdata":[B
    if-eqz v1, :cond_cc

    .line 93
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 94
    .local v2, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    invoke-static {v3}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v3

    iput v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mSvcPriority:I

    .line 95
    invoke-static {v2, v0, v0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacketUtils$DnsRecordParser;->parseName(Ljava/nio/ByteBuffer;IZ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mTargetName:Ljava/lang/String;

    .line 98
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mTargetName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0xff

    if-gt v0, v3, :cond_ad

    .line 103
    :goto_47
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_83

    .line 104
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->parseSvcParam(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    move-result-object v0

    .line 105
    .local v0, "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result v3

    .line 106
    .local v3, "key":I
    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_64

    .line 109
    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    invoke-virtual {v4, v3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 110
    .end local v0    # "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .end local v3    # "key":I
    goto :goto_47

    .line 107
    .restart local v0    # "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .restart local v3    # "key":I
    :cond_64
    new-instance v4, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid DnsSvcbRecord, key "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is repeated"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 111
    .end local v0    # "svcParam":Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .end local v3    # "key":I
    :cond_83
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_8a

    .line 115
    return-void

    .line 112
    :cond_8a
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid DnsSvcbRecord. Got "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 113
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " remaining bytes after parsing"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_ad
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to parse SVCB target name, name size is too long: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mTargetName:Ljava/lang/String;

    .line 101
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 90
    .end local v2    # "buf":Ljava/nio/ByteBuffer;
    :cond_cc
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string v2, "SVCB rdata is empty"

    invoke-direct {v0, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    .end local v1    # "rdata":[B
    :cond_d4
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "incorrect nsClass: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->nsClass:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 75
    :cond_ef
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "incorrect nsType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->nsType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist getAddresses()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 153
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;

    .line 154
    .local v1, "sp4":Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;
    if-eqz v1, :cond_17

    .line 155
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;->getValue()Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 157
    :cond_17
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;

    .line 158
    .local v2, "sp6":Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;
    if-eqz v2, :cond_29

    .line 159
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;->getValue()Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 161
    :cond_29
    return-object v0
.end method

.method public blacklist getAlpns()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;

    .line 133
    .local v0, "sp":Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;->getValue()Ljava/util/List;

    move-result-object v1

    goto :goto_12

    :cond_10
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 134
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_12
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method public blacklist getDohPath()Ljava/lang/String;
    .registers 3

    .line 170
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;

    .line 171
    .local v0, "sp":Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;->getValue()Ljava/lang/String;

    move-result-object v1

    goto :goto_12

    :cond_10
    const-string v1, ""

    :goto_12
    return-object v1
.end method

.method public blacklist getPort()I
    .registers 3

    .line 142
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;

    .line 143
    .local v0, "sp":Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;->getValue()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_15

    :cond_14
    const/4 v1, -0x1

    :goto_15
    return v1
.end method

.method public blacklist getTargetName()Ljava/lang/String;
    .registers 2

    .line 123
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mTargetName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 6

    .line 176
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->rType:I

    if-nez v0, :cond_1a

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->dName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " IN SVCB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 180
    :cond_1a
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, " "

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 181
    .local v0, "sj":Ljava/util/StringJoiner;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_22
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_3c

    .line 182
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mAllSvcParams:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 181
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 184
    .end local v2    # "i":I
    :cond_3c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->dName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->ttl:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " IN SVCB "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mSvcPriority:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord;->mTargetName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 185
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 184
    return-object v1
.end method
