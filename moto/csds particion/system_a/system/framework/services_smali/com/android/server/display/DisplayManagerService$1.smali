.class Lcom/android/server/display/DisplayManagerService$1;
.super Ljava/lang/Object;
.source "DisplayManagerService.java"

# interfaces
.implements Lcom/android/server/display/DisplayBlanker;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/DisplayManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/DisplayManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/display/DisplayManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/display/DisplayManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 362
    iput-object p1, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized requestDisplayState(IIFF)V
    .registers 16
    .param p1, "displayId"    # I
    .param p2, "state"    # I
    .param p3, "brightness"    # F
    .param p4, "sdrBrightness"    # F

    monitor-enter p0

    .line 367
    const/4 v0, 0x1

    .line 368
    .local v0, "allInactive":Z
    const/4 v1, 0x1

    .line 370
    .local v1, "allOff":Z
    :try_start_3
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v2}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$fgetmSyncRoot(Lcom/android/server/display/DisplayManagerService;)Lcom/android/server/display/DisplayManagerService$SyncRoot;

    move-result-object v2

    monitor-enter v2
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_64

    .line 371
    :try_start_a
    iget-object v3, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v3}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$fgetmDisplayStates(Lcom/android/server/display/DisplayManagerService;)Landroid/util/SparseIntArray;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v3

    .line 372
    .local v3, "index":I
    const/4 v4, -0x1

    const/4 v5, 0x1

    if-le v3, v4, :cond_59

    .line 373
    iget-object v4, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v4}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$fgetmDisplayStates(Lcom/android/server/display/DisplayManagerService;)Landroid/util/SparseIntArray;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v4

    .line 374
    .local v4, "currentState":I
    if-eq p2, v4, :cond_26

    move v6, v5

    goto :goto_27

    :cond_26
    const/4 v6, 0x0

    .line 375
    .local v6, "stateChanged":Z
    :goto_27
    if-eqz v6, :cond_58

    .line 376
    iget-object v7, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v7}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$fgetmDisplayStates(Lcom/android/server/display/DisplayManagerService;)Landroid/util/SparseIntArray;

    move-result-object v7

    invoke-virtual {v7}, Landroid/util/SparseIntArray;->size()I

    move-result v7

    .line 377
    .local v7, "size":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_34
    if-ge v8, v7, :cond_58

    .line 378
    if-ne v8, v3, :cond_3a

    move v9, p2

    goto :goto_44

    :cond_3a
    iget-object v9, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v9}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$fgetmDisplayStates(Lcom/android/server/display/DisplayManagerService;)Landroid/util/SparseIntArray;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v9

    .line 379
    .local v9, "displayState":I
    :goto_44
    if-eq v9, v5, :cond_47

    .line 380
    const/4 v1, 0x0

    .line 382
    :cond_47
    invoke-static {v9}, Landroid/view/Display;->isActiveState(I)Z

    move-result v10

    if-eqz v10, :cond_4e

    .line 383
    const/4 v0, 0x0

    .line 385
    :cond_4e
    if-nez v1, :cond_53

    if-nez v0, :cond_53

    .line 386
    goto :goto_58

    .line 377
    .end local v9    # "displayState":I
    :cond_53
    add-int/lit8 v8, v8, 0x1

    goto :goto_34

    .line 393
    .end local v3    # "index":I
    .end local v4    # "currentState":I
    .end local v6    # "stateChanged":Z
    .end local v7    # "size":I
    .end local v8    # "i":I
    :catchall_56
    move-exception v3

    goto :goto_7a

    .line 390
    .restart local v3    # "index":I
    .restart local v6    # "stateChanged":Z
    :cond_58
    :goto_58
    goto :goto_5b

    .line 391
    .end local v6    # "stateChanged":Z
    :cond_59
    const/4 v4, 0x0

    move v6, v4

    .line 393
    .end local v3    # "index":I
    .restart local v6    # "stateChanged":Z
    :goto_5b
    monitor-exit v2
    :try_end_5c
    .catchall {:try_start_a .. :try_end_5c} :catchall_56

    .line 396
    if-ne p2, v5, :cond_66

    .line 397
    :try_start_5e
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v2, p1, p2, p3, p4}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$mrequestDisplayStateInternal(Lcom/android/server/display/DisplayManagerService;IIFF)V

    goto :goto_66

    .line 366
    .end local v0    # "allInactive":Z
    .end local v1    # "allOff":Z
    .end local v6    # "stateChanged":Z
    .end local p0    # "this":Lcom/android/server/display/DisplayManagerService$1;
    .end local p1    # "displayId":I
    .end local p2    # "state":I
    .end local p3    # "brightness":F
    .end local p4    # "sdrBrightness":F
    :catchall_64
    move-exception p1

    goto :goto_7e

    .line 400
    .restart local v0    # "allInactive":Z
    .restart local v1    # "allOff":Z
    .restart local v6    # "stateChanged":Z
    .restart local p1    # "displayId":I
    .restart local p2    # "state":I
    .restart local p3    # "brightness":F
    .restart local p4    # "sdrBrightness":F
    :cond_66
    :goto_66
    if-eqz v6, :cond_71

    .line 401
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v2}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$fgetmDisplayPowerCallbacks(Lcom/android/server/display/DisplayManagerService;)Landroid/hardware/display/DisplayManagerInternal$DisplayPowerCallbacks;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerCallbacks;->onDisplayStateChange(ZZ)V

    .line 404
    :cond_71
    if-eq p2, v5, :cond_78

    .line 405
    iget-object v2, p0, Lcom/android/server/display/DisplayManagerService$1;->this$0:Lcom/android/server/display/DisplayManagerService;

    invoke-static {v2, p1, p2, p3, p4}, Lcom/android/server/display/DisplayManagerService;->-$$Nest$mrequestDisplayStateInternal(Lcom/android/server/display/DisplayManagerService;IIFF)V
    :try_end_78
    .catchall {:try_start_5e .. :try_end_78} :catchall_64

    .line 407
    :cond_78
    monitor-exit p0

    return-void

    .line 393
    .end local v6    # "stateChanged":Z
    .restart local p0    # "this":Lcom/android/server/display/DisplayManagerService$1;
    :goto_7a
    :try_start_7a
    monitor-exit v2
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_7c

    :try_start_7b
    throw v3
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_64

    .end local p0    # "this":Lcom/android/server/display/DisplayManagerService$1;
    :catchall_7c
    move-exception v3

    goto :goto_7a

    .line 366
    .end local v0    # "allInactive":Z
    .end local v1    # "allOff":Z
    .end local p1    # "displayId":I
    .end local p2    # "state":I
    .end local p3    # "brightness":F
    .end local p4    # "sdrBrightness":F
    :goto_7e
    monitor-exit p0

    throw p1
.end method
