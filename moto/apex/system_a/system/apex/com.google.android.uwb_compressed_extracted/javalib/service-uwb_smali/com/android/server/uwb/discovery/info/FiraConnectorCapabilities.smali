.class public Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;
.super Ljava/lang/Object;
.source "FiraConnectorCapabilities.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FiraConnectorCapabilities"


# instance fields
.field public final maxConcurrentFragmentedMessageSessionSupported:I

.field public final maxMessageBufferSize:I

.field public final optimizedDataPacketSize:I

.field public final protocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public final secureComponentInfos:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIILjava/util/List;)V
    .registers 6

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    iput-object p1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->protocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 175
    iput p2, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->optimizedDataPacketSize:I

    .line 176
    iput p3, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->maxMessageBufferSize:I

    .line 177
    iput p4, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->maxConcurrentFragmentedMessageSessionSupported:I

    .line 179
    iput-object p5, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->secureComponentInfos:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIILjava/util/List;Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIILjava/util/List;)V

    return-void
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;
    .registers 5

    .line 83
    invoke-static {p0}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 84
    sget-object p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->TAG:Ljava/lang/String;

    const-string v0, "Failed to convert empty into FiRa Connector Capabilities."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 88
    :cond_f
    array-length v0, p0

    const/4 v2, 0x7

    if-ge v0, v2, :cond_1b

    .line 89
    sget-object p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->TAG:Ljava/lang/String;

    const-string v0, "Failed to convert bytes into FiRa Connector Capabilities due to invalid data size."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 96
    :cond_1b
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 97
    new-instance v0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;-><init>()V

    .line 99
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->bytesUsed()I

    move-result v1

    new-array v1, v1, [B

    .line 100
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    .line 102
    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v1

    .line 101
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;

    .line 104
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const v3, 0xffff

    and-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->setOptimizedDataPacketSize(I)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;

    .line 105
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->setMaxMessageBufferSize(I)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;

    .line 107
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 106
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->setMaxConcurrentFragmentedMessageSessionSupported(I)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;

    .line 109
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->size()I

    move-result v3

    div-int/2addr v1, v3

    :goto_5a
    if-ge v2, v1, :cond_6f

    .line 112
    invoke-static {}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->size()I

    move-result v3

    new-array v3, v3, [B

    .line 113
    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 114
    invoke-static {v3}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->fromBytes([B)Lcom/android/server/uwb/discovery/info/SecureComponentInfo;

    move-result-object v3

    .line 115
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->addSecureComponentInfo(Lcom/android/server/uwb/discovery/info/SecureComponentInfo;)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_5a

    .line 118
    :cond_6f
    invoke-virtual {v0}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->build()Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FiraConnectorCapabilities: protocolVersion="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 155
    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->protocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 156
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " optimizedDataPacketSize="

    .line 157
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->optimizedDataPacketSize:I

    .line 158
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " maxMessageBufferSize="

    .line 159
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->maxMessageBufferSize:I

    .line 160
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " maxConcurrentFragmentedMessageSessionSupported="

    .line 161
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->maxConcurrentFragmentedMessageSessionSupported:I

    .line 162
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " secureComponentInfos="

    .line 163
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;->secureComponentInfos:Ljava/util/List;

    .line 164
    invoke-interface {p0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
