.class public Lcom/android/server/contextualsearch/ContextualSearchManagerShellCommand;
.super Landroid/os/ShellCommand;
.source "ContextualSearchManagerShellCommand.java"


# instance fields
.field private final mService:Lcom/android/server/contextualsearch/ContextualSearchManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/contextualsearch/ContextualSearchManagerService;)V
    .registers 2
    .param p1, "service"    # Lcom/android/server/contextualsearch/ContextualSearchManagerService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 28
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/android/server/contextualsearch/ContextualSearchManagerShellCommand;->mService:Lcom/android/server/contextualsearch/ContextualSearchManagerService;

    .line 30
    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 10
    .param p1, "cmd"    # Ljava/lang/String;

    .line 34
    if-nez p1, :cond_7

    .line 35
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 37
    :cond_7
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 38
    .local v0, "pw":Ljava/io/PrintWriter;
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_c4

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
    packed-switch v1, :pswitch_data_ca

    .line 72
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 40
    :pswitch_29
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 41
    .local v1, "what":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_d0

    :cond_34
    goto :goto_4a

    :sswitch_35
    const-string/jumbo v4, "token-duration"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    const/4 v2, 0x1

    goto :goto_4a

    :sswitch_40
    const-string/jumbo v4, "temporary-package"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    move v2, v3

    :goto_4a
    const-string/jumbo v4, "ms"

    packed-switch v2, :pswitch_data_da

    goto :goto_c1

    .line 56
    :pswitch_51
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v2

    .line 57
    .local v2, "durationStr":Ljava/lang/String;
    if-nez v2, :cond_62

    .line 58
    iget-object v4, p0, Lcom/android/server/contextualsearch/ContextualSearchManagerShellCommand;->mService:Lcom/android/server/contextualsearch/ContextualSearchManagerService;

    invoke-virtual {v4}, Lcom/android/server/contextualsearch/ContextualSearchManagerService;->resetTokenValidDurationMs()V

    .line 59
    const-string v4, "ContextualSearchManagerService token duration reset."

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 60
    return v3

    .line 62
    :cond_62
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 63
    .local v5, "durationMs":I
    iget-object v6, p0, Lcom/android/server/contextualsearch/ContextualSearchManagerShellCommand;->mService:Lcom/android/server/contextualsearch/ContextualSearchManagerService;

    invoke-virtual {v6, v5}, Lcom/android/server/contextualsearch/ContextualSearchManagerService;->setTokenValidDurationMs(I)V

    .line 64
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ContextualSearchManagerService temporarily set token duration to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 66
    goto :goto_c1

    .line 43
    .end local v2    # "durationStr":Ljava/lang/String;
    .end local v5    # "durationMs":I
    :pswitch_83
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v2

    .line 44
    .local v2, "packageName":Ljava/lang/String;
    if-nez v2, :cond_94

    .line 45
    iget-object v4, p0, Lcom/android/server/contextualsearch/ContextualSearchManagerShellCommand;->mService:Lcom/android/server/contextualsearch/ContextualSearchManagerService;

    invoke-virtual {v4}, Lcom/android/server/contextualsearch/ContextualSearchManagerService;->resetTemporaryPackage()V

    .line 46
    const-string v4, "ContextualSearchManagerService reset."

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 47
    return v3

    .line 49
    :cond_94
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 50
    .local v5, "duration":I
    iget-object v6, p0, Lcom/android/server/contextualsearch/ContextualSearchManagerShellCommand;->mService:Lcom/android/server/contextualsearch/ContextualSearchManagerService;

    invoke-virtual {v6, v2, v5}, Lcom/android/server/contextualsearch/ContextualSearchManagerService;->setTemporaryPackage(Ljava/lang/String;I)V

    .line 51
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ContextualSearchManagerService temporarily set to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 53
    nop

    .line 70
    .end local v1    # "what":Ljava/lang/String;
    .end local v2    # "packageName":Ljava/lang/String;
    .end local v5    # "duration":I
    :goto_c1
    nop

    .line 74
    return v3

    nop

    :pswitch_data_c4
    .packed-switch 0x1bc62
        :pswitch_15
    .end packed-switch

    :pswitch_data_ca
    .packed-switch 0x0
        :pswitch_29
    .end packed-switch

    :sswitch_data_d0
    .sparse-switch
        -0x2eec4b36 -> :sswitch_40
        0x49a43ee8 -> :sswitch_35
    .end sparse-switch

    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_83
        :pswitch_51
    .end packed-switch
.end method

.method public onHelp()V
    .registers 5

    .line 79
    const-string v0, "    To reset, call without any arguments."

    const-string v1, ""

    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    .line 80
    .local v2, "pw":Ljava/io/PrintWriter;
    :try_start_8
    const-string v3, "ContextualSearchService commands:"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 81
    const-string v3, "  help"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 82
    const-string v3, "    Prints this help text."

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 84
    const-string v3, "  set temporary-package [PACKAGE_NAME DURATION]"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 85
    const-string v3, "    Temporarily (for DURATION ms) changes the Contextual Search implementation."

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 87
    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 88
    const-string v3, "  set token-duration [DURATION]"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 89
    const-string v3, "    Changes the Contextual Search token duration to DURATION ms."

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 91
    invoke-virtual {v2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_8 .. :try_end_37} :catchall_3b

    .line 92
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    .line 93
    .end local v2    # "pw":Ljava/io/PrintWriter;
    return-void

    .line 79
    .restart local v2    # "pw":Ljava/io/PrintWriter;
    :catchall_3b
    move-exception v0

    if-eqz v2, :cond_46

    :try_start_3e
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw v0
.end method
