.class abstract Lcom/android/x/ranging/com/google/common/collect/CollectCollectors;
.super Ljava/lang/Object;
.source "CollectCollectors.java"


# static fields
.field private static final TO_IMMUTABLE_LIST:Ljava/util/stream/Collector;

.field private static final TO_IMMUTABLE_RANGE_SET:Ljava/util/stream/Collector;

.field private static final TO_IMMUTABLE_SET:Ljava/util/stream/Collector;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 50
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda3;-><init>()V

    new-instance v2, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda4;-><init>()V

    new-instance v3, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda5;-><init>()V

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/util/stream/Collector$Characteristics;

    .line 51
    invoke-static {v0, v1, v2, v3, v5}, Ljava/util/stream/Collector;->of(Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;[Ljava/util/stream/Collector$Characteristics;)Ljava/util/stream/Collector;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors;->TO_IMMUTABLE_LIST:Ljava/util/stream/Collector;

    .line 57
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda6;-><init>()V

    new-instance v1, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda7;-><init>()V

    new-instance v2, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda8;-><init>()V

    new-instance v3, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda9;-><init>()V

    new-array v5, v4, [Ljava/util/stream/Collector$Characteristics;

    .line 58
    invoke-static {v0, v1, v2, v3, v5}, Ljava/util/stream/Collector;->of(Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;[Ljava/util/stream/Collector$Characteristics;)Ljava/util/stream/Collector;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors;->TO_IMMUTABLE_SET:Ljava/util/stream/Collector;

    .line 66
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda10;-><init>()V

    new-instance v1, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda11;-><init>()V

    new-instance v2, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda1;-><init>()V

    new-instance v3, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors$$ExternalSyntheticLambda2;-><init>()V

    new-array v4, v4, [Ljava/util/stream/Collector$Characteristics;

    .line 67
    invoke-static {v0, v1, v2, v3, v4}, Ljava/util/stream/Collector;->of(Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;[Ljava/util/stream/Collector$Characteristics;)Ljava/util/stream/Collector;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors;->TO_IMMUTABLE_RANGE_SET:Ljava/util/stream/Collector;

    return-void
.end method

.method static toImmutableSet()Ljava/util/stream/Collector;
    .registers 1

    .line 84
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/CollectCollectors;->TO_IMMUTABLE_SET:Ljava/util/stream/Collector;

    return-object v0
.end method
