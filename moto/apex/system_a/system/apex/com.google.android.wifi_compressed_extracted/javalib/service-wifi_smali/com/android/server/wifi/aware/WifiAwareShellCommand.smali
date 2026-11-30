.class public Lcom/android/server/wifi/aware/WifiAwareShellCommand;
.super Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;
.source "WifiAwareShellCommand.java"


# instance fields
.field private mDelegatedCommands:Ljava/util/Map;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->mDelegatedCommands:Ljava/util/Map;

    return-void
.end method

.method private checkRootPermission()V
    .registers 3

    .line 79
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 84
    :cond_7
    const-string v0, "Uid "

    const-string v1, " does not have access to wifiaware commands"

    invoke-static {v0, p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 4

    .line 51
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->checkRootPermission()V

    .line 53
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 55
    :try_start_7
    const-string v1, "reset"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 56
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->mDelegatedCommands:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;

    .line 57
    invoke-interface {p1}, Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;->onReset()V

    goto :goto_19

    :catch_29
    move-exception p0

    goto :goto_49

    :cond_2b
    const/4 p0, 0x0

    return p0

    .line 62
    :cond_2d
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c

    .line 63
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->mDelegatedCommands:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;

    goto :goto_3d

    :cond_3c
    const/4 v1, 0x0

    :goto_3d
    if-eqz v1, :cond_44

    .line 67
    invoke-interface {v1, p0}, Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;->onCommand(Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)I

    move-result p0

    return p0

    .line 69
    :cond_44
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_48} :catch_29

    return p0

    .line 73
    :goto_49
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Exception: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method public onHelp()V
    .registers 5

    .line 89
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 91
    const-string v1, "Wi-Fi Aware (wifiaware) commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 92
    const-string v1, "  help"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 93
    const-string v1, "    Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 94
    const-string v1, "  reset"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 95
    const-string v1, "    Reset parameters to default values."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->mDelegatedCommands:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 97
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v3, v2, p0}, Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;->onHelp(Ljava/lang/String;Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;)V

    goto :goto_27

    .line 99
    :cond_43
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public register(Ljava/lang/String;Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;)V
    .registers 5

    .line 42
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->mDelegatedCommands:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "register: overwriting existing command -- \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareShellCommand"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    :cond_20
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->mDelegatedCommands:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
