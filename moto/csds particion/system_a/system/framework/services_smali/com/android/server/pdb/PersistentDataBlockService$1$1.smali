.class Lcom/android/server/pdb/PersistentDataBlockService$1$1;
.super Landroid/os/ShellCommand;
.source "PersistentDataBlockService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/pdb/PersistentDataBlockService$1;->onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;


# direct methods
.method constructor <init>(Lcom/android/server/pdb/PersistentDataBlockService$1;)V
    .registers 2
    .param p1, "this$1"    # Lcom/android/server/pdb/PersistentDataBlockService$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1107
    iput-object p1, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    return-void
.end method

.method private static hashSecretString(Ljava/lang/String;)[B
    .registers 4
    .param p0, "secretInput"    # Ljava/lang/String;

    .line 1171
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 1172
    .local v0, "md":Ljava/security/MessageDigest;
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1
    :try_end_e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_e} :catch_f

    return-object v1

    .line 1173
    .end local v0    # "md":Ljava/security/MessageDigest;
    :catch_f
    move-exception v0

    .line 1174
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    const-string v1, "ShellCommand"

    const-string v2, "Can\'t happen"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1175
    const/16 v1, 0x20

    new-array v1, v1, [B

    return-object v1
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 9
    .param p1, "cmd"    # Ljava/lang/String;

    .line 1110
    if-nez p1, :cond_7

    .line 1111
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1114
    :cond_7
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 1115
    .local v0, "pw":Ljava/io/PrintWriter;
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_154

    :cond_13
    goto :goto_48

    :sswitch_14
    const-string v1, "auto_deactivate"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x3

    goto :goto_49

    :sswitch_1e
    const-string/jumbo v1, "status"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x0

    goto :goto_49

    :sswitch_29
    const-string/jumbo v1, "set_secret"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x4

    goto :goto_49

    :sswitch_34
    const-string v1, "activate"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    move v1, v2

    goto :goto_49

    :sswitch_3e
    const-string v1, "deactivate"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x2

    goto :goto_49

    :goto_48
    const/4 v1, -0x1

    :goto_49
    const-string v3, "failed"

    const-string/jumbo v4, "succeeded"

    packed-switch v1, :pswitch_data_16a

    .line 1150
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v1

    goto/16 :goto_152

    .line 1139
    :pswitch_57
    const/16 v1, 0x20

    new-array v1, v1, [B

    .line 1140
    .local v1, "secret":[B
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v3

    .line 1141
    .local v3, "secretString":Ljava/lang/String;
    const-string v4, "default"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6b

    .line 1142
    invoke-static {v3}, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->hashSecretString(Ljava/lang/String;)[B

    move-result-object v1

    .line 1144
    :cond_6b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Setting FRP secret to: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/HexFormat;->of()Ljava/util/HexFormat;

    move-result-object v5

    .line 1145
    invoke-virtual {v5, v1}, Ljava/util/HexFormat;->formatHex([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " length: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1144
    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1146
    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    invoke-virtual {v4, v1}, Lcom/android/server/pdb/PersistentDataBlockService$1;->setFactoryResetProtectionSecret([B)Z

    .line 1147
    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v5, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v5, v5, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-static {v5}, Lcom/android/server/pdb/PersistentDataBlockService;->-$$Nest$fgetmFrpActive(Lcom/android/server/pdb/PersistentDataBlockService;)Z

    move-result v5

    xor-int/2addr v2, v5

    invoke-static {v4, v0, v2}, Lcom/android/server/pdb/PersistentDataBlockService$1;->-$$Nest$mprintFrpStatus(Lcom/android/server/pdb/PersistentDataBlockService$1;Ljava/io/PrintWriter;Z)I

    move-result v2

    move v1, v2

    goto/16 :goto_152

    .line 1132
    .end local v1    # "secret":[B
    .end local v3    # "secretString":Ljava/lang/String;
    :pswitch_a7
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v1, v1, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-virtual {v1}, Lcom/android/server/pdb/PersistentDataBlockService;->automaticallyDeactivateFrpIfPossible()Z

    move-result v1

    .line 1133
    .local v1, "result":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Automatic deactivation "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1134
    if-eqz v1, :cond_bc

    move-object v3, v4

    :cond_bc
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1133
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1135
    iget-object v3, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v4, v4, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-static {v4}, Lcom/android/server/pdb/PersistentDataBlockService;->-$$Nest$fgetmFrpActive(Lcom/android/server/pdb/PersistentDataBlockService;)Z

    move-result v4

    xor-int/2addr v2, v4

    invoke-static {v3, v0, v2}, Lcom/android/server/pdb/PersistentDataBlockService$1;->-$$Nest$mprintFrpStatus(Lcom/android/server/pdb/PersistentDataBlockService$1;Ljava/io/PrintWriter;Z)I

    move-result v2

    move v1, v2

    goto/16 :goto_152

    .line 1123
    .end local v1    # "result":Z
    :pswitch_d8
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->hashSecretString(Ljava/lang/String;)[B

    move-result-object v1

    .line 1124
    .local v1, "secret":[B
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Attempting to deactivate with: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/HexFormat;->of()Ljava/util/HexFormat;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/util/HexFormat;->formatHex([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1126
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Deactivation "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1127
    iget-object v6, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v6, v6, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-static {v6, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->-$$Nest$mdeactivateFrp(Lcom/android/server/pdb/PersistentDataBlockService;[B)Z

    move-result v6

    if-eqz v6, :cond_111

    move-object v3, v4

    :cond_111
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1126
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1128
    iget-object v3, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v4, v4, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-static {v4}, Lcom/android/server/pdb/PersistentDataBlockService;->-$$Nest$fgetmFrpActive(Lcom/android/server/pdb/PersistentDataBlockService;)Z

    move-result v4

    xor-int/2addr v2, v4

    invoke-static {v3, v0, v2}, Lcom/android/server/pdb/PersistentDataBlockService$1;->-$$Nest$mprintFrpStatus(Lcom/android/server/pdb/PersistentDataBlockService$1;Ljava/io/PrintWriter;Z)I

    move-result v2

    move v1, v2

    goto :goto_152

    .line 1118
    .end local v1    # "secret":[B
    :pswitch_12c
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v1, v1, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-virtual {v1}, Lcom/android/server/pdb/PersistentDataBlockService;->activateFrp()V

    .line 1119
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v3, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v3, v3, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-static {v3}, Lcom/android/server/pdb/PersistentDataBlockService;->-$$Nest$fgetmFrpActive(Lcom/android/server/pdb/PersistentDataBlockService;)Z

    move-result v3

    xor-int/2addr v2, v3

    invoke-static {v1, v0, v2}, Lcom/android/server/pdb/PersistentDataBlockService$1;->-$$Nest$mprintFrpStatus(Lcom/android/server/pdb/PersistentDataBlockService$1;Ljava/io/PrintWriter;Z)I

    move-result v1

    goto :goto_152

    .line 1116
    :pswitch_143
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v3, p0, Lcom/android/server/pdb/PersistentDataBlockService$1$1;->this$1:Lcom/android/server/pdb/PersistentDataBlockService$1;

    iget-object v3, v3, Lcom/android/server/pdb/PersistentDataBlockService$1;->this$0:Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-static {v3}, Lcom/android/server/pdb/PersistentDataBlockService;->-$$Nest$fgetmFrpActive(Lcom/android/server/pdb/PersistentDataBlockService;)Z

    move-result v3

    xor-int/2addr v2, v3

    invoke-static {v1, v0, v2}, Lcom/android/server/pdb/PersistentDataBlockService$1;->-$$Nest$mprintFrpStatus(Lcom/android/server/pdb/PersistentDataBlockService$1;Ljava/io/PrintWriter;Z)I

    move-result v1

    .line 1115
    :goto_152
    return v1

    nop

    :sswitch_data_154
    .sparse-switch
        -0x77042f8c -> :sswitch_3e
        -0x62b42b0d -> :sswitch_34
        -0x468ec2d3 -> :sswitch_29
        -0x3532300e -> :sswitch_1e
        0x79c03504 -> :sswitch_14
    .end sparse-switch

    :pswitch_data_16a
    .packed-switch 0x0
        :pswitch_143
        :pswitch_12c
        :pswitch_d8
        :pswitch_a7
        :pswitch_57
    .end packed-switch
.end method

.method public onHelp()V
    .registers 3

    .line 1156
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 1157
    .local v0, "pw":Ljava/io/PrintWriter;
    const-string v1, "Commands"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1158
    const-string/jumbo v1, "status: Print the FRP state and associated information."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1159
    const-string v1, "activate:  Put FRP into \"active\" mode."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1160
    const-string v1, "deactivate <secret>:  Deactivate with a hash of \'secret\'."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1161
    const-string v1, "auto_deactivate: Deactivate with the stored secret or the default"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1162
    const-string/jumbo v1, "set_secret <secret>:  Set the stored secret to a hash of `secret`"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1163
    return-void
.end method
