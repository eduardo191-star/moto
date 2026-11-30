.class public final synthetic Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->addAppInfoIfNoAppInfoEntryExists(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method
