.class public final Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;
.super Ljava/lang/Record;
.source "Dex2OatStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dex2OatStatsReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Dex2OatResult"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {}
    }
    componentNames = {
        "status",
        "exitCode",
        "signal"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        I,
        I,
        I
    }
.end annotation


# instance fields
.field private final exitCode:I

.field private final signal:I

.field private final status:I


# direct methods
.method static bridge synthetic -$$Nest$fgetexitCode(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->exitCode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsignal(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->signal:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstatus(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->status:I

    return p0
.end method

.method public constructor <init>(III)V
    .registers 4

    .line 232
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput p1, p0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->status:I

    iput p2, p0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->exitCode:I

    iput p3, p0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->signal:I

    return-void
.end method

.method private static baseResultWithStatus(I)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;
    .registers 4

    .line 255
    new-instance v0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;-><init>(III)V

    return-object v0
.end method

.method public static cancelled()Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;
    .registers 1

    const/4 v0, 0x6

    .line 245
    invoke-static {v0}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->baseResultWithStatus(I)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v0

    return-object v0
.end method

.method public static exited(I)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;
    .registers 4

    .line 239
    new-instance v0, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;-><init>(III)V

    return-object v0
.end method

.method public static failedToStart()Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;
    .registers 1

    const/4 v0, 0x4

    .line 250
    invoke-static {v0}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->baseResultWithStatus(I)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v0

    return-object v0
.end method

.method public static notRun()Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;
    .registers 1

    const/4 v0, 0x5

    .line 234
    invoke-static {v0}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->baseResultWithStatus(I)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 232
    invoke-custom {p0, p1}, call_site_9("equals", (Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;Ljava/lang/Object;)Z, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;, "status;exitCode;signal", instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->status:I, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->exitCode:I, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->signal:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 232
    invoke-custom {p0}, call_site_10("hashCode", (Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)I, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;, "status;exitCode;signal", instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->status:I, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->exitCode:I, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->signal:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 232
    invoke-custom {p0}, call_site_11("toString", (Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)Ljava/lang/String;, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;, "status;exitCode;signal", instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->status:I, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->exitCode:I, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->signal:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
