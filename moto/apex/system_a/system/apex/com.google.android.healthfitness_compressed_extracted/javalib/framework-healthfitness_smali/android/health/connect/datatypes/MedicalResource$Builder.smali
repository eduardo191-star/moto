.class public final Landroid/health/connect/datatypes/MedicalResource$Builder;
.super Ljava/lang/Object;
.source "MedicalResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/MedicalResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDataSourceId:Ljava/lang/String;

.field private blacklist mFhirResource:Landroid/health/connect/datatypes/FhirResource;

.field private blacklist mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

.field private blacklist mType:I


# direct methods
.method public constructor whitelist <init>(ILjava/lang/String;Landroid/health/connect/datatypes/FhirVersion;Landroid/health/connect/datatypes/FhirResource;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "dataSourceId"    # Ljava/lang/String;
    .param p3, "fhirVersion"    # Landroid/health/connect/datatypes/FhirVersion;
    .param p4, "fhirResource"    # Landroid/health/connect/datatypes/FhirResource;

    .line 364
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 365
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    invoke-static {p1}, Landroid/health/connect/datatypes/MedicalResource;->validateMedicalResourceType(I)V

    .line 369
    invoke-static {p2}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/datatypes/MedicalDataSource;->validateMedicalDataSourceIds(Ljava/util/Set;)Ljava/util/Set;

    .line 371
    iput p1, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mType:I

    .line 372
    iput-object p2, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mDataSourceId:Ljava/lang/String;

    .line 373
    iput-object p3, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    .line 374
    iput-object p4, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirResource:Landroid/health/connect/datatypes/FhirResource;

    .line 375
    return-void
.end method

.method public constructor whitelist <init>(Landroid/health/connect/datatypes/MedicalResource$Builder;)V
    .registers 3
    .param p1, "other"    # Landroid/health/connect/datatypes/MedicalResource$Builder;

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    iget v0, p1, Landroid/health/connect/datatypes/MedicalResource$Builder;->mType:I

    iput v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mType:I

    .line 381
    iget-object v0, p1, Landroid/health/connect/datatypes/MedicalResource$Builder;->mDataSourceId:Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mDataSourceId:Ljava/lang/String;

    .line 382
    iget-object v0, p1, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    iput-object v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    .line 383
    iget-object v0, p1, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirResource:Landroid/health/connect/datatypes/FhirResource;

    iput-object v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirResource:Landroid/health/connect/datatypes/FhirResource;

    .line 384
    return-void
.end method

.method public constructor whitelist <init>(Landroid/health/connect/datatypes/MedicalResource;)V
    .registers 3
    .param p1, "other"    # Landroid/health/connect/datatypes/MedicalResource;

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 388
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    invoke-virtual {p1}, Landroid/health/connect/datatypes/MedicalResource;->getType()I

    move-result v0

    iput v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mType:I

    .line 390
    invoke-virtual {p1}, Landroid/health/connect/datatypes/MedicalResource;->getDataSourceId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mDataSourceId:Ljava/lang/String;

    .line 391
    invoke-virtual {p1}, Landroid/health/connect/datatypes/MedicalResource;->getFhirVersion()Landroid/health/connect/datatypes/FhirVersion;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    .line 392
    invoke-virtual {p1}, Landroid/health/connect/datatypes/MedicalResource;->getFhirResource()Landroid/health/connect/datatypes/FhirResource;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirResource:Landroid/health/connect/datatypes/FhirResource;

    .line 393
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/MedicalResource;
    .registers 7

    .line 440
    new-instance v0, Landroid/health/connect/datatypes/MedicalResource;

    iget v1, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mType:I

    iget-object v2, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mDataSourceId:Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    iget-object v4, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirResource:Landroid/health/connect/datatypes/FhirResource;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/health/connect/datatypes/MedicalResource;-><init>(ILjava/lang/String;Landroid/health/connect/datatypes/FhirVersion;Landroid/health/connect/datatypes/FhirResource;Landroid/health/connect/datatypes/MedicalResource-IA;)V

    return-object v0
.end method

.method public whitelist setDataSourceId(Ljava/lang/String;)Landroid/health/connect/datatypes/MedicalResource$Builder;
    .registers 3
    .param p1, "dataSourceId"    # Ljava/lang/String;

    .line 415
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    invoke-static {p1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Landroid/health/connect/datatypes/MedicalDataSource;->validateMedicalDataSourceIds(Ljava/util/Set;)Ljava/util/Set;

    .line 417
    iput-object p1, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mDataSourceId:Ljava/lang/String;

    .line 418
    return-object p0
.end method

.method public whitelist setFhirResource(Landroid/health/connect/datatypes/FhirResource;)Landroid/health/connect/datatypes/MedicalResource$Builder;
    .registers 2
    .param p1, "fhirResource"    # Landroid/health/connect/datatypes/FhirResource;

    .line 432
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    iput-object p1, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirResource:Landroid/health/connect/datatypes/FhirResource;

    .line 434
    return-object p0
.end method

.method public whitelist setFhirVersion(Landroid/health/connect/datatypes/FhirVersion;)Landroid/health/connect/datatypes/MedicalResource$Builder;
    .registers 2
    .param p1, "fhirVersion"    # Landroid/health/connect/datatypes/FhirVersion;

    .line 424
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    iput-object p1, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    .line 426
    return-object p0
.end method

.method public whitelist setType(I)Landroid/health/connect/datatypes/MedicalResource$Builder;
    .registers 2
    .param p1, "type"    # I

    .line 403
    invoke-static {p1}, Landroid/health/connect/datatypes/MedicalResource;->validateMedicalResourceType(I)V

    .line 404
    iput p1, p0, Landroid/health/connect/datatypes/MedicalResource$Builder;->mType:I

    .line 405
    return-object p0
.end method
