.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$10:J

.field public synthetic f$11:J

.field public synthetic f$2:Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;

.field public synthetic f$3:Z

.field public synthetic f$4:Ljava/lang/String;

.field public synthetic f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

.field public synthetic f$6:Ljava/lang/String;

.field public synthetic f$7:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

.field public synthetic f$8:J

.field public synthetic f$9:I


# virtual methods
.method public final run()V
    .registers 16

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$2:Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;

    .line 6
    .line 7
    iget-boolean v3, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$3:Z

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 12
    .line 13
    iget-object v6, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$6:Ljava/lang/String;

    .line 14
    .line 15
    iget-object v7, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$7:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 16
    .line 17
    iget-wide v8, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$8:J

    .line 18
    .line 19
    iget v10, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$9:I

    .line 20
    .line 21
    iget-wide v11, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$10:J

    .line 22
    .line 23
    iget-wide v13, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$11:J

    .line 24
    .line 25
    invoke-virtual/range {v0 .. v14}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$openBlobForRead$8(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;ZLjava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Ljava/lang/String;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JIJJ)V

    .line 26
    .line 27
    .line 28
    return-void
.end method
