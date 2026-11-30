.class Lcom/motorola/server/security/securevault/CheckinPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "CheckinPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$g6CLN_dC7UR9lgE0YOdwwCRpgEA(Lcom/motorola/server/security/securevault/CheckinPolicy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/CheckinPolicy;->lambda$maybeRegisterShareEvent$0(I)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private consolidateContextUsageTime()V
    .registers 5

    .line 76
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getTimeOfLastAppResumedInSFContext()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_18

    .line 78
    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->calculateTimeDifference(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->addSFContextUsageTime(J)V

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->registerTimeOfSFContextIsResumed(J)V

    :cond_18
    return-void
.end method

.method private getCredentialTypeForVaultProfile()I
    .registers 5

    .line 85
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->hasVaultProfile()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_d

    .line 86
    const-string v0, "No vault profile user for get credential type"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    goto :goto_38

    .line 88
    :cond_d
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_1d

    return v1

    .line 90
    :cond_1d
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/internal/widget/LockPatternUtils;->getCredentialTypeForUser(I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_37

    const/4 v3, 0x3

    if-eq v0, v3, :cond_35

    const/4 v2, 0x4

    if-eq v0, v2, :cond_33

    goto :goto_38

    :cond_33
    const/4 v1, 0x2

    goto :goto_38

    :cond_35
    move v1, v2

    goto :goto_38

    :cond_37
    move v1, v3

    .line 106
    :goto_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "credentialType"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return v1
.end method

.method private synthetic lambda$maybeRegisterShareEvent$0(I)V
    .registers 4

    .line 31
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_10

    return-void

    :cond_10
    if-ne p1, v0, :cond_15

    .line 37
    invoke-virtual {p0, v1}, Lcom/motorola/server/security/securevault/CheckinPolicy;->registerEventToCheckinAnalytics(I)V

    :cond_15
    return-void
.end method


# virtual methods
.method public getCheckinValues(Z)Landroid/os/Bundle;
    .registers 7

    .line 61
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 63
    :try_start_4
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/CheckinPolicy;->consolidateContextUsageTime()V

    .line 64
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/PersistenceController;->getCheckinValues()Landroid/os/Bundle;

    move-result-object v2

    .line 65
    const-string v3, "sv_credential_type"

    invoke-direct {p0}, Lcom/motorola/server/security/securevault/CheckinPolicy;->getCredentialTypeForVaultProfile()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_2d

    if-eqz p1, :cond_29

    .line 69
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/PersistenceController;->resetCheckinValuesToDefault()V

    .line 71
    :cond_29
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v2

    :catchall_2d
    move-exception v2

    if-eqz p1, :cond_3b

    .line 69
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/PersistenceController;->resetCheckinValuesToDefault()V

    .line 71
    :cond_3b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 72
    throw v2
.end method

.method public maybeRegisterShareEvent(I)V
    .registers 3

    .line 30
    new-instance v0, Lcom/motorola/server/security/securevault/CheckinPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/CheckinPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/CheckinPolicy;I)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public registerEventToCheckinAnalytics(I)V
    .registers 5

    .line 48
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 50
    :try_start_4
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v2

    .line 51
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->getCheckinInt(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    .line 50
    invoke-virtual {v2, p1, p0}, Lcom/motorola/server/security/securevault/PersistenceController;->putCheckinInt(II)Z
    :try_end_1d
    .catchall {:try_start_4 .. :try_end_1d} :catchall_21

    .line 53
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_21
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 54
    throw p0
.end method
