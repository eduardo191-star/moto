.class public interface abstract Ljava/lang/Thread$Builder;
.super Ljava/lang/Object;
.source "Thread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/Thread$Builder$OfVirtual;,
        Ljava/lang/Thread$Builder$OfPlatform;
    }
.end annotation


# virtual methods
.method public abstract blacklist factory()Ljava/util/concurrent/ThreadFactory;
.end method

.method public abstract blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder;
.end method

.method public abstract blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder;
.end method

.method public abstract blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder;
.end method

.method public abstract blacklist start(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end method

.method public abstract blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder;
.end method

.method public abstract blacklist unstarted(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end method
