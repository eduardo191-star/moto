.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$5;
.super Ljava/lang/Object;
.source "MBrainLocalService.java"

# interfaces
.implements Landroid/app/ActivityManager$OnUidImportanceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerActivityManager()V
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

    .line 547
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$5;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUidImportance(II)V
    .registers 5
    .param p1, "uid"    # I
    .param p2, "importance"    # I

    .line 551
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->isScreenOff()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 552
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$5;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputisFirstTimeFromScreenOff(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V

    .line 554
    :cond_c
    return-void
.end method
