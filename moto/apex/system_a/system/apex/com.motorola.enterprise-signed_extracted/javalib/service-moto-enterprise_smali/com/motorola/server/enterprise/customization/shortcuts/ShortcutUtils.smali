.class public Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;
.super Ljava/lang/Object;
.source "ShortcutUtils.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mContext:Landroid/content/Context;

    .line 25
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 26
    const-class p1, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private getSelectedContext(I)Landroid/content/Context;
    .registers 8

    .line 51
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mContext:Landroid/content/Context;

    .line 52
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 54
    const-string v3, "Invalid context"

    const/4 v4, 0x0

    if-eqz p1, :cond_22

    const/4 v5, 0x1

    if-eq p1, v5, :cond_17

    const/4 v5, 0x2

    if-eq p1, v5, :cond_22

    .line 64
    :try_start_11
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->LOG_TAG:Ljava/lang/String;

    invoke-static {p1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e

    .line 61
    :cond_17
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {p1, v5, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    goto :goto_2e

    .line 57
    :cond_22
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 58
    invoke-virtual {v5}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedUserHandle()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {p1, v5, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_2e} :catch_32
    .catchall {:try_start_11 .. :try_end_2e} :catchall_3b

    .line 69
    :goto_2e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    .line 67
    :catch_32
    :try_start_32
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_3b

    .line 69
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    :catchall_3b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0
.end method


# virtual methods
.method public getLaunchIntent(Ljava/lang/String;I)Landroid/content/Intent;
    .registers 4

    .line 30
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 31
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getSelectedContext(I)Landroid/content/Context;

    move-result-object p0

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    .line 35
    :cond_15
    iget-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object p2

    if-eqz p2, :cond_1e

    goto :goto_20

    .line 36
    :cond_1e
    iget-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mContext:Landroid/content/Context;

    .line 37
    :goto_20
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchProfileId(I)I
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 42
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getSelectedContext(I)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getUserId()I

    move-result p0

    return p0

    .line 45
    :cond_11
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_1a

    goto :goto_1c

    .line 46
    :cond_1a
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->mContext:Landroid/content/Context;

    .line 47
    :goto_1c
    invoke-virtual {p1}, Landroid/content/Context;->getUserId()I

    move-result p0

    return p0
.end method
