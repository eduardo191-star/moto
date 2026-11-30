.class Landroid/os/profiling/ProfilingService$4;
.super Ljava/lang/Object;
.source "ProfilingService.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# instance fields
.field final synthetic this$0:Landroid/os/profiling/ProfilingService;

.field final synthetic val$trackedFilenames:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/os/profiling/ProfilingService;Ljava/util/List;)V
    .registers 3

    .line 262
    iput-object p1, p0, Landroid/os/profiling/ProfilingService$4;->this$0:Landroid/os/profiling/ProfilingService;

    iput-object p2, p0, Landroid/os/profiling/ProfilingService$4;->val$trackedFilenames:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 3

    .line 266
    iget-object p0, p0, Landroid/os/profiling/ProfilingService$4;->val$trackedFilenames:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
