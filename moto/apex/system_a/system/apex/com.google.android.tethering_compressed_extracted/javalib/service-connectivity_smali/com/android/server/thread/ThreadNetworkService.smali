.class public Lcom/android/server/thread/ThreadNetworkService;
.super Landroid/net/connectivity/android/net/thread/IThreadNetworkManager$Stub;
.source "ThreadNetworkService.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

.field private mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

.field private final mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

.field private mShellCommand:Lcom/android/server/thread/ThreadNetworkShellCommand;


# direct methods
.method public static synthetic $r8$lambda$NxBRA5tNCJNanCNLAkBJFpjl3rc(Lcom/android/server/thread/ThreadNetworkService;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkService;->lambda$onBootPhase$0()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 49
    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IThreadNetworkManager$Stub;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mContext:Landroid/content/Context;

    .line 51
    invoke-static {p1}, Lcom/android/server/thread/ThreadPersistentSettings;->newInstance(Landroid/content/Context;)Lcom/android/server/thread/ThreadPersistentSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    return-void
.end method

.method private synthetic lambda$onBootPhase$0()Ljava/lang/String;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkService;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 109
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2c

    .line 111
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Permission Denial: can\'t dump ThreadNetworkService from from pid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 111
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 119
    :cond_2c
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkService;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    if-eqz p0, :cond_33

    .line 120
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkCountryCode;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 123
    :cond_33
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public getAllThreadNetworkControllers()Ljava/util/List;
    .registers 1

    .line 84
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkService;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    if-nez p0, :cond_7

    .line 85
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 87
    :cond_7
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 96
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkService;->mShellCommand:Lcom/android/server/thread/ThreadNetworkShellCommand;

    if-nez v0, :cond_6

    const/4 p0, -0x1

    return p0

    .line 101
    :cond_6
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    .line 102
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    .line 103
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 99
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public onBootPhase(I)V
    .registers 5

    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_28

    .line 61
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    invoke-virtual {p1}, Lcom/android/server/thread/ThreadPersistentSettings;->initialize()V

    .line 62
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/thread/ThreadNetworkService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/thread/ThreadNetworkService;)V

    .line 63
    invoke-static {p1, v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->newInstance(Landroid/content/Context;Lcom/android/server/thread/ThreadPersistentSettings;Ljava/util/function/Supplier;)Lcom/android/server/thread/ThreadNetworkControllerService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    .line 65
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkService;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    .line 66
    invoke-static {v0, p1, v1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->newInstance(Landroid/content/Context;Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadPersistentSettings;)Lcom/android/server/thread/ThreadNetworkCountryCode;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    .line 68
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkService;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->initialize()V

    return-void

    :cond_28
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_47

    .line 73
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    invoke-virtual {p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->initialize()V

    .line 74
    new-instance p1, Lcom/android/server/thread/ThreadNetworkShellCommand;

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkService;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    .line 77
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lcom/android/server/thread/ThreadNetworkControllerService;

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkService;->mCountryCode:Lcom/android/server/thread/ThreadNetworkCountryCode;

    .line 78
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, v0, v1, v2}, Lcom/android/server/thread/ThreadNetworkShellCommand;-><init>(Landroid/content/Context;Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkCountryCode;)V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkService;->mShellCommand:Lcom/android/server/thread/ThreadNetworkShellCommand;

    :cond_47
    return-void
.end method
