.class public final Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;
.super Ljava/lang/Record;
.source "PreRebootDriver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/prereboot/PreRebootDriver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PreRebootResult"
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
        "status",
        "failureReason"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        Lcom/android/server/art/proto/PreRebootStats$Status;,
        Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    }
.end annotation


# instance fields
.field private final failureReason:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

.field private final status:Lcom/android/server/art/proto/PreRebootStats$Status;


# direct methods
.method public constructor <init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V
    .registers 3

    .line 265
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UNSPECIFIED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-direct {p0, p1, v0}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/proto/PreRebootStats$Status;Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V
    .registers 3

    .line 263
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status:Lcom/android/server/art/proto/PreRebootStats$Status;

    iput-object p2, p0, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->failureReason:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 263
    invoke-custom {p0, p1}, call_site_27("equals", (Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;Ljava/lang/Object;)Z, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;, "status;failureReason", instance-get@Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status:Lcom/android/server/art/proto/PreRebootStats$Status;, instance-get@Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->failureReason:Lcom/android/server/art/proto/PreRebootStats$FailureReason;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public failureReason()Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    .registers 1

    .line 263
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->failureReason:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-object p0
.end method

.method public final hashCode()I
    .registers 1

    .line 263
    invoke-custom {p0}, call_site_28("hashCode", (Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;)I, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;, "status;failureReason", instance-get@Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status:Lcom/android/server/art/proto/PreRebootStats$Status;, instance-get@Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->failureReason:Lcom/android/server/art/proto/PreRebootStats$FailureReason;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public status()Lcom/android/server/art/proto/PreRebootStats$Status;
    .registers 1

    .line 263
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status:Lcom/android/server/art/proto/PreRebootStats$Status;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 263
    invoke-custom {p0}, call_site_29("toString", (Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;)Ljava/lang/String;, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;, "status;failureReason", instance-get@Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status:Lcom/android/server/art/proto/PreRebootStats$Status;, instance-get@Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->failureReason:Lcom/android/server/art/proto/PreRebootStats$FailureReason;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
