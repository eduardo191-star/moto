.class Ljava/util/zip/ZipFile$CleanableResource;
.super Ljava/lang/Object;
.source "ZipFile.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/zip/ZipFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CleanableResource"
.end annotation


# instance fields
.field final blacklist cleanable:Ljava/lang/ref/Cleaner$Cleanable;

.field final blacklist guard:Ldalvik/system/CloseGuard;

.field blacklist inflaterCache:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Ljava/util/zip/Inflater;",
            ">;"
        }
    .end annotation
.end field

.field final blacklist istreams:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation
.end field

.field blacklist zsrc:Ljava/util/zip/ZipFile$Source;


# direct methods
.method constructor blacklist <init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipCoder;Ljava/io/File;I)V
    .registers 11
    .param p1, "zf"    # Ljava/util/zip/ZipFile;
    .param p2, "zc"    # Ljava/util/zip/ZipCoder;
    .param p3, "file"    # Ljava/io/File;
    .param p4, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 788
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .end local p1    # "zf":Ljava/util/zip/ZipFile;
    .end local p2    # "zc":Ljava/util/zip/ZipCoder;
    .end local p3    # "file":Ljava/io/File;
    .end local p4    # "mode":I
    .local v1, "zf":Ljava/util/zip/ZipFile;
    .local v2, "zc":Ljava/util/zip/ZipCoder;
    .local v3, "file":Ljava/io/File;
    .local v4, "mode":I
    invoke-direct/range {v0 .. v5}, Ljava/util/zip/ZipFile$CleanableResource;-><init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipCoder;Ljava/io/File;IZ)V

    .line 789
    return-void
.end method

.method constructor blacklist <init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipCoder;Ljava/io/File;IZ)V
    .registers 8
    .param p1, "zf"    # Ljava/util/zip/ZipFile;
    .param p2, "zc"    # Ljava/util/zip/ZipCoder;
    .param p3, "file"    # Ljava/io/File;
    .param p4, "mode"    # I
    .param p5, "enableZipPathValidator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 793
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 783
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->guard:Ldalvik/system/CloseGuard;

    .line 794
    invoke-static {}, Ljdk/internal/ref/CleanerFactory;->cleaner()Ljava/lang/ref/Cleaner;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Ljava/lang/ref/Cleaner;->register(Ljava/lang/Object;Ljava/lang/Runnable;)Ljava/lang/ref/Cleaner$Cleanable;

    move-result-object v0

    iput-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->cleanable:Ljava/lang/ref/Cleaner$Cleanable;

    .line 795
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->istreams:Ljava/util/Set;

    .line 796
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->inflaterCache:Ljava/util/Deque;

    .line 797
    and-int/lit8 v0, p4, 0x4

    if-eqz v0, :cond_2b

    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    invoke-static {p3, v0, p2, p5}, Ljava/util/zip/ZipFile$Source;->get(Ljava/io/File;ZLjava/util/zip/ZipCoder;Z)Ljava/util/zip/ZipFile$Source;

    move-result-object v0

    iput-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    .line 799
    iget-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "ZipFile.close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 800
    return-void
.end method


# virtual methods
.method blacklist clean()V
    .registers 2

    .line 803
    iget-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->cleanable:Ljava/lang/ref/Cleaner$Cleanable;

    invoke-interface {v0}, Ljava/lang/ref/Cleaner$Cleanable;->clean()V

    .line 804
    return-void
.end method

.method blacklist getInflater()Ljava/util/zip/Inflater;
    .registers 4

    .line 812
    iget-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->inflaterCache:Ljava/util/Deque;

    monitor-enter v0

    .line 813
    :try_start_3
    iget-object v1, p0, Ljava/util/zip/ZipFile$CleanableResource;->inflaterCache:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/Inflater;

    move-object v2, v1

    .local v2, "inf":Ljava/util/zip/Inflater;
    if-eqz v1, :cond_12

    .line 814
    monitor-exit v0

    return-object v2

    .line 816
    .end local v2    # "inf":Ljava/util/zip/Inflater;
    :catchall_10
    move-exception v1

    goto :goto_1a

    .restart local v2    # "inf":Ljava/util/zip/Inflater;
    :cond_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_10

    .line 817
    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    return-object v0

    .line 816
    .end local v2    # "inf":Ljava/util/zip/Inflater;
    :goto_1a
    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_10

    throw v1
.end method

.method blacklist releaseInflater(Ljava/util/zip/Inflater;)V
    .registers 4
    .param p1, "inf"    # Ljava/util/zip/Inflater;

    .line 824
    iget-object v0, p0, Ljava/util/zip/ZipFile$CleanableResource;->inflaterCache:Ljava/util/Deque;

    .line 825
    .local v0, "inflaters":Ljava/util/Deque;, "Ljava/util/Deque<Ljava/util/zip/Inflater;>;"
    if-eqz v0, :cond_17

    .line 826
    monitor-enter v0

    .line 828
    :try_start_5
    iget-object v1, p0, Ljava/util/zip/ZipFile$CleanableResource;->inflaterCache:Ljava/util/Deque;

    if-ne v0, v1, :cond_13

    .line 829
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->reset()V

    .line 830
    invoke-interface {v0, p1}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 831
    monitor-exit v0

    return-void

    .line 833
    :catchall_11
    move-exception v1

    goto :goto_15

    :cond_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_11

    throw v1

    .line 836
    :cond_17
    :goto_17
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->end()V

    .line 837
    return-void
.end method

.method public whitelist test-api run()V
    .registers 10

    .line 840
    const/4 v0, 0x0

    .line 842
    .local v0, "ioe":Ljava/io/IOException;
    iget-object v1, p0, Ljava/util/zip/ZipFile$CleanableResource;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v1}, Ldalvik/system/CloseGuard;->warnIfOpen()V

    .line 845
    iget-object v1, p0, Ljava/util/zip/ZipFile$CleanableResource;->inflaterCache:Ljava/util/Deque;

    .line 846
    .local v1, "inflaters":Ljava/util/Deque;, "Ljava/util/Deque<Ljava/util/zip/Inflater;>;"
    const/4 v2, 0x0

    if-eqz v1, :cond_21

    .line 847
    monitor-enter v1

    .line 851
    :goto_c
    :try_start_c
    invoke-interface {v1}, Ljava/util/Deque;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/Inflater;

    move-object v4, v3

    .local v4, "inf":Ljava/util/zip/Inflater;
    if-eqz v3, :cond_1b

    .line 852
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    goto :goto_c

    .line 856
    .end local v4    # "inf":Ljava/util/zip/Inflater;
    :catchall_19
    move-exception v2

    goto :goto_1f

    .line 855
    .restart local v4    # "inf":Ljava/util/zip/Inflater;
    :cond_1b
    iput-object v2, p0, Ljava/util/zip/ZipFile$CleanableResource;->inflaterCache:Ljava/util/Deque;

    .line 856
    .end local v4    # "inf":Ljava/util/zip/Inflater;
    monitor-exit v1

    goto :goto_21

    :goto_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_19

    throw v2

    .line 860
    :cond_21
    :goto_21
    iget-object v3, p0, Ljava/util/zip/ZipFile$CleanableResource;->istreams:Ljava/util/Set;

    if-eqz v3, :cond_5a

    .line 861
    iget-object v3, p0, Ljava/util/zip/ZipFile$CleanableResource;->istreams:Ljava/util/Set;

    monitor-enter v3

    .line 862
    :try_start_28
    iget-object v4, p0, Ljava/util/zip/ZipFile$CleanableResource;->istreams:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_56

    .line 863
    iget-object v4, p0, Ljava/util/zip/ZipFile$CleanableResource;->istreams:Ljava/util/Set;

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/io/InputStream;

    invoke-interface {v4, v6}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/io/InputStream;

    .line 864
    .local v4, "copy":[Ljava/io/InputStream;
    iget-object v6, p0, Ljava/util/zip/ZipFile$CleanableResource;->istreams:Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Set;->clear()V

    .line 865
    array-length v6, v4

    :goto_41
    if-ge v5, v6, :cond_56

    aget-object v7, v4, v5
    :try_end_45
    .catchall {:try_start_28 .. :try_end_45} :catchall_49

    .line 867
    .local v7, "is":Ljava/io/InputStream;
    :try_start_45
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_48} :catch_4b
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    .line 871
    goto :goto_53

    .line 874
    .end local v4    # "copy":[Ljava/io/InputStream;
    .end local v7    # "is":Ljava/io/InputStream;
    :catchall_49
    move-exception v2

    goto :goto_58

    .line 868
    .restart local v4    # "copy":[Ljava/io/InputStream;
    .restart local v7    # "is":Ljava/io/InputStream;
    :catch_4b
    move-exception v8

    .line 869
    .local v8, "e":Ljava/io/IOException;
    if-nez v0, :cond_50

    move-object v0, v8

    goto :goto_53

    .line 870
    :cond_50
    :try_start_50
    invoke-virtual {v0, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 865
    .end local v7    # "is":Ljava/io/InputStream;
    .end local v8    # "e":Ljava/io/IOException;
    :goto_53
    add-int/lit8 v5, v5, 0x1

    goto :goto_41

    .line 874
    .end local v4    # "copy":[Ljava/io/InputStream;
    :cond_56
    monitor-exit v3

    goto :goto_5a

    :goto_58
    monitor-exit v3
    :try_end_59
    .catchall {:try_start_50 .. :try_end_59} :catchall_49

    throw v2

    .line 878
    :cond_5a
    :goto_5a
    iget-object v3, p0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    if-eqz v3, :cond_78

    .line 879
    iget-object v3, p0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    monitor-enter v3

    .line 881
    :try_start_61
    iget-object v4, p0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    invoke-static {v4}, Ljava/util/zip/ZipFile$Source;->release(Ljava/util/zip/ZipFile$Source;)V

    .line 882
    iput-object v2, p0, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_68} :catch_6b
    .catchall {:try_start_61 .. :try_end_68} :catchall_69

    .line 886
    goto :goto_74

    .line 887
    :catchall_69
    move-exception v2

    goto :goto_76

    .line 883
    :catch_6b
    move-exception v2

    nop

    .line 884
    .local v2, "e":Ljava/io/IOException;
    if-nez v0, :cond_71

    move-object v0, v2

    goto :goto_74

    .line 885
    :cond_71
    :try_start_71
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 887
    .end local v2    # "e":Ljava/io/IOException;
    :goto_74
    monitor-exit v3

    goto :goto_78

    :goto_76
    monitor-exit v3
    :try_end_77
    .catchall {:try_start_71 .. :try_end_77} :catchall_69

    throw v2

    .line 889
    :cond_78
    :goto_78
    if-nez v0, :cond_7b

    .line 892
    return-void

    .line 890
    :cond_7b
    new-instance v2, Ljava/io/UncheckedIOException;

    invoke-direct {v2, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v2
.end method
