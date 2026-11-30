.class Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;
.super Landroid/os/Handler;
.source "MtkTestSimHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/net/networkstats/MtkTestSimHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/net/networkstats/MtkTestSimHandler;


# direct methods
.method public constructor <init>(Lcom/mediatek/net/networkstats/MtkTestSimHandler;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;->this$0:Lcom/mediatek/net/networkstats/MtkTestSimHandler;

    .line 58
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 59
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 63
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_e

    goto :goto_c

    .line 65
    :pswitch_6
    iget-object v0, p0, Lcom/mediatek/net/networkstats/MtkTestSimHandler$InternalHandler;->this$0:Lcom/mediatek/net/networkstats/MtkTestSimHandler;

    invoke-static {v0}, Lcom/mediatek/net/networkstats/MtkTestSimHandler;->-$$Nest$mhandleSimChange(Lcom/mediatek/net/networkstats/MtkTestSimHandler;)V

    .line 66
    nop

    .line 70
    :goto_c
    return-void

    nop

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_6
    .end packed-switch
.end method
