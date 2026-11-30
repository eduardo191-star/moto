.class public final synthetic Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public synthetic f$1:[Ljava/lang/String;


# virtual methods
.method public final run()V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda1;->f$1:[Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    array-length v1, p0

    .line 9
    const/4 v2, 0x0

    .line 10
    :goto_9
    if-ge v2, v1, :cond_15

    .line 11
    .line 12
    aget-object v3, p0, v2

    .line 13
    .line 14
    iget-object v4, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 15
    .line 16
    invoke-virtual {v4, v3}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->maybeRemoveAppWithoutWritePermissionsFromPriorityList(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    add-int/lit8 v2, v2, 0x1

    .line 20
    .line 21
    goto :goto_9

    .line 22
    :cond_15
    return-void
.end method
