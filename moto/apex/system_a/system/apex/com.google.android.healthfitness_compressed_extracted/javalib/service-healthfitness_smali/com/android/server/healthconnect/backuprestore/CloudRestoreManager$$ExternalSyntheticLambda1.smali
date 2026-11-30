.class public final synthetic Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_12

    .line 4
    .line 5
    .line 6
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 7
    .line 8
    :goto_7
    invoke-static {p1}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0

    .line 13
    :pswitch_c
    check-cast p1, Ljava/util/UUID;

    .line 14
    .line 15
    goto :goto_7

    .line 16
    :pswitch_f
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 17
    .line 18
    goto :goto_7

    .line 19
    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method
