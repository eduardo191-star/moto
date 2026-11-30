.class Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;
.super Landroid/os/ShellCommand;
.source "NetworkTimeUpdateServiceShellCommand.java"


# static fields
.field private static final SET_SERVER_CONFIG_SERVER_ARG:Ljava/lang/String; = "--server"

.field private static final SET_SERVER_CONFIG_TIMEOUT_ARG:Ljava/lang/String; = "--timeout_millis"

.field private static final SHELL_COMMAND_FORCE_REFRESH:Ljava/lang/String; = "force_refresh"

.field private static final SHELL_COMMAND_RESET_SERVER_CONFIG:Ljava/lang/String; = "reset_server_config_for_tests"

.field private static final SHELL_COMMAND_SERVICE_NAME:Ljava/lang/String; = "network_time_update_service"

.field private static final SHELL_COMMAND_SET_SERVER_CONFIG:Ljava/lang/String; = "set_server_config_for_tests"


# instance fields
.field private final mNetworkTimeUpdateService:Lcom/android/server/timedetector/NetworkTimeUpdateService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/server/timedetector/NetworkTimeUpdateService;)V
    .registers 3
    .param p1, "networkTimeUpdateService"    # Lcom/android/server/timedetector/NetworkTimeUpdateService;

    .line 60
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 61
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lcom/android/server/timedetector/NetworkTimeUpdateService;

    iput-object p1, p0, Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;->mNetworkTimeUpdateService:Lcom/android/server/timedetector/NetworkTimeUpdateService;

    .line 62
    return-void
.end method

.method private runForceRefresh()I
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;->mNetworkTimeUpdateService:Lcom/android/server/timedetector/NetworkTimeUpdateService;

    invoke-virtual {v0}, Lcom/android/server/timedetector/NetworkTimeUpdateService;->forceRefreshForTests()Z

    move-result v0

    .line 85
    .local v0, "success":Z
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 86
    const/4 v1, 0x0

    return v1
.end method

.method private runResetServerConfig()I
    .registers 3

    .line 128
    iget-object v0, p0, Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;->mNetworkTimeUpdateService:Lcom/android/server/timedetector/NetworkTimeUpdateService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/timedetector/NetworkTimeUpdateService;->setServerConfigForTests(Landroid/util/NtpTrustedTime$NtpConfig;)V

    .line 129
    const/4 v0, 0x0

    return v0
.end method

.method private runSetServerConfig()I
    .registers 7

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .local v0, "serverUris":Ljava/util/List;, "Ljava/util/List<Ljava/net/URI;>;"
    const/4 v1, 0x0

    .line 93
    .local v1, "timeout":Ljava/time/Duration;
    :goto_6
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "opt":Ljava/lang/String;
    const/4 v4, 0x0

    if-eqz v2, :cond_68

    .line 94
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_8c

    :cond_15
    goto :goto_29

    :sswitch_16
    const-string v2, "--server"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_2a

    :sswitch_1f
    const-string v2, "--timeout_millis"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 v4, 0x1

    goto :goto_2a

    :goto_29
    const/4 v4, -0x1

    :goto_2a
    packed-switch v4, :pswitch_data_96

    .line 108
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown option: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 104
    :pswitch_44
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v4, v2

    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v1

    .line 105
    goto :goto_5e

    .line 97
    :pswitch_52
    :try_start_52
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/util/NtpTrustedTime;->parseNtpUriStrict(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5d
    .catch Ljava/net/URISyntaxException; {:try_start_52 .. :try_end_5d} :catch_5f

    .line 100
    nop

    .line 110
    :goto_5e
    goto :goto_6

    .line 98
    :catch_5f
    move-exception v2

    .line 99
    .local v2, "e":Ljava/net/URISyntaxException;
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Bad NTP server value"

    invoke-direct {v4, v5, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    .line 113
    .end local v2    # "e":Ljava/net/URISyntaxException;
    :cond_68
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_83

    .line 117
    if-eqz v1, :cond_7b

    .line 122
    new-instance v2, Landroid/util/NtpTrustedTime$NtpConfig;

    invoke-direct {v2, v0, v1}, Landroid/util/NtpTrustedTime$NtpConfig;-><init>(Ljava/util/List;Ljava/time/Duration;)V

    .line 123
    .local v2, "ntpConfig":Landroid/util/NtpTrustedTime$NtpConfig;
    iget-object v5, p0, Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;->mNetworkTimeUpdateService:Lcom/android/server/timedetector/NetworkTimeUpdateService;

    invoke-virtual {v5, v2}, Lcom/android/server/timedetector/NetworkTimeUpdateService;->setServerConfigForTests(Landroid/util/NtpTrustedTime$NtpConfig;)V

    .line 124
    return v4

    .line 118
    .end local v2    # "ntpConfig":Landroid/util/NtpTrustedTime$NtpConfig;
    :cond_7b
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "Missing required option: ----timeout_millis"

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 114
    :cond_83
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "Missing required option: ----server"

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    nop

    :sswitch_data_8c
    .sparse-switch
        -0x3a1da77c -> :sswitch_1f
        0x590f7ce3 -> :sswitch_16
    .end sparse-switch

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_52
        :pswitch_44
    .end packed-switch
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 3
    .param p1, "cmd"    # Ljava/lang/String;

    .line 66
    if-nez p1, :cond_7

    .line 67
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 70
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_48

    :cond_e
    goto :goto_2f

    :sswitch_f
    const-string v0, "force_refresh"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    goto :goto_30

    :sswitch_19
    const-string/jumbo v0, "reset_server_config_for_tests"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x2

    goto :goto_30

    :sswitch_24
    const-string/jumbo v0, "set_server_config_for_tests"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_30

    :goto_2f
    const/4 v0, -0x1

    :goto_30
    packed-switch v0, :pswitch_data_56

    .line 78
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 76
    :pswitch_38
    invoke-direct {p0}, Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;->runResetServerConfig()I

    move-result v0

    return v0

    .line 74
    :pswitch_3d
    invoke-direct {p0}, Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;->runSetServerConfig()I

    move-result v0

    return v0

    .line 72
    :pswitch_42
    invoke-direct {p0}, Lcom/android/server/timedetector/NetworkTimeUpdateServiceShellCommand;->runForceRefresh()I

    move-result v0

    return v0

    nop

    :sswitch_data_48
    .sparse-switch
        -0x641cecf3 -> :sswitch_24
        0x3eebcfa -> :sswitch_19
        0x70bba987 -> :sswitch_f
    .end sparse-switch

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_42
        :pswitch_3d
        :pswitch_38
    .end packed-switch
.end method

.method public onHelp()V
    .registers 7

    .line 134
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 135
    .local v0, "pw":Ljava/io/PrintWriter;
    const-string/jumbo v1, "network_time_update_service"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Network Time Update Service (%s) commands:\n"

    invoke-virtual {v0, v2, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 136
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "  help\n"

    invoke-virtual {v0, v3, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 137
    const-string v2, "    Print this help text.\n"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 138
    const-string v2, "force_refresh"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "  %s\n"

    invoke-virtual {v0, v3, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 139
    const-string v2, "    Refreshes the latest time. Prints whether it was successful.\n"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v4}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 140
    const-string/jumbo v2, "set_server_config_for_tests"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 141
    const-string v4, "    Sets the NTP server config for tests. The config is not persisted.\n"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v5}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 142
    const-string v4, "--server"

    const-string v5, "--timeout_millis"

    filled-new-array {v4, v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "      Options: %s <uri> [%s <additional uris>]+ %s <millis>\n"

    invoke-virtual {v0, v5, v4}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 145
    const-string v4, "      NTP server URIs must be in the form \"ntp://hostname\" or \"ntp://hostname:port\"\n"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 147
    const-string/jumbo v1, "reset_server_config_for_tests"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 148
    const-string v1, "    Resets/clears the NTP server config set via %s.\n"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 150
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    .line 151
    return-void
.end method
