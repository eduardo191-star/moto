.class Ljdk/internal/misc/InnocuousThread$3;
.super Ljava/lang/Object;
.source "InnocuousThread.java"

# interfaces
.implements Ljava/security/PrivilegedAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljdk/internal/misc/InnocuousThread;->newSystemThread(Ljava/lang/String;Ljava/lang/Runnable;JI)Ljava/lang/Thread;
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

    .line 131
    iput-object p1, p0, Ljdk/internal/misc/InnocuousThread$3;->val$name:Ljava/lang/String;

    iput-object p2, p0, Ljdk/internal/misc/InnocuousThread$3;->val$target:Ljava/lang/Runnable;

    iput p3, p0, Ljdk/internal/misc/InnocuousThread$3;->val$priority:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic whitelist test-api run()Ljava/lang/Object;
    .registers 2

    .line 131
    invoke-virtual {p0}, Ljdk/internal/misc/InnocuousThread$3;->run()Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public blacklist run()Ljava/lang/Thread;
    .registers 7

    .line 134
    iget-object v0, p0, Ljdk/internal/misc/InnocuousThread$3;->val$name:Ljava/lang/String;

    iget-object v1, p0, Ljdk/internal/misc/InnocuousThread$3;->val$target:Ljava/lang/Runnable;

    const/4 v4, 0x0

    iget v5, p0, Ljdk/internal/misc/InnocuousThread$3;->val$priority:I

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Ljdk/internal/misc/InnocuousThread;->-$$Nest$smcreateThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method
