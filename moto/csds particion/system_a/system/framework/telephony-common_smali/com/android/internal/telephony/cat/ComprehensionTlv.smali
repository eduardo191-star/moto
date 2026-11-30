.class public Lcom/android/internal/telephony/cat/ComprehensionTlv;
.super Ljava/lang/Object;
.source "ComprehensionTlv.java"


# instance fields
.field private blacklist mCr:Z

.field private blacklist mLength:I

.field private blacklist mRawValue:[B

.field private blacklist mTag:I

.field private blacklist mValueIndex:I


# direct methods
.method public constructor blacklist <init>(IZI[BI)V
    .registers 6

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mTag:I

    .line 56
    iput-boolean p2, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mCr:Z

    .line 57
    iput p3, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mLength:I

    .line 58
    iput p5, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mValueIndex:I

    .line 59
    iput-object p4, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mRawValue:[B

    return-void
.end method

.method public static blacklist decode([BI)Lcom/android/internal/telephony/cat/ComprehensionTlv;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    move-object v4, p0

    move/from16 v6, p1

    .line 123
    const-string v7, " endIndex="

    const-string v8, " curIndex="

    array-length v9, v4

    add-int/lit8 v0, v6, 0x1

    .line 129
    :try_start_a
    aget-byte v1, v4, v6

    and-int/lit16 v2, v1, 0xff

    if-eqz v2, :cond_159

    const/16 v3, 0xff

    if-eq v2, v3, :cond_159

    const/4 v5, 0x0

    const/16 v10, 0x7f

    const/16 v11, 0x80

    const/4 v12, 0x1

    if-eq v2, v10, :cond_26

    if-eq v2, v11, :cond_159

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_23

    move v5, v12

    :cond_23
    and-int/2addr v1, v10

    move v2, v5

    goto :goto_42

    .line 142
    :cond_26
    aget-byte v1, v4, v0

    and-int/2addr v1, v3

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v6, 0x2

    aget-byte v0, v4, v2
    :try_end_2f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_a .. :try_end_2f} :catch_189

    and-int/2addr v0, v3

    or-int/2addr v0, v1

    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_38

    move v5, v12

    :cond_38
    const v1, -0x8001

    and-int/2addr v0, v1

    add-int/lit8 v1, v6, 0x3

    move v2, v5

    move v14, v1

    move v1, v0

    move v0, v14

    :goto_42
    add-int/lit8 v5, v0, 0x1

    .line 158
    :try_start_44
    aget-byte v10, v4, v0
    :try_end_46
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_44 .. :try_end_46} :catch_d1

    and-int/2addr v10, v3

    if-ge v10, v11, :cond_4d

    move v3, v10

    move v10, v5

    goto/16 :goto_f3

    :cond_4d
    const/16 v12, 0x81

    .line 161
    const-string v13, " startIndex="

    if-ne v10, v12, :cond_8c

    add-int/lit8 v0, v0, 0x2

    .line 162
    :try_start_55
    aget-byte v5, v4, v5

    and-int/2addr v3, v5

    if-lt v3, v11, :cond_5d

    :goto_5a
    move v10, v0

    goto/16 :goto_f3

    .line 164
    :cond_5d
    new-instance v1, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v2, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "length < 0x80 length="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;Ljava/lang/String;)V

    throw v1
    :try_end_8c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_55 .. :try_end_8c} :catch_189

    :cond_8c
    const/16 v11, 0x82

    if-ne v10, v11, :cond_d4

    .line 171
    :try_start_90
    aget-byte v10, v4, v5

    and-int/2addr v10, v3

    shl-int/lit8 v10, v10, 0x8

    add-int/lit8 v11, v0, 0x2

    aget-byte v5, v4, v11
    :try_end_99
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_90 .. :try_end_99} :catch_d1

    and-int/2addr v3, v5

    or-int/2addr v3, v10

    add-int/lit8 v0, v0, 0x3

    const/16 v5, 0x100

    if-lt v3, v5, :cond_a2

    goto :goto_5a

    .line 175
    :cond_a2
    :try_start_a2
    new-instance v1, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v2, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "two byte length < 0x100 length="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;Ljava/lang/String;)V

    throw v1
    :try_end_d1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_a2 .. :try_end_d1} :catch_189

    :catch_d1
    move v0, v5

    goto/16 :goto_189

    :cond_d4
    const/16 v11, 0x83

    if-ne v10, v11, :cond_12e

    .line 182
    :try_start_d8
    aget-byte v10, v4, v5

    and-int/2addr v10, v3

    shl-int/lit8 v10, v10, 0x10

    add-int/lit8 v11, v0, 0x2

    aget-byte v11, v4, v11

    and-int/2addr v11, v3

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v10, v11

    add-int/lit8 v11, v0, 0x3

    aget-byte v5, v4, v11
    :try_end_e9
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_d8 .. :try_end_e9} :catch_d1

    and-int/2addr v3, v5

    or-int/2addr v3, v10

    add-int/lit8 v0, v0, 0x4

    const/high16 v5, 0x10000

    if-lt v3, v5, :cond_ff

    goto/16 :goto_5a

    .line 201
    :goto_f3
    :try_start_f3
    new-instance v11, Lcom/android/internal/telephony/cat/ComprehensionTlv;

    move-object v0, v11

    move-object v4, p0

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/cat/ComprehensionTlv;-><init>(IZI[BI)V
    :try_end_fb
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_f3 .. :try_end_fb} :catch_fc

    return-object v11

    :catch_fc
    move v0, v10

    goto/16 :goto_189

    .line 187
    :cond_ff
    :try_start_ff
    new-instance v1, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v2, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "three byte length < 0x10000 length=0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;Ljava/lang/String;)V

    throw v1
    :try_end_12e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_ff .. :try_end_12e} :catch_189

    .line 194
    :cond_12e
    :try_start_12e
    new-instance v0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v1, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bad length modifer="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;Ljava/lang/String;)V

    throw v0
    :try_end_159
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_12e .. :try_end_159} :catch_d1

    .line 134
    :cond_159
    :try_start_159
    const-string v1, "CAT     "

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "decode: unexpected first tag byte="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", startIndex="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_187
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_159 .. :try_end_187} :catch_189

    const/4 v0, 0x0

    return-object v0

    .line 204
    :catch_189
    :goto_189
    new-instance v1, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v2, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IndexOutOfBoundsException startIndex="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist decodeMany([BI)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/cat/ComprehensionTlv;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 97
    array-length v1, p0

    :goto_6
    if-ge p1, v1, :cond_1e

    .line 99
    invoke-static {p0, p1}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->decode([BI)Lcom/android/internal/telephony/cat/ComprehensionTlv;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 101
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    iget v2, p1, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mValueIndex:I

    iget p1, p1, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mLength:I

    add-int/2addr p1, v2

    goto :goto_6

    .line 104
    :cond_17
    const-string p0, "ComprehensionTlv"

    const-string p1, "decodeMany: ctlv is null, stop decoding"

    invoke-static {p0, p1}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1e
    return-object v0
.end method


# virtual methods
.method public greylist-max-r getLength()I
    .registers 1
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 73
    iget p0, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mLength:I

    return p0
.end method

.method public greylist-max-r getRawValue()[B
    .registers 1
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 83
    iget-object p0, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mRawValue:[B

    return-object p0
.end method

.method public greylist-max-r getTag()I
    .registers 1
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 64
    iget p0, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mTag:I

    return p0
.end method

.method public greylist-max-r getValueIndex()I
    .registers 1
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 78
    iget p0, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mValueIndex:I

    return p0
.end method

.method public blacklist isComprehensionRequired()Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Lcom/android/internal/telephony/cat/ComprehensionTlv;->mCr:Z

    return p0
.end method
