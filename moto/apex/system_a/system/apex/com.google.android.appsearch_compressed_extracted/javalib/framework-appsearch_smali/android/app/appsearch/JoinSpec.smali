.class public final Landroid/app/appsearch/JoinSpec;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/JoinSpec$Builder;,
        Landroid/app/appsearch/JoinSpec$AggregationScoringStrategy;
    }
.end annotation


# static fields
.field public static final whitelist AGGREGATION_SCORING_AVG_RANKING_SIGNAL:I = 0x3

.field public static final whitelist AGGREGATION_SCORING_MAX_RANKING_SIGNAL:I = 0x4

.field public static final whitelist AGGREGATION_SCORING_MIN_RANKING_SIGNAL:I = 0x2

.field public static final whitelist AGGREGATION_SCORING_OUTER_RESULT_RANKING_SIGNAL:I = 0x0

.field public static final whitelist AGGREGATION_SCORING_RESULT_COUNT:I = 0x1

.field public static final whitelist AGGREGATION_SCORING_SUM_RANKING_SIGNAL:I = 0x5

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/JoinSpec;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist DEFAULT_MAX_JOINED_RESULT_COUNT:I = 0xa

.field public static final blacklist QUALIFIED_ID:Ljava/lang/String; = "this.qualifiedId()"


# instance fields
.field private final blacklist mAggregationScoringStrategy:I

.field private final blacklist mChildPropertyExpression:Ljava/lang/String;

.field private final blacklist mMaxJoinedResultCount:I

.field private final blacklist mNestedQuery:Ljava/lang/String;

.field private final blacklist mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/JoinSpecCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/JoinSpecCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/JoinSpec;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/lang/String;II)V
    .registers 6

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Landroid/app/appsearch/JoinSpec;->mNestedQuery:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-object p1, p2

    .line 13
    check-cast p1, Landroid/app/appsearch/SearchSpec;

    .line 14
    .line 15
    iput-object p2, p0, Landroid/app/appsearch/JoinSpec;->mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 16
    .line 17
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iput-object p3, p0, Landroid/app/appsearch/JoinSpec;->mChildPropertyExpression:Ljava/lang/String;

    .line 21
    .line 22
    iput p4, p0, Landroid/app/appsearch/JoinSpec;->mMaxJoinedResultCount:I

    .line 23
    .line 24
    iput p5, p0, Landroid/app/appsearch/JoinSpec;->mAggregationScoringStrategy:I

    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public whitelist getAggregationScoringStrategy()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/JoinSpec;->mAggregationScoringStrategy:I

    .line 2
    .line 3
    return p0
.end method

.method public whitelist getChildPropertyExpression()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/JoinSpec;->mChildPropertyExpression:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist getMaxJoinedResultCount()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/JoinSpec;->mMaxJoinedResultCount:I

    .line 2
    .line 3
    return p0
.end method

.method public whitelist getNestedQuery()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/JoinSpec;->mNestedQuery:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/JoinSpec;->mNestedSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/JoinSpecCreator;->writeToParcel(Landroid/app/appsearch/JoinSpec;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
