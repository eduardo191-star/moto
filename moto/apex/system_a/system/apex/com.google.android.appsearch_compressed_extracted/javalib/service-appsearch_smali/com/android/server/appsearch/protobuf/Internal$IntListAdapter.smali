.class public final Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;
.super Ljava/util/AbstractList;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final converter:Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;

.field public final fromList:Lcom/android/server/appsearch/protobuf/Internal$IntList;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/protobuf/Internal$IntList;Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;->fromList:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;->converter:Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;->converter:Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter$IntConverter;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;->fromList:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 4
    .line 5
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/IntArrayList;->getInt(I)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    check-cast v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$1;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    sget-object p1, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->SCORING_FEATURE_TYPE_UNKNOWN:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 17
    .line 18
    if-eqz p0, :cond_1b

    .line 19
    .line 20
    const/4 v0, 0x1

    .line 21
    if-eq p0, v0, :cond_18

    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    goto :goto_1c

    .line 25
    :cond_18
    sget-object p0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->SCORABLE_PROPERTY_RANKING:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 26
    .line 27
    goto :goto_1c

    .line 28
    :cond_1b
    move-object p0, p1

    .line 29
    :goto_1c
    if-nez p0, :cond_1f

    .line 30
    .line 31
    return-object p1

    .line 32
    :cond_1f
    return-object p0
.end method

.method public final size()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/Internal$IntListAdapter;->fromList:Lcom/android/server/appsearch/protobuf/Internal$IntList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/IntArrayList;

    .line 4
    .line 5
    iget p0, p0, Lcom/android/server/appsearch/protobuf/IntArrayList;->size:I

    .line 6
    .line 7
    return p0
.end method
