.class Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ProfileUnlockedPolicy.java"


# static fields
.field private static final DEBUG_LOG:Z


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 50
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;->DEBUG_LOG:Z

    return-void
.end method

.method private constructor <init>(Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;->this$0:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;-><init>(Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 56
    sget-boolean p1, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;->DEBUG_LOG:Z

    if-eqz p1, :cond_1a

    .line 57
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onReceive: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MotoSecureProfileUnlockedReceiver"

    invoke-static {v0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :cond_1a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 62
    const-string v0, "android.intent.extra.user_handle"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 63
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;->this$0:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    .line 64
    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    .line 65
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v1

    .line 63
    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    .line 68
    const-string v1, "android.intent.action.USER_UNLOCKED"

    if-ne p1, v1, :cond_59

    if-ne p2, v0, :cond_59

    iget-object p1, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;->this$0:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    invoke-static {p1}, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;->-$$Nest$fgetmLockPolicy(Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;)Lcom/motorola/server/security/securevault/LockPolicy;

    move-result-object p1

    .line 71
    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/LockPolicy;->isVaultProfileUnlocked()Z

    move-result p1

    if-eqz p1, :cond_59

    .line 73
    iget-object p0, p0, Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy$ProfileUnlockedReceiver;->this$0:Lcom/motorola/server/security/securevault/ProfileUnlockedPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/16 p1, 0x1b

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/PersistenceController;->put(IZ)Z

    :cond_59
    return-void
.end method
