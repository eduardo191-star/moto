.class public Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "ProfileUnlockedPolicy.java"


# instance fields
.field private mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

.field private mProfileUnlockedReceiver:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLockPolicy(Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;)Lcom/motorola/server/security/securevault/LockPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    return-object p0
.end method

.method public constructor <init>(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 2

    .line 26
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->mLockPolicy:Lcom/motorola/server/security/securevault/LockPolicy;

    return-void
.end method


# virtual methods
.method public disableProfileUnlockedReceiver()V
    .registers 2

    .line 42
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->mProfileUnlockedReceiver:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public enableProfileUnlockedReceiver()V
    .registers 7

    .line 35
    new-instance v2, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.USER_UNLOCKED"

    invoke-direct {v2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 36
    new-instance v0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;-><init>(Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver-IA;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->mProfileUnlockedReceiver:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;

    const/16 v0, 0x3e7

    .line 37
    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 38
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->mProfileUnlockedReceiver:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    return-void
.end method

.method public resetUserAcessProperty()V
    .registers 3

    .line 31
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/16 v0, 0x1b

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(IZ)Z

    return-void
.end method
