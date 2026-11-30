.class Lcom/motorola/server/security/securevault/IconThemePolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "IconThemePolicy.java"


# direct methods
.method public static synthetic $r8$lambda$pQApuNrRM_9GIn9KO6lu8aiwErQ(Lcom/motorola/server/security/securevault/IconThemePolicy;Landroid/net/Uri;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/IconThemePolicy;->lambda$isIconThemeEnabled$0(Landroid/net/Uri;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$isIconThemeEnabled$0(Landroid/net/Uri;)Ljava/lang/Boolean;
    .registers 3

    .line 27
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, v0}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_21

    .line 28
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 29
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_21

    const/4 p1, 0x1

    :cond_21
    if-eqz p0, :cond_26

    .line 35
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 37
    :cond_26
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public isIconThemeEnabled()Z
    .registers 3

    .line 18
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 19
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "content"

    .line 20
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "com.motorola.launcher3.grid_control"

    .line 21
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "get_icon_themed"

    .line 22
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 23
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .line 24
    new-instance v1, Lcom/motorola/server/security/securevault/IconThemePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/motorola/server/security/securevault/IconThemePolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/IconThemePolicy;Landroid/net/Uri;)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method
