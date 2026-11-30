.class public abstract Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfoDefaultEntryHolder;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->STRING:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->MESSAGE:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    const-string v3, ""

    .line 10
    .line 11
    invoke-static {v0, v3, v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->newDefaultInstance(Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfoDefaultEntryHolder;->defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 16
    .line 17
    return-void
.end method
