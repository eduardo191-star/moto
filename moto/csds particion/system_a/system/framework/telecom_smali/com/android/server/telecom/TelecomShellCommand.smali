.class public Lcom/android/server/telecom/TelecomShellCommand;
.super Lcom/android/modules/utils/BasicShellCommandHandler;
.source "TelecomShellCommand.java"


# static fields
.field private static final CALLING_PACKAGE:Ljava/lang/String;

.field private static final COMMAND_ADD_OR_REMOVE_CALL_COMPANION_APP:Ljava/lang/String; = "add-or-remove-call-companion-app"

.field private static final COMMAND_CLEANUP_ORPHAN_PHONE_ACCOUNTS:Ljava/lang/String; = "cleanup-orphan-phone-accounts"

.field private static final COMMAND_CLEANUP_STUCK_CALLS:Ljava/lang/String; = "cleanup-stuck-calls"

.field private static final COMMAND_GET_DEFAULT_DIALER:Ljava/lang/String; = "get-default-dialer"

.field private static final COMMAND_GET_MAX_PHONES:Ljava/lang/String; = "get-max-phones"

.field private static final COMMAND_GET_SIM_CONFIG:Ljava/lang/String; = "get-sim-config"

.field private static final COMMAND_GET_SYSTEM_DIALER:Ljava/lang/String; = "get-system-dialer"

.field private static final COMMAND_IS_NON_IN_CALL_SERVICE_BOUND:Ljava/lang/String; = "is-non-ui-in-call-service-bound"

.field private static final COMMAND_LOG_MARK:Ljava/lang/String; = "log-mark"

.field private static final COMMAND_REGISTER_PHONE_ACCOUNT:Ljava/lang/String; = "register-phone-account"

.field private static final COMMAND_REGISTER_SIM_PHONE_ACCOUNT:Ljava/lang/String; = "register-sim-phone-account"

.field private static final COMMAND_RESET_CAR_MODE:Ljava/lang/String; = "reset-car-mode"

.field private static final COMMAND_SET_CALL_DIAGNOSTIC_SERVICE:Ljava/lang/String; = "set-call-diagnostic-service"

.field private static final COMMAND_SET_DEFAULT_DIALER:Ljava/lang/String; = "set-default-dialer"

.field private static final COMMAND_SET_PHONE_ACCOUNT_DISABLED:Ljava/lang/String; = "set-phone-account-disabled"

.field private static final COMMAND_SET_PHONE_ACCOUNT_ENABLED:Ljava/lang/String; = "set-phone-account-enabled"

.field private static final COMMAND_SET_PHONE_ACCOUNT_SUGGESTION_COMPONENT:Ljava/lang/String; = "set-phone-acct-suggestion-component"

.field private static final COMMAND_SET_SIM_COUNT:Ljava/lang/String; = "set-sim-count"

.field private static final COMMAND_SET_SYSTEM_DIALER:Ljava/lang/String; = "set-system-dialer"

.field private static final COMMAND_SET_TEST_CALL_REDIRECTION_APP:Ljava/lang/String; = "set-test-call-redirection-app"

.field private static final COMMAND_SET_TEST_CALL_SCREENING_APP:Ljava/lang/String; = "set-test-call-screening-app"

.field private static final COMMAND_SET_TEST_EMERGENCY_PHONE_ACCOUNT_PACKAGE_FILTER:Ljava/lang/String; = "set-test-emergency-phone-account-package-filter"

.field private static final COMMAND_SET_USER_SELECTED_OUTGOING_PHONE_ACCOUNT:Ljava/lang/String; = "set-user-selected-outgoing-phone-account"

.field private static final COMMAND_STOP_BLOCK_SUPPRESSION:Ljava/lang/String; = "stop-block-suppression"

.field private static final COMMAND_UNREGISTER_PHONE_ACCOUNT:Ljava/lang/String; = "unregister-phone-account"

.field private static final COMMAND_WAIT_ON_HANDLERS:Ljava/lang/String; = "wait-on-handlers"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mTelecomService:Lcom/android/internal/telecom/ITelecomService;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mUserManager:Landroid/os/UserManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    const-class v0, Lcom/android/server/telecom/TelecomShellCommand;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/telecom/TelecomShellCommand;->CALLING_PACKAGE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/internal/telecom/ITelecomService;Landroid/content/Context;)V
    .registers 3
    .param p1, "binder"    # Lcom/android/internal/telecom/ITelecomService;
    .param p2, "context"    # Landroid/content/Context;

    .line 96
    invoke-direct {p0}, Lcom/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    .line 98
    iput-object p2, p0, Lcom/android/server/telecom/TelecomShellCommand;->mContext:Landroid/content/Context;

    .line 99
    return-void
.end method

.method private callerIsRoot()Z
    .registers 2

    .line 479
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private getPhoneAccountHandleFromArgs()Landroid/telecom/PhoneAccountHandle;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 461
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 462
    const/4 v0, 0x0

    return-object v0

    .line 464
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/telecom/TelecomShellCommand;->parseComponentName(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 465
    .local v0, "component":Landroid/content/ComponentName;
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 466
    .local v1, "accountId":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 469
    .local v2, "userSnInStr":Ljava/lang/String;
    :try_start_1c
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 470
    .local v3, "userSn":I
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getUserManager()Landroid/os/UserManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/os/UserManager;->getUserHandle(I)I

    move-result v4

    invoke-static {v4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v4
    :try_end_2c
    .catch Ljava/lang/NumberFormatException; {:try_start_1c .. :try_end_2c} :catch_34

    move-object v3, v4

    .line 474
    .local v3, "userHandle":Landroid/os/UserHandle;
    nop

    .line 475
    new-instance v4, Landroid/telecom/PhoneAccountHandle;

    invoke-direct {v4, v0, v1, v3}, Landroid/telecom/PhoneAccountHandle;-><init>(Landroid/content/ComponentName;Ljava/lang/String;Landroid/os/UserHandle;)V

    return-object v4

    .line 471
    .end local v3    # "userHandle":Landroid/os/UserHandle;
    :catch_34
    move-exception v3

    .line 472
    .local v3, "ex":Ljava/lang/NumberFormatException;
    const-string v4, "getPhoneAccountHandleFromArgs - invalid user %s"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {p0, v4, v5}, Landroid/telecom/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 473
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid user serial number "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private getTelephonyManager()Landroid/telephony/TelephonyManager;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 491
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_10

    .line 492
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 494
    :cond_10
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_17

    .line 499
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-object v0

    .line 495
    :cond_17
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getTelephonyManager: Can\'t access telephony service."

    invoke-static {p0, v1, v0}, Landroid/telecom/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 496
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not access the Telephony Service. Is the system running?"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getUserManager()Landroid/os/UserManager;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 503
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mUserManager:Landroid/os/UserManager;

    if-nez v0, :cond_10

    .line 504
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    iput-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mUserManager:Landroid/os/UserManager;

    .line 506
    :cond_10
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mUserManager:Landroid/os/UserManager;

    if-eqz v0, :cond_17

    .line 511
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mUserManager:Landroid/os/UserManager;

    return-object v0

    .line 507
    :cond_17
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getUserManager: Can\'t access UserManager service."

    invoke-static {p0, v1, v0}, Landroid/telecom/Log;->w(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 508
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not access the UserManager Service. Is the system running?"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseComponentName(Ljava/lang/String;)Landroid/content/ComponentName;
    .registers 6
    .param p1, "component"    # Ljava/lang/String;

    .line 483
    invoke-static {p1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 484
    .local v0, "cn":Landroid/content/ComponentName;
    if-eqz v0, :cond_7

    .line 487
    return-object v0

    .line 485
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid component "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private runAddOrRemoveCallCompanionApp()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 328
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 329
    .local v0, "packageName":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 330
    .local v1, "isAdded":Ljava/lang/String;
    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 331
    .local v2, "isAddedBool":Z
    iget-object v3, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v3, v0, v2}, Lcom/android/internal/telecom/ITelecomService;->addOrRemoveTestCallCompanionApp(Ljava/lang/String;Z)V

    .line 332
    return-void
.end method

.method private runCleanupOrphanPhoneAccounts()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 369
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Success - cleaned up "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    .line 370
    invoke-interface {v2}, Lcom/android/internal/telecom/ITelecomService;->cleanupOrphanPhoneAccounts()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  phone accounts."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 369
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 372
    return-void
.end method

.method private runCleanupStuckCalls()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 365
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v0}, Lcom/android/internal/telecom/ITelecomService;->cleanupStuckCalls()V

    .line 366
    return-void
.end method

.method private runGetDefaultDialer()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 395
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    sget-object v2, Lcom/android/server/telecom/TelecomShellCommand;->CALLING_PACKAGE:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/android/internal/telecom/ITelecomService;->getDefaultDialerPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 396
    return-void
.end method

.method private runGetMaxPhones()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 440
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSupportedModemCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(I)V

    .line 441
    return-void
.end method

.method private runGetSimConfig()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 435
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    invoke-static {}, Landroid/sysprop/TelephonyProperties;->multi_sim_config()Ljava/util/Optional;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 436
    return-void
.end method

.method private runGetSystemDialer()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 399
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    sget-object v2, Lcom/android/server/telecom/TelecomShellCommand;->CALLING_PACKAGE:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/android/internal/telecom/ITelecomService;->getSystemDialerPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 400
    return-void
.end method

.method private runLogMark()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 456
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    const-string v1, " "

    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 457
    .local v0, "message":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->requestLogMark(Ljava/lang/String;)V

    .line 458
    return-void
.end method

.method private runRegisterPhoneAccount()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 279
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getPhoneAccountHandleFromArgs()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 280
    .local v0, "handle":Landroid/telecom/PhoneAccountHandle;
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 281
    .local v1, "label":Ljava/lang/String;
    invoke-static {v0, v1}, Landroid/telecom/PhoneAccount;->builder(Landroid/telecom/PhoneAccountHandle;Ljava/lang/CharSequence;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v2

    .line 282
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/telecom/PhoneAccount$Builder;->setCapabilities(I)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telecom/PhoneAccount$Builder;->build()Landroid/telecom/PhoneAccount;

    move-result-object v2

    .line 283
    .local v2, "account":Landroid/telecom/PhoneAccount;
    iget-object v3, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    sget-object v4, Lcom/android/server/telecom/TelecomShellCommand;->CALLING_PACKAGE:Ljava/lang/String;

    invoke-interface {v3, v2, v4}, Lcom/android/internal/telecom/ITelecomService;->registerPhoneAccount(Landroid/telecom/PhoneAccount;Ljava/lang/String;)V

    .line 284
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Success - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " registered."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 285
    return-void
.end method

.method private runRegisterSimPhoneAccount()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 288
    const/4 v0, 0x0

    .line 290
    .local v0, "isEmergencyAccount":Z
    :goto_1
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "opt":Ljava/lang/String;
    const/4 v3, 0x0

    if-eqz v1, :cond_21

    .line 291
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    packed-switch v1, :pswitch_data_88

    :cond_10
    goto :goto_1a

    :pswitch_11
    const-string v1, "-e"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_1b

    :goto_1a
    const/4 v3, -0x1

    :goto_1b
    packed-switch v3, :pswitch_data_8e

    goto :goto_20

    .line 293
    :pswitch_1f
    const/4 v0, 0x1

    .line 296
    :goto_20
    goto :goto_1

    .line 298
    :cond_21
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getPhoneAccountHandleFromArgs()Landroid/telecom/PhoneAccountHandle;

    move-result-object v1

    .line 299
    .local v1, "handle":Landroid/telecom/PhoneAccountHandle;
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 300
    .local v4, "label":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    .line 301
    .local v5, "address":Ljava/lang/String;
    nop

    .line 303
    if-eqz v0, :cond_32

    const/16 v3, 0x10

    :cond_32
    or-int/lit8 v3, v3, 0x6

    .line 304
    .local v3, "capabilities":I
    invoke-static {v1, v4}, Landroid/telecom/PhoneAccount;->builder(Landroid/telecom/PhoneAccountHandle;Ljava/lang/CharSequence;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v6

    .line 306
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/telecom/PhoneAccount$Builder;->setAddress(Landroid/net/Uri;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v6

    .line 307
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/telecom/PhoneAccount$Builder;->setSubscriptionAddress(Landroid/net/Uri;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v6

    .line 308
    invoke-virtual {v6, v3}, Landroid/telecom/PhoneAccount$Builder;->setCapabilities(I)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v6

    .line 309
    invoke-virtual {v6, v4}, Landroid/telecom/PhoneAccount$Builder;->setShortDescription(Ljava/lang/CharSequence;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v6

    .line 310
    const-string v7, "tel"

    invoke-virtual {v6, v7}, Landroid/telecom/PhoneAccount$Builder;->addSupportedUriScheme(Ljava/lang/String;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v6

    .line 311
    const-string v7, "voicemail"

    invoke-virtual {v6, v7}, Landroid/telecom/PhoneAccount$Builder;->addSupportedUriScheme(Ljava/lang/String;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v6

    .line 312
    invoke-virtual {v6}, Landroid/telecom/PhoneAccount$Builder;->build()Landroid/telecom/PhoneAccount;

    move-result-object v6

    .line 313
    .local v6, "account":Landroid/telecom/PhoneAccount;
    iget-object v7, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    sget-object v8, Lcom/android/server/telecom/TelecomShellCommand;->CALLING_PACKAGE:Ljava/lang/String;

    invoke-interface {v7, v6, v8}, Lcom/android/internal/telecom/ITelecomService;->registerPhoneAccount(Landroid/telecom/PhoneAccount;Ljava/lang/String;)V

    .line 314
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Success - "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " registered."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 315
    return-void

    :pswitch_data_88
    .packed-switch 0x5d8
        :pswitch_11
    .end packed-switch

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_1f
    .end packed-switch
.end method

.method private runResetCarMode()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 375
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v0}, Lcom/android/internal/telecom/ITelecomService;->resetCarMode()V

    .line 376
    return-void
.end method

.method private runSetCallDiagnosticService()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 335
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 336
    .local v0, "packageName":Ljava/lang/String;
    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x0

    .line 337
    :cond_d
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->setTestCallDiagnosticService(Ljava/lang/String;)V

    .line 338
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Success - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " set as call diagnostic service."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 340
    return-void
.end method

.method private runSetDefaultDialer()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 379
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 380
    .local v0, "packageName":Ljava/lang/String;
    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x0

    .line 381
    :cond_d
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->setTestDefaultDialer(Ljava/lang/String;)V

    .line 382
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Success - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " set as override default dialer."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 384
    return-void
.end method

.method private runSetEmergencyPhoneAccountPackageFilter()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 444
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 445
    .local v0, "packageName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 446
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lcom/android/internal/telecom/ITelecomService;->setTestEmergencyPhoneAccountPackageNameFilter(Ljava/lang/String;)V

    .line 447
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    const-string v2, "Success - filter cleared"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_39

    .line 449
    :cond_1a
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->setTestEmergencyPhoneAccountPackageNameFilter(Ljava/lang/String;)V

    .line 450
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Success = filter set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 453
    :goto_39
    return-void
.end method

.method private runSetPhoneAccountEnabled(Z)V
    .registers 7
    .param p1, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 268
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getPhoneAccountHandleFromArgs()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 269
    .local v0, "handle":Landroid/telecom/PhoneAccountHandle;
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0, p1}, Lcom/android/internal/telecom/ITelecomService;->enablePhoneAccount(Landroid/telecom/PhoneAccountHandle;Z)Z

    move-result v1

    .line 270
    .local v1, "success":Z
    if-eqz v1, :cond_32

    .line 271
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Success - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 272
    if-eqz p1, :cond_24

    const-string v4, " enabled."

    goto :goto_26

    :cond_24
    const-string v4, " disabled."

    :goto_26
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 271
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_52

    .line 274
    :cond_32
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error - is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " a valid PhoneAccount?"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 276
    :goto_52
    return-void
.end method

.method private runSetSimCount()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 407
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->callerIsRoot()Z

    move-result v0

    if-nez v0, :cond_10

    .line 408
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string v1, "set-sim-count requires adb root"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 409
    return-void

    .line 411
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 412
    .local v0, "numSims":I
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting sim count to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Device may reboot"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 413
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/telephony/TelephonyManager;->switchMultiSimConfig(I)V

    .line 414
    return-void
.end method

.method private runSetSystemDialer()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 387
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 388
    .local v0, "flatComponentName":Ljava/lang/String;
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 389
    const/4 v1, 0x0

    goto :goto_12

    :cond_e
    invoke-direct {p0, v0}, Lcom/android/server/telecom/TelecomShellCommand;->parseComponentName(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    .line 390
    .local v1, "componentName":Landroid/content/ComponentName;
    :goto_12
    iget-object v2, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v2, v1}, Lcom/android/internal/telecom/ITelecomService;->setSystemDialer(Landroid/content/ComponentName;)V

    .line 391
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Success - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " set as override system dialer."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 392
    return-void
.end method

.method private runSetTestCallRedirectionApp()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 318
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 319
    .local v0, "packageName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->setTestDefaultCallRedirectionApp(Ljava/lang/String;)V

    .line 320
    return-void
.end method

.method private runSetTestCallScreeningApp()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 323
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 324
    .local v0, "packageName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->setTestDefaultCallScreeningApp(Ljava/lang/String;)V

    .line 325
    return-void
.end method

.method private runSetTestPhoneAcctSuggestionComponent()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 343
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v0

    .line 344
    .local v0, "componentName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->setTestPhoneAcctSuggestionComponent(Ljava/lang/String;)V

    .line 345
    return-void
.end method

.method private runSetUserSelectedOutgoingPhoneAccount()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 348
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "runSetUserSelectedOutgoingPhoneAccount"

    invoke-static {p0, v1, v0}, Landroid/telecom/Log;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 349
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getPhoneAccountHandleFromArgs()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 350
    .local v0, "handle":Landroid/telecom/PhoneAccountHandle;
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v1, v0}, Lcom/android/internal/telecom/ITelecomService;->setUserSelectedOutgoingPhoneAccount(Landroid/telecom/PhoneAccountHandle;)V

    .line 351
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Success - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " set as default outgoing account."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 352
    return-void
.end method

.method private runStopBlockSuppression()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 361
    iget-object v0, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    invoke-interface {v0}, Lcom/android/internal/telecom/ITelecomService;->stopBlockSuppression()V

    .line 362
    return-void
.end method

.method private runUnregisterPhoneAccount()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 355
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getPhoneAccountHandleFromArgs()Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    .line 356
    .local v0, "handle":Landroid/telecom/PhoneAccountHandle;
    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    sget-object v2, Lcom/android/server/telecom/TelecomShellCommand;->CALLING_PACKAGE:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Lcom/android/internal/telecom/ITelecomService;->unregisterPhoneAccount(Landroid/telecom/PhoneAccountHandle;Ljava/lang/String;)V

    .line 357
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Success - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " unregistered."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 358
    return-void
.end method

.method private runWaitOnHandler()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 404
    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 7
    .param p1, "command"    # Ljava/lang/String;

    .line 103
    const/4 v0, 0x0

    if-eqz p1, :cond_1dc

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_1dc

    .line 108
    :cond_b
    const/4 v1, -0x1

    :try_start_c
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    sparse-switch v2, :sswitch_data_1e0

    :cond_14
    goto/16 :goto_13d

    :sswitch_16
    const-string v2, "set-phone-acct-suggestion-component"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x6

    goto/16 :goto_13e

    :sswitch_21
    const-string v2, "register-phone-account"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x2

    goto/16 :goto_13e

    :sswitch_2c
    const-string v2, "log-mark"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x19

    goto/16 :goto_13e

    :sswitch_38
    const-string v2, "get-sim-config"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x15

    goto/16 :goto_13e

    :sswitch_44
    const-string v2, "set-test-emergency-phone-account-package-filter"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x18

    goto/16 :goto_13e

    :sswitch_50
    const-string v2, "cleanup-stuck-calls"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0xc

    goto/16 :goto_13e

    :sswitch_5c
    const-string v2, "is-non-ui-in-call-service-bound"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x17

    goto/16 :goto_13e

    :sswitch_68
    const-string v2, "set-default-dialer"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0xf

    goto/16 :goto_13e

    :sswitch_74
    const-string v2, "set-phone-account-disabled"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    move v2, v3

    goto/16 :goto_13e

    :sswitch_7f
    const-string v2, "get-default-dialer"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x10

    goto/16 :goto_13e

    :sswitch_8b
    const-string v2, "get-system-dialer"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x12

    goto/16 :goto_13e

    :sswitch_97
    const-string v2, "set-test-call-screening-app"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x4

    goto/16 :goto_13e

    :sswitch_a2
    const-string v2, "set-phone-account-enabled"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    move v2, v0

    goto/16 :goto_13e

    :sswitch_ad
    const-string v2, "set-test-call-redirection-app"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x3

    goto/16 :goto_13e

    :sswitch_b8
    const-string v2, "set-system-dialer"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x11

    goto/16 :goto_13e

    :sswitch_c4
    const-string v2, "set-call-diagnostic-service"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x7

    goto/16 :goto_13e

    :sswitch_cf
    const-string v2, "cleanup-orphan-phone-accounts"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0xd

    goto/16 :goto_13e

    :sswitch_db
    const-string v2, "register-sim-phone-account"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x8

    goto :goto_13e

    :sswitch_e6
    const-string v2, "set-sim-count"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x14

    goto :goto_13e

    :sswitch_f1
    const-string v2, "reset-car-mode"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0xe

    goto :goto_13e

    :sswitch_fc
    const-string v2, "stop-block-suppression"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0xb

    goto :goto_13e

    :sswitch_107
    const-string v2, "add-or-remove-call-companion-app"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x5

    goto :goto_13e

    :sswitch_111
    const-string v2, "get-max-phones"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x16

    goto :goto_13e

    :sswitch_11c
    const-string v2, "wait-on-handlers"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x13

    goto :goto_13e

    :sswitch_127
    const-string v2, "unregister-phone-account"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0xa

    goto :goto_13e

    :sswitch_132
    const-string v2, "set-user-selected-outgoing-phone-account"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x9

    goto :goto_13e

    :goto_13d
    move v2, v1

    :goto_13e
    packed-switch v2, :pswitch_data_24a

    .line 188
    invoke-virtual {p0, p1}, Lcom/android/server/telecom/TelecomShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    goto/16 :goto_1b5

    .line 185
    :pswitch_147
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runLogMark()V

    .line 186
    goto/16 :goto_1b3

    .line 182
    :pswitch_14c
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetEmergencyPhoneAccountPackageFilter()V

    .line 183
    goto/16 :goto_1b3

    .line 179
    :pswitch_151
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runIsNonUiInCallServiceBound()V

    .line 180
    goto/16 :goto_1b3

    .line 176
    :pswitch_156
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runGetMaxPhones()V

    .line 177
    goto/16 :goto_1b3

    .line 173
    :pswitch_15b
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runGetSimConfig()V

    .line 174
    goto :goto_1b3

    .line 170
    :pswitch_15f
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetSimCount()V

    .line 171
    goto :goto_1b3

    .line 167
    :pswitch_163
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runWaitOnHandler()V

    .line 168
    goto :goto_1b3

    .line 164
    :pswitch_167
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runGetSystemDialer()V

    .line 165
    goto :goto_1b3

    .line 161
    :pswitch_16b
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetSystemDialer()V

    .line 162
    goto :goto_1b3

    .line 158
    :pswitch_16f
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runGetDefaultDialer()V

    .line 159
    goto :goto_1b3

    .line 155
    :pswitch_173
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetDefaultDialer()V

    .line 156
    goto :goto_1b3

    .line 152
    :pswitch_177
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runResetCarMode()V

    .line 153
    goto :goto_1b3

    .line 149
    :pswitch_17b
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runCleanupOrphanPhoneAccounts()V

    .line 150
    goto :goto_1b3

    .line 146
    :pswitch_17f
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runCleanupStuckCalls()V

    .line 147
    goto :goto_1b3

    .line 143
    :pswitch_183
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runStopBlockSuppression()V

    .line 144
    goto :goto_1b3

    .line 140
    :pswitch_187
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runUnregisterPhoneAccount()V

    .line 141
    goto :goto_1b3

    .line 137
    :pswitch_18b
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetUserSelectedOutgoingPhoneAccount()V

    .line 138
    goto :goto_1b3

    .line 134
    :pswitch_18f
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runRegisterSimPhoneAccount()V

    .line 135
    goto :goto_1b3

    .line 131
    :pswitch_193
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetCallDiagnosticService()V

    .line 132
    goto :goto_1b3

    .line 128
    :pswitch_197
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetTestPhoneAcctSuggestionComponent()V

    .line 129
    goto :goto_1b3

    .line 125
    :pswitch_19b
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runAddOrRemoveCallCompanionApp()V

    .line 126
    goto :goto_1b3

    .line 122
    :pswitch_19f
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetTestCallScreeningApp()V

    .line 123
    goto :goto_1b3

    .line 119
    :pswitch_1a3
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetTestCallRedirectionApp()V

    .line 120
    goto :goto_1b3

    .line 116
    :pswitch_1a7
    invoke-direct {p0}, Lcom/android/server/telecom/TelecomShellCommand;->runRegisterPhoneAccount()V

    .line 117
    goto :goto_1b3

    .line 113
    :pswitch_1ab
    invoke-direct {p0, v0}, Lcom/android/server/telecom/TelecomShellCommand;->runSetPhoneAccountEnabled(Z)V

    .line 114
    goto :goto_1b3

    .line 110
    :pswitch_1af
    invoke-direct {p0, v3}, Lcom/android/server/telecom/TelecomShellCommand;->runSetPhoneAccountEnabled(Z)V
    :try_end_1b2
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_1b2} :catch_1b6

    .line 111
    nop

    .line 193
    :goto_1b3
    nop

    .line 194
    return v0

    .line 188
    :goto_1b5
    return v0

    .line 190
    :catch_1b6
    move-exception v0

    .line 191
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Command["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]: Error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 192
    return v1

    .line 104
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1dc
    :goto_1dc
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->onHelp()V

    .line 105
    return v0

    :sswitch_data_1e0
    .sparse-switch
        -0x7a8d0bd8 -> :sswitch_132
        -0x78b6b703 -> :sswitch_127
        -0x709eb1c1 -> :sswitch_11c
        -0x691ad7db -> :sswitch_111
        -0x69167f24 -> :sswitch_107
        -0x66a09118 -> :sswitch_fc
        -0x60ad7146 -> :sswitch_f1
        -0x5af20f12 -> :sswitch_e6
        -0x56488e52 -> :sswitch_db
        -0x55ef451f -> :sswitch_cf
        -0x55e4920d -> :sswitch_c4
        -0x46f334b0 -> :sswitch_b8
        -0x32e5713f -> :sswitch_ad
        -0x267cade9 -> :sswitch_a2
        -0x1f8f9cb5 -> :sswitch_97
        -0xee99cbc -> :sswitch_8b
        -0x3510380 -> :sswitch_7f
        0x52b4e66 -> :sswitch_74
        0x338595f4 -> :sswitch_68
        0x3797ef29 -> :sswitch_5c
        0x3deee0bb -> :sswitch_50
        0x5182a52a -> :sswitch_44
        0x66476bcf -> :sswitch_38
        0x7542efb6 -> :sswitch_2c
        0x79432324 -> :sswitch_21
        0x7c1038e4 -> :sswitch_16
    .end sparse-switch

    :pswitch_data_24a
    .packed-switch 0x0
        :pswitch_1af
        :pswitch_1ab
        :pswitch_1a7
        :pswitch_1a3
        :pswitch_19f
        :pswitch_19b
        :pswitch_197
        :pswitch_193
        :pswitch_18f
        :pswitch_18b
        :pswitch_187
        :pswitch_183
        :pswitch_17f
        :pswitch_17b
        :pswitch_177
        :pswitch_173
        :pswitch_16f
        :pswitch_16b
        :pswitch_167
        :pswitch_163
        :pswitch_15f
        :pswitch_15b
        :pswitch_156
        :pswitch_151
        :pswitch_14c
        :pswitch_147
    .end packed-switch
.end method

.method public onHelp()V
    .registers 3

    .line 199
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string v1, "usage: telecom [subcommand] [options]\nusage: telecom set-phone-account-enabled <COMPONENT> <ID> <USER_SN>\nusage: telecom set-phone-account-disabled <COMPONENT> <ID> <USER_SN>\nusage: telecom register-phone-account <COMPONENT> <ID> <USER_SN> <LABEL>\nusage: telecom register-sim-phone-account [-e] <COMPONENT> <ID> <USER_SN> <LABEL>: registers a PhoneAccount with CAPABILITY_SIM_SUBSCRIPTION and optionally CAPABILITY_PLACE_EMERGENCY_CALLS if \"-e\" is provided\nusage: telecom set-user-selected-outgoing-phone-account [-e] <COMPONENT> <ID> <USER_SN>\nusage: telecom set-test-call-redirection-app <PACKAGE>\nusage: telecom set-test-call-screening-app <PACKAGE>\nusage: telecom set-phone-acct-suggestion-component <COMPONENT>\nusage: telecom add-or-remove-call-companion-app <PACKAGE> <1/0>\nusage: telecom register-sim-phone-account <COMPONENT> <ID> <USER_SN> <LABEL> <ADDRESS>\nusage: telecom unregister-phone-account <COMPONENT> <ID> <USER_SN>\nusage: telecom set-call-diagnostic-service <PACKAGE>\nusage: telecom set-default-dialer <PACKAGE>\nusage: telecom get-default-dialer\nusage: telecom get-system-dialer\nusage: telecom wait-on-handlers\nusage: telecom set-sim-count <COUNT>\nusage: telecom get-sim-config\nusage: telecom get-max-phones\nusage: telecom stop-block-suppression: Stop suppressing the blocked number provider after a call to emergency services.\nusage: telecom cleanup-stuck-calls: Clear any disconnected calls that have gotten wedged in Telecom.\nusage: telecom cleanup-orphan-phone-accounts: remove any phone accounts that no longer have a valid UserHandle or accounts that no longer belongs to an installed package.\nusage: telecom set-emer-phone-account-filter <PACKAGE>\n\ntelecom set-phone-account-enabled: Enables the given phone account, if it has already been registered with Telecom.\n\ntelecom set-phone-account-disabled: Disables the given phone account, if it has already been registered with telecom.\n\ntelecom set-call-diagnostic-service: overrides call diagnostic service.\ntelecom set-default-dialer: Sets the override default dialer to the given component; this will override whatever the dialer role is set to.\n\ntelecom get-default-dialer: Displays the current default dialer.\n\ntelecom get-system-dialer: Displays the current system dialer.\ntelecom set-system-dialer: Set the override system dialer to the given component. To remove the override, send \"default\"\n\ntelecom wait-on-handlers: Wait until all handlers finish their work.\n\ntelecom set-sim-count: Set num SIMs (2 for DSDS, 1 for single SIM. This may restart the device.\n\ntelecom get-sim-config: Get the mSIM config string. \"DSDS\" for DSDS mode, or \"\" for single SIM\n\ntelecom get-max-phones: Get the max supported phones from the modem.\ntelecom set-test-emergency-phone-account-package-filter <PACKAGE>: sets a package name that will be used for test emergency calls. To clear, send an empty package name. Real emergency calls will still be placed over Telephony.\ntelecom log-mark <MESSAGE>: emits a message into the telecom logs.  Useful for testers to indicate where in the logs various test steps take place.\ntelecom is-non-ui-in-call-service-bound <PACKAGE>: queries a particular non-ui-InCallService in InCallController to determine if it is bound \n"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 266
    return-void
.end method

.method public runIsNonUiInCallServiceBound()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 420
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->peekNextArg()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 421
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    const-string v1, "No Argument passed. Please pass a <PACKAGE_NAME> to lookup."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_29

    .line 424
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/telecom/TelecomShellCommand;->mTelecomService:Lcom/android/internal/telecom/ITelecomService;

    .line 425
    invoke-virtual {p0}, Lcom/android/server/telecom/TelecomShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telecom/ITelecomService;->isNonUiInCallServiceBound(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    .line 424
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 427
    :goto_29
    return-void
.end method
