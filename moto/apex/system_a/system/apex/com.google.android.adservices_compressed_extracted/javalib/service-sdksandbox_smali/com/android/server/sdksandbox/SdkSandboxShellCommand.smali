.class Lcom/android/server/sdksandbox/SdkSandboxShellCommand;
.super Lcom/android/sdksandbox/BasicShellCommandHandler;
.source "SdkSandboxShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;,
        Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;
    }
.end annotation


# static fields
.field static final ADSERVICES_CMD:Ljava/lang/String; = "adservices-cmd"

.field private static final TAG:Ljava/lang/String; = "SdkSandboxShellCommand"


# instance fields
.field private mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

.field private final mContext:Landroid/content/Context;

.field private final mInjector:Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;

.field private final mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

.field private final mSupportsAdServicesShellCmd:Z

.field private mUserId:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;)V
    .registers 5

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;ZLcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;Z)V
    .registers 5

    .line 80
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;ZLcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;ZLcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;)V
    .registers 6

    .line 66
    invoke-direct {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;-><init>()V

    .line 52
    sget-object v0, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    iput v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    .line 67
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 68
    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mContext:Landroid/content/Context;

    .line 69
    iput-boolean p3, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mSupportsAdServicesShellCmd:Z

    .line 70
    iput-object p4, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;

    return-void
.end method

.method private getTestAllowlist()I
    .registers 4

    .line 145
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    move-result-object v0

    check-cast v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;

    .line 146
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 148
    const-string v2, "content-provider"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 149
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->getTestContentProviderAllowlist()Landroid/util/ArraySet;

    move-result-object v0

    goto :goto_25

    .line 150
    :cond_19
    const-string v2, "send-broadcast"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 151
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->getTestSendBroadcastAllowlist()Landroid/util/ArraySet;

    move-result-object v0

    .line 157
    :goto_25
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string v1, " "

    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 153
    :cond_34
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown argument provided to SDK sandbox shell command"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private handleSandboxArguments()V
    .registers 5

    .line 198
    :goto_0
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 199
    const-string v1, "--user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 200
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->parseUserArg(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    goto :goto_0

    .line 202
    :cond_19
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown option: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 206
    :cond_30
    iget v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    sget-object v1, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    if-ne v0, v1, :cond_46

    .line 207
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    iput v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    .line 210
    :cond_46
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 212
    :try_start_4a
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget v2, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    .line 213
    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    const/4 v3, 0x0

    .line 212
    invoke-virtual {v1, v0, v3, v2}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 215
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_6b

    .line 219
    new-instance v2, Lcom/android/server/sdksandbox/CallingInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-direct {v2, v1, v0}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    iput-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    return-void

    .line 216
    :cond_6b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " must be debuggable."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_87
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4a .. :try_end_87} :catch_87

    .line 221
    :catch_87
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No such package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " for user "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private parseUserArg(Ljava/lang/String;)I
    .registers 4

    .line 229
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string v0, "all"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    const-string v0, "current"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    .line 236
    :try_start_13
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_17
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_17} :catch_18

    return p0

    .line 238
    :catch_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bad user number: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 233
    :cond_2f
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    return p0

    .line 231
    :cond_3a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cannot run sdk_sandbox command for user \'all\'"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private runAdServicesShellCommand()I
    .registers 7

    .line 171
    iget-boolean v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mSupportsAdServicesShellCmd:Z

    const/4 v1, -0x1

    if-nez v0, :cond_f

    .line 172
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string v0, "AdServices shell command not supported through sdk_sandbox service. Trying calling it using adservices_manager service."

    .line 173
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 178
    :cond_f
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getAllArgs()[Ljava/lang/String;

    move-result-object v0

    .line 180
    array-length v2, v0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/String;

    .line 181
    array-length v4, v0

    sub-int/2addr v4, v3

    const/4 v5, 0x0

    invoke-static {v0, v3, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 183
    :try_start_1e
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getInFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-static {v3}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v3
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_26} :catch_58

    .line 184
    :try_start_26
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getOutFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-static {v4}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v4
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_50

    .line 185
    :try_start_2e
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-static {v5}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v5
    :try_end_36
    .catchall {:try_start_2e .. :try_end_36} :catchall_48

    .line 186
    :try_start_36
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getAdServicesManager()Landroid/os/IBinder;

    move-result-object p0

    check-cast p0, Landroid/os/Binder;

    .line 187
    invoke-virtual {p0, v3, v4, v5, v2}, Landroid/os/Binder;->handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I

    move-result v1
    :try_end_42
    .catchall {:try_start_36 .. :try_end_42} :catchall_5b

    if-eqz v5, :cond_4a

    .line 188
    :try_start_44
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4a

    :catchall_48
    move-exception p0

    goto :goto_67

    :cond_4a
    :goto_4a
    if-eqz v4, :cond_52

    :try_start_4c
    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_52

    :catchall_50
    move-exception p0

    goto :goto_72

    :cond_52
    :goto_52
    if-eqz v3, :cond_5a

    :try_start_54
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_57} :catch_58

    return v1

    :catch_58
    move-exception p0

    goto :goto_7d

    :cond_5a
    return v1

    :catchall_5b
    move-exception p0

    if-eqz v5, :cond_66

    .line 183
    :try_start_5e
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_62

    goto :goto_66

    :catchall_62
    move-exception v2

    :try_start_63
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_66
    :goto_66
    throw p0
    :try_end_67
    .catchall {:try_start_63 .. :try_end_67} :catchall_48

    :goto_67
    if-eqz v4, :cond_71

    :try_start_69
    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_71

    :catchall_6d
    move-exception v2

    :try_start_6e
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_71
    :goto_71
    throw p0
    :try_end_72
    .catchall {:try_start_6e .. :try_end_72} :catchall_50

    :goto_72
    if-eqz v3, :cond_7c

    :try_start_74
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_78

    goto :goto_7c

    :catchall_78
    move-exception v2

    :try_start_79
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7c
    :goto_7c
    throw p0
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_7d} :catch_58

    .line 189
    :goto_7d
    sget-object v2, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to copy file descriptor for cmd: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private runAppendTestAllowlistComponent()I
    .registers 4

    .line 130
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    move-result-object v0

    check-cast v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;

    .line 131
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 132
    const-string v2, "content-provider"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 133
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->appendTestContentProviderAllowlist([Ljava/lang/String;)V

    goto :goto_2b

    .line 134
    :cond_1c
    const-string v2, "send-broadcast"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 135
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->appendTestSendBroadcastAllowlist([Ljava/lang/String;)V

    :goto_2b
    const/4 p0, 0x0

    return p0

    .line 137
    :cond_2d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown argument provided to SDK sandbox shell command"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private runClearTestAllowlists()I
    .registers 1

    .line 162
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;

    .line 163
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->clearTestAllowlists()V

    const/4 p0, 0x0

    return p0
.end method

.method private runSetState()I
    .registers 4

    .line 326
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3d

    .line 327
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v1, "--reset"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "--enabled"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 329
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->forceEnableSandbox()V

    goto :goto_3b

    .line 335
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown argument: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 332
    :cond_36
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->clearSdkSandboxState()V

    :goto_3b
    const/4 p0, 0x0

    return p0

    .line 338
    :cond_3d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No argument supplied to `sdk_sandbox set-state`"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private runStart()I
    .registers 6

    .line 286
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->handleSandboxArguments()V

    .line 287
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isSdkSandboxServiceRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_37

    .line 288
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error: Sdk sandbox already running for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 289
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " and user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 288
    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1

    .line 293
    :cond_37
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;-><init>(Lcom/android/server/sdksandbox/SdkSandboxShellCommand;Lcom/android/server/sdksandbox/SdkSandboxShellCommand-IA;)V

    .line 295
    new-instance v2, Landroid/app/sdksandbox/SandboxLatencyInfo;

    invoke-direct {v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;-><init>()V

    .line 297
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v3, v4, v0, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->startSdkSandboxIfNeeded(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    .line 298
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$LatchSandboxServiceConnectionCallback;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 299
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isSdkSandboxDisabled()Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 300
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string v2, "Error: SDK sandbox is disabled."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 301
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    const-string v2, "Shell command `sdk_sandbox start` failed due to sandbox disabled."

    invoke-virtual {v0, p0, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    return v1

    :cond_6a
    const/4 p0, 0x0

    return p0

    .line 308
    :cond_6c
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error: Could not start SDK sandbox for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 309
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v1
.end method

.method private runStop()I
    .registers 4

    .line 314
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->handleSandboxArguments()V

    .line 315
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->isSdkSandboxServiceRunning(Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 316
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sdk sandbox not running for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 317
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " and user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mUserId:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 316
    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0

    .line 320
    :cond_37
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    const-string v1, "Shell command \'sdk_sandbox stop\' issued"

    invoke-virtual {v0, p0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->stopSdkSandboxService(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 5

    .line 85
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand$Injector;->getCallingUid()I

    move-result v0

    if-eqz v0, :cond_15

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_d

    goto :goto_15

    .line 88
    :cond_d
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "sdk_sandbox shell command is only callable by ADB"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 90
    :cond_15
    :goto_15
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    if-nez p1, :cond_25

    const/4 p1, 0x0

    .line 95
    :try_start_1c
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    goto/16 :goto_8c

    :catchall_22
    move-exception p0

    goto/16 :goto_90

    .line 97
    :cond_25
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_94

    goto :goto_88

    :sswitch_2d
    const-string v2, "get-test-allowlist"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 117
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->getTestAllowlist()I

    move-result p0

    goto :goto_8c

    .line 97
    :sswitch_3a
    const-string v2, "clear-test-allowlists"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 114
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->runClearTestAllowlists()I

    move-result p0

    goto :goto_8c

    .line 97
    :sswitch_47
    const-string v2, "start"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 99
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->runStart()I

    move-result p0

    goto :goto_8c

    .line 97
    :sswitch_54
    const-string v2, "stop"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 102
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->runStop()I

    move-result p0

    goto :goto_8c

    .line 97
    :sswitch_61
    const-string v2, "set-state"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 105
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->runSetState()I

    move-result p0

    goto :goto_8c

    .line 97
    :sswitch_6e
    const-string v2, "adservices-cmd"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 108
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->runAdServicesShellCommand()I

    move-result p0

    goto :goto_8c

    .line 97
    :sswitch_7b
    const-string v2, "append-test-allowlist"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_88

    .line 111
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;->runAppendTestAllowlistComponent()I

    move-result p0

    goto :goto_8c

    .line 120
    :cond_88
    :goto_88
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0
    :try_end_8c
    .catchall {:try_start_1c .. :try_end_8c} :catchall_22

    .line 124
    :goto_8c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_90
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 125
    throw p0

    :sswitch_data_94
    .sparse-switch
        -0x63dad901 -> :sswitch_7b
        -0x29586912 -> :sswitch_6e
        -0x1dc3bc9a -> :sswitch_61
        0x360802 -> :sswitch_54
        0x68ac462 -> :sswitch_47
        0x1b69da87 -> :sswitch_3a
        0x51206743 -> :sswitch_2d
    .end sparse-switch
.end method

.method public onHelp()V
    .registers 4

    .line 345
    invoke-virtual {p0}, Lcom/android/sdksandbox/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 346
    const-string v0, "SDK sandbox (sdk_sandbox) commands: "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 347
    const-string v0, "    help: "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 348
    const-string v0, "        Prints this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 349
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 350
    const-string v0, "    start [--user <USER_ID> | current] <PACKAGE>"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 351
    const-string v0, "        Start the SDK sandbox for the app <PACKAGE>. Options are:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 352
    const-string v0, "        --user <USER_ID> | current: Specify user for app; uses current user"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 353
    const-string v1, "            if not specified"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 354
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 355
    const-string v2, "    stop [--user <USER_ID> | current] <PACKAGE>"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 356
    const-string v2, "        Stop the SDK sandbox for the app <PACKAGE>. Options are:"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 357
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 358
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 359
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 360
    const-string v0, "    set-state [--enabled | --reset]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 361
    const-string v0, "        Sets the SDK sandbox state for testing purposes. Options are:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 362
    const-string v0, "        --enabled: Sets the state to enabled"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 363
    const-string v0, "        --reset: Resets the state. It will be calculated the next time an"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 364
    const-string v0, "                 SDK is loaded"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
