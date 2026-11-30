.class public final enum Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;
.super Ljava/lang/Enum;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

.field public static final enum INSTANT_RECORD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

.field public static final enum INTERVAL_RECORD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

.field public static final enum SUBRECORD_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 2
    .line 3
    const/16 v1, 0x64

    .line 4
    .line 5
    const-string v2, "INTERVAL_RECORD"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-direct {v0, v2, v3, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;-><init>(Ljava/lang/String;II)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->INTERVAL_RECORD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 12
    .line 13
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    const/16 v4, 0x65

    .line 17
    .line 18
    const-string v5, "INSTANT_RECORD"

    .line 19
    .line 20
    invoke-direct {v1, v5, v2, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;-><init>(Ljava/lang/String;II)V

    .line 21
    .line 22
    .line 23
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->INSTANT_RECORD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 24
    .line 25
    new-instance v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 26
    .line 27
    const-string v4, "SUBRECORD_NOT_SET"

    .line 28
    .line 29
    const/4 v5, 0x2

    .line 30
    invoke-direct {v2, v4, v5, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;-><init>(Ljava/lang/String;II)V

    .line 31
    .line 32
    .line 33
    sput-object v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->SUBRECORD_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 34
    .line 35
    filled-new-array {v0, v1, v2}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 40
    .line 41
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 8
    .line 9
    return-object v0
.end method
