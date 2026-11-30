.class public final synthetic Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;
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
    iput p1, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;->$r8$classId:I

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
    iget v0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_56

    .line 6
    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 9
    .line 10
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    invoke-static {p1}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;->getRecordTypeId(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :pswitch_17
    check-cast p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 25
    .line 26
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    const-string v0, "CloudRestoreManager"

    .line 32
    .line 33
    :try_start_20
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mRecordProtoConverter:Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;->toRecordInternal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 36
    .line 37
    .line 38
    move-result-object p0
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_26} :catch_29
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_26} :catch_27

    .line 39
    goto :goto_31

    .line 40
    :catch_27
    move-exception p0

    .line 41
    goto :goto_2b

    .line 42
    :catch_29
    move-exception p0

    .line 43
    goto :goto_32

    .line 44
    :goto_2b
    const-string p1, "Failed to convert record"

    .line 45
    .line 46
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    .line 48
    .line 49
    const/4 p0, 0x0

    .line 50
    :goto_31
    return-object p0

    .line 51
    :goto_32
    const-string p1, "Failed to convert record, likely because the record type is not supported"

    .line 52
    .line 53
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    .line 55
    .line 56
    throw p0

    .line 57
    :pswitch_38
    check-cast p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 58
    .line 59
    check-cast p1, Landroid/health/connect/backuprestore/RestoreChange;

    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    :try_start_3f
    invoke-virtual {p1}, Landroid/health/connect/backuprestore/RestoreChange;->getData()[B

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;->parseFrom([B)Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;->getRecord()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 73
    .line 74
    .line 75
    move-result-object p0
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_4b} :catch_4c

    .line 76
    goto :goto_55

    .line 77
    :catch_4c
    move-exception p0

    .line 78
    const-string p1, "CloudRestoreManager"

    .line 79
    .line 80
    const-string v0, "Failed to parse record"

    .line 81
    .line 82
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    .line 84
    .line 85
    const/4 p0, 0x0

    .line 86
    :goto_55
    return-object p0

    .line 87
    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_38
        :pswitch_17
    .end packed-switch
.end method
