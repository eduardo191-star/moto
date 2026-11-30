.class public final Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumVerifier;


# static fields
.field public static final INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

.field public static final INSTANCE$1:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

.field public static final INSTANCE$2:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->INSTANCE$1:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 8
    .line 9
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;-><init>(I)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->INSTANCE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 16
    .line 17
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 18
    .line 19
    const/4 v1, 0x2

    .line 20
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;-><init>(I)V

    .line 21
    .line 22
    .line 23
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->INSTANCE$2:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;

    .line 24
    .line 25
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->$r8$classId:I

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
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code$CodeVerifier;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_24

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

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
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;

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
    :pswitch_19
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    if-eqz p0, :cond_21

    .line 31
    .line 32
    const/4 p0, 0x1

    .line 33
    goto :goto_22

    .line 34
    :cond_21
    const/4 p0, 0x0

    .line 35
    :goto_22
    return p0

    .line 36
    nop

    .line 37
    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_19
        :pswitch_f
    .end packed-switch
.end method
