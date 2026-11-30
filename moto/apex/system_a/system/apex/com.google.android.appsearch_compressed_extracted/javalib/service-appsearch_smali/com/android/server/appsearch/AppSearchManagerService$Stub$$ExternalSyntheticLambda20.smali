.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:Ljava/lang/String;

.field public synthetic f$3:Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;

.field public synthetic f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

.field public synthetic f$5:J

.field public synthetic f$6:J

.field public synthetic f$7:J


# virtual methods
.method public final run()V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$3:Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 10
    .line 11
    iget-wide v5, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$5:J

    .line 12
    .line 13
    iget-wide v7, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$6:J

    .line 14
    .line 15
    iget-wide v9, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$7:J

    .line 16
    .line 17
    invoke-virtual/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$invalidateNextPageToken$13(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJJ)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
