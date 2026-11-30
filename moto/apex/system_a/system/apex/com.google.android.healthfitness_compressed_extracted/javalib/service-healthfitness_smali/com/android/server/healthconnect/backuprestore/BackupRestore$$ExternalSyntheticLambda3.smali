.class public final synthetic Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Ljava/io/File;

.field public synthetic f$1:Ljava/util/Map;


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda3;->f$1:Ljava/util/Map;

    .line 4
    .line 5
    check-cast p1, Ljava/lang/String;

    .line 6
    .line 7
    check-cast p2, Landroid/os/ParcelFileDescriptor;

    .line 8
    .line 9
    invoke-static {v0, p0, p1, p2}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->lambda$stageAllHealthConnectRemoteData$0(Ljava/io/File;Ljava/util/Map;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
