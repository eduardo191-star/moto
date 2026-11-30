.class Lcom/motorola/datacollection/DataCollectionRegistry$1;
.super Landroid/os/Handler;
.source "DataCollectionRegistry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/motorola/datacollection/DataCollectionRegistry;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/motorola/datacollection/DataCollectionRegistry;


# direct methods
.method constructor blacklist <init>(Lcom/motorola/datacollection/DataCollectionRegistry;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Lcom/motorola/datacollection/DataCollectionRegistry;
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

    .line 57
    iput-object p1, p0, Lcom/motorola/datacollection/DataCollectionRegistry$1;->this$0:Lcom/motorola/datacollection/DataCollectionRegistry;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 59
    iget v0, p1, Landroid/os/Message;->arg1:I

    packed-switch v0, :pswitch_data_10

    goto :goto_f

    .line 61
    :pswitch_6
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry$1;->this$0:Lcom/motorola/datacollection/DataCollectionRegistry;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/motorola/datacollection/DataCollectionRegistry;->-$$Nest$mhandleNotifyEventLog(Lcom/motorola/datacollection/DataCollectionRegistry;Ljava/lang/String;)V

    .line 65
    :goto_f
    return-void

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_6
    .end packed-switch
.end method
