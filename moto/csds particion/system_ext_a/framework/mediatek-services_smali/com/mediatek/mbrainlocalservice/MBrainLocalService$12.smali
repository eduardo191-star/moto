.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;
.super Ljava/lang/Object;
.source "MBrainLocalService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->testTask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1704
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1707
    const-string v0, "Start testTaskHelper"

    const-string v1, "MBrainLocalService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1708
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testInvalidTask()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1709
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testUnsopportedTask()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1710
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testCommonTask()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1711
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testAppInfoTask()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1712
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testSystemUidInfoTask()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1713
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testAppSwitchTask()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1714
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetAllUids()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1715
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetDisplayInfo()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1716
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetTrafficStats()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1717
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetConnectivity()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1718
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetCharge()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1719
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetSystemNetworkUsage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1720
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetSystemCurrentStatus()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1721
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/16 v2, 0x276f

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mgetRunningAppProcessByUid(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)Ljava/util/List;

    .line 1722
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mgetRunningPid(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)[I

    move-result-object v0

    .line 1723
    .local v0, "pid":[I
    if-eqz v0, :cond_cd

    .line 1724
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;->testGetProcessMemory([II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1726
    :cond_cd
    return-void
.end method
