.class public interface abstract Ljava/lang/Thread$Builder$OfPlatform;
.super Ljava/lang/Object;
.source "Thread.java"

# interfaces
.implements Ljava/lang/Thread$Builder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/Thread$Builder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OfPlatform"
.end annotation


# virtual methods
.method public blacklist daemon()Ljava/lang/Thread$Builder$OfPlatform;
    .registers 2

    .line 2642
    const/4 v0, 0x1

    invoke-interface {p0, v0}, Ljava/lang/Thread$Builder$OfPlatform;->daemon(Z)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object v0

    return-object v0
.end method

.method public abstract blacklist daemon(Z)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public abstract blacklist group(Ljava/lang/ThreadGroup;)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public abstract blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public bridge synthetic blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 2615
    invoke-interface {p0, p1}, Ljava/lang/Thread$Builder$OfPlatform;->inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method

.method public abstract blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public abstract blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public bridge synthetic blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 2615
    invoke-interface {p0, p1}, Ljava/lang/Thread$Builder$OfPlatform;->name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 2615
    invoke-interface {p0, p1, p2, p3}, Ljava/lang/Thread$Builder$OfPlatform;->name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method

.method public abstract blacklist priority(I)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public abstract blacklist stackSize(J)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public abstract blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfPlatform;
.end method

.method public bridge synthetic blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 2615
    invoke-interface {p0, p1}, Ljava/lang/Thread$Builder$OfPlatform;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method
