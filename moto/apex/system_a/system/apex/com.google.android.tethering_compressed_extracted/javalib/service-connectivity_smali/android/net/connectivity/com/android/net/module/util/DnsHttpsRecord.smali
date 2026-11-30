.class public Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;
.super Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
.source "DnsHttpsRecord.java"


# static fields
.field public static final DEFAULT_PORT_VALUE:I = -0x1

.field public static final ZERO_LENGTH_TARGET_NAME:Ljava/lang/String; = "."


# instance fields
.field private final mSvcParams:Landroid/util/SparseArray;

.field private final mSvcPriority:I

.field private final mTargetName:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/nio/ByteBuffer;)V
    .registers 6

    .line 93
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;-><init>(ILjava/nio/ByteBuffer;)V

    .line 83
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    .line 95
    iget p1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    const/16 p2, 0x41

    if-ne p1, p2, :cond_b2

    .line 99
    iget p1, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsClass:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_a9

    .line 103
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->getRR()[B

    move-result-object p1

    if-eqz p1, :cond_a1

    .line 104
    array-length v0, p1

    if-eqz v0, :cond_a1

    .line 108
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 109
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcPriority:I

    .line 112
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 114
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    if-nez v0, :cond_3e

    .line 115
    const-string p2, "."

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    goto :goto_48

    .line 117
    :cond_3e
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    const/4 v0, 0x0

    .line 118
    invoke-static {p1, v0, p2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacketUtils$DnsRecordParser;->parseName(Ljava/nio/ByteBuffer;IZ)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    .line 122
    :goto_48
    iget-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0xff

    if-gt p2, v0, :cond_94

    const/4 p2, -0x1

    .line 131
    :goto_53
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_93

    .line 132
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->parseSvcParam(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/SvcParam;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result v1

    .line 134
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_7a

    if-le v1, p2, :cond_72

    .line 143
    iget-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mSvcParams:Landroid/util/SparseArray;

    invoke-virtual {p2, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move p2, v1

    goto :goto_53

    .line 139
    :cond_72
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string p1, "Invalid DnsHttpsRecord: keys must be in increasing order"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 135
    :cond_7a
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Invalid DnsHttpsRecord: key "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is repeated"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_93
    return-void

    .line 123
    :cond_94
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;->mTargetName:Ljava/lang/String;

    .line 125
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const-string p1, "Failed to parse HTTPS target name, name size is too long: "

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0

    .line 105
    :cond_a1
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string p1, "HTTPS rdata is empty"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 100
    :cond_a9
    const-string p1, "incorrect nsClass: "

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsClass:I

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DnsSvcbRecord$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0

    .line 96
    :cond_b2
    new-instance p1, Ljava/lang/IllegalStateException;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "incorrect nsType: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
