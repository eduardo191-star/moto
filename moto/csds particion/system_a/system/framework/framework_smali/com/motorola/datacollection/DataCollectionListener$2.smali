.class Lcom/motorola/datacollection/DataCollectionListener$2;
.super Landroid/os/Handler;
.source "DataCollectionListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/datacollection/DataCollectionListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/motorola/datacollection/DataCollectionListener;


# direct methods
.method constructor blacklist <init>(Lcom/motorola/datacollection/DataCollectionListener;)V
    .registers 2
    .param p1, "this$0"    # Lcom/motorola/datacollection/DataCollectionListener;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/motorola/datacollection/DataCollectionListener$2;->this$0:Lcom/motorola/datacollection/DataCollectionListener;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 49
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1c

    goto :goto_1a

    .line 54
    :pswitch_6
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionListener$2;->this$0:Lcom/motorola/datacollection/DataCollectionListener;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/motorola/datacollection/DataCollectionListener;->onOldLogs(Ljava/lang/String;)V

    goto :goto_1a

    .line 51
    :pswitch_10
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionListener$2;->this$0:Lcom/motorola/datacollection/DataCollectionListener;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/motorola/datacollection/DataCollectionListener;->onEventLog(Ljava/lang/String;)V

    .line 52
    nop

    .line 57
    :goto_1a
    return-void

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_10
        :pswitch_6
    .end packed-switch
.end method
