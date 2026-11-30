.class public final Landroid/net/thread/ThreadNetworkSpecifier$Builder;
.super Ljava/lang/Object;
.source "ThreadNetworkSpecifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/thread/ThreadNetworkSpecifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

.field private blacklist mShouldCreatePartitionIfNotFound:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActiveDataset(Landroid/net/thread/ThreadNetworkSpecifier$Builder;)Landroid/net/thread/ActiveOperationalDataset;
    .registers 1

    iget-object p0, p0, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmShouldCreatePartitionIfNotFound(Landroid/net/thread/ThreadNetworkSpecifier$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->mShouldCreatePartitionIfNotFound:Z

    return p0
.end method

.method public constructor whitelist <init>()V
    .registers 1

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/thread/ThreadNetworkSpecifier;)V
    .registers 3
    .param p1, "specifier"    # Landroid/net/thread/ThreadNetworkSpecifier;

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    invoke-static {p1}, Landroid/net/thread/ThreadNetworkSpecifier;->-$$Nest$fgetmActiveDataset(Landroid/net/thread/ThreadNetworkSpecifier;)Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v0

    iput-object v0, p0, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    .line 224
    invoke-static {p1}, Landroid/net/thread/ThreadNetworkSpecifier;->-$$Nest$fgetmShouldCreatePartitionIfNotFound(Landroid/net/thread/ThreadNetworkSpecifier;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->mShouldCreatePartitionIfNotFound:Z

    .line 225
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/thread/ThreadNetworkSpecifier;
    .registers 3

    .line 256
    new-instance v0, Landroid/net/thread/ThreadNetworkSpecifier;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/thread/ThreadNetworkSpecifier;-><init>(Landroid/net/thread/ThreadNetworkSpecifier$Builder;Landroid/net/thread/ThreadNetworkSpecifier-IA;)V

    return-object v0
.end method

.method public whitelist setActiveOperationalDataset(Landroid/net/thread/ActiveOperationalDataset;)Landroid/net/thread/ThreadNetworkSpecifier$Builder;
    .registers 2
    .param p1, "activeDataset"    # Landroid/net/thread/ActiveOperationalDataset;

    .line 237
    iput-object p1, p0, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->mActiveDataset:Landroid/net/thread/ActiveOperationalDataset;

    .line 238
    return-object p0
.end method

.method public whitelist setShouldCreatePartitionIfNotFound(Z)Landroid/net/thread/ThreadNetworkSpecifier$Builder;
    .registers 2
    .param p1, "create"    # Z

    .line 249
    iput-boolean p1, p0, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->mShouldCreatePartitionIfNotFound:Z

    .line 250
    return-object p0
.end method
