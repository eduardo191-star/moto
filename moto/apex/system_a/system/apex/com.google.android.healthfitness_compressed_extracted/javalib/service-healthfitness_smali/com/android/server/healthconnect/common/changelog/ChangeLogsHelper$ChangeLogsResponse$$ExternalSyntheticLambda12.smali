.class public final synthetic Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda12;->$r8$classId:I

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
    iget v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda12;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda12;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_24

    .line 6
    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;

    .line 9
    .line 10
    check-cast p1, Landroid/health/connect/MedicalResourceId;

    .line 11
    .line 12
    new-instance v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;

    .line 13
    .line 14
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;->timeStamp:Ljava/time/Instant;

    .line 15
    .line 16
    invoke-direct {v0, p1, p0}, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedMedicalResource;-><init>(Landroid/health/connect/MedicalResourceId;Ljava/time/Instant;)V

    .line 17
    .line 18
    .line 19
    return-object v0

    .line 20
    :pswitch_13
    check-cast p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;

    .line 21
    .line 22
    check-cast p1, Ljava/util/UUID;

    .line 23
    .line 24
    new-instance v0, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;->timeStamp:Ljava/time/Instant;

    .line 31
    .line 32
    invoke-direct {v0, p1, p0}, Landroid/health/connect/changelog/ChangeLogsResponse$DeletedLog;-><init>(Ljava/lang/String;Ljava/time/Instant;)V

    .line 33
    .line 34
    .line 35
    return-object v0

    .line 36
    nop

    .line 37
    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch
.end method
