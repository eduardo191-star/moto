.class Ljava/util/zip/ZipFile$ZipEntryIterator;
.super Ljava/lang/Object;
.source "ZipFile.java"

# interfaces
.implements Ljava/util/Enumeration;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/zip/ZipFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZipEntryIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/util/zip/ZipEntry;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Enumeration<",
        "TT;>;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final blacklist entryCount:I

.field private greylist-max-o i:I

.field final synthetic blacklist this$0:Ljava/util/zip/ZipFile;


# direct methods
.method public constructor blacklist <init>(Ljava/util/zip/ZipFile;I)V
    .registers 3
    .param p2, "entryCount"    # I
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

    .line 543
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    iput-object p1, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->this$0:Ljava/util/zip/ZipFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 540
    const/4 p1, 0x0

    iput p1, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->i:I

    .line 544
    iput p2, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->entryCount:I

    .line 545
    return-void
.end method


# virtual methods
.method public whitelist test-api asIterator()Ljava/util/Iterator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 582
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    return-object p0
.end method

.method public whitelist test-api hasMoreElements()Z
    .registers 2

    .line 549
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    invoke-virtual {p0}, Ljava/util/zip/ZipFile$ZipEntryIterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public whitelist test-api hasNext()Z
    .registers 4

    .line 556
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    iget-object v0, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->this$0:Ljava/util/zip/ZipFile;

    monitor-enter v0

    .line 557
    :try_start_3
    iget-object v1, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->this$0:Ljava/util/zip/ZipFile;

    invoke-static {v1}, Ljava/util/zip/ZipFile;->-$$Nest$mensureOpen(Ljava/util/zip/ZipFile;)V

    .line 558
    iget v1, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->i:I

    iget v2, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->entryCount:I

    if-ge v1, v2, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    monitor-exit v0

    return v1

    .line 559
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public bridge synthetic whitelist test-api next()Ljava/lang/Object;
    .registers 2

    .line 537
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    invoke-virtual {p0}, Ljava/util/zip/ZipFile$ZipEntryIterator;->next()Ljava/util/zip/ZipEntry;

    move-result-object v0

    return-object v0
.end method

.method public blacklist next()Ljava/util/zip/ZipEntry;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 570
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    iget-object v0, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->this$0:Ljava/util/zip/ZipFile;

    monitor-enter v0

    .line 571
    :try_start_3
    iget-object v1, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->this$0:Ljava/util/zip/ZipFile;

    invoke-static {v1}, Ljava/util/zip/ZipFile;->-$$Nest$mensureOpen(Ljava/util/zip/ZipFile;)V

    .line 572
    invoke-virtual {p0}, Ljava/util/zip/ZipFile$ZipEntryIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 576
    iget-object v1, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->this$0:Ljava/util/zip/ZipFile;

    iget-object v2, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->this$0:Ljava/util/zip/ZipFile;

    invoke-static {v2}, Ljava/util/zip/ZipFile;->-$$Nest$fgetres(Ljava/util/zip/ZipFile;)Ljava/util/zip/ZipFile$CleanableResource;

    move-result-object v2

    iget-object v2, v2, Ljava/util/zip/ZipFile$CleanableResource;->zsrc:Ljava/util/zip/ZipFile$Source;

    iget v3, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->i:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Ljava/util/zip/ZipFile$ZipEntryIterator;->i:I

    mul-int/lit8 v3, v3, 0x3

    invoke-static {v2, v3}, Ljava/util/zip/ZipFile$Source;->-$$Nest$mgetEntryPos(Ljava/util/zip/ZipFile$Source;I)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Ljava/util/zip/ZipFile;->-$$Nest$mgetZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/util/zip/ZipEntry;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 577
    :catchall_2b
    move-exception v1

    goto :goto_33

    .line 573
    :cond_2d
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    .end local p0    # "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    throw v1

    .line 577
    .restart local p0    # "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_2b

    throw v1
.end method

.method public bridge synthetic whitelist test-api nextElement()Ljava/lang/Object;
    .registers 2

    .line 537
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    invoke-virtual {p0}, Ljava/util/zip/ZipFile$ZipEntryIterator;->nextElement()Ljava/util/zip/ZipEntry;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-r nextElement()Ljava/util/zip/ZipEntry;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 564
    .local p0, "this":Ljava/util/zip/ZipFile$ZipEntryIterator;, "Ljava/util/zip/ZipFile$ZipEntryIterator<TT;>;"
    invoke-virtual {p0}, Ljava/util/zip/ZipFile$ZipEntryIterator;->next()Ljava/util/zip/ZipEntry;

    move-result-object v0

    return-object v0
.end method
