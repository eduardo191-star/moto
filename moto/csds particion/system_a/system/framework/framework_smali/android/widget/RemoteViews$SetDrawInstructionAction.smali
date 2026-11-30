.class Landroid/widget/RemoteViews$SetDrawInstructionAction;
.super Landroid/widget/RemoteViews$Action;
.source "RemoteViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/RemoteViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SetDrawInstructionAction"
.end annotation


# instance fields
.field private final blacklist mInstructions:Landroid/widget/RemoteViews$DrawInstructions;

.field final synthetic blacklist this$0:Landroid/widget/RemoteViews;


# direct methods
.method public static synthetic blacklist $r8$lambda$aVGI9RPwk99qkf5khWkXt4wJPZQ(Landroid/widget/RemoteViews$SetDrawInstructionAction;Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;Landroid/widget/RemoteViews$ActionApplyParams;ILjava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RemoteViews$SetDrawInstructionAction;->lambda$apply$1(Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;Landroid/widget/RemoteViews$ActionApplyParams;ILjava/lang/String;)V

    return-void
.end method

.method constructor blacklist <init>(Landroid/widget/RemoteViews;Landroid/os/Parcel;)V
    .registers 4
    .param p2, "in"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 3939
    iput-object p1, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->this$0:Landroid/widget/RemoteViews;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroid/widget/RemoteViews$Action;-><init>(Landroid/widget/RemoteViews$Action-IA;)V

    .line 3940
    invoke-static {}, Landroid/appwidget/flags/Flags;->drawDataParcel()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 3941
    invoke-static {p2}, Landroid/widget/RemoteViews$DrawInstructions;->-$$Nest$smreadFromParcel(Landroid/os/Parcel;)Landroid/widget/RemoteViews$DrawInstructions;

    move-result-object p1

    iput-object p1, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->mInstructions:Landroid/widget/RemoteViews$DrawInstructions;

    goto :goto_15

    .line 3943
    :cond_13
    iput-object p1, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->mInstructions:Landroid/widget/RemoteViews$DrawInstructions;

    .line 3945
    :goto_15
    return-void
.end method

.method constructor blacklist <init>(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews$DrawInstructions;)V
    .registers 3
    .param p2, "instructions"    # Landroid/widget/RemoteViews$DrawInstructions;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 3935
    iput-object p1, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->this$0:Landroid/widget/RemoteViews;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroid/widget/RemoteViews$Action;-><init>(Landroid/widget/RemoteViews$Action-IA;)V

    .line 3936
    iput-object p2, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->mInstructions:Landroid/widget/RemoteViews$DrawInstructions;

    .line 3937
    return-void
.end method

.method static synthetic blacklist lambda$apply$0(ILcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;Landroid/widget/RemoteViews$ActionApplyParams;Landroid/widget/RemoteViews$Action;)V
    .registers 7
    .param p0, "viewId"    # I
    .param p1, "player"    # Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;
    .param p2, "params"    # Landroid/widget/RemoteViews$ActionApplyParams;
    .param p3, "action"    # Landroid/widget/RemoteViews$Action;

    .line 3967
    iget v0, p3, Landroid/widget/RemoteViews$Action;->mViewId:I

    if-ne p0, v0, :cond_12

    instance-of v0, p3, Landroid/widget/RemoteViews$SetOnClickResponse;

    if-eqz v0, :cond_12

    .line 3968
    move-object v0, p3

    check-cast v0, Landroid/widget/RemoteViews$SetOnClickResponse;

    .line 3969
    .local v0, "setOnClickResponse":Landroid/widget/RemoteViews$SetOnClickResponse;
    iget-object v1, v0, Landroid/widget/RemoteViews$SetOnClickResponse;->mResponse:Landroid/widget/RemoteViews$RemoteResponse;

    iget-object v2, p2, Landroid/widget/RemoteViews$ActionApplyParams;->handler:Landroid/widget/RemoteViews$InteractionHandler;

    invoke-static {v1, p1, v2}, Landroid/widget/RemoteViews$RemoteResponse;->-$$Nest$mhandleViewInteraction(Landroid/widget/RemoteViews$RemoteResponse;Landroid/view/View;Landroid/widget/RemoteViews$InteractionHandler;)V

    .line 3972
    .end local v0    # "setOnClickResponse":Landroid/widget/RemoteViews$SetOnClickResponse;
    :cond_12
    return-void
.end method

.method private synthetic blacklist lambda$apply$1(Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;Landroid/widget/RemoteViews$ActionApplyParams;ILjava/lang/String;)V
    .registers 7
    .param p1, "player"    # Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;
    .param p2, "params"    # Landroid/widget/RemoteViews$ActionApplyParams;
    .param p3, "viewId"    # I
    .param p4, "metadata"    # Ljava/lang/String;

    .line 3966
    iget-object v0, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->this$0:Landroid/widget/RemoteViews;

    invoke-static {v0}, Landroid/widget/RemoteViews;->-$$Nest$fgetmActions(Landroid/widget/RemoteViews;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Landroid/widget/RemoteViews$SetDrawInstructionAction$$ExternalSyntheticLambda1;

    invoke-direct {v1, p3, p1, p2}, Landroid/widget/RemoteViews$SetDrawInstructionAction$$ExternalSyntheticLambda1;-><init>(ILcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;Landroid/widget/RemoteViews$ActionApplyParams;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 3973
    return-void
.end method


# virtual methods
.method public blacklist apply(Landroid/view/View;Landroid/view/ViewGroup;Landroid/widget/RemoteViews$ActionApplyParams;)V
    .registers 9
    .param p1, "root"    # Landroid/view/View;
    .param p2, "rootParent"    # Landroid/view/ViewGroup;
    .param p3, "params"    # Landroid/widget/RemoteViews$ActionApplyParams;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/widget/RemoteViews$ActionException;
        }
    .end annotation

    .line 3957
    invoke-static {}, Landroid/appwidget/flags/Flags;->drawDataParcel()Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->mInstructions:Landroid/widget/RemoteViews$DrawInstructions;

    if-eqz v0, :cond_4e

    instance-of v0, p1, Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;

    if-eqz v0, :cond_4e

    .line 3958
    move-object v0, p1

    check-cast v0, Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;

    .line 3959
    .local v0, "player":Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;
    iget-object v1, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->mInstructions:Landroid/widget/RemoteViews$DrawInstructions;

    iget-object v1, v1, Landroid/widget/RemoteViews$DrawInstructions;->mInstructions:Ljava/util/List;

    .line 3960
    .local v1, "bytes":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 3961
    return-void

    .line 3963
    :cond_1c
    :try_start_1c
    new-instance v2, Ljava/io/ByteArrayInputStream;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_28} :catch_46

    .line 3964
    .local v2, "is":Ljava/io/ByteArrayInputStream;
    :try_start_28
    new-instance v3, Lcom/android/internal/widget/remotecompose/player/RemoteComposeDocument;

    invoke-direct {v3, v2}, Lcom/android/internal/widget/remotecompose/player/RemoteComposeDocument;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0, v3}, Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;->setDocument(Lcom/android/internal/widget/remotecompose/player/RemoteComposeDocument;)V

    .line 3965
    new-instance v3, Landroid/widget/RemoteViews$SetDrawInstructionAction$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0, p3}, Landroid/widget/RemoteViews$SetDrawInstructionAction$$ExternalSyntheticLambda0;-><init>(Landroid/widget/RemoteViews$SetDrawInstructionAction;Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;Landroid/widget/RemoteViews$ActionApplyParams;)V

    invoke-virtual {v0, v3}, Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;->addClickListener(Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer$ClickCallbacks;)V
    :try_end_38
    .catchall {:try_start_28 .. :try_end_38} :catchall_3c

    .line 3974
    :try_start_38
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3b} :catch_46

    .line 3976
    .end local v2    # "is":Ljava/io/ByteArrayInputStream;
    goto :goto_4e

    .line 3963
    .restart local v2    # "is":Ljava/io/ByteArrayInputStream;
    :catchall_3c
    move-exception v3

    :try_start_3d
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    goto :goto_45

    :catchall_41
    move-exception v4

    :try_start_42
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "player":Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;
    .end local v1    # "bytes":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local p0    # "this":Landroid/widget/RemoteViews$SetDrawInstructionAction;
    .end local p1    # "root":Landroid/view/View;
    .end local p2    # "rootParent":Landroid/view/ViewGroup;
    .end local p3    # "params":Landroid/widget/RemoteViews$ActionApplyParams;
    :goto_45
    throw v3
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_42 .. :try_end_46} :catch_46

    .line 3974
    .end local v2    # "is":Ljava/io/ByteArrayInputStream;
    .restart local v0    # "player":Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;
    .restart local v1    # "bytes":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local p0    # "this":Landroid/widget/RemoteViews$SetDrawInstructionAction;
    .restart local p1    # "root":Landroid/view/View;
    .restart local p2    # "rootParent":Landroid/view/ViewGroup;
    .restart local p3    # "params":Landroid/widget/RemoteViews$ActionApplyParams;
    :catch_46
    move-exception v2

    .line 3975
    .local v2, "e":Ljava/io/IOException;
    const-string v3, "RemoteViews"

    const-string v4, "Failed to render draw instructions"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3978
    .end local v0    # "player":Lcom/android/internal/widget/remotecompose/player/RemoteComposePlayer;
    .end local v1    # "bytes":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v2    # "e":Ljava/io/IOException;
    :cond_4e
    :goto_4e
    return-void
.end method

.method public blacklist getActionTag()I
    .registers 2

    .line 3982
    const/16 v0, 0x23

    return v0
.end method

.method public blacklist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 3949
    invoke-static {}, Landroid/appwidget/flags/Flags;->drawDataParcel()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3950
    iget-object v0, p0, Landroid/widget/RemoteViews$SetDrawInstructionAction;->mInstructions:Landroid/widget/RemoteViews$DrawInstructions;

    invoke-static {v0, p1, p2}, Landroid/widget/RemoteViews$DrawInstructions;->-$$Nest$smwriteToParcel(Landroid/widget/RemoteViews$DrawInstructions;Landroid/os/Parcel;I)V

    .line 3952
    :cond_b
    return-void
.end method
