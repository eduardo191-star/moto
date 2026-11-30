.class public final Landroid/app/appsearch/SearchResult$MatchInfo$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/SearchResult$MatchInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mEmbeddingMatch:Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

.field private blacklist mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

.field private final blacklist mPropertyPath:Ljava/lang/String;

.field private blacklist mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

.field private blacklist mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;


# direct methods
.method public constructor blacklist <init>(Landroid/app/appsearch/SearchResult$MatchInfo;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mEmbeddingMatch:Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 6
    .line 7
    new-instance v0, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1, v1}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 14
    .line 15
    new-instance v0, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 16
    .line 17
    const/4 v2, -0x1

    .line 18
    invoke-direct {v0, v2, v2}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 22
    .line 23
    new-instance v0, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 24
    .line 25
    invoke-direct {v0, v1, v1}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 29
    .line 30
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    invoke-static {p1}, Landroid/app/appsearch/SearchResult$MatchInfo;->-$$Nest$fgetmPropertyPath(Landroid/app/appsearch/SearchResult$MatchInfo;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mPropertyPath:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResult$MatchInfo;->getEmbeddingMatch()Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mEmbeddingMatch:Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 44
    .line 45
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResult$MatchInfo;->getExactMatchRange()Landroid/app/appsearch/SearchResult$MatchRange;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 50
    .line 51
    new-instance v0, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 52
    .line 53
    iget v1, p1, Landroid/app/appsearch/SearchResult$MatchInfo;->mSubmatchRangeStart:I

    .line 54
    .line 55
    iget v2, p1, Landroid/app/appsearch/SearchResult$MatchInfo;->mSubmatchRangeEnd:I

    .line 56
    .line 57
    invoke-direct {v0, v1, v2}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    .line 58
    .line 59
    .line 60
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 61
    .line 62
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResult$MatchInfo;->getSnippetRange()Landroid/app/appsearch/SearchResult$MatchRange;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 67
    .line 68
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;)V
    .registers 5

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mEmbeddingMatch:Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 71
    new-instance v0, Landroid/app/appsearch/SearchResult$MatchRange;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 72
    new-instance v0, Landroid/app/appsearch/SearchResult$MatchRange;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 73
    new-instance v0, Landroid/app/appsearch/SearchResult$MatchRange;

    invoke-direct {v0, v1, v1}, Landroid/app/appsearch/SearchResult$MatchRange;-><init>(II)V

    iput-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 74
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mPropertyPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/app/appsearch/SearchResult$MatchInfo;
    .registers 12

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mEmbeddingMatch:Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 2
    .line 3
    if-nez v0, :cond_16

    .line 4
    .line 5
    new-instance v0, Landroid/app/appsearch/SearchResult$TextMatchInfo;

    .line 6
    .line 7
    iget-object v1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 8
    .line 9
    iget-object v2, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 10
    .line 11
    iget-object v3, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 12
    .line 13
    invoke-direct {v0, v1, v2, v3}, Landroid/app/appsearch/SearchResult$TextMatchInfo;-><init>(Landroid/app/appsearch/SearchResult$MatchRange;Landroid/app/appsearch/SearchResult$MatchRange;Landroid/app/appsearch/SearchResult$MatchRange;)V

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mPropertyPath:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SearchResult$TextMatchInfo;->setPropertyPath(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    :goto_14
    move-object v9, v0

    .line 22
    goto :goto_18

    .line 23
    :cond_16
    const/4 v0, 0x0

    .line 24
    goto :goto_14

    .line 25
    :goto_18
    new-instance v1, Landroid/app/appsearch/SearchResult$MatchInfo;

    .line 26
    .line 27
    iget-object v2, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mPropertyPath:Ljava/lang/String;

    .line 28
    .line 29
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 30
    .line 31
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResult$MatchRange;->getStart()I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 36
    .line 37
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResult$MatchRange;->getEnd()I

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 42
    .line 43
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResult$MatchRange;->getStart()I

    .line 44
    .line 45
    .line 46
    move-result v5

    .line 47
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 48
    .line 49
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResult$MatchRange;->getEnd()I

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 54
    .line 55
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResult$MatchRange;->getStart()I

    .line 56
    .line 57
    .line 58
    move-result v7

    .line 59
    iget-object v0, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 60
    .line 61
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResult$MatchRange;->getEnd()I

    .line 62
    .line 63
    .line 64
    move-result v8

    .line 65
    iget-object v10, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mEmbeddingMatch:Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 66
    .line 67
    invoke-direct/range {v1 .. v10}, Landroid/app/appsearch/SearchResult$MatchInfo;-><init>(Ljava/lang/String;IIIIIILandroid/app/appsearch/SearchResult$TextMatchInfo;Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;)V

    .line 68
    .line 69
    .line 70
    return-object v1
.end method

.method public whitelist setEmbeddingMatch(Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;
    .registers 2

    .line 1
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mEmbeddingMatch:Landroid/app/appsearch/SearchResult$EmbeddingMatchInfo;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist setExactMatchRange(Landroid/app/appsearch/SearchResult$MatchRange;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-object v0, p1

    .line 5
    check-cast v0, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 6
    .line 7
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mExactMatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 8
    .line 9
    return-object p0
.end method

.method public whitelist setSnippetRange(Landroid/app/appsearch/SearchResult$MatchRange;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-object v0, p1

    .line 5
    check-cast v0, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 6
    .line 7
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSnippetRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 8
    .line 9
    return-object p0
.end method

.method public whitelist setSubmatchRange(Landroid/app/appsearch/SearchResult$MatchRange;)Landroid/app/appsearch/SearchResult$MatchInfo$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-object v0, p1

    .line 5
    check-cast v0, Landroid/app/appsearch/SearchResult$MatchRange;

    .line 6
    .line 7
    iput-object p1, p0, Landroid/app/appsearch/SearchResult$MatchInfo$Builder;->mSubmatchRange:Landroid/app/appsearch/SearchResult$MatchRange;

    .line 8
    .line 9
    return-object p0
.end method
