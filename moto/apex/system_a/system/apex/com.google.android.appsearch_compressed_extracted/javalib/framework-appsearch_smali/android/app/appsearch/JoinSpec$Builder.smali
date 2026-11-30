.class public final Landroid/app/appsearch/JoinSpec$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/JoinSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field private static final blacklist EMPTY_SEARCH_SPEC:Landroid/app/appsearch/SearchSpec;


# instance fields
.field private blacklist mAggregationScoringStrategy:I

.field private blacklist mChildPropertyExpression:Ljava/lang/String;

.field private blacklist mMaxJoinedResultCount:I

.field private blacklist mNestedQuery:Ljava/lang/String;

.field private blacklist mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/SearchSpec$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, Landroid/app/appsearch/JoinSpec$Builder;->EMPTY_SEARCH_SPEC:Landroid/app/appsearch/SearchSpec;

    .line 11
    .line 12
    return-void
.end method

.method public constructor whitelist <init>(Landroid/app/appsearch/JoinSpec;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedQuery:Ljava/lang/String;

    .line 7
    .line 8
    sget-object v0, Landroid/app/appsearch/JoinSpec$Builder;->EMPTY_SEARCH_SPEC:Landroid/app/appsearch/SearchSpec;

    .line 9
    .line 10
    iput-object v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 11
    .line 12
    const/16 v0, 0xa

    .line 13
    .line 14
    iput v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mMaxJoinedResultCount:I

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    iput v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mAggregationScoringStrategy:I

    .line 18
    .line 19
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getNestedQuery()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iput-object v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedQuery:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iput-object v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 33
    .line 34
    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getChildPropertyExpression()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iput-object v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mChildPropertyExpression:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getMaxJoinedResultCount()I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    iput v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mMaxJoinedResultCount:I

    .line 45
    .line 46
    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getAggregationScoringStrategy()I

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    iput p1, p0, Landroid/app/appsearch/JoinSpec$Builder;->mAggregationScoringStrategy:I

    .line 51
    .line 52
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const-string v0, ""

    iput-object v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedQuery:Ljava/lang/String;

    .line 55
    sget-object v0, Landroid/app/appsearch/JoinSpec$Builder;->EMPTY_SEARCH_SPEC:Landroid/app/appsearch/SearchSpec;

    iput-object v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;

    const/16 v0, 0xa

    .line 56
    iput v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mMaxJoinedResultCount:I

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Landroid/app/appsearch/JoinSpec$Builder;->mAggregationScoringStrategy:I

    .line 58
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    iput-object p1, p0, Landroid/app/appsearch/JoinSpec$Builder;->mChildPropertyExpression:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/app/appsearch/JoinSpec;
    .registers 7

    .line 1
    new-instance v0, Landroid/app/appsearch/JoinSpec;

    .line 2
    .line 3
    iget-object v1, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedQuery:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 6
    .line 7
    iget-object v3, p0, Landroid/app/appsearch/JoinSpec$Builder;->mChildPropertyExpression:Ljava/lang/String;

    .line 8
    .line 9
    iget v4, p0, Landroid/app/appsearch/JoinSpec$Builder;->mMaxJoinedResultCount:I

    .line 10
    .line 11
    iget v5, p0, Landroid/app/appsearch/JoinSpec$Builder;->mAggregationScoringStrategy:I

    .line 12
    .line 13
    invoke-direct/range {v0 .. v5}, Landroid/app/appsearch/JoinSpec;-><init>(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/lang/String;II)V

    .line 14
    .line 15
    .line 16
    return-object v0
.end method

.method public whitelist setAggregationScoringStrategy(I)Landroid/app/appsearch/JoinSpec$Builder;
    .registers 5

    .line 1
    const/4 v0, 0x5

    .line 2
    const-string v1, "aggregationScoringStrategy"

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-static {p1, v2, v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgumentInRange(IIILjava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iput p1, p0, Landroid/app/appsearch/JoinSpec$Builder;->mAggregationScoringStrategy:I

    .line 9
    .line 10
    return-object p0
.end method

.method public whitelist setChildPropertyExpression(Ljava/lang/String;)Landroid/app/appsearch/JoinSpec$Builder;
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroid/app/appsearch/JoinSpec$Builder;->mChildPropertyExpression:Ljava/lang/String;

    .line 5
    .line 6
    return-object p0
.end method

.method public whitelist setMaxJoinedResultCount(I)Landroid/app/appsearch/JoinSpec$Builder;
    .registers 2

    .line 1
    iput p1, p0, Landroid/app/appsearch/JoinSpec$Builder;->mMaxJoinedResultCount:I

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist setNestedSearch(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/JoinSpec$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedQuery:Ljava/lang/String;

    .line 8
    .line 9
    iput-object p2, p0, Landroid/app/appsearch/JoinSpec$Builder;->mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 10
    .line 11
    return-object p0
.end method
