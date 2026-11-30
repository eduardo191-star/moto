.class final Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;
.super Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager$Stub;
.source "MotoSecureProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/server/security/proxy/MotoSecureProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Stub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;


# direct methods
.method private constructor <init>(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-direct {p0}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/security/proxy/MotoSecureProxyService;Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;-><init>(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)V

    return-void
.end method


# virtual methods
.method public enableBlocklistWithUnsecureNetIfName(ZLjava/lang/String;)V
    .registers 5
    .param p1, "enabled"    # Z
    .param p2, "ifName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 96
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "enableBlocklistWithUnsecureNetIfName()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-static {v0}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$fgetmContext(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/motorola/server/security/frameworkproxy/OEMNetdProxy;->enableBlocklistWithUnsecureNetIfName(Landroid/content/Context;ZLjava/lang/String;)V

    .line 98
    return-void
.end method

.method public getBooleanResource(I)Z
    .registers 4
    .param p1, "internalId"    # I

    .line 71
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getBooleanResource()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-static {v0}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$fgetmResourceLoader(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->getBooleanResource(I)Z

    move-result v0

    return v0
.end method

.method public getFormattedStringResource(ILjava/util/List;)Ljava/lang/String;
    .registers 5
    .param p1, "internalId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 65
    .local p2, "args":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getFormattedStringResource()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-static {v0}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$fgetmResourceLoader(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->getFormattedStringResource(ILjava/util/List;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getReadyForDisplayCount()I
    .registers 3

    .line 53
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getReadyForDisplayCount()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    iget-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-static {v0}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$fgetmContext(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/security/frameworkproxy/MotoDesktopManagerProxy;->getReadyForDisplayCount(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public getStringResource(I)Ljava/lang/String;
    .registers 4
    .param p1, "internalId"    # I

    .line 59
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getStringResource()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    iget-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-static {v0}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$fgetmResourceLoader(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->getStringResource(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setUidBlockedOnUnsecureNet(ZI)V
    .registers 5
    .param p1, "blocked"    # Z
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 90
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "setUidBlockedOnUnsecureNet()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    iget-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-static {v0}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$fgetmContext(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/motorola/server/security/frameworkproxy/OEMNetdProxy;->setUidBlockedOnUnsecureNet(Landroid/content/Context;ZI)V

    .line 92
    return-void
.end method

.method public translateDrawableResourceId(I)I
    .registers 4
    .param p1, "internalId"    # I

    .line 77
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "translateDrawableResourceId()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lcom/motorola/server/security/proxy/MotoSecureProxyService$Stub;->this$0:Lcom/motorola/server/security/proxy/MotoSecureProxyService;

    invoke-static {v0}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$fgetmResourceLoader(Lcom/motorola/server/security/proxy/MotoSecureProxyService;)Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->translateDrawableResourceId(I)I

    move-result v0

    return v0
.end method

.method public updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;I)V
    .registers 6
    .param p1, "component"    # Landroid/content/ComponentName;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "iconResourceId"    # I

    .line 83
    invoke-static {}, Lcom/motorola/server/security/proxy/MotoSecureProxyService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "updateLabelAndIcon()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    const/4 v0, -0x1

    if-ne p3, v0, :cond_e

    const/4 v0, 0x0

    goto :goto_12

    :cond_e
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 85
    .local v0, "iconResIdInternal":Ljava/lang/Integer;
    :goto_12
    invoke-static {p1, p2, v0}, Lcom/motorola/server/security/frameworkproxy/PackageManagerProxy;->updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 86
    return-void
.end method
