.class Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler;
.super Landroid/os/Handler;
.source "MtkDataProfileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WorkerHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1063
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 1066
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_16

    goto :goto_14

    .line 1068
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 1069
    .local v0, "bFdnEnabled":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v1, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mcleanOrSetupDataConnByCheckFdn(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Z)V

    .line 1070
    nop

    .line 1074
    .end local v0    # "bFdnEnabled":Z
    :goto_14
    return-void

    nop

    :pswitch_data_16
    .packed-switch 0x69
        :pswitch_6
    .end packed-switch
.end method
