.class public final Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;
.super Ljava/lang/Record;
.source "DataTypeDescriptor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PermissionCategory"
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
        "permissionCategoryId",
        "readPermission",
        "writePermission"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        I,
        Ljava/lang/String;,
        Ljava/lang/String;
    }
.end annotation


# instance fields
.field private final blacklist permissionCategoryId:I

.field private final blacklist readPermission:Ljava/lang/String;

.field private final blacklist writePermission:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "permissionCategoryId"    # I
    .param p2, "readPermission"    # Ljava/lang/String;
    .param p3, "writePermission"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "permissionCategoryId",
            "readPermission",
            "writePermission"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput p1, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->permissionCategoryId:I

    iput-object p2, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->readPermission:Ljava/lang/String;

    iput-object p3, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->writePermission:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 41
    invoke-custom {p0, p1}, call_site_0("equals", (Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;Ljava/lang/Object;)Z, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;, "permissionCategoryId;readPermission;writePermission", instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->permissionCategoryId:I, instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->readPermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->writePermission:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public final whitelist test-api hashCode()I
    .registers 2

    .line 41
    invoke-custom {p0}, call_site_1("hashCode", (Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;)I, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;, "permissionCategoryId;readPermission;writePermission", instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->permissionCategoryId:I, instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->readPermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->writePermission:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result v0

    return v0
.end method

.method public blacklist permissionCategoryId()I
    .registers 2

    .line 41
    iget v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->permissionCategoryId:I

    return v0
.end method

.method public blacklist readPermission()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->readPermission:Ljava/lang/String;

    return-object v0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 41
    invoke-custom {p0}, call_site_2("toString", (Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;)Ljava/lang/String;, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;, "permissionCategoryId;readPermission;writePermission", instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->permissionCategoryId:I, instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->readPermission:Ljava/lang/String;, instance-get@Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->writePermission:Ljava/lang/String;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist writePermission()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->writePermission:Ljava/lang/String;

    return-object v0
.end method
