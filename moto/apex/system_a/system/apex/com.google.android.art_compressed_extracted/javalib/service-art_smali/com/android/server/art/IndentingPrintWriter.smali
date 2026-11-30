.class public Lcom/android/server/art/IndentingPrintWriter;
.super Ljava/io/PrintWriter;
.source "IndentingPrintWriter.java"


# instance fields
.field private mCurrentIndent:[C

.field private mCurrentLength:I

.field private mEmptyLine:Z

.field private mIndentBuilder:Ljava/lang/StringBuilder;

.field private mSingleChar:[C

.field private final mSingleIndent:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .registers 2

    .line 50
    invoke-direct {p0, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 35
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Lcom/android/server/art/IndentingPrintWriter;->mEmptyLine:Z

    .line 47
    new-array p1, p1, [C

    iput-object p1, p0, Lcom/android/server/art/IndentingPrintWriter;->mSingleChar:[C

    .line 51
    const-string p1, "  "

    iput-object p1, p0, Lcom/android/server/art/IndentingPrintWriter;->mSingleIndent:Ljava/lang/String;

    return-void
.end method

.method private maybeWriteIndent()V
    .registers 4

    .line 119
    iget-boolean v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mEmptyLine:Z

    if-eqz v0, :cond_25

    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mEmptyLine:Z

    .line 121
    iget-object v1, p0, Lcom/android/server/art/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_25

    .line 122
    iget-object v1, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentIndent:[C

    if-nez v1, :cond_1f

    .line 123
    iget-object v1, p0, Lcom/android/server/art/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentIndent:[C

    .line 125
    :cond_1f
    iget-object v1, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentIndent:[C

    array-length v2, v1

    invoke-super {p0, v1, v0, v2}, Ljava/io/PrintWriter;->write([CII)V

    :cond_25
    return-void
.end method


# virtual methods
.method public decreaseIndent()Lcom/android/server/art/IndentingPrintWriter;
    .registers 4

    .line 69
    iget-object v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/IndentingPrintWriter;->mSingleIndent:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentIndent:[C

    return-object p0
.end method

.method public increaseIndent()Lcom/android/server/art/IndentingPrintWriter;
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/IndentingPrintWriter;->mSingleIndent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentIndent:[C

    return-object p0
.end method

.method public println()V
    .registers 2

    const/16 v0, 0xa

    .line 76
    invoke-virtual {p0, v0}, Lcom/android/server/art/IndentingPrintWriter;->write(I)V

    return-void
.end method

.method public write(I)V
    .registers 4

    .line 81
    iget-object v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mSingleChar:[C

    int-to-char p1, p1

    const/4 v1, 0x0

    aput-char p1, v0, v1

    const/4 p1, 0x1

    .line 82
    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/art/IndentingPrintWriter;->write([CII)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 7

    .line 87
    new-array v0, p3, [C

    sub-int v1, p3, p2

    const/4 v2, 0x0

    .line 88
    invoke-virtual {p1, p2, v1, v0, v2}, Ljava/lang/String;->getChars(II[CI)V

    .line 89
    invoke-virtual {p0, v0, v2, p3}, Lcom/android/server/art/IndentingPrintWriter;->write([CII)V

    return-void
.end method

.method public write([CII)V
    .registers 8

    .line 94
    iget-object v0, p0, Lcom/android/server/art/IndentingPrintWriter;->mIndentBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    add-int/2addr p3, p2

    move v0, p2

    :goto_7
    if-ge p2, p3, :cond_27

    add-int/lit8 v1, p2, 0x1

    .line 101
    aget-char p2, p1, p2

    .line 102
    iget v2, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentLength:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentLength:I

    const/16 v2, 0xa

    if-ne p2, v2, :cond_25

    .line 104
    invoke-direct {p0}, Lcom/android/server/art/IndentingPrintWriter;->maybeWriteIndent()V

    sub-int p2, v1, v0

    .line 105
    invoke-super {p0, p1, v0, p2}, Ljava/io/PrintWriter;->write([CII)V

    .line 107
    iput-boolean v3, p0, Lcom/android/server/art/IndentingPrintWriter;->mEmptyLine:Z

    const/4 p2, 0x0

    .line 108
    iput p2, p0, Lcom/android/server/art/IndentingPrintWriter;->mCurrentLength:I

    move v0, v1

    :cond_25
    move p2, v1

    goto :goto_7

    :cond_27
    if-eq v0, p2, :cond_30

    .line 113
    invoke-direct {p0}, Lcom/android/server/art/IndentingPrintWriter;->maybeWriteIndent()V

    sub-int/2addr p2, v0

    .line 114
    invoke-super {p0, p1, v0, p2}, Ljava/io/PrintWriter;->write([CII)V

    :cond_30
    return-void
.end method
