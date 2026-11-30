.class public Lcom/motorola/server/security/lockpattern/LockPatternFacade;
.super Ljava/lang/Object;
.source "LockPatternFacade.java"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;

.field private final mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lcom/android/internal/widget/LockPatternUtils;

    invoke-direct {v0, p1}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 23
    new-instance v0, Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;

    invoke-direct {v0, p1}, Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->mAuthorizer:Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;

    return-void
.end method

.method private isLockScreenSecuredByPin(I)Z
    .registers 5

    .line 42
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 43
    iget-object v2, p0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;->isSecure(I)Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object p0, p0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    .line 44
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/LockPatternUtils;->getCredentialTypeForUser(I)I

    move-result p0

    const/4 p1, 0x3

    if-ne p0, p1, :cond_17

    const/4 p0, 0x1

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    .line 46
    :goto_18
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0
.end method


# virtual methods
.method public isDeviceEncryptionEnabled()Z
    .registers 3

    .line 59
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 60
    invoke-static {}, Lcom/android/internal/widget/LockPatternUtils;->isDeviceEncryptionEnabled()Z

    move-result p0

    .line 61
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0
.end method

.method public isDeviceSecure(I)Z
    .registers 4

    .line 74
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 75
    iget-object p0, p0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {p0, p1}, Lcom/android/internal/widget/LockPatternUtils;->isSecure(I)Z

    move-result p0

    .line 76
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0
.end method

.method public isLockScreenSecuredByPin()Z
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->mAuthorizer:Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;

    invoke-virtual {v0}, Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;->checkCallerIsSecurityHub()V

    .line 34
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 35
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 36
    invoke-direct {p0, v0}, Lcom/motorola/server/security/lockpattern/LockPatternFacade;->isLockScreenSecuredByPin(I)Z

    move-result p0

    return p0
.end method
