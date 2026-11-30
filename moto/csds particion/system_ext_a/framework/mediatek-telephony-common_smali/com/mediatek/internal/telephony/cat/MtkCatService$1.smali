.class Lcom/mediatek/internal/telephony/cat/MtkCatService$1;
.super Landroid/os/Handler;
.source "MtkCatService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/cat/MtkCatService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/cat/MtkCatService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/cat/MtkCatService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 149
    iput-object p1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService$1;->this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 152
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_30

    goto :goto_2f

    .line 154
    :sswitch_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cache DISPLAY_TEXT time out, sim_id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService$1;->this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;

    # getter for: Lcom/mediatek/internal/telephony/cat/MtkCatService;->mSlotId:I
    invoke-static {v1}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->access$000(Lcom/mediatek/internal/telephony/cat/MtkCatService;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    goto :goto_2f

    .line 157
    :sswitch_23
    const-string v0, "[Reset Disable Display Text flag because timeout"

    invoke-static {p0, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCatService$1;->this$0:Lcom/mediatek/internal/telephony/cat/MtkCatService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatService;->-$$Nest$fputisDisplayTextDisabled(Lcom/mediatek/internal/telephony/cat/MtkCatService;Z)V

    .line 159
    nop

    .line 163
    :goto_2f
    return-void

    :sswitch_data_30
    .sparse-switch
        0xf -> :sswitch_23
        0x2e -> :sswitch_6
    .end sparse-switch
.end method
