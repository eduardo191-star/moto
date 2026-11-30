.class Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;
.super Ljava/lang/Object;
.source "DataTypeDescriptor.java"

# interfaces
.implements Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;
.implements Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;
.implements Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;
.implements Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;
.implements Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mHealthDataCategory:I

.field private final blacklist mPermissionCategories:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mRecordClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mRecordInternalClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;"
        }
    .end annotation
.end field

.field private blacklist mRecordTypeIdentifier:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmHealthDataCategory(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)I
    .registers 1

    iget p0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mHealthDataCategory:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPermissionCategories(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mPermissionCategories:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRecordClass(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)Ljava/lang/Class;
    .registers 1

    iget-object p0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mRecordClass:Ljava/lang/Class;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRecordInternalClass(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)Ljava/lang/Class;
    .registers 1

    iget-object p0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mRecordInternalClass:Ljava/lang/Class;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRecordTypeIdentifier(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)I
    .registers 1

    iget p0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mRecordTypeIdentifier:I

    return p0
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mRecordTypeIdentifier:I

    .line 123
    iput v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mHealthDataCategory:I

    .line 126
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mPermissionCategories:Ljava/util/Set;

    .line 128
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist addPermissionCategory(ILjava/lang/String;Ljava/lang/String;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;
    .registers 6
    .param p1, "permissionCategoryId"    # I
    .param p2, "readPermission"    # Ljava/lang/String;
    .param p3, "writePermission"    # Ljava/lang/String;

    .line 169
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mPermissionCategories:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;

    invoke-direct {v1, p1, p2, p3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 171
    return-object p0
.end method

.method public blacklist build()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
    .registers 3

    .line 176
    new-instance v0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;-><init>(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor-IA;)V

    return-object v0
.end method

.method public blacklist setDataCategory(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;
    .registers 4
    .param p1, "healthDataCategory"    # I

    .line 143
    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    const-string v1, "Unknown health data category"

    invoke-static {v0, v1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->-$$Nest$smcheckArgument(ZLjava/lang/String;)V

    .line 146
    iput p1, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mHealthDataCategory:I

    .line 147
    return-object p0
.end method

.method public blacklist setRecordClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;)",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;"
        }
    .end annotation

    .line 152
    .local p1, "recordClass":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mRecordClass:Ljava/lang/Class;

    .line 153
    return-object p0
.end method

.method public blacklist setRecordInternalClass(Ljava/lang/Class;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;)",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;"
        }
    .end annotation

    .line 159
    .local p1, "recordInternalClass":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mRecordInternalClass:Ljava/lang/Class;

    .line 160
    return-object p0
.end method

.method public blacklist setRecordTypeIdentifier(I)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;
    .registers 4
    .param p1, "recordTypeIdentifier"    # I

    .line 133
    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    const-string v1, "Unknown record type identifier"

    invoke-static {v0, v1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->-$$Nest$smcheckArgument(ZLjava/lang/String;)V

    .line 136
    iput p1, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->mRecordTypeIdentifier:I

    .line 137
    return-object p0
.end method
