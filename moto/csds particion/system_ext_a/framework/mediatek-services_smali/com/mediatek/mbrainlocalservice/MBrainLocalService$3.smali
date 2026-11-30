.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;
.super Landroid/app/IUidObserver$Stub;
.source "MBrainLocalService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private isFirstNonLauncherAppLaunched:Z

.field private lastNotifyForegroundUid:I

.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

.field private uidProcStateMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 271
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/app/IUidObserver$Stub;-><init>()V

    .line 272
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->uidProcStateMap:Ljava/util/HashMap;

    .line 273
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isFirstNonLauncherAppLaunched:Z

    return-void
.end method

.method private isBackgroundUid(IZ)Z
    .registers 4
    .param p1, "procState"    # I
    .param p2, "isLauncher"    # Z

    .line 313
    const/16 v0, 0xf

    if-eq p1, v0, :cond_c

    if-eqz p2, :cond_a

    const/4 v0, 0x5

    if-ne p1, v0, :cond_a

    goto :goto_c

    :cond_a
    const/4 v0, 0x0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 v0, 0x1

    :goto_d
    return v0
.end method

.method private isForegroundUid(I)Z
    .registers 3
    .param p1, "procState"    # I

    .line 309
    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method


# virtual methods
.method public onUidActive(I)V
    .registers 2
    .param p1, "uid"    # I

    .line 325
    return-void
.end method

.method public onUidCachedChanged(IZ)V
    .registers 3
    .param p1, "uid"    # I
    .param p2, "cached"    # Z

    .line 335
    return-void
.end method

.method public onUidGone(IZ)V
    .registers 4
    .param p1, "uid"    # I
    .param p2, "disabled"    # Z

    .line 319
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->lastNotifyForegroundUid:I

    .line 320
    return-void
.end method

.method public onUidIdle(IZ)V
    .registers 3
    .param p1, "uid"    # I
    .param p2, "disabled"    # Z

    .line 330
    return-void
.end method

.method public onUidProcAdjChanged(II)V
    .registers 7
    .param p1, "uid"    # I
    .param p2, "adj"    # I

    .line 339
    if-nez p2, :cond_2f

    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isFirstNonLauncherAppLaunched:Z

    if-eqz v0, :cond_2f

    .line 341
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->uidProcStateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 342
    .local v0, "procState":Ljava/lang/Integer;
    if-nez v0, :cond_16

    const/4 v1, 0x0

    goto :goto_1e

    :cond_16
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isForegroundUid(I)Z

    move-result v1

    .line 343
    .local v1, "isUidTop":Z
    :goto_1e
    if-eqz v1, :cond_2f

    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->lastNotifyForegroundUid:I

    if-eq v2, p1, :cond_2f

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v3, 0x1

    invoke-static {v2, v3, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZI)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 344
    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->lastNotifyForegroundUid:I

    .line 347
    .end local v0    # "procState":Ljava/lang/Integer;
    .end local v1    # "isUidTop":Z
    :cond_2f
    return-void
.end method

.method public onUidStateChanged(IIJI)V
    .registers 10
    .param p1, "uid"    # I
    .param p2, "procState"    # I
    .param p3, "procStateSeq"    # J
    .param p5, "capability"    # I

    .line 277
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->isLauncher(I)Z

    move-result v0

    .line 278
    .local v0, "isLauncher":Z
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->uidProcStateMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    invoke-direct {p0, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isForegroundUid(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_65

    .line 283
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mpublishMBrainJava(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 284
    const/4 v1, 0x1

    if-nez v0, :cond_39

    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetisLaucherCheckerEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z

    move-result v3

    if-eqz v3, :cond_39

    iget-boolean v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isFirstNonLauncherAppLaunched:Z

    if-nez v3, :cond_39

    .line 285
    iput-boolean v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isFirstNonLauncherAppLaunched:Z

    .line 287
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v2, v1, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZI)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 288
    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->lastNotifyForegroundUid:I

    goto :goto_70

    .line 290
    :cond_39
    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetisFirstTimeFromScreenOff(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z

    move-result v3

    if-eqz v3, :cond_55

    iget-boolean v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isFirstNonLauncherAppLaunched:Z

    if-eqz v3, :cond_55

    .line 291
    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v3, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputisFirstTimeFromScreenOff(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V

    .line 293
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v2, v1, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZI)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 294
    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->lastNotifyForegroundUid:I

    goto :goto_70

    .line 296
    :cond_55
    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->lastNotifyForegroundUid:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_70

    .line 298
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v2, v1, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZI)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 299
    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->lastNotifyForegroundUid:I

    goto :goto_70

    .line 302
    :cond_65
    invoke-direct {p0, p2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->isBackgroundUid(IZ)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 304
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v1, v2, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZI)Z

    .line 306
    :cond_70
    :goto_70
    return-void
.end method
