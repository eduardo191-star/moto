.class public abstract Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityListDefaultEntryHolder;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->INT32:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->MESSAGE:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 9
    .line 10
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->newDefaultInstance(Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityListDefaultEntryHolder;->defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 19
    .line 20
    return-void
.end method
