.class public interface abstract Ljava/lang/Thread$Builder$OfVirtual;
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
    name = "OfVirtual"
.end annotation


# virtual methods
.method public abstract blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfVirtual;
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

    .line 2679
    invoke-interface {p0, p1}, Ljava/lang/Thread$Builder$OfVirtual;->inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfVirtual;

    move-result-object p1

    return-object p1
.end method

.method public abstract blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfVirtual;
.end method

.method public abstract blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfVirtual;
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

    .line 2679
    invoke-interface {p0, p1}, Ljava/lang/Thread$Builder$OfVirtual;->name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfVirtual;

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

    .line 2679
    invoke-interface {p0, p1, p2, p3}, Ljava/lang/Thread$Builder$OfVirtual;->name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfVirtual;

    move-result-object p1

    return-object p1
.end method

.method public abstract blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfVirtual;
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

    .line 2679
    invoke-interface {p0, p1}, Ljava/lang/Thread$Builder$OfVirtual;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfVirtual;

    move-result-object p1

    return-object p1
.end method
