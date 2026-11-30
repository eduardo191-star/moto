.class public final synthetic Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/String;

    .line 4
    .line 5
    check-cast p2, Ljava/util/Set;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 8
    .line 9
    invoke-virtual {p0, p2, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->updateAppInfoRecordTypesUsedOnInsert(Ljava/util/Set;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
