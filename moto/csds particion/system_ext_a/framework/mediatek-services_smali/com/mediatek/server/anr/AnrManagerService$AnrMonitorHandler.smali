.class public Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;
.super Landroid/os/Handler;
.source "AnrManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/anr/AnrManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AnrMonitorHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/anr/AnrManagerService;


# direct methods
.method public constructor <init>(Lcom/mediatek/server/anr/AnrManagerService;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/server/anr/AnrManagerService;
    .param p2, "looper"    # Landroid/os/Looper;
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

    .line 703
    iput-object p1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    .line 704
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 705
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 709
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_e

    goto :goto_d

    .line 720
    :pswitch_6
    goto :goto_d

    .line 713
    :pswitch_7
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->this$0:Lcom/mediatek/server/anr/AnrManagerService;

    invoke-virtual {v0}, Lcom/mediatek/server/anr/AnrManagerService;->updateProcessStats()V

    .line 714
    nop

    .line 724
    :goto_d
    return-void

    :pswitch_data_e
    .packed-switch 0x3e9
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method
