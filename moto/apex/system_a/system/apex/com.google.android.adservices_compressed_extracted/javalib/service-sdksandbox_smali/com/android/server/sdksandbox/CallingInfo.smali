.class public final Lcom/android/server/sdksandbox/CallingInfo;
.super Ljava/lang/Object;
.source "CallingInfo.java"


# instance fields
.field private final mAppProcessToken:Landroid/os/IBinder;

.field private mIsCallFromSdkSandbox:Z

.field private final mPackageName:Ljava/lang/String;

.field private final mUid:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Landroid/os/IBinder;)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Lcom/android/server/sdksandbox/CallingInfo;->mUid:I

    .line 59
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/android/server/sdksandbox/CallingInfo;->mPackageName:Ljava/lang/String;

    .line 60
    iput-object p3, p0, Lcom/android/server/sdksandbox/CallingInfo;->mAppProcessToken:Landroid/os/IBinder;

    .line 61
    invoke-static {p1}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/sdksandbox/CallingInfo;->mIsCallFromSdkSandbox:Z

    return-void
.end method

.method private static enforceCallingPackageBelongsToUid(Landroid/content/Context;ILjava/lang/String;)V
    .registers 5

    .line 45
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 46
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 48
    :try_start_d
    invoke-virtual {p0, p2, v1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0
    :try_end_11
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d .. :try_end_11} :catch_2e

    if-ne p0, p1, :cond_14

    return-void

    .line 53
    :cond_14
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " does not belong to uid "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 50
    :catch_2e
    new-instance p0, Ljava/lang/SecurityException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " not found"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static fromBinder(Landroid/content/Context;Ljava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;
    .registers 3

    const/4 v0, 0x0

    .line 76
    invoke-static {p0, p1, v0}, Lcom/android/server/sdksandbox/CallingInfo;->fromBinderWithApplicationThread(Landroid/content/Context;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/sdksandbox/CallingInfo;

    move-result-object p0

    return-object p0
.end method

.method static fromBinderWithApplicationThread(Landroid/content/Context;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/sdksandbox/CallingInfo;
    .registers 4

    .line 83
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 84
    invoke-static {p0, v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;->enforceCallingPackageBelongsToUid(Landroid/content/Context;ILjava/lang/String;)V

    .line 86
    new-instance p0, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;Landroid/os/IBinder;)V

    return-object p0
.end method

.method static fromExternal(Landroid/content/Context;ILjava/lang/String;)Lcom/android/server/sdksandbox/CallingInfo;
    .registers 3

    .line 69
    invoke-static {p0, p1, p2}, Lcom/android/server/sdksandbox/CallingInfo;->enforceCallingPackageBelongsToUid(Landroid/content/Context;ILjava/lang/String;)V

    .line 70
    new-instance p0, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    const/4 p1, 0x1

    .line 71
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/CallingInfo;->mIsCallFromSdkSandbox:Z

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 122
    :cond_4
    instance-of v1, p1, Lcom/android/server/sdksandbox/CallingInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 123
    :cond_a
    check-cast p1, Lcom/android/server/sdksandbox/CallingInfo;

    .line 124
    iget v1, p0, Lcom/android/server/sdksandbox/CallingInfo;->mUid:I

    iget v3, p1, Lcom/android/server/sdksandbox/CallingInfo;->mUid:I

    if-ne v1, v3, :cond_1d

    iget-object p0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mPackageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/sdksandbox/CallingInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public getAppProcessToken()Landroid/os/IBinder;
    .registers 1

    .line 94
    iget-object p0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mAppProcessToken:Landroid/os/IBinder;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 90
    iget p0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mUid:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 129
    iget v0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mUid:I

    iget-object p0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public isCallFromSdkSandbox()Z
    .registers 1

    .line 102
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mIsCallFromSdkSandbox:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CallingInfo{mUid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/sdksandbox/CallingInfo;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPackageName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/sdksandbox/CallingInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAppProcessToken=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/CallingInfo;->mAppProcessToken:Landroid/os/IBinder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "\'}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
