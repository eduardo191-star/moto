.class public Lcom/android/server/uwb/discovery/info/AdminEventMessage;
.super Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;
.source "AdminEventMessage.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AdminEventMessage"


# instance fields
.field public final additionalData:[B

.field public final eventType:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;[B)V
    .registers 6

    .line 117
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->EVENT:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->DATA_EXCHANGE:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 120
    invoke-static {p1, p2}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->generatePayload(Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;[B)[B

    move-result-object v2

    .line 117
    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;-><init>(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;[B)V

    .line 121
    iput-object p1, p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->eventType:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    .line 122
    iput-object p2, p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->additionalData:[B

    return-void
.end method

.method public static convertToAdminEventMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Lcom/android/server/uwb/discovery/info/AdminEventMessage;
    .registers 3

    if-eqz p0, :cond_21

    .line 108
    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->isAdminEventMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 111
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;

    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    .line 112
    invoke-static {v1}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->extractEventType([B)Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    .line 113
    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->extractAdditionalData([B)[B

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;-><init>(Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;[B)V

    return-object v0

    .line 109
    :cond_1a
    const-string p0, "firaConnectorMessage is not an AdminEventMessage"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_1f
    const/4 p0, 0x0

    return-object p0

    .line 106
    :cond_21
    const-string p0, "firaConnectorMessage is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_1f
.end method

.method private static extractAdditionalData([B)[B
    .registers 3

    .line 164
    invoke-static {p0}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 165
    sget-object p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->TAG:Ljava/lang/String;

    const-string v0, "Failed to extract AdditionalData from empty payload."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 168
    :cond_f
    array-length v0, p0

    const/4 v1, 0x2

    sub-int/2addr v0, v1

    .line 169
    invoke-static {p0, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 171
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v0, v0, [B

    .line 172
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method private static extractEventType([B)Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;
    .registers 3

    .line 151
    invoke-static {p0}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 152
    sget-object p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->TAG:Ljava/lang/String;

    const-string v0, "Failed to extract EventType from empty payload."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 156
    :cond_f
    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->arbitraryByteArrayToI32([B)I

    move-result p0

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->valueOf(I)Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    move-result-object p0

    if-nez p0, :cond_20

    .line 158
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->TAG:Ljava/lang/String;

    const-string v1, "Failed to extract invalid EventType."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    return-object p0
.end method

.method private static generatePayload(Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;[B)[B
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2a

    if-eqz p1, :cond_24

    .line 146
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->getValue()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->i32ToByteArray(I)[B

    move-result-object p0

    const/4 v0, 0x2

    .line 147
    aget-byte v1, p0, v0

    const/4 v2, 0x3

    aget-byte p0, p0, v2

    new-array v0, v0, [B

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v1, 0x1

    aput-byte p0, v0, v1

    filled-new-array {v0, p1}, [[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object p0

    return-object p0

    .line 144
    :cond_24
    const-string p0, "additionalData is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v0

    .line 141
    :cond_2a
    const-string p0, "eventType is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v0
.end method

.method public static isAdminEventMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->messageType:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->EVENT:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->instructionCode:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->DATA_EXCHANGE:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    .line 134
    invoke-static {v0}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->extractEventType([B)Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    .line 135
    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->extractAdditionalData([B)[B

    move-result-object p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AdminEventMessage: EventType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->eventType:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " additionalData="

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage;->additionalData:[B

    .line 94
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
