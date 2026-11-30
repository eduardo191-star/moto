.class Ljava/lang/ThreadBuilders$BaseThreadBuilder;
.super Ljava/lang/Object;
.source "ThreadBuilders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/ThreadBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BaseThreadBuilder"
.end annotation


# instance fields
.field private blacklist characteristics:I

.field private blacklist counter:J

.field private blacklist name:Ljava/lang/String;

.field private blacklist uhe:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/ThreadBuilders-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method blacklist characteristics()I
    .registers 2

    .line 63
    iget v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics:I

    return v0
.end method

.method blacklist counter()J
    .registers 3

    .line 59
    iget-wide v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter:J

    return-wide v0
.end method

.method blacklist name()Ljava/lang/String;
    .registers 2

    .line 55
    iget-object v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name:Ljava/lang/String;

    return-object v0
.end method

.method blacklist nextThreadName()Ljava/lang/String;
    .registers 6

    .line 71
    iget-object v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name:Ljava/lang/String;

    if-eqz v0, :cond_25

    iget-wide v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_25

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    iput-wide v3, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 74
    :cond_25
    iget-object v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name:Ljava/lang/String;

    return-object v0
.end method

.method blacklist setInheritInheritableThreadLocals(Z)V
    .registers 3
    .param p1, "inherit"    # Z

    .line 92
    if-eqz p1, :cond_9

    .line 93
    iget v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics:I

    goto :goto_f

    .line 95
    :cond_9
    iget v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics:I

    .line 97
    :goto_f
    return-void
.end method

.method blacklist setName(Ljava/lang/String;)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;

    .line 79
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iput-object p1, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name:Ljava/lang/String;

    .line 80
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter:J

    .line 81
    return-void
.end method

.method blacklist setName(Ljava/lang/String;J)V
    .registers 6
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "start"    # J

    .line 84
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_e

    .line 87
    iput-object p1, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name:Ljava/lang/String;

    .line 88
    iput-wide p2, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter:J

    .line 89
    return-void

    .line 86
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\'start\' is negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 3
    .param p1, "ueh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 100
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/Thread$UncaughtExceptionHandler;

    iput-object v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->uhe:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 101
    return-void
.end method

.method blacklist uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    .registers 2

    .line 67
    iget-object v0, p0, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->uhe:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object v0
.end method
