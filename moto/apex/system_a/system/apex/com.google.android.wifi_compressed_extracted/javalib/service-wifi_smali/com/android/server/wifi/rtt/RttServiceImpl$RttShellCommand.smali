.class Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;
.super Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;
.source "RttServiceImpl.java"


# instance fields
.field private mControlParams:Ljava/util/Map;

.field final synthetic this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 2

    .line 270
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 271
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/rtt/RttServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    return-void
.end method


# virtual methods
.method public getControlParam(Ljava/lang/String;)I
    .registers 3

    .line 365
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 366
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 369
    :cond_15
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "getControlParam for unknown variable: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public onCommand(Ljava/lang/String;)I
    .registers 10

    .line 275
    const-string v0, "onCommand: get_capabilities e="

    const-string v1, "Can\'t convert value to integer -- \'"

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    if-nez v2, :cond_189

    .line 281
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const/4 v3, -0x1

    .line 283
    :try_start_f
    const-string v4, "reset"

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1f

    .line 284
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->reset()V

    return v5

    :catch_1c
    move-exception p0

    goto/16 :goto_177

    .line 286
    :cond_1f
    const-string v4, "get"

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_25} :catch_1c

    const-string v6, "\'"

    const-string v7, "Unknown parameter name -- \'"

    if-eqz v4, :cond_58

    .line 287
    :try_start_2b
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    .line 288
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    .line 289
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 292
    :cond_4a
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return v5

    .line 294
    :cond_58
    const-string v4, "set"

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a0

    .line 295
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    .line 296
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 298
    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    invoke-interface {v4, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_83

    .line 299
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_82} :catch_1c

    return v3

    .line 304
    :cond_83
    :try_start_83
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8c
    .catch Ljava/lang/NumberFormatException; {:try_start_83 .. :try_end_8c} :catch_8d
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_8c} :catch_1c

    return v5

    .line 307
    :catch_8d
    :try_start_8d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 310
    :cond_a0
    const-string v1, "get_capabilities"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_173

    .line 311
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object p1

    if-nez p1, :cond_c5

    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p1

    if-eqz p1, :cond_c5

    .line 312
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiRttController;->getRttCapabilities()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fputmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)V

    .line 314
    :cond_c5
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 315
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v1
    :try_end_d0
    .catch Ljava/lang/Exception; {:try_start_8d .. :try_end_d0} :catch_1c

    if-eqz v1, :cond_167

    .line 317
    :try_start_d2
    const-string v1, "rttOneSidedSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 318
    const-string v1, "rttFtmSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rttFtmSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 319
    const-string v1, "lciSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 320
    const-string v1, "lcrSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 321
    const-string v1, "responderSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->responderSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 322
    const-string v1, "mcVersion"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-byte v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->mcVersion:B

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 323
    const-string v1, "ntbInitiatorSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbInitiatorSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 324
    const-string v1, "ntbResponderSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbResponderSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 325
    const-string v1, "secureHeLtfSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->secureHeLtfSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 326
    const-string v1, "rangingFrameProtectionSupported"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v4

    iget-boolean v4, v4, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rangingFrameProtectionSupported:Z

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_154
    .catch Lorg/json/JSONException; {:try_start_d2 .. :try_end_154} :catch_155
    .catch Ljava/lang/Exception; {:try_start_d2 .. :try_end_154} :catch_1c

    goto :goto_167

    :catch_155
    move-exception v1

    .line 329
    :try_start_156
    const-string v4, "ShellCommand"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    :cond_167
    :goto_167
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v5

    .line 335
    :cond_173
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I
    :try_end_176
    .catch Ljava/lang/Exception; {:try_start_156 .. :try_end_176} :catch_1c

    goto :goto_188

    .line 338
    :goto_177
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Exception: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_188
    return v3

    .line 277
    :cond_189
    const-string p0, "Uid "

    const-string p1, " does not have access to wifirtt commands"

    invoke-static {p0, v2, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public onHelp()V
    .registers 5

    .line 345
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 347
    const-string v1, "Wi-Fi RTT (wifirt) commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 348
    const-string v1, "  help"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 349
    const-string v1, "    Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 350
    const-string v1, "  reset"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 351
    const-string v1, "    Reset parameters to default values."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 352
    const-string v1, "  get_capabilities: prints out the RTT capabilities as a JSON string"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 353
    const-string v1, "  get <name>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 354
    const-string v1, "    Get the value of the control parameter."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 355
    const-string v1, "  set <name> <value>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 356
    const-string v1, "    Set the value of the control parameter."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 357
    const-string v1, "  Control parameters:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 358
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_45
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 359
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "    "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_45

    .line 361
    :cond_63
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public reset()V
    .registers 3

    .line 374
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->mControlParams:Ljava/util/Map;

    const/4 v0, 0x0

    .line 375
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 374
    const-string v1, "override_assume_no_privilege"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
