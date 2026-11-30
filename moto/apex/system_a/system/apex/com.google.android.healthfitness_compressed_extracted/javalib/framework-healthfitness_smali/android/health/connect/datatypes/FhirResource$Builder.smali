.class public final Landroid/health/connect/datatypes/FhirResource$Builder;
.super Ljava/lang/Object;
.source "FhirResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/FhirResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mData:Ljava/lang/String;

.field private blacklist mId:Ljava/lang/String;

.field private blacklist mType:I


# direct methods
.method public constructor whitelist <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "data"    # Ljava/lang/String;

    .line 327
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 328
    invoke-static {p1}, Landroid/health/connect/datatypes/FhirResource;->validateFhirResourceType(I)V

    .line 329
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    iput p1, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mType:I

    .line 333
    iput-object p2, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mId:Ljava/lang/String;

    .line 334
    iput-object p3, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mData:Ljava/lang/String;

    .line 335
    return-void
.end method

.method public constructor whitelist <init>(Landroid/health/connect/datatypes/FhirResource$Builder;)V
    .registers 3
    .param p1, "other"    # Landroid/health/connect/datatypes/FhirResource$Builder;

    .line 338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 339
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    iget v0, p1, Landroid/health/connect/datatypes/FhirResource$Builder;->mType:I

    iput v0, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mType:I

    .line 341
    iget-object v0, p1, Landroid/health/connect/datatypes/FhirResource$Builder;->mId:Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mId:Ljava/lang/String;

    .line 342
    iget-object v0, p1, Landroid/health/connect/datatypes/FhirResource$Builder;->mData:Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mData:Ljava/lang/String;

    .line 343
    return-void
.end method

.method public constructor whitelist <init>(Landroid/health/connect/datatypes/FhirResource;)V
    .registers 3
    .param p1, "other"    # Landroid/health/connect/datatypes/FhirResource;

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    invoke-virtual {p1}, Landroid/health/connect/datatypes/FhirResource;->getType()I

    move-result v0

    iput v0, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mType:I

    .line 349
    invoke-virtual {p1}, Landroid/health/connect/datatypes/FhirResource;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mId:Ljava/lang/String;

    .line 350
    invoke-virtual {p1}, Landroid/health/connect/datatypes/FhirResource;->getData()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mData:Ljava/lang/String;

    .line 351
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/FhirResource;
    .registers 6

    .line 389
    new-instance v0, Landroid/health/connect/datatypes/FhirResource;

    iget v1, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mType:I

    iget-object v2, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mId:Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mData:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/FhirResource;-><init>(ILjava/lang/String;Ljava/lang/String;Landroid/health/connect/datatypes/FhirResource-IA;)V

    return-object v0
.end method

.method public whitelist setData(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirResource$Builder;
    .registers 2
    .param p1, "data"    # Ljava/lang/String;

    .line 381
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    iput-object p1, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mData:Ljava/lang/String;

    .line 383
    return-object p0
.end method

.method public whitelist setId(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirResource$Builder;
    .registers 2
    .param p1, "id"    # Ljava/lang/String;

    .line 373
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    iput-object p1, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mId:Ljava/lang/String;

    .line 375
    return-object p0
.end method

.method public whitelist setType(I)Landroid/health/connect/datatypes/FhirResource$Builder;
    .registers 2
    .param p1, "type"    # I

    .line 362
    invoke-static {p1}, Landroid/health/connect/datatypes/FhirResource;->validateFhirResourceType(I)V

    .line 363
    iput p1, p0, Landroid/health/connect/datatypes/FhirResource$Builder;->mType:I

    .line 364
    return-object p0
.end method
