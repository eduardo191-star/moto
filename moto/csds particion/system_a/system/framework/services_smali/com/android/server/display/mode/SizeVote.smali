.class Lcom/android/server/display/mode/SizeVote;
.super Ljava/lang/Object;
.source "SizeVote.java"

# interfaces
.implements Lcom/android/server/display/mode/Vote;


# instance fields
.field final mHeight:I

.field final mMinHeight:I

.field final mMinWidth:I

.field final mWidth:I


# direct methods
.method constructor <init>(IIII)V
    .registers 5
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "minWidth"    # I
    .param p4, "minHeight"    # I

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput p1, p0, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    .line 47
    iput p2, p0, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    .line 48
    iput p3, p0, Lcom/android/server/display/mode/SizeVote;->mMinWidth:I

    .line 49
    iput p4, p0, Lcom/android/server/display/mode/SizeVote;->mMinHeight:I

    .line 50
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 74
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 75
    :cond_4
    instance-of v1, p1, Lcom/android/server/display/mode/SizeVote;

    const/4 v2, 0x0

    nop

    if-eqz v1, :cond_28

    move-object v1, p1

    check-cast v1, Lcom/android/server/display/mode/SizeVote;

    .line 76
    .local v1, "sizeVote":Lcom/android/server/display/mode/SizeVote;
    iget v3, p0, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    iget v4, v1, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    if-ne v3, v4, :cond_26

    iget v3, p0, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    iget v4, v1, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    if-ne v3, v4, :cond_26

    iget v3, p0, Lcom/android/server/display/mode/SizeVote;->mMinWidth:I

    iget v4, v1, Lcom/android/server/display/mode/SizeVote;->mMinWidth:I

    if-ne v3, v4, :cond_26

    iget v3, p0, Lcom/android/server/display/mode/SizeVote;->mMinHeight:I

    iget v4, v1, Lcom/android/server/display/mode/SizeVote;->mMinHeight:I

    if-ne v3, v4, :cond_26

    goto :goto_27

    :cond_26
    move v0, v2

    :goto_27
    return v0

    .line 75
    .end local v1    # "sizeVote":Lcom/android/server/display/mode/SizeVote;
    :cond_28
    return v2
.end method

.method public hashCode()I
    .registers 5

    .line 82
    iget v0, p0, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/server/display/mode/SizeVote;->mMinWidth:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/android/server/display/mode/SizeVote;->mMinHeight:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SizeVote{ mWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMinWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mMinWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMinHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mMinHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateSummary(Lcom/android/server/display/mode/VoteSummary;)V
    .registers 4
    .param p1, "summary"    # Lcom/android/server/display/mode/VoteSummary;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    iget v0, p0, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    if-lez v0, :cond_4e

    iget v0, p0, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    if-lez v0, :cond_4e

    .line 58
    iget v0, p1, Lcom/android/server/display/mode/VoteSummary;->width:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_22

    iget v0, p1, Lcom/android/server/display/mode/VoteSummary;->height:I

    if-ne v0, v1, :cond_22

    .line 59
    iget v0, p0, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->width:I

    .line 60
    iget v0, p0, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->height:I

    .line 61
    iget v0, p0, Lcom/android/server/display/mode/SizeVote;->mMinWidth:I

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->minWidth:I

    .line 62
    iget v0, p0, Lcom/android/server/display/mode/SizeVote;->mMinHeight:I

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->minHeight:I

    goto :goto_4e

    .line 63
    :cond_22
    iget-boolean v0, p1, Lcom/android/server/display/mode/VoteSummary;->mIsDisplayResolutionRangeVotingEnabled:Z

    if-eqz v0, :cond_4e

    .line 64
    iget v0, p1, Lcom/android/server/display/mode/VoteSummary;->width:I

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->width:I

    .line 65
    iget v0, p1, Lcom/android/server/display/mode/VoteSummary;->height:I

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mHeight:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->height:I

    .line 66
    iget v0, p1, Lcom/android/server/display/mode/VoteSummary;->minWidth:I

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mMinWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->minWidth:I

    .line 67
    iget v0, p1, Lcom/android/server/display/mode/VoteSummary;->minHeight:I

    iget v1, p0, Lcom/android/server/display/mode/SizeVote;->mMinHeight:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Lcom/android/server/display/mode/VoteSummary;->minHeight:I

    .line 70
    :cond_4e
    :goto_4e
    return-void
.end method
