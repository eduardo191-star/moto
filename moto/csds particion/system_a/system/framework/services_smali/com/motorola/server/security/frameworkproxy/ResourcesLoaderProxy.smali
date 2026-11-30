.class public final Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;
.super Ljava/lang/Object;
.source "ResourcesLoaderProxy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final boolResourceIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final drawableResourceIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final stringResourceIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    const-class v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->LOG_TAG:Ljava/lang/String;

    .line 28
    new-instance v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy$1;

    invoke-direct {v0}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy$1;-><init>()V

    sput-object v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->stringResourceIds:Ljava/util/Map;

    .line 47
    new-instance v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy$2;

    invoke-direct {v0}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy$2;-><init>()V

    sput-object v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->boolResourceIds:Ljava/util/Map;

    .line 52
    new-instance v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy$3;

    invoke-direct {v0}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy$3;-><init>()V

    sput-object v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->drawableResourceIds:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->mContext:Landroid/content/Context;

    .line 61
    return-void
.end method

.method private getContext()Landroid/content/Context;
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->mContext:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public getBooleanResource(I)Z
    .registers 5
    .param p1, "internalId"    # I

    .line 76
    iget-object v0, p0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->boolResourceIds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0
.end method

.method public getFormattedStringResource(ILjava/util/List;)Ljava/lang/String;
    .registers 6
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

    .line 72
    .local p2, "args":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->stringResourceIds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-interface {p2, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getStringResource(I)Ljava/lang/String;
    .registers 5
    .param p1, "internalId"    # I

    .line 68
    invoke-direct {p0}, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->stringResourceIds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public translateDrawableResourceId(I)I
    .registers 4
    .param p1, "internalId"    # I

    .line 80
    sget-object v0, Lcom/motorola/server/security/frameworkproxy/ResourcesLoaderProxy;->drawableResourceIds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
