.class public final enum Landroid/os/profiling/TracingSession$TracingState;
.super Ljava/lang/Enum;
.source "TracingSession.java"


# static fields
.field private static final synthetic $VALUES:[Landroid/os/profiling/TracingSession$TracingState;

.field public static final enum COPIED_FILE:Landroid/os/profiling/TracingSession$TracingState;

.field public static final enum DISCARDED:Landroid/os/profiling/TracingSession$TracingState;

.field public static final enum NOT_STARTED:Landroid/os/profiling/TracingSession$TracingState;

.field public static final enum PROFILING_FINISHED:Landroid/os/profiling/TracingSession$TracingState;

.field public static final enum PROFILING_STARTED:Landroid/os/profiling/TracingSession$TracingState;

.field public static final enum REDACTED:Landroid/os/profiling/TracingSession$TracingState;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Landroid/os/profiling/TracingSession$TracingState;
    .registers 6

    .line 28
    sget-object v0, Landroid/os/profiling/TracingSession$TracingState;->NOT_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    sget-object v2, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_FINISHED:Landroid/os/profiling/TracingSession$TracingState;

    sget-object v3, Landroid/os/profiling/TracingSession$TracingState;->REDACTED:Landroid/os/profiling/TracingSession$TracingState;

    sget-object v4, Landroid/os/profiling/TracingSession$TracingState;->COPIED_FILE:Landroid/os/profiling/TracingSession$TracingState;

    sget-object v5, Landroid/os/profiling/TracingSession$TracingState;->DISCARDED:Landroid/os/profiling/TracingSession$TracingState;

    filled-new-array/range {v0 .. v5}, [Landroid/os/profiling/TracingSession$TracingState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 29
    new-instance v0, Landroid/os/profiling/TracingSession$TracingState;

    const-string v1, "NOT_STARTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/os/profiling/TracingSession$TracingState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/os/profiling/TracingSession$TracingState;->NOT_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    .line 30
    new-instance v0, Landroid/os/profiling/TracingSession$TracingState;

    const-string v1, "PROFILING_STARTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Landroid/os/profiling/TracingSession$TracingState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    .line 31
    new-instance v0, Landroid/os/profiling/TracingSession$TracingState;

    const-string v1, "PROFILING_FINISHED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Landroid/os/profiling/TracingSession$TracingState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_FINISHED:Landroid/os/profiling/TracingSession$TracingState;

    .line 32
    new-instance v0, Landroid/os/profiling/TracingSession$TracingState;

    const-string v1, "REDACTED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Landroid/os/profiling/TracingSession$TracingState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/os/profiling/TracingSession$TracingState;->REDACTED:Landroid/os/profiling/TracingSession$TracingState;

    .line 33
    new-instance v0, Landroid/os/profiling/TracingSession$TracingState;

    const-string v1, "COPIED_FILE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Landroid/os/profiling/TracingSession$TracingState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/os/profiling/TracingSession$TracingState;->COPIED_FILE:Landroid/os/profiling/TracingSession$TracingState;

    .line 34
    new-instance v0, Landroid/os/profiling/TracingSession$TracingState;

    const-string v1, "DISCARDED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Landroid/os/profiling/TracingSession$TracingState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/os/profiling/TracingSession$TracingState;->DISCARDED:Landroid/os/profiling/TracingSession$TracingState;

    .line 28
    invoke-static {}, Landroid/os/profiling/TracingSession$TracingState;->$values()[Landroid/os/profiling/TracingSession$TracingState;

    move-result-object v0

    sput-object v0, Landroid/os/profiling/TracingSession$TracingState;->$VALUES:[Landroid/os/profiling/TracingSession$TracingState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 39
    iput p3, p0, Landroid/os/profiling/TracingSession$TracingState;->mValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/os/profiling/TracingSession$TracingState;
    .registers 2

    .line 28
    const-class v0, Landroid/os/profiling/TracingSession$TracingState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/os/profiling/TracingSession$TracingState;

    return-object p0
.end method

.method public static values()[Landroid/os/profiling/TracingSession$TracingState;
    .registers 1

    .line 28
    sget-object v0, Landroid/os/profiling/TracingSession$TracingState;->$VALUES:[Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v0}, [Landroid/os/profiling/TracingSession$TracingState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/os/profiling/TracingSession$TracingState;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 43
    iget p0, p0, Landroid/os/profiling/TracingSession$TracingState;->mValue:I

    return p0
.end method
