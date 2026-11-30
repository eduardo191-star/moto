.class public final Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;
.super Ljava/lang/Record;
.source "RangingServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {},
        {}
    }
    componentNames = {
        "attributionSource",
        "handle",
        "preference",
        "callbacks"
    }
    componentSignatures = {
        null,
        null,
        null,
        null
    }
    componentTypes = {
        Landroid/content/AttributionSource;,
        Landroid/ranging/SessionHandle;,
        Landroid/ranging/RangingPreference;,
        Landroid/ranging/IRangingCallbacks;
    }
.end annotation


# instance fields
.field private final attributionSource:Landroid/content/AttributionSource;

.field private final callbacks:Landroid/ranging/IRangingCallbacks;

.field private final handle:Landroid/ranging/SessionHandle;

.field private final preference:Landroid/ranging/RangingPreference;


# direct methods
.method static bridge synthetic -$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->attributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcallbacks(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/IRangingCallbacks;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->callbacks:Landroid/ranging/IRangingCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->handle:Landroid/ranging/SessionHandle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpreference(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/RangingPreference;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->preference:Landroid/ranging/RangingPreference;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Landroid/ranging/RangingPreference;Landroid/ranging/IRangingCallbacks;)V
    .registers 5

    .line 452
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->attributionSource:Landroid/content/AttributionSource;

    iput-object p2, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->handle:Landroid/ranging/SessionHandle;

    iput-object p3, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->preference:Landroid/ranging/RangingPreference;

    iput-object p4, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->callbacks:Landroid/ranging/IRangingCallbacks;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 452
    invoke-custom {p0, p1}, call_site_0("equals", (Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;Ljava/lang/Object;)Z, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;, "attributionSource;handle;preference;callbacks", instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->attributionSource:Landroid/content/AttributionSource;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->handle:Landroid/ranging/SessionHandle;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->preference:Landroid/ranging/RangingPreference;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->callbacks:Landroid/ranging/IRangingCallbacks;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 452
    invoke-custom {p0}, call_site_1("hashCode", (Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)I, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;, "attributionSource;handle;preference;callbacks", instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->attributionSource:Landroid/content/AttributionSource;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->handle:Landroid/ranging/SessionHandle;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->preference:Landroid/ranging/RangingPreference;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->callbacks:Landroid/ranging/IRangingCallbacks;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public preference()Landroid/ranging/RangingPreference;
    .registers 1

    .line 452
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->preference:Landroid/ranging/RangingPreference;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 452
    invoke-custom {p0}, call_site_2("toString", (Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Ljava/lang/String;, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;, "attributionSource;handle;preference;callbacks", instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->attributionSource:Landroid/content/AttributionSource;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->handle:Landroid/ranging/SessionHandle;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->preference:Landroid/ranging/RangingPreference;, instance-get@Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->callbacks:Landroid/ranging/IRangingCallbacks;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
