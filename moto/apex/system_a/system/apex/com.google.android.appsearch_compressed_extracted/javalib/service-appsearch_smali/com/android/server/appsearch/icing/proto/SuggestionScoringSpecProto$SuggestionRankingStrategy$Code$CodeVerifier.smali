.class public final Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code$CodeVerifier;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;


# static fields
.field public static final INSTANCE:Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code$CodeVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code$CodeVerifier;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code$CodeVerifier;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final isInRange(I)Z
    .registers 2

    .line 1
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method
