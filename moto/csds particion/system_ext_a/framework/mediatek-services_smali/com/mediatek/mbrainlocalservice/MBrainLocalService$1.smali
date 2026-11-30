.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;
.super Ljava/lang/Object;
.source "MBrainLocalService.java"

# interfaces
.implements Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field lastBackgroundUid:I

.field lastTopUid:I

.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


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

    .line 179
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->lastTopUid:I

    .line 181
    iput v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->lastBackgroundUid:I

    return-void
.end method


# virtual methods
.method public notifyAMSChange(ZILjava/lang/String;I)V
    .registers 13
    .param p1, "isOnTop"    # Z
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "pid"    # I

    .line 186
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmIsUsingAMSChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V

    .line 187
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetisLaucherCheckerEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 188
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;

    move-object v2, v1

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1$1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;ZILjava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 205
    :cond_25
    return-void
.end method
