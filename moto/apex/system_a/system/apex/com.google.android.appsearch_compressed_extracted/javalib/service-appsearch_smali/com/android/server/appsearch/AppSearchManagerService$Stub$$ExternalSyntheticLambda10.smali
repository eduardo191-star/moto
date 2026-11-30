.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$10:J

.field public synthetic f$2:Landroid/app/appsearch/aidl/SetSchemaAidlRequest;

.field public synthetic f$3:Landroid/os/UserHandle;

.field public synthetic f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

.field public synthetic f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

.field public synthetic f$6:J

.field public synthetic f$7:J

.field public synthetic f$8:J

.field public synthetic f$9:J


# virtual methods
.method public final run()V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    .line 7
    .line 8
    move-object v3, v2

    .line 9
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$2:Landroid/app/appsearch/aidl/SetSchemaAidlRequest;

    .line 10
    .line 11
    move-object v4, v3

    .line 12
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$3:Landroid/os/UserHandle;

    .line 13
    .line 14
    move-object v5, v4

    .line 15
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 16
    .line 17
    move-object v6, v5

    .line 18
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 19
    .line 20
    move-object v8, v6

    .line 21
    iget-wide v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$6:J

    .line 22
    .line 23
    move-object v10, v8

    .line 24
    iget-wide v8, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$7:J

    .line 25
    .line 26
    move-object v12, v10

    .line 27
    iget-wide v10, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$8:J

    .line 28
    .line 29
    move-object v14, v12

    .line 30
    iget-wide v12, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$9:J

    .line 31
    .line 32
    move-object v15, v1

    .line 33
    iget-wide v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$10:J

    .line 34
    .line 35
    move-wide/from16 v16, v0

    .line 36
    .line 37
    move-object v0, v14

    .line 38
    move-object v1, v15

    .line 39
    move-wide/from16 v14, v16

    .line 40
    .line 41
    invoke-virtual/range {v0 .. v15}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$setSchema$0(Ljava/lang/String;Landroid/app/appsearch/aidl/SetSchemaAidlRequest;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJJJ)V

    .line 42
    .line 43
    .line 44
    return-void
.end method
