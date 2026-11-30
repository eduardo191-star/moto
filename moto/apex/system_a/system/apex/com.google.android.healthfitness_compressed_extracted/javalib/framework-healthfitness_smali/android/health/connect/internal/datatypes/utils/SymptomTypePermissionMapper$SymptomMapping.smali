.class final Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;
.super Ljava/lang/Record;
.source "SymptomTypePermissionMapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SymptomMapping"
.end annotation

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
        "symptomType",
        "readPermission",
        "writePermission",
        "permissionCategory"
    }
    componentSignatures = {
        null,
        null,
        null,
        null
    }
    componentTypes = {
        I,
        Ljava/lang/String;,
        Ljava/lang/String;,
        I
    }
.end annotation


# instance fields
.field private final blacklist permissionCategory:I

.field private final blacklist readPermission:Ljava/lang/String;

.field private final blacklist symptomType:I

.field private final blacklist writePermission:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetpermissionCategory(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I
    .registers 1

    iget p0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->permissionCategory:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetreadPermission(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->readPermission:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetsymptomType(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I
    .registers 1

    iget p0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->symptomType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetwritePermission(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->writePermission:Ljava/lang/String;

    return-object p0
.end method

.method private constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 5
    .param p1, "symptomType"    # I
    .param p2, "readPermission"    # Ljava/lang/String;
    .param p3, "writePermission"    # Ljava/lang/String;
    .param p4, "permissionCategory"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "symptomType",
            "readPermission",
            "writePermission",
            "permissionCategory"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput p1, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->symptomType:I

    iput-object p2, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->readPermission:Ljava/lang/String;

    iput-object p3, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->writePermission:Ljava/lang/String;

    iput p4, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->permissionCategory:I

    return-void
.end method

.method synthetic constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 36
    invoke-custom {p0, p1}, call_site_3("equals", (Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;Ljava/lang/Object;)Z, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;, "symptomType;readPermission;writePermission;permissionCategory", instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->symptomType:I, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->readPermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->writePermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->permissionCategory:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public final whitelist test-api hashCode()I
    .registers 2

    .line 36
    invoke-custom {p0}, call_site_4("hashCode", (Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;, "symptomType;readPermission;writePermission;permissionCategory", instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->symptomType:I, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->readPermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->writePermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->permissionCategory:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public blacklist permissionCategory()I
    .registers 2

    .line 36
    iget v0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->permissionCategory:I

    return v0
.end method

.method public blacklist readPermission()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->readPermission:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist symptomType()I
    .registers 2

    .line 36
    iget v0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->symptomType:I

    return v0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 36
    invoke-custom {p0}, call_site_5("toString", (Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)Ljava/lang/String;, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;, "symptomType;readPermission;writePermission;permissionCategory", instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->symptomType:I, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->readPermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->writePermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->permissionCategory:I)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist writePermission()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->writePermission:Ljava/lang/String;

    return-object v0
.end method
