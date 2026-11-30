.class public final Landroid/health/connect/datatypes/FhirResource;
.super Ljava/lang/Object;
.source "FhirResource.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/FhirResource$FhirResourceType;,
        Landroid/health/connect/datatypes/FhirResource$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/datatypes/FhirResource;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist FHIR_RESOURCE_TYPE_ALLERGY_INTOLERANCE:I = 0x2

.field public static final whitelist FHIR_RESOURCE_TYPE_CONDITION:I = 0x4

.field public static final blacklist FHIR_RESOURCE_TYPE_DEVICE:I = 0xf

.field public static final whitelist FHIR_RESOURCE_TYPE_ENCOUNTER:I = 0xc

.field public static final whitelist FHIR_RESOURCE_TYPE_IMMUNIZATION:I = 0x1

.field public static final whitelist FHIR_RESOURCE_TYPE_LOCATION:I = 0xd

.field public static final whitelist FHIR_RESOURCE_TYPE_MEDICATION:I = 0x6

.field public static final whitelist FHIR_RESOURCE_TYPE_MEDICATION_REQUEST:I = 0x7

.field public static final whitelist FHIR_RESOURCE_TYPE_MEDICATION_STATEMENT:I = 0x8

.field public static final whitelist FHIR_RESOURCE_TYPE_OBSERVATION:I = 0x3

.field public static final whitelist FHIR_RESOURCE_TYPE_ORGANIZATION:I = 0xe

.field public static final whitelist FHIR_RESOURCE_TYPE_PATIENT:I = 0x9

.field public static final whitelist FHIR_RESOURCE_TYPE_PRACTITIONER:I = 0xa

.field public static final whitelist FHIR_RESOURCE_TYPE_PRACTITIONER_ROLE:I = 0xb

.field public static final whitelist FHIR_RESOURCE_TYPE_PROCEDURE:I = 0x5

.field private static final blacklist VALID_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mData:Ljava/lang/String;

.field private final blacklist mId:Ljava/lang/String;

.field private final blacklist mType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 16

    .line 193
    new-instance v0, Landroid/health/connect/datatypes/FhirResource$1;

    invoke-direct {v0}, Landroid/health/connect/datatypes/FhirResource$1;-><init>()V

    sput-object v0, Landroid/health/connect/datatypes/FhirResource;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 253
    nop

    .line 255
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 256
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 257
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 258
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 259
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 260
    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 261
    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 262
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 263
    const/16 v0, 0x9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 264
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 265
    const/16 v0, 0xb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 266
    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 267
    const/16 v0, 0xd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 268
    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 269
    const/16 v0, 0xf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array/range {v1 .. v15}, [Ljava/lang/Integer;

    move-result-object v0

    .line 254
    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/health/connect/datatypes/FhirResource;->VALID_TYPES:Ljava/util/Set;

    .line 253
    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "data"    # Ljava/lang/String;

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    invoke-static {p1}, Landroid/health/connect/datatypes/FhirResource;->validateFhirResourceType(I)V

    .line 172
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    iput p1, p0, Landroid/health/connect/datatypes/FhirResource;->mType:I

    .line 176
    iput-object p2, p0, Landroid/health/connect/datatypes/FhirResource;->mId:Ljava/lang/String;

    .line 177
    iput-object p3, p0, Landroid/health/connect/datatypes/FhirResource;->mData:Ljava/lang/String;

    .line 178
    return-void
.end method

.method synthetic constructor blacklist <init>(ILjava/lang/String;Ljava/lang/String;Landroid/health/connect/datatypes/FhirResource-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/health/connect/datatypes/FhirResource;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/datatypes/FhirResource;->mType:I

    .line 187
    iget v0, p0, Landroid/health/connect/datatypes/FhirResource;->mType:I

    invoke-static {v0}, Landroid/health/connect/datatypes/FhirResource;->validateFhirResourceType(I)V

    .line 188
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/datatypes/FhirResource;->mId:Ljava/lang/String;

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/datatypes/FhirResource;->mData:Ljava/lang/String;

    .line 190
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/datatypes/FhirResource-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/datatypes/FhirResource;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public static blacklist validateFhirResourceType(I)V
    .registers 3
    .param p0, "fhirResourceType"    # I

    .line 280
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceResource()Z

    move-result v0

    if-nez v0, :cond_13

    const/16 v0, 0xf

    if-eq p0, v0, :cond_b

    goto :goto_13

    .line 281
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported FHIR Resource type Device"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 283
    :cond_13
    :goto_13
    sget-object v0, Landroid/health/connect/datatypes/FhirResource;->VALID_TYPES:Ljava/util/Set;

    const-class v1, Landroid/health/connect/datatypes/FhirResource$FhirResourceType;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 284
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 238
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 288
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 289
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/FhirResource;

    const/4 v2, 0x0

    if-eqz v1, :cond_35

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/FhirResource;

    .line 290
    .local v1, "that":Landroid/health/connect/datatypes/FhirResource;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getType()I

    move-result v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/FhirResource;->getType()I

    move-result v4

    if-ne v3, v4, :cond_33

    .line 291
    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/FhirResource;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 292
    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getData()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/FhirResource;->getData()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    goto :goto_34

    :cond_33
    move v0, v2

    .line 290
    :goto_34
    return v0

    .line 289
    .end local v1    # "that":Landroid/health/connect/datatypes/FhirResource;
    :cond_35
    return v2
.end method

.method public whitelist getData()Ljava/lang/String;
    .registers 2

    .line 233
    iget-object v0, p0, Landroid/health/connect/datatypes/FhirResource;->mData:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getId()Ljava/lang/String;
    .registers 2

    .line 227
    iget-object v0, p0, Landroid/health/connect/datatypes/FhirResource;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getType()I
    .registers 2

    .line 218
    iget v0, p0, Landroid/health/connect/datatypes/FhirResource;->mType:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 297
    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getData()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 303
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    const-string v1, "type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 305
    const-string v1, ",id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    const-string v1, ",data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getData()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 243
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getType()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 245
    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 246
    invoke-virtual {p0}, Landroid/health/connect/datatypes/FhirResource;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 247
    return-void
.end method
