.class public final Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;
.super Ljava/lang/Record;
.source "PreRebootDexoptJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/PreRebootDexoptJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StagedFilesAge"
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
        "age",
        "isExpired"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        Ljava/time/Duration;,
        Z
    }
.end annotation


# instance fields
.field private final age:Ljava/time/Duration;

.field private final isExpired:Z


# direct methods
.method public constructor <init>(Ljava/time/Duration;Z)V
    .registers 3

    .line 676
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->age:Ljava/time/Duration;

    iput-boolean p2, p0, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->isExpired:Z

    return-void
.end method


# virtual methods
.method public age()Ljava/time/Duration;
    .registers 1

    .line 676
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->age:Ljava/time/Duration;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 676
    invoke-custom {p0, p1}, call_site_24("equals", (Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;Ljava/lang/Object;)Z, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;, "age;isExpired", instance-get@Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->age:Ljava/time/Duration;, instance-get@Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->isExpired:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 676
    invoke-custom {p0}, call_site_25("hashCode", (Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;)I, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;, "age;isExpired", instance-get@Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->age:Ljava/time/Duration;, instance-get@Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->isExpired:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public isExpired()Z
    .registers 1

    .line 676
    iget-boolean p0, p0, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->isExpired:Z

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 676
    invoke-custom {p0}, call_site_26("toString", (Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;)Ljava/lang/String;, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;, "age;isExpired", instance-get@Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->age:Ljava/time/Duration;, instance-get@Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;->isExpired:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
