.class public Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;
.super Ljava/lang/Object;
.source "EnterprisePolicyChangeBroadcast.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;


# static fields
.field private static instance:Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;


# instance fields
.field private final EXTRA_POLICY_KEY:Ljava/lang/String;

.field private final POLICY_CHANGED:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, "com.motorola.enterprise.POLICY_CHANGED"

    iput-object v0, p0, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;->POLICY_CHANGED:Ljava/lang/String;

    .line 19
    const-string v0, "policy_key"

    iput-object v0, p0, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;->EXTRA_POLICY_KEY:Ljava/lang/String;

    return-void
.end method

.method public static getInstance()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;
    .registers 1

    .line 23
    sget-object v0, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;->instance:Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;

    if-nez v0, :cond_b

    .line 24
    new-instance v0, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;->instance:Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;

    .line 25
    :cond_b
    sget-object v0, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;->instance:Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeBroadcast;

    return-object v0
.end method


# virtual methods
.method public notifyWithPrivilege(Landroid/content/Context;)V
    .registers 5

    .line 30
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 31
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 32
    const-string v2, "com.motorola.enterprise.POLICY_CHANGED"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x1000000

    .line 33
    invoke-virtual {p0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 34
    invoke-virtual {p1, p0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 35
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public notifyWithPrivilege(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 50
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 51
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 52
    const-string v2, "com.motorola.enterprise.POLICY_CHANGED"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x1000000

    .line 53
    invoke-virtual {p0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 54
    const-string v2, "policy_key"

    invoke-virtual {p0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 55
    invoke-virtual {p1, p0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 56
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public notifyWithPrivilegeAsUser(Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 6

    .line 40
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 41
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 42
    const-string v2, "com.motorola.enterprise.POLICY_CHANGED"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x1000000

    .line 43
    invoke-virtual {p0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 44
    invoke-virtual {p1, p0, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 45
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public notifyWithPrivilegeAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)V
    .registers 7

    .line 62
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 63
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 64
    const-string v2, "com.motorola.enterprise.POLICY_CHANGED"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x1000000

    .line 65
    invoke-virtual {p0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 66
    const-string v2, "policy_key"

    invoke-virtual {p0, v2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 67
    invoke-virtual {p1, p0, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 68
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method
