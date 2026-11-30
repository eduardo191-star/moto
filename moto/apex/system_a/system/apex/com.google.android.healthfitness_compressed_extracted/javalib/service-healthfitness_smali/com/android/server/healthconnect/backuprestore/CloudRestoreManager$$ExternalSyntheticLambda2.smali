.class public final synthetic Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;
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
    iput p1, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;->$r8$classId:I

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
    iget p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_1a

    .line 4
    .line 5
    .line 6
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :pswitch_c
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :pswitch_13
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 21
    .line 22
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getPackageName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_13
        :pswitch_c
    .end packed-switch
.end method
