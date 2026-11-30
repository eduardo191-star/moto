.class final Ljava/lang/Thread$AllThreadsRecord;
.super Ljava/lang/Record;
.source "Thread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllThreadsRecord"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {}
    }
    componentAnnotations = {
        {},
        {}
    }
    componentNames = {
        "threads",
        "count"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        [Ljava/lang/Thread;,
        I
    }
.end annotation


# instance fields
.field private final blacklist count:I

.field private final blacklist threads:[Ljava/lang/Thread;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetcount(Ljava/lang/Thread$AllThreadsRecord;)I
    .registers 1

    .line 0
    iget p0, p0, Ljava/lang/Thread$AllThreadsRecord;->count:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetthreads(Ljava/lang/Thread$AllThreadsRecord;)[Ljava/lang/Thread;
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/lang/Thread$AllThreadsRecord;->threads:[Ljava/lang/Thread;

    return-object p0
.end method

.method private constructor blacklist <init>([Ljava/lang/Thread;I)V
    .registers 3
    .param p1, "threads"    # [Ljava/lang/Thread;
    .param p2, "count"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "threads",
            "count"
        }
    .end annotation

    .line 3017
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Ljava/lang/Thread$AllThreadsRecord;->threads:[Ljava/lang/Thread;

    iput p2, p0, Ljava/lang/Thread$AllThreadsRecord;->count:I

    return-void
.end method

.method synthetic constructor blacklist <init>([Ljava/lang/Thread;ILjava/lang/Thread-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Ljava/lang/Thread$AllThreadsRecord;-><init>([Ljava/lang/Thread;I)V

    return-void
.end method


# virtual methods
.method public blacklist count()I
    .registers 2

    .line 3016
    iget v0, p0, Ljava/lang/Thread$AllThreadsRecord;->count:I

    return v0
.end method

.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 3016
    invoke-custom {p0, p1}, call_site_0("equals", (Ljava/lang/Thread$AllThreadsRecord;Ljava/lang/Object;)Z, Ljava/lang/Thread$AllThreadsRecord;, "threads;count", instance-get@Ljava/lang/Thread$AllThreadsRecord;->threads:[Ljava/lang/Thread;, instance-get@Ljava/lang/Thread$AllThreadsRecord;->count:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public final whitelist test-api hashCode()I
    .registers 2

    .line 3016
    invoke-custom {p0}, call_site_1("hashCode", (Ljava/lang/Thread$AllThreadsRecord;)I, Ljava/lang/Thread$AllThreadsRecord;, "threads;count", instance-get@Ljava/lang/Thread$AllThreadsRecord;->threads:[Ljava/lang/Thread;, instance-get@Ljava/lang/Thread$AllThreadsRecord;->count:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public blacklist threads()[Ljava/lang/Thread;
    .registers 2

    .line 3016
    iget-object v0, p0, Ljava/lang/Thread$AllThreadsRecord;->threads:[Ljava/lang/Thread;

    return-object v0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 3016
    invoke-custom {p0}, call_site_2("toString", (Ljava/lang/Thread$AllThreadsRecord;)Ljava/lang/String;, Ljava/lang/Thread$AllThreadsRecord;, "threads;count", instance-get@Ljava/lang/Thread$AllThreadsRecord;->threads:[Ljava/lang/Thread;, instance-get@Ljava/lang/Thread$AllThreadsRecord;->count:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
