.class public Lcom/android/server/smartspace/SmartspaceManagerServiceShellCommand;
.super Landroid/os/ShellCommand;
.source "SmartspaceManagerServiceShellCommand.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mService:Lcom/android/server/smartspace/SmartspaceManagerService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    const-class v0, Lcom/android/server/smartspace/SmartspaceManagerServiceShellCommand;

    .line 30
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/smartspace/SmartspaceManagerServiceShellCommand;->TAG:Ljava/lang/String;

    .line 29
    return-void
.end method

.method public constructor <init>(Lcom/android/server/smartspace/SmartspaceManagerService;)V
    .registers 2
    .param p1, "service"    # Lcom/android/server/smartspace/SmartspaceManagerService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 34
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/android/server/smartspace/SmartspaceManagerServiceShellCommand;->mService:Lcom/android/server/smartspace/SmartspaceManagerService;

    .line 36
    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 10
    .param p1, "cmd"    # Ljava/lang/String;

    .line 40
    if-nez p1, :cond_7

    .line 41
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 43
    :cond_7
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 44
    .local v0, "pw":Ljava/io/PrintWriter;
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_8e

    :cond_14
    goto :goto_20

    :pswitch_15
    const-string/jumbo v1, "set"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v3

    goto :goto_21

    :goto_20
    move v1, v2

    :goto_21
    packed-switch v1, :pswitch_data_94

    .line 66
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 46
    :pswitch_29
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 47
    .local v1, "what":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    packed-switch v4, :pswitch_data_9a

    :cond_34
    goto :goto_3f

    :pswitch_35
    const-string/jumbo v4, "temporary-service"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    move v2, v3

    :goto_3f
    packed-switch v2, :pswitch_data_a0

    goto :goto_8c

    .line 49
    :pswitch_43
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 50
    .local v2, "userId":I
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v4

    .line 51
    .local v4, "serviceName":Ljava/lang/String;
    if-nez v4, :cond_5c

    .line 52
    iget-object v5, p0, Lcom/android/server/smartspace/SmartspaceManagerServiceShellCommand;->mService:Lcom/android/server/smartspace/SmartspaceManagerService;

    invoke-virtual {v5, v2}, Lcom/android/server/infra/AbstractMasterSystemService;->resetTemporaryService(I)V

    .line 53
    const-string v5, "SmartspaceService temporarily reset. "

    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 54
    return v3

    .line 56
    :cond_5c
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 57
    .local v5, "duration":I
    iget-object v6, p0, Lcom/android/server/smartspace/SmartspaceManagerServiceShellCommand;->mService:Lcom/android/server/smartspace/SmartspaceManagerService;

    invoke-virtual {v6, v2, v4, v5}, Lcom/android/server/infra/AbstractMasterSystemService;->setTemporaryService(ILjava/lang/String;I)V

    .line 58
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SmartspaceService temporarily set to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "ms"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 60
    nop

    .line 64
    .end local v1    # "what":Ljava/lang/String;
    .end local v2    # "userId":I
    .end local v4    # "serviceName":Ljava/lang/String;
    .end local v5    # "duration":I
    :goto_8c
    nop

    .line 68
    return v3

    :pswitch_data_8e
    .packed-switch 0x1bc62
        :pswitch_15
    .end packed-switch

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_29
    .end packed-switch

    :pswitch_data_9a
    .packed-switch 0x77724739
        :pswitch_35
    .end packed-switch

    :pswitch_data_a0
    .packed-switch 0x0
        :pswitch_43
    .end packed-switch
.end method

.method public onHelp()V
    .registers 4

    .line 73
    const-string v0, ""

    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    .line 74
    .local v1, "pw":Ljava/io/PrintWriter;
    :try_start_6
    const-string v2, "SmartspaceManagerService commands:"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 75
    const-string v2, "  help"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 76
    const-string v2, "    Prints this help text."

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 77
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 78
    const-string v2, "  set temporary-service USER_ID [COMPONENT_NAME DURATION]"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 79
    const-string v2, "    Temporarily (for DURATION ms) changes the service implemtation."

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 80
    const-string v2, "    To reset, call with just the USER_ID argument."

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 81
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_6 .. :try_end_2a} :catchall_2e

    .line 82
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 83
    .end local v1    # "pw":Ljava/io/PrintWriter;
    return-void

    .line 73
    .restart local v1    # "pw":Ljava/io/PrintWriter;
    :catchall_2e
    move-exception v0

    if-eqz v1, :cond_39

    :try_start_31
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception v2

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    throw v0
.end method
