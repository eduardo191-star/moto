.class public Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
.super Ljava/lang/Object;
.source "ResponseApdu.java"


# static fields
.field public static final SW_APPLET_SELECT_FAILED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_CLA_NOT_SUPPORTED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_CONDITIONS_NOT_SATISFIED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_FILE_NOT_FOUND_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_INCORRECT_P1P2_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_INS_NOT_SUPPORTED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_SUCCESS_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_UNKNOWN_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_WRONG_DATA_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_WRONG_FILE_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_WRONG_LENGTH_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_WRONG_LE_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

.field public static final SW_WRONG_P1P2_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;


# instance fields
.field private final mCmdTimeMillis:J

.field private final mRdata:[B

.field private final mSw:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 51
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CONDITIONS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 52
    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_CONDITIONS_NOT_SATISFIED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 54
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INCORRECT_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 55
    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_INCORRECT_P1P2_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 57
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_FILE_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 58
    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_FILE_NOT_FOUND_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 60
    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 61
    invoke-static {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_WRONG_P1P2_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 63
    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_LE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 64
    invoke-static {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_WRONG_LE_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 66
    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_DATA:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 67
    invoke-static {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_WRONG_DATA_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 69
    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_LENGTH:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 70
    invoke-static {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_WRONG_LENGTH_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 72
    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CLA_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 73
    invoke-static {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_CLA_NOT_SUPPORTED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 75
    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INS_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 76
    invoke-static {v1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_INS_NOT_SUPPORTED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 79
    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_WRONG_FILE_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 81
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_UNKNOWN_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_UNKNOWN_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 84
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_SUCCESS_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 86
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_APPLET_SELECT_FAILED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 87
    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->SW_APPLET_SELECT_FAILED_APDU:Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    return-void
.end method

.method constructor <init>([BIJ)V
    .registers 5

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mRdata:[B

    .line 104
    iput p2, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mSw:I

    .line 105
    iput-wide p3, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mCmdTimeMillis:J

    return-void
.end method

.method public static fromResponse([B)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 4

    const-wide/16 v0, -0x1

    .line 120
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {p0, v0, v1, v2}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromResponse([BJLjava/util/concurrent/TimeUnit;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p0

    return-object p0
.end method

.method public static fromResponse([BJLjava/util/concurrent/TimeUnit;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 9

    .line 164
    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    array-length v0, p0

    .line 166
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    const/4 p3, 0x0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_e

    const/4 v2, 0x1

    goto :goto_f

    :cond_e
    move v2, p3

    .line 169
    :goto_f
    const-string v3, "Invalid response APDU after %sms. Must be at least 2 bytes long: [%s]"

    .line 173
    invoke-static {p0}, Lcom/android/server/uwb/util/Hex;->encode([B)Ljava/lang/String;

    move-result-object v4

    .line 169
    invoke-static {v2, v3, p1, p2, v4}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;JLjava/lang/Object;)V

    .line 175
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sub-int/2addr v0, v1

    .line 179
    new-array v1, v0, [B

    .line 180
    invoke-virtual {p0, v1, p3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 183
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    const p3, 0xffff

    and-int/2addr p0, p3

    .line 185
    new-instance p3, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    invoke-direct {p3, v1, p0, p1, p2}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;-><init>([BIJ)V

    return-object p3
.end method

.method public static fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 1

    .line 147
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromResponse([B)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 239
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_22

    .line 240
    check-cast p1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    .line 241
    iget-object v1, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mRdata:[B

    iget-object v2, p1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mRdata:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_22

    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mSw:I

    iget p1, p1, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mSw:I

    if-ne p0, p1, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    return v0
.end method

.method public getResponseData()[B
    .registers 1

    .line 193
    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mRdata:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public getStatusWord()I
    .registers 1

    .line 200
    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mSw:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 248
    iget-object v0, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mRdata:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mSw:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Objects;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toByteArray()[B
    .registers 2

    .line 207
    iget-object v0, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mRdata:[B

    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mSw:I

    int-to-short p0, p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Shorts;->toByteArray(S)[B

    move-result-object p0

    filled-new-array {v0, p0}, [[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Response: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 214
    iget-object v1, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mRdata:[B

    if-eqz v1, :cond_1a

    array-length v2, v1

    if-lez v2, :cond_1a

    .line 215
    invoke-static {v1}, Lcom/android/server/uwb/util/Hex;->encode([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    :cond_1a
    iget v1, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mSw:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "SW=%04x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    iget-wide v1, p0, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->mCmdTimeMillis:J

    const-wide/16 v3, -0x1

    cmp-long p0, v1, v3

    if-lez p0, :cond_48

    .line 221
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, ", elapsed: %dms"

    invoke-static {p0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    :cond_48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
