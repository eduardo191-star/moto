.class Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;
.super Lcom/android/internal/telephony/cat/ResponseData;
.source "ResponseData.java"


# static fields
.field protected static final blacklist GET_INKEY_NO:B = 0x0t

.field protected static final blacklist GET_INKEY_YES:B = 0x1t


# instance fields
.field public blacklist mInData:Ljava/lang/String;

.field private blacklist mIsPacked:Z

.field private blacklist mIsUcs2:Z

.field private blacklist mIsYesNo:Z

.field private blacklist mYesNoResponse:Z


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;ZZ)V
    .registers 4

    .line 92
    invoke-direct {p0}, Lcom/android/internal/telephony/cat/ResponseData;-><init>()V

    .line 93
    iput-boolean p2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsUcs2:Z

    .line 94
    iput-boolean p3, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsPacked:Z

    .line 95
    iput-object p1, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mInData:Ljava/lang/String;

    const/4 p1, 0x0

    .line 96
    iput-boolean p1, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsYesNo:Z

    return-void
.end method

.method public constructor blacklist <init>(Z)V
    .registers 3

    .line 100
    invoke-direct {p0}, Lcom/android/internal/telephony/cat/ResponseData;-><init>()V

    const/4 v0, 0x0

    .line 101
    iput-boolean v0, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsUcs2:Z

    .line 102
    iput-boolean v0, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsPacked:Z

    .line 103
    const-string v0, ""

    iput-object v0, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mInData:Ljava/lang/String;

    const/4 v0, 0x1

    .line 104
    iput-boolean v0, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsYesNo:Z

    .line 105
    iput-boolean p1, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mYesNoResponse:Z

    return-void
.end method


# virtual methods
.method public blacklist format(Ljava/io/ByteArrayOutputStream;)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_5

    return-void

    .line 115
    :cond_5
    sget-object v2, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->TEXT_STRING:Lcom/android/internal/telephony/cat/ComprehensionTlvTag;

    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->value()I

    move-result v2

    or-int/lit16 v2, v2, 0x80

    .line 116
    invoke-virtual {p1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 120
    iget-boolean v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsYesNo:Z

    if-eqz v2, :cond_1b

    .line 122
    iget-boolean v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mYesNoResponse:Z

    new-array v3, v1, [B

    aput-byte v2, v3, v0

    goto :goto_56

    .line 123
    :cond_1b
    iget-object v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mInData:Ljava/lang/String;

    if-eqz v2, :cond_54

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_54

    .line 127
    :try_start_25
    iget-boolean v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsUcs2:Z

    if-eqz v2, :cond_33

    .line 129
    iget-object v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mInData:Ljava/lang/String;

    const-string v3, "UTF-16BE"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    :goto_31
    move-object v3, v2

    goto :goto_56

    .line 130
    :cond_33
    iget-boolean v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsPacked:Z

    if-eqz v2, :cond_47

    .line 131
    iget-object v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mInData:Ljava/lang/String;

    .line 132
    invoke-static {v2, v0, v0}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm7BitPacked(Ljava/lang/String;II)[B

    move-result-object v2

    .line 137
    array-length v3, v2

    sub-int/2addr v3, v1

    new-array v3, v3, [B

    .line 138
    array-length v4, v2

    sub-int/2addr v4, v1

    invoke-static {v2, v1, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_56

    .line 140
    :cond_47
    iget-object v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mInData:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm8BitPacked(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_4d
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_25 .. :try_end_4d} :catch_51
    .catch Lcom/android/internal/telephony/EncodeException; {:try_start_25 .. :try_end_4d} :catch_4e

    goto :goto_31

    .line 145
    :catch_4e
    new-array v3, v0, [B

    goto :goto_56

    .line 143
    :catch_51
    new-array v3, v0, [B

    goto :goto_56

    .line 148
    :cond_54
    new-array v3, v0, [B

    .line 158
    :goto_56
    array-length v2, v3

    add-int/2addr v2, v1

    const/16 v4, 0xff

    if-gt v2, v4, :cond_62

    .line 159
    array-length v2, v3

    add-int/2addr v2, v1

    invoke-static {p1, v2}, Lcom/android/internal/telephony/cat/ResponseData;->writeLength(Ljava/io/ByteArrayOutputStream;I)V

    goto :goto_64

    .line 162
    :cond_62
    new-array v3, v0, [B

    .line 167
    :goto_64
    iget-boolean v2, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsUcs2:Z

    if-eqz v2, :cond_6e

    const/16 p0, 0x8

    .line 168
    invoke-virtual {p1, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_7a

    .line 169
    :cond_6e
    iget-boolean p0, p0, Lcom/android/internal/telephony/cat/GetInkeyInputResponseData;->mIsPacked:Z

    if-eqz p0, :cond_76

    .line 170
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_7a

    :cond_76
    const/4 p0, 0x4

    .line 172
    invoke-virtual {p1, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 175
    :goto_7a
    array-length p0, v3

    :goto_7b
    if-ge v0, p0, :cond_84

    aget-byte v2, v3, v0

    .line 176
    invoke-virtual {p1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/2addr v0, v1

    goto :goto_7b

    :cond_84
    return-void
.end method
