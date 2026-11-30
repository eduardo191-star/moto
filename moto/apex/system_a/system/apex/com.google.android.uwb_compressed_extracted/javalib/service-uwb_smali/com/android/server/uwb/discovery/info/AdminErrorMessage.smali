.class public Lcom/android/server/uwb/discovery/info/AdminErrorMessage;
.super Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;
.source "AdminErrorMessage.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AdminErrorMessage"


# instance fields
.field public final errorType:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;)V
    .registers 5

    .line 170
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND_RESPOND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->ERROR_INDICATION:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 173
    invoke-static {p1}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->generatePayload(Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;)[B

    move-result-object v2

    .line 170
    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;-><init>(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;[B)V

    .line 174
    iput-object p1, p0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->errorType:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    return-void
.end method

.method public static convertToAdminErrorMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Lcom/android/server/uwb/discovery/info/AdminErrorMessage;
    .registers 2

    if-eqz p0, :cond_1b

    .line 163
    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->isAdminErrorMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 166
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->extractErrorType([B)Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;-><init>(Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;)V

    return-object v0

    .line 164
    :cond_14
    const-string p0, "firaConnectorMessage is not an AdminEventMessage"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_19
    const/4 p0, 0x0

    return-object p0

    .line 161
    :cond_1b
    const-string p0, "firaConnectorMessage is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_19
.end method

.method private static extractErrorType([B)Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;
    .registers 3

    .line 198
    invoke-static {p0}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 199
    sget-object p0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->TAG:Ljava/lang/String;

    const-string v0, "Failed to extract ErrorType from empty payload."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 203
    :cond_f
    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->arbitraryByteArrayToI32([B)I

    move-result p0

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->valueOf(I)Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    move-result-object p0

    if-nez p0, :cond_20

    .line 205
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->TAG:Ljava/lang/String;

    const-string v1, "Failed to extract invalid ErrorType."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    return-object p0
.end method

.method private static generatePayload(Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;)[B
    .registers 4

    if-eqz p0, :cond_19

    .line 193
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->getValue()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->i32ToByteArray(I)[B

    move-result-object p0

    const/4 v0, 0x2

    .line 194
    aget-byte v1, p0, v0

    const/4 v2, 0x3

    aget-byte p0, p0, v2

    new-array v0, v0, [B

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v1, 0x1

    aput-byte p0, v0, v1

    return-object v0

    .line 191
    :cond_19
    const-string p0, "errorType is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static isAdminErrorMessage(Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;)Z
    .registers 3

    .line 184
    iget-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->messageType:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND_RESPOND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->instructionCode:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->ERROR_INDICATION:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    if-ne v0, v1, :cond_16

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage;->payload:[B

    .line 186
    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->extractErrorType([B)Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    move-result-object p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AdminErrorMessage: errorType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 148
    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage;->errorType:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 149
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
