.class final Lcom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener;
.super Lcom/android/server/permission/access/appop/AppIdAppOpPolicy$OnAppOpModeChangedListener;
.source "AppOpService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/permission/access/appop/AppOpService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "OnAppIdAppOpModeChangedListener"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppOpService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppOpService.kt\ncom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener\n+ 2 LongSparseArrayExtensions.kt\ncom/android/server/permission/access/collection/LongSparseArrayExtensionsKt\n+ 3 ArraySetExtensions.kt\ncom/android/server/permission/access/collection/ArraySetExtensionsKt\n*L\n1#1,593:1\n104#2,2:594\n40#2:596\n100#2:597\n41#2:598\n43#2:603\n42#3,4:599\n*S KotlinDebug\n*F\n+ 1 AppOpService.kt\ncom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener\n*L\n410#1:594,2\n415#1:596\n415#1:597\n415#1:598\n415#1:603\n416#1:599,4\n*E\n"
.end annotation


# instance fields
.field private final pendingChanges:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/server/permission/access/appop/AppOpService;


# direct methods
.method public constructor <init>(Lcom/android/server/permission/access/appop/AppOpService;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/permission/access/appop/AppOpService;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lcom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener;->this$0:Lcom/android/server/permission/access/appop/AppOpService;

    .line 395
    invoke-direct {p0}, Lcom/android/server/permission/access/appop/AppIdAppOpPolicy$OnAppOpModeChangedListener;-><init>()V

    .line 397
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener;->pendingChanges:Landroid/util/LongSparseArray;

    .line 394
    return-void
.end method


# virtual methods
.method public onAppOpModeChanged(IILjava/lang/String;II)V
    .registers 13
    .param p1, "appId"    # I
    .param p2, "userId"    # I
    .param p3, "appOpName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "oldMode"    # I
    .param p5, "newMode"    # I

    .line 406
    invoke-static {p2, p1}, Landroid/os/UserHandle;->getUid(II)I

    move-result v0

    .line 407
    .local v0, "uid":I
    invoke-static {p3}, Landroid/app/AppOpsManager;->strOpToOp(Ljava/lang/String;)I

    move-result v1

    .line 408
    .local v1, "appOpCode":I
    invoke-static {v0, v1}, Lcom/android/internal/util/IntPair;->of(II)J

    move-result-wide v2

    .line 410
    .local v2, "key":J
    iget-object v4, p0, Lcom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener;->pendingChanges:Landroid/util/LongSparseArray;

    .local v4, "$this$set$iv":Landroid/util/LongSparseArray;
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .local v5, "value$iv":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 104
    .local v6, "$i$f$set":I
    invoke-virtual {v4, v2, v3, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 105
    nop

    .line 411
    .end local v4    # "$this$set$iv":Landroid/util/LongSparseArray;
    .end local v5    # "value$iv":Ljava/lang/Object;
    .end local v6    # "$i$f$set":I
    return-void
.end method

.method public onStateMutated()V
    .registers 20

    .line 414
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener;->this$0:Lcom/android/server/permission/access/appop/AppOpService;

    # getter for: Lcom/android/server/permission/access/appop/AppOpService;->listeners:Landroid/util/ArraySet;
    invoke-static {v1}, Lcom/android/server/permission/access/appop/AppOpService;->access$getListeners$p(Lcom/android/server/permission/access/appop/AppOpService;)Landroid/util/ArraySet;

    move-result-object v1

    .line 415
    .local v1, "listenersLocal":Landroid/util/ArraySet;
    iget-object v2, v0, Lcom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener;->pendingChanges:Landroid/util/LongSparseArray;

    .local v2, "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    const/4 v3, 0x0

    .line 40
    .local v3, "$i$f$forEachIndexed":I
    const/4 v4, 0x0

    .local v4, "index$iv":I
    move-object v5, v2

    .local v5, "$this$size$iv$iv":Landroid/util/LongSparseArray;
    const/4 v6, 0x0

    .line 100
    .local v6, "$i$f$getSize":I
    invoke-virtual {v5}, Landroid/util/LongSparseArray;->size()I

    move-result v5

    .line 40
    .end local v5    # "$this$size$iv$iv":Landroid/util/LongSparseArray;
    .end local v6    # "$i$f$getSize":I
    nop

    :goto_13
    if-ge v4, v5, :cond_63

    .line 41
    invoke-virtual {v2, v4}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v6

    .local v6, "key":J
    invoke-virtual {v2, v4}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .local v8, "mode":I
    const/4 v9, 0x0

    .line 416
    .local v9, "$i$a$-forEachIndexed-AppOpService$OnAppIdAppOpModeChangedListener$onStateMutated$1":I
    move-object v10, v1

    .local v10, "$this$forEachIndexed$iv":Landroid/util/ArraySet;
    const/4 v11, 0x0

    .line 42
    .local v11, "$i$f$forEachIndexed":I
    const/4 v12, 0x0

    .local v12, "index$iv":I
    invoke-virtual {v10}, Landroid/util/ArraySet;->size()I

    move-result v13

    :goto_2b
    if-ge v12, v13, :cond_57

    .line 43
    invoke-virtual {v10, v12}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/appop/AppOpsCheckingServiceInterface$AppOpsModeChangedListener;

    .local v14, "listener":Lcom/android/server/appop/AppOpsCheckingServiceInterface$AppOpsModeChangedListener;
    const/4 v15, 0x0

    .line 417
    .local v15, "$i$a$-forEachIndexed-AppOpService$OnAppIdAppOpModeChangedListener$onStateMutated$1$1":I
    move-object/from16 v16, v1

    .end local v1    # "listenersLocal":Landroid/util/ArraySet;
    .local v16, "listenersLocal":Landroid/util/ArraySet;
    invoke-static {v6, v7}, Lcom/android/internal/util/IntPair;->first(J)I

    move-result v1

    .line 418
    .local v1, "uid":I
    move-object/from16 v17, v2

    .end local v2    # "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .local v17, "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    invoke-static {v6, v7}, Lcom/android/internal/util/IntPair;->second(J)I

    move-result v2

    .line 420
    .local v2, "appOpCode":I
    nop

    .line 421
    nop

    .line 422
    nop

    .line 423
    nop

    .line 424
    nop

    .line 420
    move/from16 v18, v3

    .end local v3    # "$i$f$forEachIndexed":I
    .local v18, "$i$f$forEachIndexed":I
    const-string v3, "default:0"

    invoke-interface {v14, v1, v2, v8, v3}, Lcom/android/server/appop/AppOpsCheckingServiceInterface$AppOpsModeChangedListener;->onUidModeChanged(IIILjava/lang/String;)V

    .line 426
    nop

    .line 43
    .end local v1    # "uid":I
    .end local v2    # "appOpCode":I
    .end local v14    # "listener":Lcom/android/server/appop/AppOpsCheckingServiceInterface$AppOpsModeChangedListener;
    .end local v15    # "$i$a$-forEachIndexed-AppOpService$OnAppIdAppOpModeChangedListener$onStateMutated$1$1":I
    nop

    .line 42
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move/from16 v3, v18

    goto :goto_2b

    .end local v16    # "listenersLocal":Landroid/util/ArraySet;
    .end local v17    # "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .end local v18    # "$i$f$forEachIndexed":I
    .local v1, "listenersLocal":Landroid/util/ArraySet;
    .local v2, "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .restart local v3    # "$i$f$forEachIndexed":I
    :cond_57
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v3

    .line 45
    .end local v1    # "listenersLocal":Landroid/util/ArraySet;
    .end local v2    # "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .end local v3    # "$i$f$forEachIndexed":I
    .end local v12    # "index$iv":I
    .restart local v16    # "listenersLocal":Landroid/util/ArraySet;
    .restart local v17    # "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .restart local v18    # "$i$f$forEachIndexed":I
    nop

    .line 427
    .end local v10    # "$this$forEachIndexed$iv":Landroid/util/ArraySet;
    .end local v11    # "$i$f$forEachIndexed":I
    nop

    .line 41
    .end local v6    # "key":J
    .end local v8    # "mode":I
    .end local v9    # "$i$a$-forEachIndexed-AppOpService$OnAppIdAppOpModeChangedListener$onStateMutated$1":I
    nop

    .line 40
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .end local v16    # "listenersLocal":Landroid/util/ArraySet;
    .end local v17    # "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .end local v18    # "$i$f$forEachIndexed":I
    .restart local v1    # "listenersLocal":Landroid/util/ArraySet;
    .restart local v2    # "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .restart local v3    # "$i$f$forEachIndexed":I
    :cond_63
    move-object/from16 v16, v1

    .line 43
    .end local v1    # "listenersLocal":Landroid/util/ArraySet;
    .end local v4    # "index$iv":I
    .restart local v16    # "listenersLocal":Landroid/util/ArraySet;
    nop

    .line 429
    .end local v2    # "$this$forEachIndexed$iv":Landroid/util/LongSparseArray;
    .end local v3    # "$i$f$forEachIndexed":I
    iget-object v1, v0, Lcom/android/server/permission/access/appop/AppOpService$OnAppIdAppOpModeChangedListener;->pendingChanges:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 430
    return-void
.end method
