.class public final synthetic Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

.field public synthetic f$1:Ljava/util/Map;


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    .line 4
    .line 5
    check-cast p1, Ljava/lang/Integer;

    .line 6
    .line 7
    check-cast p2, Ljava/util/List;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iget-object v0, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 17
    .line 18
    invoke-virtual {v0, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageNames(Ljava/util/List;)Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 23
    .line 24
    .line 25
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 26
    .line 27
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;

    .line 28
    .line 29
    invoke-static {v0, p2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;->-$$Nest$maddAllPackageName(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;Ljava/lang/Iterable;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 33
    .line 34
    .line 35
    move-result-object p2

    .line 36
    check-cast p2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;

    .line 37
    .line 38
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    return-void
.end method
