.class public Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;
.super Ljava/lang/Object;
.source "FiraConnectorDataPacket.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FiraConnectorDataPacket"


# instance fields
.field public final lastChainingPacket:Z

.field public final payload:[B

.field public final secid:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(ZI[B)V
    .registers 4

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-boolean p1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->lastChainingPacket:Z

    .line 113
    iput p2, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->secid:I

    .line 114
    iput-object p3, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->payload:[B

    return-void
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;
    .registers 4

    .line 67
    invoke-static {p0}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 68
    sget-object p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->TAG:Ljava/lang/String;

    const-string v0, "Failed to convert empty into FiRa Connector Data Packet."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 72
    :cond_f
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 73
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    and-int/lit8 v0, v0, 0x7f

    .line 77
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    new-array v2, v2, [B

    .line 78
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 80
    new-instance p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;

    invoke-direct {p0, v1, v0, v2}, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;-><init>(ZI[B)V

    return-object p0
.end method


# virtual methods
.method public toBytes()[B
    .registers 5

    .line 92
    iget-boolean v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->lastChainingPacket:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const/16 v0, 0x80

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    iget v2, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->secid:I

    .line 93
    invoke-static {v2}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->i32ToByteArray(I)[B

    move-result-object v2

    const/4 v3, 0x3

    aget-byte v2, v2, v3

    and-int/lit8 v2, v2, 0x7f

    or-int/2addr v0, v2

    int-to-byte v0, v0

    const/4 v2, 0x1

    new-array v2, v2, [B

    aput-byte v0, v2, v1

    .line 96
    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->payload:[B

    filled-new-array {v2, p0}, [[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FiraConnectorDataPacket: lastChainingPacket="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 102
    iget-boolean v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->lastChainingPacket:Z

    .line 103
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " secid="

    .line 104
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->secid:I

    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " payload="

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorDataPacket;->payload:[B

    .line 107
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
