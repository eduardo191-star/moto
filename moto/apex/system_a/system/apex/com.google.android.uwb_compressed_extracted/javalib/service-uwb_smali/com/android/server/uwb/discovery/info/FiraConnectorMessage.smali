.class public Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;
.super Ljava/lang/Object;
.source "FiraConnectorMessage.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FiraConnectorMessage"


# instance fields
.field public final instructionCode:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

.field public final messageType:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

.field public final payload:[B


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;[B)V
    .registers 4

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_15

    if-eqz p2, :cond_e

    .line 191
    iput-object p1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->messageType:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 192
    iput-object p2, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->instructionCode:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 193
    iput-object p3, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    return-void

    .line 189
    :cond_e
    const-string p0, "instructionCode is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 186
    :cond_15
    const-string p0, "messageType is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;
    .registers 4

    .line 137
    invoke-static {p0}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 138
    sget-object p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->TAG:Ljava/lang/String;

    const-string v0, "Failed to convert empty into FiRa Connector Message."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 142
    :cond_f
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 143
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    ushr-int/lit8 v1, v0, 0x6

    and-int/lit8 v1, v1, 0x3

    .line 145
    invoke-static {v1}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->valueOf(I)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    move-result-object v1

    and-int/lit8 v0, v0, 0x3f

    .line 147
    invoke-static {v0}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->valueOf(I)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    move-result-object v0

    .line 149
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    new-array v2, v2, [B

    .line 150
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 152
    new-instance p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;

    invoke-direct {p0, v1, v0, v2}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;-><init>(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;[B)V

    return-object p0
.end method


# virtual methods
.method public toBytes()[B
    .registers 4

    .line 161
    iget-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->messageType:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 164
    invoke-virtual {v0}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->getValue()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    shl-int/lit8 v0, v0, 0x6

    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->instructionCode:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 166
    invoke-virtual {v1}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->getValue()I

    move-result v1

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v0, v1

    int-to-byte v0, v0

    const/4 v1, 0x1

    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte v0, v1, v2

    .line 168
    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    filled-new-array {v1, p0}, [[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FiraConnectorMessage: messageType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 174
    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->messageType:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " instructionCode="

    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->instructionCode:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 177
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " payload="

    .line 178
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    .line 179
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
