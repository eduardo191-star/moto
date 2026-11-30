.class final Ljdk/internal/misc/ThreadTracker$ThreadRef;
.super Ljava/lang/Record;
.source "ThreadTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/misc/ThreadTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ThreadRef"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {}
    }
    componentAnnotations = {
        {}
    }
    componentNames = {
        "thread"
    }
    componentSignatures = {
        null
    }
    componentTypes = {
        Ljava/lang/Thread;
    }
.end annotation


# instance fields
.field private final blacklist thread:Ljava/lang/Thread;


# direct methods
.method private constructor blacklist <init>(Ljava/lang/Thread;)V
    .registers 2
    .param p1, "thread"    # Ljava/lang/Thread;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "thread"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Ljdk/internal/misc/ThreadTracker$ThreadRef;->thread:Ljava/lang/Thread;

    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/Thread;Ljdk/internal/misc/ThreadTracker-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Ljdk/internal/misc/ThreadTracker$ThreadRef;-><init>(Ljava/lang/Thread;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 50
    instance-of v0, p1, Ljdk/internal/misc/ThreadTracker$ThreadRef;

    if-eqz v0, :cond_f

    .line 49
    move-object v0, p1

    check-cast v0, Ljdk/internal/misc/ThreadTracker$ThreadRef;

    .local v0, "other":Ljdk/internal/misc/ThreadTracker$ThreadRef;
    iget-object v1, p0, Ljdk/internal/misc/ThreadTracker$ThreadRef;->thread:Ljava/lang/Thread;

    iget-object v2, v0, Ljdk/internal/misc/ThreadTracker$ThreadRef;->thread:Ljava/lang/Thread;

    if-ne v1, v2, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    .end local v0    # "other":Ljdk/internal/misc/ThreadTracker$ThreadRef;
    :cond_f
    const/4 v1, 0x0

    :goto_10
    return v1
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 45
    iget-object v0, p0, Ljdk/internal/misc/ThreadTracker$ThreadRef;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    return v0
.end method

.method public blacklist thread()Ljava/lang/Thread;
    .registers 2

    .line 42
    iget-object v0, p0, Ljdk/internal/misc/ThreadTracker$ThreadRef;->thread:Ljava/lang/Thread;

    return-object v0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 42
    invoke-custom {p0}, call_site_6("toString", (Ljdk/internal/misc/ThreadTracker$ThreadRef;)Ljava/lang/String;, Ljdk/internal/misc/ThreadTracker$ThreadRef;, "thread", instance-get@Ljdk/internal/misc/ThreadTracker$ThreadRef;->thread:Ljava/lang/Thread;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
