.class public final Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;
.super Ljava/lang/Record;
.source "Dex2OatStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dex2OatStatsReporter$Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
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
        "dex2OatResult",
        "sizeBytes",
        "wallTimeMs"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;,
        J,
        J
    }
.end annotation


# instance fields
.field private final dex2OatResult:Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

.field private final sizeBytes:J

.field private final wallTimeMs:J


# direct methods
.method static bridge synthetic -$$Nest$fgetdex2OatResult(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->dex2OatResult:Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsizeBytes(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->sizeBytes:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetwallTimeMs(Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->wallTimeMs:J

    return-wide v0
.end method

.method public constructor <init>(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;JJ)V
    .registers 6

    .line 229
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->dex2OatResult:Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    iput-wide p2, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->sizeBytes:J

    iput-wide p4, p0, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->wallTimeMs:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 229
    invoke-custom {p0, p1}, call_site_12("equals", (Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;Ljava/lang/Object;)Z, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;, "dex2OatResult;sizeBytes;wallTimeMs", instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->dex2OatResult:Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->sizeBytes:J, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->wallTimeMs:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 229
    invoke-custom {p0}, call_site_13("hashCode", (Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)I, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;, "dex2OatResult;sizeBytes;wallTimeMs", instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->dex2OatResult:Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->sizeBytes:J, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->wallTimeMs:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 229
    invoke-custom {p0}, call_site_14("toString", (Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;)Ljava/lang/String;, Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;, "dex2OatResult;sizeBytes;wallTimeMs", instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->dex2OatResult:Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->sizeBytes:J, instance-get@Lcom/android/server/art/Dex2OatStatsReporter$Session$Result;->wallTimeMs:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
