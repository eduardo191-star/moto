.class public final Landroid/provider/SearchMediaResult;
.super Ljava/lang/Object;
.source "SearchMediaResult.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/SearchMediaResult$ColumnIndex;
    }
.end annotation


# static fields
.field public static final blacklist CURSOR_WINDOW_COLUMN_COUNT:I = 0x4

.field public static final blacklist INDEX_COLUMN_DATE_TAKEN:I = 0x1

.field public static final blacklist INDEX_COLUMN_ID:I = 0x0

.field public static final blacklist INDEX_COLUMN_MEDIA_TYPE:I = 0x3

.field public static final blacklist INDEX_COLUMN_SCORE:I = 0x2


# instance fields
.field private final blacklist mDateTaken:J

.field private final blacklist mId:J

.field private final blacklist mMediaType:J

.field private final blacklist mScore:D


# direct methods
.method public constructor blacklist <init>(JJDJ)V
    .registers 9
    .param p1, "id"    # J
    .param p3, "dateTaken"    # J
    .param p5, "score"    # D
    .param p7, "mediaType"    # J

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-wide p1, p0, Landroid/provider/SearchMediaResult;->mId:J

    .line 114
    iput-wide p3, p0, Landroid/provider/SearchMediaResult;->mDateTaken:J

    .line 115
    iput-wide p5, p0, Landroid/provider/SearchMediaResult;->mScore:D

    .line 116
    iput-wide p7, p0, Landroid/provider/SearchMediaResult;->mMediaType:J

    .line 117
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "o"    # Ljava/lang/Object;

    .line 137
    const/4 v0, 0x0

    if-eqz p1, :cond_35

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_e

    goto :goto_35

    .line 138
    :cond_e
    move-object v1, p1

    check-cast v1, Landroid/provider/SearchMediaResult;

    .line 139
    .local v1, "result":Landroid/provider/SearchMediaResult;
    iget-wide v2, p0, Landroid/provider/SearchMediaResult;->mId:J

    iget-wide v4, v1, Landroid/provider/SearchMediaResult;->mId:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_34

    iget-wide v2, p0, Landroid/provider/SearchMediaResult;->mDateTaken:J

    iget-wide v4, v1, Landroid/provider/SearchMediaResult;->mDateTaken:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_34

    iget-wide v2, p0, Landroid/provider/SearchMediaResult;->mScore:D

    iget-wide v4, v1, Landroid/provider/SearchMediaResult;->mScore:D

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result v2

    if-nez v2, :cond_34

    iget-wide v2, p0, Landroid/provider/SearchMediaResult;->mMediaType:J

    iget-wide v4, v1, Landroid/provider/SearchMediaResult;->mMediaType:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_34

    const/4 v0, 0x1

    :cond_34
    return v0

    .line 137
    .end local v1    # "result":Landroid/provider/SearchMediaResult;
    :cond_35
    :goto_35
    return v0
.end method

.method public blacklist getDateTaken()J
    .registers 3

    .line 124
    iget-wide v0, p0, Landroid/provider/SearchMediaResult;->mDateTaken:J

    return-wide v0
.end method

.method public blacklist getId()J
    .registers 3

    .line 120
    iget-wide v0, p0, Landroid/provider/SearchMediaResult;->mId:J

    return-wide v0
.end method

.method public blacklist getMediaType()J
    .registers 3

    .line 132
    iget-wide v0, p0, Landroid/provider/SearchMediaResult;->mMediaType:J

    return-wide v0
.end method

.method public blacklist getScore()D
    .registers 3

    .line 128
    iget-wide v0, p0, Landroid/provider/SearchMediaResult;->mScore:D

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 145
    iget-wide v0, p0, Landroid/provider/SearchMediaResult;->mId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v1, p0, Landroid/provider/SearchMediaResult;->mDateTaken:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-wide v2, p0, Landroid/provider/SearchMediaResult;->mScore:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget-wide v3, p0, Landroid/provider/SearchMediaResult;->mMediaType:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SearchMediaResult{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/provider/SearchMediaResult;->mId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dateTaken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/provider/SearchMediaResult;->mDateTaken:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", score="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/provider/SearchMediaResult;->mScore:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mediaType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/provider/SearchMediaResult;->mMediaType:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
