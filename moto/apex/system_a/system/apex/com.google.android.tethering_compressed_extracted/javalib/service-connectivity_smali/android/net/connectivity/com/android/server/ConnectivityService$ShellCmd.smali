.class Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;
.super Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ShellCmd"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$e_X9yKfKjIteQ4RSno5CClo3OhE(ILandroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Z
    .registers 4

    .line 13774
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->getPreferenceOrderForNetd()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1c

    .line 13775
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->getUids()Ljava/util/Set;

    move-result-object p1

    new-instance v0, Landroid/net/UidRange;

    invoke-direct {v0, p0, p0}, Landroid/net/UidRange;-><init>(II)V

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$sKGoWWAfVBlARJgP-vk35a8G3AY(Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;IZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->lambda$onCommand$1(IZI)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 13738
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void
.end method

.method private clearDebugFallbackNetworkForUid(I)V
    .registers 4

    .line 13773
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mremoveDefaultNetworkRequests(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/function/Predicate;)V

    .line 13783
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$maddPerAppDefaultNetworkRequests(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/Set;)V

    return-void
.end method

.method private synthetic lambda$onCommand$1(IZI)V
    .registers 4

    .line 13944
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->clearDebugFallbackNetworkForUid(I)V

    if-eqz p2, :cond_8

    .line 13946
    invoke-direct {p0, p1, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->setDebugFallbackNetworkForUid(II)V

    .line 13948
    :cond_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mrematchAllNetworksAndRequests(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void
.end method

.method private parseBooleanArgument(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 13741
    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 13742
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 13743
    :cond_b
    const-string v0, "false"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 13744
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 13746
    :cond_16
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid boolean argument: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private parseIntegerArgument(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 4

    .line 13753
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    .line 13755
    :catch_5
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid integer argument: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private setDebugFallbackNetworkForUid(II)V
    .registers 5

    .line 13761
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities;-><init>()V

    .line 13762
    invoke-virtual {v0, p2}, Landroid/net/NetworkCapabilities;->addTransportType(I)Landroid/net/NetworkCapabilities;

    move-result-object p2

    const/16 v0, 0xc

    .line 13763
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object p2

    const/16 v0, 0xd

    .line 13764
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->removeCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object p2

    const/16 v0, 0x25

    .line 13765
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->removeCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object p2

    .line 13766
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    .line 13767
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->createNrisForFallbackDefault(Ljava/util/Set;Landroid/net/NetworkCapabilities;I)Landroid/util/ArraySet;

    move-result-object p1

    .line 13769
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$maddPerAppDefaultNetworkRequests(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/Set;)V

    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 13788
    const-string v2, "abled FIREWALL_CHAIN_OEM_DENY_3"

    const-string v3, "chain:"

    const-string v4, "Reevaluating network "

    if-nez v1, :cond_11

    .line 13789
    invoke-virtual/range {p0 .. p1}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 13791
    :cond_11
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v5

    .line 13793
    :try_start_15
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v7
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_19} :catch_30c

    const-string v8, "disabled"

    const-string v9, "enabled"

    const-string v10, "Disabled"

    const-string v11, "Enabled"

    const-string v13, "This command is not supported on T-"

    const/16 v16, -0x1

    const/4 v6, 0x1

    const-string v14, "ShellCommand"

    const/4 v12, 0x0

    const-string v15, "Unknown rule "

    sparse-switch v7, :sswitch_data_314

    goto/16 :goto_307

    :sswitch_30
    :try_start_30
    const-string v2, "reevaluate"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13905
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_3c} :catch_45

    .line 13914
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    if-nez v1, :cond_48

    .line 13910
    :try_start_40
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetDefaultNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v1

    goto :goto_50

    :catch_45
    move-exception v0

    goto/16 :goto_30f

    .line 13914
    :cond_48
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v2, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetNetworkAgentInfoForNetId(Landroid/net/connectivity/com/android/server/ConnectivityService;I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v1

    :goto_50
    if-nez v1, :cond_58

    .line 13917
    const-string v0, "Unknown network (net ID not found or no default network)"

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 13920
    :cond_58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 13921
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isValidated()Z

    move-result v1

    xor-int/2addr v1, v6

    invoke-virtual {v0, v2, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->reportNetworkConnectivity(Landroid/net/Network;Z)V

    return v12

    .line 13793
    :sswitch_76
    const-string v2, "airplane-mode"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13797
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1

    .line 13798
    const-string v2, "enable"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_90

    .line 13799
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v0, v6}, Landroid/net/connectivity/com/android/server/ConnectivityService;->setAirplaneMode(Z)V

    return v12

    .line 13801
    :cond_90
    const-string v2, "disable"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9e

    .line 13802
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v0, v12}, Landroid/net/connectivity/com/android/server/ConnectivityService;->setAirplaneMode(Z)V

    return v12

    :cond_9e
    if-nez v1, :cond_b8

    .line 13805
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 13806
    const-string v1, "airplane_mode_on"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_b3

    goto :goto_b4

    :cond_b3
    move-object v8, v9

    .line 13808
    :goto_b4
    invoke-virtual {v5, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 13811
    :cond_b8
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->onHelp()V

    return v16

    .line 13793
    :sswitch_bc
    const-string v2, "set-package-networking-enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13832
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->parseBooleanArgument(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    .line 13833
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_111

    if-nez v2, :cond_d5

    goto :goto_111

    .line 13839
    :cond_d5
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 13841
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_e1

    move v3, v12

    :goto_de
    const/16 v4, 0x9

    goto :goto_e3

    :cond_e1
    const/4 v3, 0x2

    goto :goto_de

    .line 13839
    :goto_e3
    invoke-static {v0, v4, v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$msetPackageFirewallRule(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/lang/String;I)I

    move-result v0

    .line 13842
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_f3

    move-object v10, v11

    :cond_f3
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " networking for "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", appId "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 13844
    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 13845
    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 13835
    :cond_111
    :goto_111
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->onHelp()V

    return v16

    .line 13793
    :sswitch_115
    const-string v2, "get-background-networking-enabled-for-uid"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13882
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_18e

    .line 13886
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->parseIntegerArgument(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_137

    .line 13888
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->onHelp()V

    return v16

    .line 13891
    :cond_137
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x6

    invoke-virtual {v0, v3, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->getUidFirewallRule(II)I

    move-result v0

    if-ne v6, v0, :cond_159

    .line 13893
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ": allow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_18d

    :cond_159
    const/4 v2, 0x2

    if-eq v2, v0, :cond_179

    if-nez v0, :cond_15f

    goto :goto_179

    .line 13897
    :cond_15f
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " for uid "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 13895
    :cond_179
    :goto_179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ": deny"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_18d
    return v12

    .line 13883
    :cond_18e
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, v13}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 13793
    :sswitch_194
    const-string v2, "get-package-networking-enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13849
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_200

    .line 13853
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1

    .line 13854
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const/16 v4, 0x9

    invoke-static {v0, v4, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetPackageFirewallRule(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/lang/String;)I

    move-result v0

    if-eq v6, v0, :cond_1eb

    if-nez v0, :cond_1b9

    goto :goto_1eb

    :cond_1b9
    const/4 v2, 0x2

    if-ne v2, v0, :cond_1d1

    .line 13859
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":deny"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1ff

    .line 13861
    :cond_1d1
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " for package "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 13857
    :cond_1eb
    :goto_1eb
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":allow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_1ff
    return v12

    .line 13850
    :cond_200
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, v13}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 13793
    :sswitch_206
    const-string v2, "set-debug-fallback-network-for-uid"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    goto :goto_24b

    :sswitch_20f
    const-string v3, "set-chain3-enabled"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_307

    .line 13815
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->parseBooleanArgument(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_225

    .line 13817
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->onHelp()V

    return v16

    .line 13820
    :cond_225
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_22e

    const-string v3, "En"

    goto :goto_230

    :cond_22e
    const-string v3, "Dis"

    :goto_230
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 13821
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 13822
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/16 v4, 0x9

    .line 13821
    invoke-virtual {v0, v4, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->setFirewallChainEnabled(IZ)V

    return v12

    .line 13793
    :sswitch_243
    const-string v2, "clear-debug-fallback-network-for-uid"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13936
    :goto_24b
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v2

    if-eqz v2, :cond_27b

    .line 13940
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 13941
    const-string v3, "set"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26a

    .line 13942
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_26c

    :cond_26a
    move/from16 v3, v16

    .line 13943
    :goto_26c
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v4

    new-instance v6, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0, v2, v1, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;IZI)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v12

    .line 13937
    :cond_27b
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Setting per-UID fallback network requires debuggable build"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 13793
    :sswitch_283
    const-string v2, "bpf-get-cgroup-program-id"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13929
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 13930
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BpfUtils;->getProgramId(I)I

    move-result v0

    .line 13931
    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(I)V

    return v12

    .line 13793
    :sswitch_29b
    const-string v2, "get-chain3-enabled"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13826
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const/16 v4, 0x9

    invoke-virtual {v0, v4}, Landroid/net/connectivity/com/android/server/ConnectivityService;->getFirewallChainEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_2ae

    move-object v8, v9

    .line 13828
    :cond_2ae
    invoke-virtual {v3, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 13793
    :sswitch_2b6
    const-string v2, "set-background-networking-enabled-for-uid"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_307

    .line 13867
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->parseIntegerArgument(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 13868
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->parseBooleanArgument(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_303

    if-nez v1, :cond_2d3

    goto :goto_303

    .line 13873
    :cond_2d3
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 13874
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x6

    invoke-virtual {v0, v6, v4, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->setUidFirewallRule(III)V

    .line 13875
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2ed

    move-object v10, v11

    :cond_2ed
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " background networking for  uid "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 13877
    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 13878
    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 13870
    :cond_303
    :goto_303
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$ShellCmd;->onHelp()V

    return v16

    .line 13953
    :cond_307
    :goto_307
    invoke-virtual/range {p0 .. p1}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0
    :try_end_30b
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_30b} :catch_45

    return v0

    :catch_30c
    move-exception v0

    const/16 v16, -0x1

    .line 13956
    :goto_30f
    invoke-virtual {v5, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return v16

    nop

    :sswitch_data_314
    .sparse-switch
        -0x7e52ef45 -> :sswitch_2b6
        -0x76ad7aa3 -> :sswitch_29b
        -0x48524d77 -> :sswitch_283
        -0x403e5a84 -> :sswitch_243
        -0x3fd6e12f -> :sswitch_20f
        -0x38a5e339 -> :sswitch_206
        -0x163948da -> :sswitch_194
        -0x15d4f351 -> :sswitch_115
        -0xe213d66 -> :sswitch_bc
        0x8a07f3e -> :sswitch_76
        0x5158d7cc -> :sswitch_30
    .end sparse-switch
.end method

.method public onHelp()V
    .registers 2

    .line 13963
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 13964
    const-string v0, "Connectivity service commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13965
    const-string v0, "  help"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13966
    const-string v0, "    Print this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13967
    const-string v0, "  airplane-mode [enable|disable]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13968
    const-string v0, "    Turn airplane mode on or off."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13969
    const-string v0, "  airplane-mode"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13970
    const-string v0, "    Get airplane mode."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13971
    const-string v0, "  set-chain3-enabled [true|false]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13972
    const-string v0, "    Enable or disable FIREWALL_CHAIN_OEM_DENY_3 for debugging."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13973
    const-string v0, "  get-chain3-enabled"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13974
    const-string v0, "    Returns whether FIREWALL_CHAIN_OEM_DENY_3 is enabled."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13975
    const-string v0, "  set-package-networking-enabled [true|false] [package name]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13976
    const-string v0, "    Set the deny bit in FIREWALL_CHAIN_OEM_DENY_3 to package. This has\n    no effect if the chain is disabled."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13978
    const-string v0, "  get-package-networking-enabled [package name]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13979
    const-string v0, "    Get the deny bit in FIREWALL_CHAIN_OEM_DENY_3 for package."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13980
    const-string v0, "  set-background-networking-enabled-for-uid [uid] [true|false]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13981
    const-string v0, "    Set the allow bit in FIREWALL_CHAIN_BACKGROUND for the given uid."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13982
    const-string v0, "  get-background-networking-enabled-for-uid [uid]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13983
    const-string v0, "    Get the allow bit in FIREWALL_CHAIN_BACKGROUND for the given uid."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13984
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 13985
    const-string v0, "  set-debug-fallback-network-for-uid [uid] [transport]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13986
    const-string v0, "    Sets [uid] to use [transport] as its default network when there is no system default network."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13988
    const-string v0, "  clear-per-debug-fallback-network-for-uid [uid]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 13989
    const-string v0, "    Clears a previous set-debug-fallback-network-for-uid command"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_7d
    return-void
.end method
