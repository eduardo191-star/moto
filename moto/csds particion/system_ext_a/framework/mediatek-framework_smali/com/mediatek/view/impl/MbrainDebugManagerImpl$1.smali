.class Lcom/mediatek/view/impl/MbrainDebugManagerImpl$1;
.super Landroid/os/Handler;
.source "MbrainDebugManagerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->startHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/view/impl/MbrainDebugManagerImpl;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/view/impl/MbrainDebugManagerImpl;
    .param p2, "arg0"    # Landroid/os/Looper;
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

    .line 157
    iput-object p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$1;->this$0:Lcom/mediatek/view/impl/MbrainDebugManagerImpl;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 160
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "MbrainDebugManagerImpl"

    packed-switch v0, :pswitch_data_1a

    goto :goto_19

    .line 165
    :pswitch_8
    const-string v0, "MSG_SEND_INFO"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object v0, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$1;->this$0:Lcom/mediatek/view/impl/MbrainDebugManagerImpl;

    invoke-static {v0}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->-$$Nest$msendData(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;)V

    .line 167
    goto :goto_19

    .line 162
    :pswitch_13
    const-string v0, "MSG_GET_INFO"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    nop

    .line 171
    :goto_19
    return-void

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_13
        :pswitch_8
    .end packed-switch
.end method
