.class public final Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;


# static fields
.field public static final INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

.field public static final INSTANCE$1:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 8
    .line 9
    new-instance v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;-><init>(I)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;

    .line 16
    .line 17
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final isInRange(I)Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code$CodeVerifier;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_1a

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    if-eqz p0, :cond_d

    .line 11
    .line 12
    const/4 p0, 0x1

    .line 13
    goto :goto_e

    .line 14
    :cond_d
    const/4 p0, 0x0

    .line 15
    :goto_e
    return p0

    .line 16
    :pswitch_f
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Order$Code;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    if-eqz p0, :cond_17

    .line 21
    .line 22
    const/4 p0, 0x1

    .line 23
    goto :goto_18

    .line 24
    :cond_17
    const/4 p0, 0x0

    .line 25
    :goto_18
    return p0

    .line 26
    nop

    .line 27
    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
