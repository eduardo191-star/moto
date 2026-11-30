.class public final Landroidx/window/extensions/embedding/ActivityStack$Token;
.super Ljava/lang/Object;
.source "ActivityStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/ActivityStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Token"
.end annotation


# static fields
.field public static final INVALID_ACTIVITY_STACK_TOKEN:Landroidx/window/extensions/embedding/ActivityStack$Token;

.field private static final KEY_ACTIVITY_STACK_RAW_TOKEN:Ljava/lang/String; = "androidx.window.extensions.embedding.ActivityStack.Token"


# instance fields
.field private final mToken:Landroid/os/IBinder;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 170
    new-instance v0, Landroidx/window/extensions/embedding/ActivityStack$Token;

    new-instance v1, Landroid/os/Binder;

    invoke-direct {v1}, Landroid/os/Binder;-><init>()V

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/ActivityStack$Token;-><init>(Landroid/os/IBinder;)V

    sput-object v0, Landroidx/window/extensions/embedding/ActivityStack$Token;->INVALID_ACTIVITY_STACK_TOKEN:Landroidx/window/extensions/embedding/ActivityStack$Token;

    return-void
.end method

.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2
    .param p1, "token"    # Landroid/os/IBinder;

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-object p1, p0, Landroidx/window/extensions/embedding/ActivityStack$Token;->mToken:Landroid/os/IBinder;

    .line 179
    return-void
.end method

.method public static createFromBinder(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/ActivityStack$Token;
    .registers 2
    .param p0, "token"    # Landroid/os/IBinder;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 189
    new-instance v0, Landroidx/window/extensions/embedding/ActivityStack$Token;

    invoke-direct {v0, p0}, Landroidx/window/extensions/embedding/ActivityStack$Token;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static readFromBundle(Landroid/os/Bundle;)Landroidx/window/extensions/embedding/ActivityStack$Token;
    .registers 4
    .param p0, "bundle"    # Landroid/os/Bundle;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 201
    const-string v0, "androidx.window.extensions.embedding.ActivityStack.Token"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 203
    .local v0, "token":Landroid/os/IBinder;
    if-eqz v0, :cond_e

    .line 206
    new-instance v1, Landroidx/window/extensions/embedding/ActivityStack$Token;

    invoke-direct {v1, v0}, Landroidx/window/extensions/embedding/ActivityStack$Token;-><init>(Landroid/os/IBinder;)V

    return-object v1

    .line 204
    :cond_e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid bundle to create ActivityStack Token"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 229
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 230
    :cond_4
    instance-of v0, p1, Landroidx/window/extensions/embedding/ActivityStack$Token;

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return v0

    .line 231
    :cond_a
    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/embedding/ActivityStack$Token;

    .line 232
    .local v0, "token":Landroidx/window/extensions/embedding/ActivityStack$Token;
    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStack$Token;->mToken:Landroid/os/IBinder;

    iget-object v2, v0, Landroidx/window/extensions/embedding/ActivityStack$Token;->mToken:Landroid/os/IBinder;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method getRawToken()Landroid/os/IBinder;
    .registers 2

    .line 224
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStack$Token;->mToken:Landroid/os/IBinder;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 237
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStack$Token;->mToken:Landroid/os/IBinder;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 217
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 218
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "androidx.window.extensions.embedding.ActivityStack.Token"

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityStack$Token;->mToken:Landroid/os/IBinder;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 219
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Token{mToken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStack$Token;->mToken:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
