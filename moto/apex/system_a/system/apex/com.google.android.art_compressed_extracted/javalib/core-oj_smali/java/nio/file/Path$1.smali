.class Ljava/nio/file/Path$1;
.super Ljava/lang/Object;
.source "Path.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/nio/file/Path;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/nio/file/Path;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist i:I

.field final synthetic blacklist this$0:Ljava/nio/file/Path;


# direct methods
.method constructor blacklist <init>(Ljava/nio/file/Path;)V
    .registers 3
    .param p1, "this$0"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 918
    iput-object p1, p0, Ljava/nio/file/Path$1;->this$0:Ljava/nio/file/Path;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 919
    const/4 v0, 0x0

    iput v0, p0, Ljava/nio/file/Path$1;->i:I

    return-void
.end method


# virtual methods
.method public whitelist test-api hasNext()Z
    .registers 3

    .line 923
    iget v0, p0, Ljava/nio/file/Path$1;->i:I

    iget-object v1, p0, Ljava/nio/file/Path$1;->this$0:Ljava/nio/file/Path;

    invoke-interface {v1}, Ljava/nio/file/Path;->getNameCount()I

    move-result v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public bridge synthetic whitelist test-api next()Ljava/lang/Object;
    .registers 2

    .line 918
    invoke-virtual {p0}, Ljava/nio/file/Path$1;->next()Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public blacklist next()Ljava/nio/file/Path;
    .registers 3

    .line 928
    iget v0, p0, Ljava/nio/file/Path$1;->i:I

    iget-object v1, p0, Ljava/nio/file/Path$1;->this$0:Ljava/nio/file/Path;

    invoke-interface {v1}, Ljava/nio/file/Path;->getNameCount()I

    move-result v1

    if-ge v0, v1, :cond_19

    .line 929
    iget-object v0, p0, Ljava/nio/file/Path$1;->this$0:Ljava/nio/file/Path;

    iget v1, p0, Ljava/nio/file/Path$1;->i:I

    invoke-interface {v0, v1}, Ljava/nio/file/Path;->getName(I)Ljava/nio/file/Path;

    move-result-object v0

    .line 930
    .local v0, "result":Ljava/nio/file/Path;
    iget v1, p0, Ljava/nio/file/Path$1;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ljava/nio/file/Path$1;->i:I

    .line 931
    return-object v0

    .line 933
    .end local v0    # "result":Ljava/nio/file/Path;
    :cond_19
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
