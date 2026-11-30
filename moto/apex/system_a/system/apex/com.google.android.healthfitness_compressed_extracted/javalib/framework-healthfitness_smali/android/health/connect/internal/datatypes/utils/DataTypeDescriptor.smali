.class public Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
.super Ljava/lang/Object;
.source "DataTypeDescriptor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;,
        Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategoryBuilderStep;,
        Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordInternalClassBuilderStep;,
        Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordClassBuilderStep;,
        Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$DataCategoryBuilderStep;,
        Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;,
        Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;
    }
.end annotation


# instance fields
.field private final blacklist mDataCategory:I

.field private final blacklist mPermissionCategories:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecordClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecordInternalClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final blacklist mRecordTypeIdentifier:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smcheckArgument(ZLjava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)V
    .registers 6
    .param p1, "builder"    # Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmRecordTypeIdentifier(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_d

    move v0, v2

    goto :goto_e

    :cond_d
    move v0, v1

    :goto_e
    const-string v3, "Unknown record type"

    invoke-static {v0, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->checkArgument(ZLjava/lang/String;)V

    .line 48
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmPermissionCategories(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)Ljava/util/Set;

    move-result-object v0

    .line 49
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v2

    .line 48
    const-string v3, "Permission categories cannot be empty"

    invoke-static {v0, v3}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->checkArgument(ZLjava/lang/String;)V

    .line 50
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmHealthDataCategory(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)I

    move-result v0

    if-eqz v0, :cond_28

    move v1, v2

    :cond_28
    const-string v0, "Unknown health data category"

    invoke-static {v1, v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->checkArgument(ZLjava/lang/String;)V

    .line 53
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmRecordTypeIdentifier(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mRecordTypeIdentifier:I

    .line 54
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmPermissionCategories(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mPermissionCategories:Ljava/util/Set;

    .line 55
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmHealthDataCategory(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mDataCategory:I

    .line 56
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmRecordInternalClass(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mRecordInternalClass:Ljava/lang/Class;

    .line 57
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;->-$$Nest$fgetmRecordClass(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mRecordClass:Ljava/lang/Class;

    .line 58
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;-><init>(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;)V

    return-void
.end method

.method static blacklist builder()Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$RecordTypeIdentifierBuilderStep;
    .registers 2

    .line 111
    new-instance v0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$Builder;-><init>(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor-IA;)V

    return-object v0
.end method

.method private static blacklist checkArgument(ZLjava/lang/String;)V
    .registers 3
    .param p0, "expression"    # Z
    .param p1, "errorMsg"    # Ljava/lang/String;

    .line 181
    if-eqz p0, :cond_3

    .line 184
    return-void

    .line 182
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist getDataCategory()I
    .registers 2

    .line 71
    iget v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mDataCategory:I

    return v0
.end method

.method public blacklist getPermissionCategories()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mPermissionCategories:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getRecordClass()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mRecordClass:Ljava/lang/Class;

    return-object v0
.end method

.method public blacklist getRecordInternalClass()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mRecordInternalClass:Ljava/lang/Class;

    return-object v0
.end method

.method public blacklist getRecordTypeIdentifier()I
    .registers 2

    .line 62
    iget v0, p0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->mRecordTypeIdentifier:I

    return v0
.end method
