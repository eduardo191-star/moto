.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;
.super Ljava/lang/Object;
.source "MBrainLocalService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerMBrainCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 491
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 495
    const-string v0, "MBrainLocalService"

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    move-result-object v2

    if-nez v2, :cond_52

    .line 496
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    new-instance v4, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    iget-object v5, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {v4, v5}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;)V

    new-instance v5, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4$1;

    invoke-direct {v5, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4$1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;)V

    invoke-direct {v3, v4, v5}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceManagerStub;)V

    invoke-static {v2, v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)V

    .line 499
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    move-result-object v2

    if-eqz v2, :cond_52

    .line 500
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$minitializeAfterMBrainCallbackEstablished(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_2e} :catch_47
    .catch Ljava/util/NoSuchElementException; {:try_start_3 .. :try_end_2e} :catch_3b
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_2e} :catch_2f

    goto :goto_52

    .line 511
    :catch_2f
    move-exception v2

    .line 512
    .local v2, "e":Ljava/lang/SecurityException;
    const-string v3, "registerMBrainCallback SecurityException"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)V

    goto :goto_53

    .line 508
    .end local v2    # "e":Ljava/lang/SecurityException;
    :catch_3b
    move-exception v2

    .line 509
    .local v2, "e":Ljava/util/NoSuchElementException;
    const-string v3, "registerMBrainCallback NoSuchElementException"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)V

    .end local v2    # "e":Ljava/util/NoSuchElementException;
    goto :goto_52

    .line 505
    :catch_47
    move-exception v2

    .line 506
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "registerMBrainCallback RemoteException"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)V

    .line 514
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_52
    :goto_52
    nop

    .line 515
    :goto_53
    return-void
.end method
