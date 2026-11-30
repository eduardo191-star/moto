.class final Lcom/android/safetycenter/SafetyCenterShellCommandHandler;
.super Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;
.source "SafetyCenterShellCommandHandler.java"


# static fields
.field private static final REASONS:Ljava/util/Map;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeviceSupportsSafetyCenter:Z

.field private final mSafetyCenterManager:Landroid/safetycenter/ISafetyCenterManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 51
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->createReasonMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->REASONS:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/safetycenter/ISafetyCenterManager;Z)V
    .registers 4

    .line 60
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mContext:Landroid/content/Context;

    .line 62
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mSafetyCenterManager:Landroid/safetycenter/ISafetyCenterManager;

    .line 63
    iput-boolean p3, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mDeviceSupportsSafetyCenter:Z

    return-void
.end method

.method private static createReasonMap()Ljava/util/Map;
    .registers 3

    .line 203
    new-instance v0, Ljava/util/LinkedHashMap;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/16 v1, 0x64

    .line 204
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "PAGE_OPEN"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xc8

    .line 205
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "BUTTON_CLICK"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x12c

    .line 206
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "REBOOT"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x190

    .line 207
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "LOCALE_CHANGE"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1f4

    .line 208
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SAFETY_CENTER_ENABLED"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x258

    .line 209
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "OTHER"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_59

    const/16 v1, 0x2bc

    .line 211
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "PERIODIC"

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    :cond_59
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private onClearData()I
    .registers 3

    .line 155
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string v1, "Clearing all data\u2026"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 156
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mSafetyCenterManager:Landroid/safetycenter/ISafetyCenterManager;

    invoke-interface {p0}, Landroid/safetycenter/ISafetyCenterManager;->clearAllSafetySourceDataForTests()V

    const/4 p0, 0x0

    return p0
.end method

.method private onEnabled()I
    .registers 2

    .line 102
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mSafetyCenterManager:Landroid/safetycenter/ISafetyCenterManager;

    invoke-interface {p0}, Landroid/safetycenter/ISafetyCenterManager;->isSafetyCenterEnabled()Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Z)V

    const/4 p0, 0x0

    return p0
.end method

.method private onPackageName()I
    .registers 2

    .line 161
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mContext:Landroid/content/Context;

    .line 162
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->getPermissionControllerPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private onRefresh()I
    .registers 6

    .line 114
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x258

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-eqz v0, :cond_38

    .line 116
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v4, "--user"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2f

    const-string v1, "--reason"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 118
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->parseReason()I

    move-result v0

    move v1, v0

    goto :goto_33

    .line 124
    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unexpected option: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 121
    :cond_2f
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->parseUserId()I

    move-result v3

    .line 126
    :goto_33
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    .line 128
    :cond_38
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string v4, "Starting refresh\u2026"

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 129
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mSafetyCenterManager:Landroid/safetycenter/ISafetyCenterManager;

    invoke-interface {p0, v1, v3}, Landroid/safetycenter/ISafetyCenterManager;->refreshSafetySources(II)V

    return v2
.end method

.method private onSupported()I
    .registers 2

    .line 107
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->mDeviceSupportsSafetyCenter:Z

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Z)V

    const/4 p0, 0x0

    return p0
.end method

.method private parseReason()I
    .registers 2

    .line 135
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 136
    sget-object v0, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->REASONS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_13

    .line 138
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 140
    :cond_13
    const-string v0, "Invalid --reason arg: "

    invoke-static {v0, p0}, Lcom/android/safetycenter/data/SafetySourceDataValidator$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method private parseUserId()I
    .registers 5

    .line 146
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 148
    :try_start_4
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception v0

    .line 150
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid --user arg: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private varargs printCmd(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 5

    .line 194
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 196
    :goto_16
    array-length v0, p2

    if-ge p1, v0, :cond_2f

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "    "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, p2, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_16

    :cond_2f
    return-void
.end method

.method private printError(Ljava/lang/Throwable;)V
    .registers 2

    .line 98
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 3

    if-nez p1, :cond_8

    const/4 p1, 0x0

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 74
    :cond_8
    :try_start_8
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_5e

    goto :goto_53

    :sswitch_10
    const-string v0, "refresh"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 80
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->onRefresh()I

    move-result p0

    return p0

    :catch_1d
    move-exception p1

    goto :goto_58

    .line 74
    :sswitch_1f
    const-string v0, "supported"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 78
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->onSupported()I

    move-result p0

    return p0

    .line 74
    :sswitch_2c
    const-string v0, "clear-data"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 82
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->onClearData()I

    move-result p0

    return p0

    .line 74
    :sswitch_39
    const-string v0, "enabled"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 76
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->onEnabled()I

    move-result p0

    return p0

    .line 74
    :sswitch_46
    const-string v0, "package-name"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 84
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->onPackageName()I

    move-result p0

    return p0

    .line 86
    :cond_53
    :goto_53
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_57} :catch_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_57} :catch_1d

    return p0

    .line 89
    :goto_58
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->printError(Ljava/lang/Throwable;)V

    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_5e
    .sparse-switch
        -0x72a3dc4e -> :sswitch_46
        -0x5ff074bf -> :sswitch_39
        -0x2e75bcd6 -> :sswitch_2c
        -0x12e2b52 -> :sswitch_1f
        0x40b292db -> :sswitch_10
    .end sparse-switch
.end method

.method public onHelp()V
    .registers 4

    .line 168
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string v1, "Safety Center (safety_center) commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 169
    const-string v0, "Print this help text"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "help or -h"

    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->printCmd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 170
    const-string v0, "Check if Safety Center is enabled"

    const-string v1, "Prints \"true\" if enabled, \"false\" otherwise"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "enabled"

    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->printCmd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 174
    const-string v0, "Check if this device supports Safety Center (i.e. Safety Center could be enabled)"

    const-string v1, "Prints \"true\" if supported, \"false\" otherwise"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "supported"

    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->printCmd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "REASON is one of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->REASONS:Ljava/util/Map;

    .line 182
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    const-string v2, ", "

    invoke-static {v2, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; determines whether sources fetch fresh data (default OTHER)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "USERID is a user ID; refresh sources in this user profile group (default 0)"

    const-string v2, "Start a refresh of all sources"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 178
    const-string v1, "refresh [--reason REASON] [--user USERID]"

    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->printCmd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 185
    const-string v0, "Clear all data held by Safety Center"

    const-string v1, "Includes data held in memory and persistent storage but not the listeners."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "clear-data"

    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->printCmd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 189
    const-string v0, "Prints the name of the package that contains Safety Center"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "package-name"

    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/SafetyCenterShellCommandHandler;->printCmd(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method
