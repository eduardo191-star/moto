.class final Lcom/android/server/SystemServer$SystemServerDumper;
.super Landroid/os/Binder;
.source "SystemServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/SystemServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SystemServerDumper"
.end annotation


# instance fields
.field private final mDumpables:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mDumpables"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/util/Dumpable;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/server/SystemServer;


# direct methods
.method static bridge synthetic -$$Nest$maddDumpable(Lcom/android/server/SystemServer$SystemServerDumper;Landroid/util/Dumpable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/SystemServer$SystemServerDumper;->addDumpable(Landroid/util/Dumpable;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/SystemServer;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 745
    iput-object p1, p0, Lcom/android/server/SystemServer$SystemServerDumper;->this$0:Lcom/android/server/SystemServer;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 747
    new-instance p1, Landroid/util/ArrayMap;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object p1, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/SystemServer;Lcom/android/server/SystemServer$SystemServerDumper-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/SystemServer$SystemServerDumper;-><init>(Lcom/android/server/SystemServer;)V

    return-void
.end method

.method private addDumpable(Landroid/util/Dumpable;)V
    .registers 5
    .param p1, "dumpable"    # Landroid/util/Dumpable;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 798
    iget-object v0, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 799
    :try_start_3
    iget-object v1, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    invoke-interface {p1}, Landroid/util/Dumpable;->getDumpableName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    monitor-exit v0

    .line 801
    return-void

    .line 800
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 12
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 752
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_9

    array-length v2, p3

    if-lez v2, :cond_9

    move v2, v1

    goto :goto_a

    :cond_9
    move v2, v0

    .line 754
    .local v2, "hasArgs":Z
    :goto_a
    iget-object v3, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    monitor-enter v3

    .line 755
    if-eqz v2, :cond_36

    :try_start_f
    const-string v4, "--list"

    aget-object v5, p3, v0

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 756
    iget-object v0, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 757
    .local v0, "dumpablesSize":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_20
    if-ge v1, v0, :cond_33

    .line 758
    iget-object v4, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    invoke-virtual {v4, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 757
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 794
    .end local v0    # "dumpablesSize":I
    .end local v1    # "i":I
    :catchall_30
    move-exception v0

    goto/16 :goto_c8

    .line 757
    .restart local v0    # "dumpablesSize":I
    .restart local v1    # "i":I
    :cond_33
    nop

    .line 760
    .end local v1    # "i":I
    monitor-exit v3

    return-void

    .line 763
    .end local v0    # "dumpablesSize":I
    :cond_36
    if-eqz v2, :cond_84

    const-string v4, "--name"

    aget-object v0, p3, v0

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 764
    array-length v0, p3

    const/4 v4, 0x2

    if-ge v0, v4, :cond_4d

    .line 765
    const-string v0, "Must pass at least one argument to --name"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 766
    monitor-exit v3

    return-void

    .line 768
    :cond_4d
    aget-object v0, p3, v1

    .line 769
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Dumpable;

    .line 770
    .local v1, "dumpable":Landroid/util/Dumpable;
    if-nez v1, :cond_64

    .line 771
    const-string v4, "No dumpable named %s\n"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p2, v4, v5}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 772
    monitor-exit v3

    return-void

    .line 775
    :cond_64
    new-instance v5, Landroid/util/IndentingPrintWriter;

    const-string v6, "  "

    invoke-direct {v5, p2, v6}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_f .. :try_end_6b} :catchall_30

    .line 777
    .local v5, "ipw":Landroid/util/IndentingPrintWriter;
    :try_start_6b
    array-length v6, p3

    invoke-static {p3, v4, v6}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 778
    .local v4, "actualArgs":[Ljava/lang/String;
    invoke-interface {v1, v5, v4}, Landroid/util/Dumpable;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_75
    .catchall {:try_start_6b .. :try_end_75} :catchall_7a

    .line 779
    .end local v4    # "actualArgs":[Ljava/lang/String;
    :try_start_75
    invoke-virtual {v5}, Landroid/util/IndentingPrintWriter;->close()V

    .line 780
    .end local v5    # "ipw":Landroid/util/IndentingPrintWriter;
    monitor-exit v3
    :try_end_79
    .catchall {:try_start_75 .. :try_end_79} :catchall_30

    return-void

    .line 775
    .restart local v5    # "ipw":Landroid/util/IndentingPrintWriter;
    :catchall_7a
    move-exception v4

    :try_start_7b
    invoke-virtual {v5}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7f

    goto :goto_83

    :catchall_7f
    move-exception v6

    :try_start_80
    invoke-virtual {v4, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "hasArgs":Z
    .end local p0    # "this":Lcom/android/server/SystemServer$SystemServerDumper;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :goto_83
    throw v4

    .line 783
    .end local v0    # "name":Ljava/lang/String;
    .end local v1    # "dumpable":Landroid/util/Dumpable;
    .end local v5    # "ipw":Landroid/util/IndentingPrintWriter;
    .restart local v2    # "hasArgs":Z
    .restart local p0    # "this":Lcom/android/server/SystemServer$SystemServerDumper;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :cond_84
    iget-object v0, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 784
    .local v0, "dumpablesSize":I
    new-instance v1, Landroid/util/IndentingPrintWriter;

    const-string v4, "  "

    invoke-direct {v1, p2, v4}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V
    :try_end_91
    .catchall {:try_start_80 .. :try_end_91} :catchall_30

    .line 785
    .local v1, "ipw":Landroid/util/IndentingPrintWriter;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_92
    if-ge v4, v0, :cond_c2

    .line 786
    :try_start_94
    iget-object v5, p0, Lcom/android/server/SystemServer$SystemServerDumper;->mDumpables:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Dumpable;

    .line 787
    .local v5, "dumpable":Landroid/util/Dumpable;
    const-string v6, "%s:\n"

    invoke-interface {v5}, Landroid/util/Dumpable;->getDumpableName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 788
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 789
    invoke-interface {v5, v1, p3}, Landroid/util/Dumpable;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 790
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 791
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->println()V
    :try_end_b5
    .catchall {:try_start_94 .. :try_end_b5} :catchall_b8

    .line 785
    .end local v5    # "dumpable":Landroid/util/Dumpable;
    add-int/lit8 v4, v4, 0x1

    goto :goto_92

    .line 784
    .end local v4    # "i":I
    :catchall_b8
    move-exception v4

    :try_start_b9
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_bc
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_bd

    goto :goto_c1

    :catchall_bd
    move-exception v5

    :try_start_be
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "hasArgs":Z
    .end local p0    # "this":Lcom/android/server/SystemServer$SystemServerDumper;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p2    # "pw":Ljava/io/PrintWriter;
    .end local p3    # "args":[Ljava/lang/String;
    :goto_c1
    throw v4

    .line 785
    .restart local v2    # "hasArgs":Z
    .restart local v4    # "i":I
    .restart local p0    # "this":Lcom/android/server/SystemServer$SystemServerDumper;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    .restart local p2    # "pw":Ljava/io/PrintWriter;
    .restart local p3    # "args":[Ljava/lang/String;
    :cond_c2
    nop

    .line 793
    .end local v4    # "i":I
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->close()V

    .line 794
    .end local v0    # "dumpablesSize":I
    .end local v1    # "ipw":Landroid/util/IndentingPrintWriter;
    monitor-exit v3

    .line 795
    return-void

    .line 794
    :goto_c8
    monitor-exit v3
    :try_end_c9
    .catchall {:try_start_be .. :try_end_c9} :catchall_30

    throw v0
.end method
