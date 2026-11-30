.class public final enum Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;
.super Ljava/lang/Enum;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;",
        ">;",
        "Lcom/android/server/appsearch/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

.field public static final enum SCORABLE_PROPERTY_RANKING:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

.field public static final enum SCORING_FEATURE_TYPE_UNKNOWN:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 2
    .line 3
    const-string v1, "SCORING_FEATURE_TYPE_UNKNOWN"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->SCORING_FEATURE_TYPE_UNKNOWN:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 10
    .line 11
    new-instance v1, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 12
    .line 13
    const-string v2, "SCORABLE_PROPERTY_RANKING"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->SCORABLE_PROPERTY_RANKING:Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 20
    .line 21
    filled-new-array {v0, v1}, [Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->$VALUES:[Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 26
    .line 27
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->$VALUES:[Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringFeatureType;->value:I

    .line 2
    .line 3
    return p0
.end method
