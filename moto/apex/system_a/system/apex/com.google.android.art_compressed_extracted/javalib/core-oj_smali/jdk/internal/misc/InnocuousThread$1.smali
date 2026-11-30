.class Ljdk/internal/misc/InnocuousThread$1;
.super Ljava/lang/Object;
.source "InnocuousThread.java"

# interfaces
.implements Ljava/security/PrivilegedAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljdk/internal/misc/InnocuousThread;->newThread(Ljava/lang/String;Ljava/lang/Runnable;I)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/security/PrivilegedAction<",
        "Ljava/lang/Thread;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist val$name:Ljava/lang/String;

.field final synthetic blacklist val$priority:I

.field final synthetic blacklist val$target:Ljava/lang/Runnable;


# direct methods
.method constructor blacklist <init>(Ljava/lang/String;Ljava/lang/Runnable;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Ljdk/internal/misc/InnocuousThread$1;->val$name:Ljava/lang/String;

    iput-object p2, p0, Ljdk/internal/misc/InnocuousThread$1;->val$target:Ljava/lang/Runnable;

    iput p3, p0, Ljdk/internal/misc/InnocuousThread$1;->val$priority:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic whitelist test-api run()Ljava/lang/Object;
    .registers 2

    .line 79
    invoke-virtual {p0}, Ljdk/internal/misc/InnocuousThread$1;->run()Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public blacklist run()Ljava/lang/Thread;
    .registers 7

    .line 82
    iget-object v0, p0, Ljdk/internal/misc/InnocuousThread$1;->val$name:Ljava/lang/String;

    iget-object v1, p0, Ljdk/internal/misc/InnocuousThread$1;->val$target:Ljava/lang/Runnable;

    .line 83
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    iget v5, p0, Ljdk/internal/misc/InnocuousThread$1;->val$priority:I

    .line 82
    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Ljdk/internal/misc/InnocuousThread;->-$$Nest$smcreateThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method
