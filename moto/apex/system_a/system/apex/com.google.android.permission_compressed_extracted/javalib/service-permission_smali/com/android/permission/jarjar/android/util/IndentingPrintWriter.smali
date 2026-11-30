.class public Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;
.super Ljava/io/PrintWriter;
.source "IndentingPrintWriter.java"


# instance fields
.field private mCurrentIndent:[C

.field private mCurrentLength:I

.field private mEmptyLine:Z

.field private mIndentBuilder:Ljava/lang/StringBuilder;

.field private mSingleChar:[C

.field private final mSingleIndent:Ljava/lang/String;

.field private final mWrapLength:I


# direct methods
.method public constructor <init>(Ljava/io/Writer;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 61
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 76
    invoke-direct {p0, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 42
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mEmptyLine:Z

    .line 54
    new-array v0, v0, [C

    iput-object v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mSingleChar:[C

    .line 77
    iput-object p2, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mSingleIndent:Ljava/lang/String;

    .line 78
    iput p4, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mWrapLength:I

    if-eqz p3, :cond_1a

    .line 80
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1a
    return-void
.end method

.method private maybeWriteIndent()V
    .registers 4

    .line 243
    iget-boolean v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mEmptyLine:Z

    if-eqz v0, :cond_25

    const/4 v0, 0x0

    .line 244
    iput-boolean v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mEmptyLine:Z

    .line 245
    iget-object v1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_25

    .line 246
    iget-object v1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentIndent:[C

    if-nez v1, :cond_1f

    .line 247
    iget-object v1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    iput-object v1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentIndent:[C

    .line 249
    :cond_1f
    iget-object v1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentIndent:[C

    array-length v2, v1

    invoke-super {p0, v1, v0, v2}, Ljava/io/PrintWriter;->write([CII)V

    :cond_25
    return-void
.end method


# virtual methods
.method public decreaseIndent()Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;
    .registers 4

    .line 131
    iget-object v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mSingleIndent:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentIndent:[C

    return-object p0
.end method

.method public increaseIndent()Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;
    .registers 3

    .line 121
    iget-object v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mSingleIndent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentIndent:[C

    return-object p0
.end method

.method public println()V
    .registers 2

    const/16 v0, 0xa

    .line 182
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->write(I)V

    return-void
.end method

.method public write(I)V
    .registers 4

    .line 187
    iget-object v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mSingleChar:[C

    int-to-char p1, p1

    const/4 v1, 0x0

    aput-char p1, v0, v1

    const/4 p1, 0x1

    .line 188
    invoke-virtual {p0, v0, v1, p1}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->write([CII)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 7

    .line 193
    new-array v0, p3, [C

    sub-int v1, p3, p2

    const/4 v2, 0x0

    .line 194
    invoke-virtual {p1, p2, v1, v0, v2}, Ljava/lang/String;->getChars(II[CI)V

    .line 195
    invoke-virtual {p0, v0, v2, p3}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->write([CII)V

    return-void
.end method

.method public write([CII)V
    .registers 11

    .line 200
    iget-object v0, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/2addr p3, p2

    move v1, p2

    :goto_8
    if-ge p2, p3, :cond_4f

    add-int/lit8 v2, p2, 0x1

    .line 207
    aget-char p2, p1, p2

    .line 208
    iget v3, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentLength:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentLength:I

    const/4 v3, 0x0

    const/16 v5, 0xa

    if-ne p2, v5, :cond_26

    .line 210
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->maybeWriteIndent()V

    sub-int p2, v2, v1

    .line 211
    invoke-super {p0, p1, v1, p2}, Ljava/io/PrintWriter;->write([CII)V

    .line 213
    iput-boolean v4, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mEmptyLine:Z

    .line 214
    iput v3, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentLength:I

    move v1, v2

    .line 218
    :cond_26
    iget p2, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mWrapLength:I

    if-lez p2, :cond_4d

    iget v6, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentLength:I

    sub-int/2addr p2, v0

    if-lt v6, p2, :cond_4d

    .line 219
    iget-boolean p2, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mEmptyLine:Z

    if-nez p2, :cond_3d

    .line 221
    invoke-super {p0, v5}, Ljava/io/PrintWriter;->write(I)V

    .line 222
    iput-boolean v4, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mEmptyLine:Z

    sub-int p2, v2, v1

    .line 223
    iput p2, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentLength:I

    goto :goto_4d

    .line 226
    :cond_3d
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->maybeWriteIndent()V

    sub-int p2, v2, v1

    .line 227
    invoke-super {p0, p1, v1, p2}, Ljava/io/PrintWriter;->write([CII)V

    .line 228
    invoke-super {p0, v5}, Ljava/io/PrintWriter;->write(I)V

    .line 229
    iput-boolean v4, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mEmptyLine:Z

    .line 231
    iput v3, p0, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->mCurrentLength:I

    move v1, v2

    :cond_4d
    :goto_4d
    move p2, v2

    goto :goto_8

    :cond_4f
    if-eq v1, p2, :cond_58

    .line 237
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->maybeWriteIndent()V

    sub-int/2addr p2, v1

    .line 238
    invoke-super {p0, p1, v1, p2}, Ljava/io/PrintWriter;->write([CII)V

    :cond_58
    return-void
.end method
