.class public final synthetic Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

.field public synthetic f$1:Ljava/lang/String;


# virtual methods
.method public final run()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v0, v0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->maybeRemoveAppWithoutWritePermissionsFromPriorityList(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
