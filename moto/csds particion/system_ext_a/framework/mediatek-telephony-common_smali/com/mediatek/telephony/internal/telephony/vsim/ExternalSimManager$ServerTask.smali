.class public Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;
.super Ljava/lang/Object;
.source "ExternalSimManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ServerTask"
.end annotation


# static fields
.field public static final blacklist HOST_NAME:Ljava/lang/String; = "vsim-adaptor"


# instance fields
.field private blacklist ioThread:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

.field final synthetic blacklist this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 546
    iput-object p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 548
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;->ioThread:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    return-void
.end method


# virtual methods
.method public blacklist listenConnection()V
    .registers 9

    .line 551
    const-string v0, "listenConnection finally!!"

    const-string v1, "listenConnection() - start"

    const-string v2, "ExternalSimMgr"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    const/4 v1, 0x0

    .line 554
    .local v1, "serverSocket":Landroid/net/LocalServerSocket;
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    .line 558
    .local v3, "threadExecutor":Ljava/util/concurrent/ExecutorService;
    :try_start_e
    new-instance v4, Landroid/net/LocalServerSocket;

    const-string v5, "vsim-adaptor"

    invoke-direct {v4, v5}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V

    move-object v1, v4

    .line 562
    :goto_16
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v4

    .line 563
    .local v4, "socket":Landroid/net/LocalSocket;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "There is a client is accpted: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/net/LocalSocket;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    iget-object v5, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-virtual {v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->stopRecoveryTimer()V

    .line 565
    iget-object v5, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$msendExternalSimConnectedEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V

    .line 566
    new-instance v5, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ConnectionHandler;

    iget-object v6, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    iget-object v7, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v7}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmEventHandler(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    move-result-object v7

    invoke-direct {v5, v6, v4, v7}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ConnectionHandler;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;Landroid/net/LocalSocket;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;)V

    invoke-interface {v3, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_4f} :catch_6e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_4f} :catch_52
    .catchall {:try_start_e .. :try_end_4f} :catchall_50

    .line 567
    .end local v4    # "socket":Landroid/net/LocalSocket;
    goto :goto_16

    .line 575
    :catchall_50
    move-exception v4

    goto :goto_8b

    .line 571
    :catch_52
    move-exception v4

    .line 572
    .local v4, "e":Ljava/lang/Exception;
    :try_start_53
    const-string v5, "listenConnection catch Exception"

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5b
    .catchall {:try_start_53 .. :try_end_5b} :catchall_50

    .line 575
    .end local v4    # "e":Ljava/lang/Exception;
    invoke-static {v2, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    if-eqz v3, :cond_63

    .line 577
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 578
    :cond_63
    if-eqz v1, :cond_85

    .line 580
    :try_start_65
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->close()V
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_68} :catch_69

    .line 583
    :goto_68
    goto :goto_85

    .line 581
    :catch_69
    move-exception v0

    .line 582
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_68

    .line 568
    :catch_6e
    move-exception v4

    .line 569
    .local v4, "e":Ljava/io/IOException;
    :try_start_6f
    const-string v5, "listenConnection catch IOException"

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_77
    .catchall {:try_start_6f .. :try_end_77} :catchall_50

    .line 575
    .end local v4    # "e":Ljava/io/IOException;
    invoke-static {v2, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    if-eqz v3, :cond_7f

    .line 577
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 578
    :cond_7f
    if-eqz v1, :cond_85

    .line 580
    :try_start_81
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->close()V
    :try_end_84
    .catch Ljava/io/IOException; {:try_start_81 .. :try_end_84} :catch_69

    goto :goto_68

    .line 586
    :cond_85
    :goto_85
    const-string v0, "listenConnection() - end"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    return-void

    .line 575
    :goto_8b
    invoke-static {v2, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    if-eqz v3, :cond_93

    .line 577
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 578
    :cond_93
    if-eqz v1, :cond_9d

    .line 580
    :try_start_95
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->close()V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_98} :catch_99

    .line 583
    goto :goto_9d

    .line 581
    :catch_99
    move-exception v0

    .line 582
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 585
    .end local v0    # "e":Ljava/io/IOException;
    :cond_9d
    :goto_9d
    throw v4
.end method
