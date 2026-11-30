.class abstract Ljava/lang/ThreadBuilders$BaseThreadFactory;
.super Ljava/lang/Object;
.source "ThreadBuilders.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/ThreadBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "BaseThreadFactory"
.end annotation


# static fields
.field private static final blacklist COUNT:Ljava/lang/invoke/VarHandle;


# instance fields
.field private final blacklist characteristics:I

.field private volatile blacklist count:J

.field private final blacklist hasCounter:Z

.field private final blacklist name:Ljava/lang/String;

.field private final blacklist uhe:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 279
    :try_start_0
    invoke-static {}, Ljava/lang/invoke/MethodHandles;->lookup()Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v0

    .line 280
    .local v0, "l":Ljava/lang/invoke/MethodHandles$Lookup;
    const-class v1, Ljava/lang/ThreadBuilders$BaseThreadFactory;

    const-string v2, "count"

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v1

    sput-object v1, Ljava/lang/ThreadBuilders$BaseThreadFactory;->COUNT:Ljava/lang/invoke/VarHandle;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_12

    .line 283
    .end local v0    # "l":Ljava/lang/invoke/MethodHandles$Lookup;
    nop

    .line 284
    return-void

    .line 281
    :catch_12
    move-exception v0

    .line 282
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/InternalError;

    invoke-direct {v1, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method constructor blacklist <init>(Ljava/lang/String;JILjava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # J
    .param p4, "characteristics"    # I
    .param p5, "uhe"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 296
    iput-object p1, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->name:Ljava/lang/String;

    .line 297
    if-eqz p1, :cond_13

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_13

    .line 298
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->hasCounter:Z

    .line 299
    iput-wide p2, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->count:J

    goto :goto_16

    .line 301
    :cond_13
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->hasCounter:Z

    .line 303
    :goto_16
    iput p4, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->characteristics:I

    .line 304
    iput-object p5, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->uhe:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 305
    return-void
.end method


# virtual methods
.method blacklist characteristics()I
    .registers 2

    .line 308
    iget v0, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->characteristics:I

    return v0
.end method

.method blacklist nextThreadName()Ljava/lang/String;
    .registers 4

    .line 316
    iget-boolean v0, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->hasCounter:Z

    if-eqz v0, :cond_1e

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/lang/ThreadBuilders$BaseThreadFactory;->COUNT:Ljava/lang/invoke/VarHandle;

    const/4 v2, 0x1

    invoke-polymorphic {v1, p0, v2}, Ljava/lang/invoke/VarHandle;->getAndAdd([Ljava/lang/Object;)Ljava/lang/Object;, (Ljava/lang/ThreadBuilders$BaseThreadFactory;I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 319
    :cond_1e
    iget-object v0, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->name:Ljava/lang/String;

    return-object v0
.end method

.method blacklist uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    .registers 2

    .line 312
    iget-object v0, p0, Ljava/lang/ThreadBuilders$BaseThreadFactory;->uhe:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object v0
.end method
