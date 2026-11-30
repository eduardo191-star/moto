.class public final synthetic Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Class;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;->$r8$classId:I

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
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Class;

    .line 4
    .line 5
    check-cast p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRow;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    packed-switch v0, :pswitch_data_14

    .line 12
    .line 13
    .line 14
    check-cast p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;

    .line 15
    .line 16
    return-object p0

    .line 17
    :pswitch_10
    check-cast p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;

    .line 18
    .line 19
    return-object p0

    .line 20
    nop

    .line 21
    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_10
    .end packed-switch
.end method
