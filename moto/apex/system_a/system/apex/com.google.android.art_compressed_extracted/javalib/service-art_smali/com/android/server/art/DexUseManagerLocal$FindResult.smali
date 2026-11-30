.class final Lcom/android/server/art/DexUseManagerLocal$FindResult;
.super Ljava/lang/Record;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FindResult"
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
        "type",
        "owningPackageName"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        I,
        Ljava/lang/String;
    }
.end annotation


# instance fields
.field private final owningPackageName:Ljava/lang/String;

.field private final type:I


# direct methods
.method private constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 1387
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput p1, p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;->type:I

    iput-object p2, p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(ILjava/lang/String;Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/DexUseManagerLocal$FindResult;-><init>(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1387
    invoke-custom {p0, p1}, call_site_18("equals", (Lcom/android/server/art/DexUseManagerLocal$FindResult;Ljava/lang/Object;)Z, Lcom/android/server/art/DexUseManagerLocal$FindResult;, "type;owningPackageName", instance-get@Lcom/android/server/art/DexUseManagerLocal$FindResult;->type:I, instance-get@Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1387
    invoke-custom {p0}, call_site_19("hashCode", (Lcom/android/server/art/DexUseManagerLocal$FindResult;)I, Lcom/android/server/art/DexUseManagerLocal$FindResult;, "type;owningPackageName", instance-get@Lcom/android/server/art/DexUseManagerLocal$FindResult;->type:I, instance-get@Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public owningPackageName()Ljava/lang/String;
    .registers 1

    .line 1387
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1387
    invoke-custom {p0}, call_site_20("toString", (Lcom/android/server/art/DexUseManagerLocal$FindResult;)Ljava/lang/String;, Lcom/android/server/art/DexUseManagerLocal$FindResult;, "type;owningPackageName", instance-get@Lcom/android/server/art/DexUseManagerLocal$FindResult;->type:I, instance-get@Lcom/android/server/art/DexUseManagerLocal$FindResult;->owningPackageName:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public type()I
    .registers 1

    .line 1387
    iget p0, p0, Lcom/android/server/art/DexUseManagerLocal$FindResult;->type:I

    return p0
.end method
