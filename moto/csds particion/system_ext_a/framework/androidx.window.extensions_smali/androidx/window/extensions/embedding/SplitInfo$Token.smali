.class public final Landroidx/window/extensions/embedding/SplitInfo$Token;
.super Ljava/lang/Object;
.source "SplitInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Token"
.end annotation


# instance fields
.field private final mToken:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2
    .param p1, "token"    # Landroid/os/IBinder;

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitInfo$Token;->mToken:Landroid/os/IBinder;

    .line 149
    return-void
.end method

.method public static createFromBinder(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/SplitInfo$Token;
    .registers 2
    .param p0, "token"    # Landroid/os/IBinder;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 185
    new-instance v0, Landroidx/window/extensions/embedding/SplitInfo$Token;

    invoke-direct {v0, p0}, Landroidx/window/extensions/embedding/SplitInfo$Token;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 158
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 159
    :cond_4
    instance-of v0, p1, Landroidx/window/extensions/embedding/SplitInfo$Token;

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return v0

    .line 160
    :cond_a
    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/embedding/SplitInfo$Token;

    .line 161
    .local v0, "token":Landroidx/window/extensions/embedding/SplitInfo$Token;
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitInfo$Token;->mToken:Landroid/os/IBinder;

    iget-object v2, v0, Landroidx/window/extensions/embedding/SplitInfo$Token;->mToken:Landroid/os/IBinder;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method getRawToken()Landroid/os/IBinder;
    .registers 2

    .line 153
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo$Token;->mToken:Landroid/os/IBinder;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 166
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo$Token;->mToken:Landroid/os/IBinder;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Token{mToken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitInfo$Token;->mToken:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
