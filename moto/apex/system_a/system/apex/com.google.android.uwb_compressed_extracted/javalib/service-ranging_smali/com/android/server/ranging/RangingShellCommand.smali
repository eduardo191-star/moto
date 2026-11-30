.class public Lcom/android/server/ranging/RangingShellCommand;
.super Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;
.source "RangingShellCommand.java"


# static fields
.field public static SHELL_PACKAGE_NAME:Ljava/lang/String; = "com.android.shell"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mRangingService:Lcom/android/server/ranging/RangingServiceImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingInjector;Lcom/android/server/ranging/RangingServiceImpl;Landroid/content/Context;)V
    .registers 4

    .line 50
    invoke-direct {p0}, Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/server/ranging/RangingShellCommand;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 52
    iput-object p2, p0, Lcom/android/server/ranging/RangingShellCommand;->mRangingService:Lcom/android/server/ranging/RangingServiceImpl;

    .line 53
    iput-object p3, p0, Lcom/android/server/ranging/RangingShellCommand;->mContext:Landroid/content/Context;

    return-void
.end method

.method private static argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 102
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 104
    :cond_8
    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 p0, 0x0

    return p0

    .line 107
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' or \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' as next arg but got \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 11

    .line 59
    const-string v0, ": "

    const-string v1, "Unable to find package name: "

    if-eqz p1, :cond_e

    const-string v2, ""

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 60
    :cond_e
    const-string p1, "help"

    .line 62
    :cond_10
    invoke-virtual {p0}, Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    const/4 v3, -0x1

    .line 64
    :try_start_15
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    const v5, -0x53662df

    if-eq v4, v5, :cond_1f

    goto :goto_76

    :cond_1f
    const-string v4, "simulate-app-state-change"

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_76

    .line 66
    invoke-virtual {p0}, Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 67
    invoke-virtual {p0}, Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_70

    .line 69
    const-string v7, "foreground"

    const-string v8, "background"

    invoke-static {v5, v7, v8}, Lcom/android/server/ranging/RangingShellCommand;->argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5
    :try_end_3a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_3a} :catch_5e
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_3a} :catch_5c

    if-eqz v5, :cond_3f

    const/16 v5, 0x64

    goto :goto_41

    :cond_3f
    const/16 v5, 0x190

    .line 73
    :goto_41
    :try_start_41
    iget-object v7, p0, Lcom/android/server/ranging/RangingShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    invoke-virtual {v7, v4, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v7

    iget v1, v7, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_4d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_41 .. :try_end_4d} :catch_60
    .catch Ljava/lang/IllegalArgumentException; {:try_start_41 .. :try_end_4d} :catch_5e
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_4d} :catch_5c

    .line 79
    :try_start_4d
    iget-object v7, p0, Lcom/android/server/ranging/RangingShellCommand;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v7, v4, v5}, Lcom/android/server/ranging/RangingInjector;->setOverridePackageImportance(Ljava/lang/String;I)V

    .line 80
    iget-object p0, p0, Lcom/android/server/ranging/RangingShellCommand;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;

    move-result-object p0

    invoke-virtual {p0, v1, v5}, Lcom/android/server/ranging/RangingServiceManager;->onUidImportance(II)V

    goto :goto_75

    :catch_5c
    move-exception p0

    goto :goto_7b

    :catch_5e
    move-exception p0

    goto :goto_93

    .line 76
    :catch_60
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 83
    :cond_70
    iget-object p0, p0, Lcom/android/server/ranging/RangingShellCommand;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0, v4}, Lcom/android/server/ranging/RangingInjector;->resetOverridePackageImportance(Ljava/lang/String;)V

    :goto_75
    return v6

    .line 88
    :cond_76
    :goto_76
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0
    :try_end_7a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4d .. :try_end_7a} :catch_5e
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_7a} :catch_5c

    return p0

    .line 95
    :goto_7b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Exception while executing RangingShellCommand"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    return v3

    .line 91
    :goto_93
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Invalid args for "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0, v2}, Ljava/lang/IllegalArgumentException;->printStackTrace(Ljava/io/PrintWriter;)V

    return v3
.end method

.method public onHelp()V
    .registers 2

    .line 115
    invoke-virtual {p0}, Lcom/android/x/ranging/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 116
    const-string v0, "Ranging commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 117
    const-string v0, "  help or -h"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 118
    const-string v0, "    Print this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 119
    const-string v0, "  simulate-app-state-change <package-name> foreground|background"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 120
    const-string v0, "    Simulate app moving to foreground/background to test stack handling"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method
