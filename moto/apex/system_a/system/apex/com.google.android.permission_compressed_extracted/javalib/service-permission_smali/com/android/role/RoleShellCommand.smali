.class Lcom/android/role/RoleShellCommand;
.super Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;
.source "RoleShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/role/RoleShellCommand$CallbackFuture;
    }
.end annotation


# instance fields
.field private final mRoleManager:Landroid/app/role/IRoleManager;


# direct methods
.method constructor <init>(Landroid/app/role/IRoleManager;)V
    .registers 2

    .line 43
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    return-void
.end method

.method private getFlagsMaybe()I
    .registers 1

    .line 113
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 117
    :cond_8
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private getUserIdMaybe()I
    .registers 4

    .line 104
    sget v0, Landroid/permission/internal/compat/UserHandleCompat;->USER_SYSTEM:I

    .line 105
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_19

    .line 106
    const-string v2, "--user"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 107
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_19
    return v0
.end method

.method private runAddRoleHolder()I
    .registers 8

    .line 130
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getUserIdMaybe()I

    move-result v4

    .line 131
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 133
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getFlagsMaybe()I

    move-result v3

    .line 135
    new-instance v6, Lcom/android/role/RoleShellCommand$CallbackFuture;

    const/4 v0, 0x0

    invoke-direct {v6, p0, v0}, Lcom/android/role/RoleShellCommand$CallbackFuture;-><init>(Lcom/android/role/RoleShellCommand;Lcom/android/role/RoleShellCommand-IA;)V

    .line 136
    iget-object v0, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    .line 137
    invoke-virtual {v6}, Lcom/android/role/RoleShellCommand$CallbackFuture;->createCallback()Landroid/os/RemoteCallback;

    move-result-object v5

    .line 136
    invoke-interface/range {v0 .. v5}, Landroid/app/role/IRoleManager;->addRoleHolderAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/RemoteCallback;)V

    .line 138
    invoke-virtual {v6}, Lcom/android/role/RoleShellCommand$CallbackFuture;->waitForResult()I

    move-result p0

    return p0
.end method

.method private runClearRoleHolders()I
    .registers 6

    .line 154
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getUserIdMaybe()I

    move-result v0

    .line 155
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 156
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getFlagsMaybe()I

    move-result v2

    .line 158
    new-instance v3, Lcom/android/role/RoleShellCommand$CallbackFuture;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/role/RoleShellCommand$CallbackFuture;-><init>(Lcom/android/role/RoleShellCommand;Lcom/android/role/RoleShellCommand-IA;)V

    .line 159
    iget-object p0, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    invoke-virtual {v3}, Lcom/android/role/RoleShellCommand$CallbackFuture;->createCallback()Landroid/os/RemoteCallback;

    move-result-object v4

    invoke-interface {p0, v1, v2, v0, v4}, Landroid/app/role/IRoleManager;->clearRoleHoldersAsUser(Ljava/lang/String;IILandroid/os/RemoteCallback;)V

    .line 160
    invoke-virtual {v3}, Lcom/android/role/RoleShellCommand$CallbackFuture;->waitForResult()I

    move-result p0

    return p0
.end method

.method private runGetActiveUserForRole()I
    .registers 4

    .line 170
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getUserIdMaybe()I

    move-result v0

    .line 171
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 173
    iget-object v2, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    invoke-interface {v2, v1, v0}, Landroid/app/role/IRoleManager;->getActiveUserForRoleAsUser(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, -0x2710

    if-eq v0, v1, :cond_19

    .line 175
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(I)V

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private runGetRoleHolders()I
    .registers 4

    .line 121
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getUserIdMaybe()I

    move-result v0

    .line 122
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 124
    iget-object v2, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    invoke-interface {v2, v1, v0}, Landroid/app/role/IRoleManager;->getRoleHoldersAsUser(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 125
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string v1, ";"

    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private runRemoveRoleHolder()I
    .registers 8

    .line 142
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getUserIdMaybe()I

    move-result v4

    .line 143
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 144
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 145
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getFlagsMaybe()I

    move-result v3

    .line 147
    new-instance v6, Lcom/android/role/RoleShellCommand$CallbackFuture;

    const/4 v0, 0x0

    invoke-direct {v6, p0, v0}, Lcom/android/role/RoleShellCommand$CallbackFuture;-><init>(Lcom/android/role/RoleShellCommand;Lcom/android/role/RoleShellCommand-IA;)V

    .line 148
    iget-object v0, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    .line 149
    invoke-virtual {v6}, Lcom/android/role/RoleShellCommand$CallbackFuture;->createCallback()Landroid/os/RemoteCallback;

    move-result-object v5

    .line 148
    invoke-interface/range {v0 .. v5}, Landroid/app/role/IRoleManager;->removeRoleHolderAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/RemoteCallback;)V

    .line 150
    invoke-virtual {v6}, Lcom/android/role/RoleShellCommand$CallbackFuture;->waitForResult()I

    move-result p0

    return p0
.end method

.method private runSetActiveUserForRole()I
    .registers 5

    .line 181
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getUserIdMaybe()I

    move-result v0

    .line 182
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 183
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 184
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->getFlagsMaybe()I

    move-result v3

    .line 186
    iget-object p0, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    invoke-interface {p0, v1, v2, v3, v0}, Landroid/app/role/IRoleManager;->setActiveUserForRoleAsUser(Ljava/lang/String;III)V

    const/4 p0, 0x0

    return p0
.end method

.method private runSetBypassingRoleQualification()I
    .registers 2

    .line 164
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 165
    iget-object p0, p0, Lcom/android/role/RoleShellCommand;->mRoleManager:Landroid/app/role/IRoleManager;

    invoke-interface {p0, v0}, Landroid/app/role/IRoleManager;->setBypassingRoleQualification(Z)V

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 4

    if-nez p1, :cond_7

    .line 74
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 77
    :cond_7
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 79
    :try_start_b
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_88

    goto :goto_70

    :sswitch_13
    const-string v1, "set-active-user-for-role"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 93
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->runSetActiveUserForRole()I

    move-result p0

    return p0

    :catch_20
    move-exception p0

    goto :goto_75

    .line 79
    :sswitch_22
    const-string v1, "set-bypassing-role-qualification"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 89
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->runSetBypassingRoleQualification()I

    move-result p0

    return p0

    .line 79
    :sswitch_2f
    const-string v1, "remove-role-holder"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 85
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->runRemoveRoleHolder()I

    move-result p0

    return p0

    .line 79
    :sswitch_3c
    const-string v1, "clear-role-holders"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 87
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->runClearRoleHolders()I

    move-result p0

    return p0

    .line 79
    :sswitch_49
    const-string v1, "add-role-holder"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 83
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->runAddRoleHolder()I

    move-result p0

    return p0

    .line 79
    :sswitch_56
    const-string v1, "get-active-user-for-role"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 91
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->runGetActiveUserForRole()I

    move-result p0

    return p0

    .line 79
    :sswitch_63
    const-string v1, "get-role-holders"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    .line 81
    invoke-direct {p0}, Lcom/android/role/RoleShellCommand;->runGetRoleHolders()I

    move-result p0

    return p0

    .line 95
    :cond_70
    :goto_70
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0
    :try_end_74
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_74} :catch_20

    return p0

    .line 98
    :goto_75
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Remote exception: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0

    :sswitch_data_88
    .sparse-switch
        -0x774ed8f9 -> :sswitch_63
        -0x6e22d1b4 -> :sswitch_56
        -0x6d2cf849 -> :sswitch_49
        -0x5987b690 -> :sswitch_3c
        -0x4bfb34e6 -> :sswitch_2f
        0x5235f116 -> :sswitch_22
        0x61efe0c0 -> :sswitch_13
    .end sparse-switch
.end method

.method public onHelp()V
    .registers 2

    .line 192
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 193
    const-string v0, "Role (role) commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 194
    const-string v0, "  help or -h"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 195
    const-string v0, "    Print this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 197
    const-string v0, "  get-role-holders [--user USER_ID] ROLE"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 198
    const-string v0, "  add-role-holder [--user USER_ID] ROLE PACKAGE [FLAGS]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    const-string v0, "  remove-role-holder [--user USER_ID] ROLE PACKAGE [FLAGS]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 200
    const-string v0, "  clear-role-holders [--user USER_ID] ROLE [FLAGS]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 201
    const-string v0, "  set-bypassing-role-qualification true|false"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 202
    const-string v0, "  get-active-user-for-role [--user USER_ID] ROLE"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 203
    const-string v0, "  set-active-user-for-role [--user USER_ID] ROLE ACTIVE_USER_ID [FLAGS]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 204
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method
