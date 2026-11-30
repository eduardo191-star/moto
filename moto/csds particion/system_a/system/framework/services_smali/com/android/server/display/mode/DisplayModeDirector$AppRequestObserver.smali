.class public final Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;
.super Ljava/lang/Object;
.source "DisplayModeDirector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/mode/DisplayModeDirector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AppRequestObserver"
.end annotation


# instance fields
.field private final mIgnorePreferredRefreshRate:Z

.field final synthetic this$0:Lcom/android/server/display/mode/DisplayModeDirector;


# direct methods
.method static bridge synthetic -$$Nest$mdumpLocked(Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;Ljava/io/PrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->dumpLocked(Ljava/io/PrintWriter;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/display/mode/DisplayModeDirector;Lcom/android/server/display/feature/DisplayManagerFlags;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/display/mode/DisplayModeDirector;
    .param p2, "flags"    # Lcom/android/server/display/feature/DisplayManagerFlags;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1313
    iput-object p1, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1314
    invoke-virtual {p2}, Lcom/android/server/display/feature/DisplayManagerFlags;->ignoreAppPreferredRefreshRateRequest()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->mIgnorePreferredRefreshRate:Z

    .line 1315
    return-void
.end method

.method private dumpLocked(Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 1416
    const-string v0, "  AppRequestObserver"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1417
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    mIgnorePreferredRefreshRate: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->mIgnorePreferredRefreshRate:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1418
    return-void
.end method

.method private findAppModeByIdLocked(II)Landroid/view/Display$Mode;
    .registers 9
    .param p1, "displayId"    # I
    .param p2, "modeId"    # I

    .line 1403
    iget-object v0, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-static {v0}, Lcom/android/server/display/mode/DisplayModeDirector;->-$$Nest$fgetmAppSupportedModesByDisplay(Lcom/android/server/display/mode/DisplayModeDirector;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/view/Display$Mode;

    .line 1404
    .local v0, "modes":[Landroid/view/Display$Mode;
    const/4 v1, 0x0

    if-nez v0, :cond_10

    .line 1405
    return-object v1

    .line 1407
    :cond_10
    array-length v2, v0

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v2, :cond_21

    aget-object v4, v0, v3

    .line 1408
    .local v4, "mode":Landroid/view/Display$Mode;
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getModeId()I

    move-result v5

    if-ne v5, p2, :cond_1d

    .line 1409
    return-object v4

    .line 1408
    :cond_1d
    nop

    .line 1407
    .end local v4    # "mode":Landroid/view/Display$Mode;
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 1412
    :cond_21
    return-object v1
.end method

.method private findDefaultModeByRefreshRateLocked(IF)Landroid/view/Display$Mode;
    .registers 9
    .param p1, "displayId"    # I
    .param p2, "refreshRate"    # F
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1391
    iget-object v0, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-static {v0}, Lcom/android/server/display/mode/DisplayModeDirector;->-$$Nest$fgetmAppSupportedModesByDisplay(Lcom/android/server/display/mode/DisplayModeDirector;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/view/Display$Mode;

    .line 1392
    .local v0, "modes":[Landroid/view/Display$Mode;
    iget-object v1, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-static {v1}, Lcom/android/server/display/mode/DisplayModeDirector;->-$$Nest$fgetmDefaultModeByDisplay(Lcom/android/server/display/mode/DisplayModeDirector;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Display$Mode;

    .line 1393
    .local v1, "defaultMode":Landroid/view/Display$Mode;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_19
    array-length v3, v0

    if-ge v2, v3, :cond_32

    .line 1394
    aget-object v3, v0, v2

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v4

    .line 1395
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v5

    .line 1394
    invoke-virtual {v3, v4, v5, p2}, Landroid/view/Display$Mode;->matches(IIF)Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 1396
    aget-object v3, v0, v2

    return-object v3

    .line 1393
    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_32
    nop

    .line 1399
    .end local v2    # "i":I
    const/4 v2, 0x0

    return-object v2
.end method

.method private findModeLocked(IIF)Landroid/view/Display$Mode;
    .registers 7
    .param p1, "displayId"    # I
    .param p2, "modeId"    # I
    .param p3, "requestedRefreshRate"    # F

    .line 1340
    const/4 v0, 0x0

    .line 1341
    .local v0, "mode":Landroid/view/Display$Mode;
    if-eqz p2, :cond_8

    .line 1342
    invoke-direct {p0, p1, p2}, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->findAppModeByIdLocked(II)Landroid/view/Display$Mode;

    move-result-object v0

    goto :goto_35

    .line 1343
    :cond_8
    const/4 v1, 0x0

    cmpl-float v1, p3, v1

    if-eqz v1, :cond_35

    iget-boolean v1, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->mIgnorePreferredRefreshRate:Z

    if-nez v1, :cond_35

    .line 1346
    invoke-direct {p0, p1, p3}, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->findDefaultModeByRefreshRateLocked(IF)Landroid/view/Display$Mode;

    move-result-object v0

    .line 1347
    if-nez v0, :cond_35

    .line 1348
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t find a mode for the requestedRefreshRate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " on Display: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DisplayModeDirector"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1352
    :cond_35
    :goto_35
    return-object v0
.end method

.method private getBaseModeVote(Landroid/view/Display$Mode;F)Lcom/android/server/display/mode/Vote;
    .registers 5
    .param p1, "mode"    # Landroid/view/Display$Mode;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "requestedRefreshRate"    # F

    .line 1376
    const/4 v0, 0x0

    .line 1377
    .local v0, "vote":Lcom/android/server/display/mode/Vote;
    if-eqz p1, :cond_1b

    .line 1378
    invoke-virtual {p1}, Landroid/view/Display$Mode;->isSynthetic()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1379
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Lcom/android/server/display/mode/Vote;->forRequestedRefreshRate(F)Lcom/android/server/display/mode/Vote;

    move-result-object v0

    goto :goto_28

    .line 1381
    :cond_12
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Lcom/android/server/display/mode/Vote;->forBaseModeRefreshRate(F)Lcom/android/server/display/mode/Vote;

    move-result-object v0

    goto :goto_28

    .line 1383
    :cond_1b
    const/4 v1, 0x0

    cmpl-float v1, p2, v1

    if-eqz v1, :cond_28

    iget-boolean v1, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->mIgnorePreferredRefreshRate:Z

    if-eqz v1, :cond_28

    .line 1384
    invoke-static {p2}, Lcom/android/server/display/mode/Vote;->forRequestedRefreshRate(F)Lcom/android/server/display/mode/Vote;

    move-result-object v0

    .line 1386
    :cond_28
    :goto_28
    return-object v0
.end method

.method private getFrameRateVote(FF)Lcom/android/server/display/mode/Vote;
    .registers 7
    .param p1, "minRefreshRate"    # F
    .param p2, "maxRefreshRate"    # F

    .line 1356
    const/4 v0, 0x0

    .line 1357
    .local v0, "refreshRateRange":Landroid/view/SurfaceControl$RefreshRateRange;
    const/4 v1, 0x0

    cmpl-float v2, p1, v1

    if-gtz v2, :cond_a

    cmpl-float v2, p2, v1

    if-lez v2, :cond_25

    .line 1358
    :cond_a
    cmpl-float v2, p2, v1

    if-lez v2, :cond_10

    .line 1359
    move v2, p2

    goto :goto_12

    :cond_10
    const/high16 v2, 0x7f800000    # Float.POSITIVE_INFINITY

    .line 1360
    .local v2, "max":F
    :goto_12
    new-instance v3, Landroid/view/SurfaceControl$RefreshRateRange;

    invoke-direct {v3, p1, v2}, Landroid/view/SurfaceControl$RefreshRateRange;-><init>(FF)V

    move-object v0, v3

    .line 1361
    iget v3, v0, Landroid/view/SurfaceControl$RefreshRateRange;->min:F

    cmpl-float v3, v3, v1

    if-nez v3, :cond_25

    iget v3, v0, Landroid/view/SurfaceControl$RefreshRateRange;->max:F

    cmpl-float v1, v3, v1

    if-nez v1, :cond_25

    .line 1363
    const/4 v0, 0x0

    .line 1366
    .end local v2    # "max":F
    :cond_25
    if-eqz v0, :cond_30

    .line 1367
    iget v1, v0, Landroid/view/SurfaceControl$RefreshRateRange;->min:F

    iget v2, v0, Landroid/view/SurfaceControl$RefreshRateRange;->max:F

    invoke-static {v1, v2}, Lcom/android/server/display/mode/Vote;->forRenderFrameRates(FF)Lcom/android/server/display/mode/Vote;

    move-result-object v1

    goto :goto_31

    :cond_30
    const/4 v1, 0x0

    .line 1366
    :goto_31
    return-object v1
.end method

.method private getSizeVote(Landroid/view/Display$Mode;)Lcom/android/server/display/mode/Vote;
    .registers 4
    .param p1, "mode"    # Landroid/view/Display$Mode;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1371
    if-eqz p1, :cond_f

    .line 1372
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/display/mode/Vote;->forSize(II)Lcom/android/server/display/mode/Vote;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    .line 1371
    :goto_10
    return-object v0
.end method


# virtual methods
.method public setAppRequest(IIFFF)V
    .registers 12
    .param p1, "displayId"    # I
    .param p2, "modeId"    # I
    .param p3, "requestedRefreshRate"    # F
    .param p4, "requestedMinRefreshRateRange"    # F
    .param p5, "requestedMaxRefreshRateRange"    # F

    .line 1323
    iget-object v0, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-static {v0}, Lcom/android/server/display/mode/DisplayModeDirector;->-$$Nest$fgetmLock(Lcom/android/server/display/mode/DisplayModeDirector;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1324
    :try_start_7
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->findModeLocked(IIF)Landroid/view/Display$Mode;

    move-result-object v1

    .line 1325
    .local v1, "requestedMode":Landroid/view/Display$Mode;
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_37

    .line 1327
    invoke-direct {p0, p4, p5}, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->getFrameRateVote(FF)Lcom/android/server/display/mode/Vote;

    move-result-object v0

    .line 1329
    .local v0, "frameRateVote":Lcom/android/server/display/mode/Vote;
    invoke-direct {p0, v1, p3}, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->getBaseModeVote(Landroid/view/Display$Mode;F)Lcom/android/server/display/mode/Vote;

    move-result-object v2

    .line 1330
    .local v2, "baseModeRefreshRateVote":Lcom/android/server/display/mode/Vote;
    invoke-direct {p0, v1}, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->getSizeVote(Landroid/view/Display$Mode;)Lcom/android/server/display/mode/Vote;

    move-result-object v3

    .line 1332
    .local v3, "sizeVote":Lcom/android/server/display/mode/Vote;
    iget-object v4, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-static {v4}, Lcom/android/server/display/mode/DisplayModeDirector;->-$$Nest$fgetmVotesStorage(Lcom/android/server/display/mode/DisplayModeDirector;)Lcom/android/server/display/mode/VotesStorage;

    move-result-object v4

    const/4 v5, 0x5

    invoke-virtual {v4, p1, v5, v0}, Lcom/android/server/display/mode/VotesStorage;->updateVote(IILcom/android/server/display/mode/Vote;)V

    .line 1334
    iget-object v4, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-static {v4}, Lcom/android/server/display/mode/DisplayModeDirector;->-$$Nest$fgetmVotesStorage(Lcom/android/server/display/mode/DisplayModeDirector;)Lcom/android/server/display/mode/VotesStorage;

    move-result-object v4

    const/4 v5, 0x6

    invoke-virtual {v4, p1, v5, v2}, Lcom/android/server/display/mode/VotesStorage;->updateVote(IILcom/android/server/display/mode/Vote;)V

    .line 1336
    iget-object v4, p0, Lcom/android/server/display/mode/DisplayModeDirector$AppRequestObserver;->this$0:Lcom/android/server/display/mode/DisplayModeDirector;

    invoke-static {v4}, Lcom/android/server/display/mode/DisplayModeDirector;->-$$Nest$fgetmVotesStorage(Lcom/android/server/display/mode/DisplayModeDirector;)Lcom/android/server/display/mode/VotesStorage;

    move-result-object v4

    const/4 v5, 0x7

    invoke-virtual {v4, p1, v5, v3}, Lcom/android/server/display/mode/VotesStorage;->updateVote(IILcom/android/server/display/mode/Vote;)V

    .line 1337
    return-void

    .line 1325
    .end local v0    # "frameRateVote":Lcom/android/server/display/mode/Vote;
    .end local v1    # "requestedMode":Landroid/view/Display$Mode;
    .end local v2    # "baseModeRefreshRateVote":Lcom/android/server/display/mode/Vote;
    .end local v3    # "sizeVote":Lcom/android/server/display/mode/Vote;
    :catchall_37
    move-exception v1

    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_37

    throw v1
.end method
