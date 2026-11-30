.class Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;
.super Ljava/lang/Object;
.source "DataCollectionRegistry.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/datacollection/DataCollectionRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeathWatcher"
.end annotation


# instance fields
.field private final blacklist mBinder:Landroid/os/IBinder;

.field final synthetic blacklist this$0:Lcom/motorola/datacollection/DataCollectionRegistry;


# direct methods
.method constructor blacklist <init>(Lcom/motorola/datacollection/DataCollectionRegistry;Landroid/os/IBinder;)V
    .registers 3
    .param p2, "binder"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;->this$0:Lcom/motorola/datacollection/DataCollectionRegistry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p2, p0, Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;->mBinder:Landroid/os/IBinder;

    .line 74
    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 3

    .line 77
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;->this$0:Lcom/motorola/datacollection/DataCollectionRegistry;

    iget-object v1, p0, Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;->mBinder:Landroid/os/IBinder;

    invoke-static {v0, v1}, Lcom/motorola/datacollection/DataCollectionRegistry;->-$$Nest$mremove(Lcom/motorola/datacollection/DataCollectionRegistry;Landroid/os/IBinder;)V

    .line 78
    return-void
.end method
