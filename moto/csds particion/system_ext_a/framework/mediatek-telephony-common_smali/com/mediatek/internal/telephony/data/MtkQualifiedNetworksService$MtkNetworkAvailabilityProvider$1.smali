.class Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;
.super Landroid/os/Handler;
.source "MtkQualifiedNetworksService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;-><init>(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

.field final synthetic blacklist val$this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;Landroid/os/Looper;Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;)V
    .registers 4
    .param p1, "this$1"    # Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;
    .param p2, "arg0"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    iput-object p3, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->val$this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 14
    .param p1, "message"    # Landroid/os/Message;

    .line 95
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 96
    .local v0, "ar":Landroid/os/AsyncResult;
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_a4

    .line 122
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected event: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V

    .line 123
    return-void

    .line 103
    :pswitch_26
    const/4 v1, 0x2

    .line 104
    .local v1, "idx":I
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 105
    .local v2, "availabilityUpdate":[I
    array-length v3, v2

    .line 106
    .local v3, "length":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .local v4, "qualifiedNetworkTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v5, 0x0

    aget v5, v2, v5

    .line 108
    .local v5, "mode":I
    const/4 v6, 0x1

    aget v6, v2, v6

    .line 110
    .local v6, "apnTypes":I
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    iget-object v7, v7, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "UPDATE_QUALIFIED_NETWORKS mode="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " apnTypes="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V

    .line 112
    move v7, v1

    .local v7, "i":I
    :goto_5c
    if-ge v7, v3, :cond_9c

    .line 113
    iget-object v8, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    aget v9, v2, v7

    .line 114
    invoke-virtual {v8, v9}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->converNetworkType(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 113
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    iget-object v8, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    iget-object v8, v8, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "availabilityUpdate["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "]="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    aget v11, v2, v7

    .line 116
    invoke-virtual {v10, v11}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->converNetworkType(I)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 115
    invoke-static {v8, v9}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V

    .line 112
    add-int/lit8 v7, v7, 0x1

    goto :goto_5c

    .line 119
    .end local v7    # "i":I
    :cond_9c
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;->this$1:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    invoke-virtual {v7, v6, v4}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->updateQualifiedNetworkTypes(ILjava/util/List;)V

    .line 120
    nop

    .line 125
    .end local v1    # "idx":I
    .end local v2    # "availabilityUpdate":[I
    .end local v3    # "length":I
    .end local v4    # "qualifiedNetworkTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v5    # "mode":I
    .end local v6    # "apnTypes":I
    return-void

    nop

    :pswitch_data_a4
    .packed-switch 0x1
        :pswitch_26
    .end packed-switch
.end method
