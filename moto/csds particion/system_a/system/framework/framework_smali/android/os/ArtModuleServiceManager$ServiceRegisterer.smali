.class public final Landroid/os/ArtModuleServiceManager$ServiceRegisterer;
.super Ljava/lang/Object;
.source "ArtModuleServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/ArtModuleServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ServiceRegisterer"
.end annotation


# instance fields
.field private final blacklist mServiceName:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "serviceName"    # Ljava/lang/String;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Landroid/os/ArtModuleServiceManager$ServiceRegisterer;->mServiceName:Ljava/lang/String;

    .line 44
    return-void
.end method


# virtual methods
.method public blacklist waitForService()Landroid/os/IBinder;
    .registers 2

    .line 56
    iget-object v0, p0, Landroid/os/ArtModuleServiceManager$ServiceRegisterer;->mServiceName:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/ServiceManager;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method
