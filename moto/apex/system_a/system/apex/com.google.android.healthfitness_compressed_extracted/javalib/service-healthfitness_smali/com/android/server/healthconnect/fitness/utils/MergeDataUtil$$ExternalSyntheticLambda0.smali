.class public final synthetic Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    check-cast p1, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 4
    .line 5
    packed-switch p0, :pswitch_data_18

    .line 6
    .line 7
    .line 8
    iget-object p0, p1, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 9
    .line 10
    return-object p0

    .line 11
    :pswitch_a
    iget-wide p0, p1, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->lastModifiedTime:J

    .line 12
    .line 13
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :pswitch_11
    iget p0, p1, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->priority:I

    .line 19
    .line 20
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_11
        :pswitch_a
    .end packed-switch
.end method
