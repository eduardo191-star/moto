.class public Landroidx/window/extensions/embedding/ActivityStack;
.super Ljava/lang/Object;
.source "ActivityStack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/ActivityStack$Token;
    }
.end annotation


# instance fields
.field private final mActivities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final mIsEmpty:Z

.field private final mTag:Ljava/lang/String;

.field private final mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;


# direct methods
.method constructor <init>(Ljava/util/List;ZLandroidx/window/extensions/embedding/ActivityStack$Token;Ljava/lang/String;)V
    .registers 6
    .param p2, "isEmpty"    # Z
    .param p3, "token"    # Landroidx/window/extensions/embedding/ActivityStack$Token;
    .param p4, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;Z",
            "Landroidx/window/extensions/embedding/ActivityStack$Token;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 62
    .local p1, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/ActivityStack;->mActivities:Ljava/util/List;

    .line 67
    iput-boolean p2, p0, Landroidx/window/extensions/embedding/ActivityStack;->mIsEmpty:Z

    .line 68
    iput-object p3, p0, Landroidx/window/extensions/embedding/ActivityStack;->mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;

    .line 69
    iput-object p4, p0, Landroidx/window/extensions/embedding/ActivityStack;->mTag:Ljava/lang/String;

    .line 70
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 132
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 133
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/ActivityStack;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 134
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/ActivityStack;

    .line 135
    .local v1, "that":Landroidx/window/extensions/embedding/ActivityStack;
    iget-object v3, p0, Landroidx/window/extensions/embedding/ActivityStack;->mActivities:Ljava/util/List;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ActivityStack;->mActivities:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/ActivityStack;->mIsEmpty:Z

    iget-boolean v4, v1, Landroidx/window/extensions/embedding/ActivityStack;->mIsEmpty:Z

    if-ne v3, v4, :cond_32

    iget-object v3, p0, Landroidx/window/extensions/embedding/ActivityStack;->mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ActivityStack;->mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;

    .line 137
    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/ActivityStack$Token;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-object v3, p0, Landroidx/window/extensions/embedding/ActivityStack;->mTag:Ljava/lang/String;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ActivityStack;->mTag:Ljava/lang/String;

    .line 138
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    goto :goto_33

    :cond_32
    move v0, v2

    .line 135
    :goto_33
    return v0
.end method

.method public getActivities()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStack;->mActivities:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getActivityStackToken()Landroidx/window/extensions/embedding/ActivityStack$Token;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 105
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStack;->mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 127
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStack;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method public getToken()Landroid/os/IBinder;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x5
        level = 0x5
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 118
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStack;->mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/ActivityStack$Token;->getRawToken()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 143
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/ActivityStack;->mIsEmpty:Z

    .line 144
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityStack;->mActivities:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 145
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityStack;->mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/ActivityStack$Token;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 146
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityStack;->mTag:Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    .line 148
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public isEmpty()Z
    .registers 2

    .line 96
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/ActivityStack;->mIsEmpty:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ActivityStack{mActivities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStack;->mActivities:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsEmpty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/ActivityStack;->mIsEmpty:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mToken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStack;->mToken:Landroidx/window/extensions/embedding/ActivityStack$Token;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStack;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
