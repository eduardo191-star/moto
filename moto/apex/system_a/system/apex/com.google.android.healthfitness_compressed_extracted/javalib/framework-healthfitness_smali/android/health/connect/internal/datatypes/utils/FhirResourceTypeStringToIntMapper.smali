.class public final Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;
.super Ljava/lang/Object;
.source "FhirResourceTypeStringToIntMapper.java"


# static fields
.field private static final blacklist FHIR_RESOURCE_TYPE_ALLERGY_INTOLERANCE_STR:Ljava/lang/String; = "ALLERGYINTOLERANCE"

.field private static final blacklist FHIR_RESOURCE_TYPE_CONDITION_STR:Ljava/lang/String; = "CONDITION"

.field private static final blacklist FHIR_RESOURCE_TYPE_DEVICE_STR:Ljava/lang/String; = "DEVICE"

.field private static final blacklist FHIR_RESOURCE_TYPE_ENCOUNTER_STR:Ljava/lang/String; = "ENCOUNTER"

.field private static final blacklist FHIR_RESOURCE_TYPE_IMMUNIZATION_STR:Ljava/lang/String; = "IMMUNIZATION"

.field private static final blacklist FHIR_RESOURCE_TYPE_LOCATION_STR:Ljava/lang/String; = "LOCATION"

.field private static final blacklist FHIR_RESOURCE_TYPE_MEDICATION_REQUEST_STR:Ljava/lang/String; = "MEDICATIONREQUEST"

.field private static final blacklist FHIR_RESOURCE_TYPE_MEDICATION_STATEMENT_STR:Ljava/lang/String; = "MEDICATIONSTATEMENT"

.field private static final blacklist FHIR_RESOURCE_TYPE_MEDICATION_STR:Ljava/lang/String; = "MEDICATION"

.field private static final blacklist FHIR_RESOURCE_TYPE_OBSERVATION_STR:Ljava/lang/String; = "OBSERVATION"

.field private static final blacklist FHIR_RESOURCE_TYPE_ORGANIZATION_STR:Ljava/lang/String; = "ORGANIZATION"

.field private static final blacklist FHIR_RESOURCE_TYPE_PATIENT_STR:Ljava/lang/String; = "PATIENT"

.field private static final blacklist FHIR_RESOURCE_TYPE_PRACTITIONER_ROLE_STR:Ljava/lang/String; = "PRACTITIONERROLE"

.field private static final blacklist FHIR_RESOURCE_TYPE_PRACTITIONER_STR:Ljava/lang/String; = "PRACTITIONER"

.field private static final blacklist FHIR_RESOURCE_TYPE_PROCEDURE_STR:Ljava/lang/String; = "PROCEDURE"

.field private static final blacklist sFhirResourceTypeStringToIntMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getFhirResourceTypeInt(Ljava/lang/String;)I
    .registers 5
    .param p0, "fhirResourceType"    # Ljava/lang/String;

    .line 57
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->populateFhirResourceTypeStringToIntMap()V

    .line 59
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 60
    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 61
    .local v0, "fhirResourceTypeInt":Ljava/lang/Integer;
    if-eqz v0, :cond_18

    .line 66
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    .line 62
    :cond_18
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported FHIR resource type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist populateFhirResourceTypeStringToIntMap()V
    .registers 3

    .line 71
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 72
    return-void

    .line 75
    :cond_9
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 77
    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 75
    const-string v2, "ALLERGYINTOLERANCE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 79
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 78
    const-string v2, "IMMUNIZATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 81
    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 80
    const-string v2, "OBSERVATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 83
    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 82
    const-string v2, "CONDITION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 85
    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 84
    const-string v2, "PROCEDURE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 87
    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 86
    const-string v2, "MEDICATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 90
    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 88
    const-string v2, "MEDICATIONREQUEST"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 93
    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 91
    const-string v2, "MEDICATIONSTATEMENT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 95
    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 94
    const-string v2, "PATIENT"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 97
    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 96
    const-string v2, "PRACTITIONER"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 100
    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 98
    const-string v2, "PRACTITIONERROLE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 102
    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 101
    const-string v2, "ENCOUNTER"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 104
    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 103
    const-string v2, "LOCATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 106
    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 105
    const-string v2, "ORGANIZATION"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceResource()Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 108
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    .line 109
    const/16 v1, 0xf

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 108
    const-string v2, "DEVICE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    :cond_cb
    return-void
.end method

.method public static blacklist reset()V
    .registers 1

    .line 119
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->sFhirResourceTypeStringToIntMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 120
    return-void
.end method
