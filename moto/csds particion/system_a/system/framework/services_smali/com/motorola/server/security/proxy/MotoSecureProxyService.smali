.class public final Lcom/motorola/server/security/proxy/MotoSecureProxyService;
.super Lcom/android/server/SystemService;
.source "MotoSecureProxyService.java"


# annotations
.annotation build Landroidx/annotation/RequiresApi;
    value = 0x22
.end annotation

.annotation build Lcom/android/internal/annotations/Keep;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mResourceLoader:Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResourceLoader(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->mResourceLoader:Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 32
    const-class v0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 38
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 39
    iput-object p1, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->mContext:Landroid/content/Context;

    .line 40
    new-instance v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    iget-object v1, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->mResourceLoader:Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    .line 41
    return-void
.end method


# virtual methods
.method public onStart()V
    .registers 3

    .line 45
    sget-object v0, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->TAG:Ljava/lang/String;

    const-string v1, "onStart()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    new-instance v0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;-><init>(Lcom/motorola/server/security/proxy/MotoSecureProxyService;Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub-IA;)V

    const-string v1, "mot_secure_proxy"

    invoke-virtual {p0, v1, v0}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 47
    return-void
.end method
