.class public final Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final PREGNANCY_LOINC_CODES:Ljava/util/Set;

.field public static final SOCIAL_HISTORY_LOINC_CODES:Ljava/util/Set;

.field public static final VITAL_SIGNS_LOINC_CODES:Ljava/util/Set;


# instance fields
.field public mDataSourceId:Ljava/lang/String;

.field public mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 1
    const-string v11, "11779-6"

    .line 2
    .line 3
    const-string v12, "11780-4"

    .line 4
    .line 5
    const-string v0, "82810-3"

    .line 6
    .line 7
    const-string v1, "11636-8"

    .line 8
    .line 9
    const-string v2, "11637-6"

    .line 10
    .line 11
    const-string v3, "11638-4"

    .line 12
    .line 13
    const-string v4, "11639-2"

    .line 14
    .line 15
    const-string v5, "11640-0"

    .line 16
    .line 17
    const-string v6, "11612-9"

    .line 18
    .line 19
    const-string v7, "11613-7"

    .line 20
    .line 21
    const-string v8, "11614-5"

    .line 22
    .line 23
    const-string v9, "33065-4"

    .line 24
    .line 25
    const-string v10, "11778-8"

    .line 26
    .line 27
    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->PREGNANCY_LOINC_CODES:Ljava/util/Set;

    .line 36
    .line 37
    const-string v0, "74013-4"

    .line 38
    .line 39
    const-string v1, "72166-2"

    .line 40
    .line 41
    invoke-static {v0, v1}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->SOCIAL_HISTORY_LOINC_CODES:Ljava/util/Set;

    .line 46
    .line 47
    const-string v11, "8480-6"

    .line 48
    .line 49
    const-string v12, "8462-4"

    .line 50
    .line 51
    const-string v1, "85353-1"

    .line 52
    .line 53
    const-string v2, "9279-1"

    .line 54
    .line 55
    const-string v3, "8867-4"

    .line 56
    .line 57
    const-string v4, "2708-6"

    .line 58
    .line 59
    const-string v5, "8310-5"

    .line 60
    .line 61
    const-string v6, "8302-2"

    .line 62
    .line 63
    const-string v7, "9843-4"

    .line 64
    .line 65
    const-string v8, "29463-7"

    .line 66
    .line 67
    const-string v9, "39156-5"

    .line 68
    .line 69
    const-string v10, "85354-9"

    .line 70
    .line 71
    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    sput-object v0, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->VITAL_SIGNS_LOINC_CODES:Ljava/util/Set;

    .line 80
    .line 81
    return-void
.end method

.method public static getCodesOfType(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;
    .registers 7

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    const-string v1, "coding"

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const/4 v1, 0x0

    .line 13
    :goto_c
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-ge v1, v2, :cond_2e

    .line 18
    .line 19
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 20
    .line 21
    .line 22
    move-result-object v2
    :try_end_16
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_16} :catch_2e

    .line 23
    :try_start_16
    const-string v3, "system"

    .line 24
    .line 25
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    const-string v4, "code"

    .line 30
    .line 31
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-eqz v3, :cond_2b

    .line 40
    .line 41
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2b
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_2b} :catch_2b

    .line 42
    .line 43
    .line 44
    :catch_2b
    :cond_2b
    add-int/lit8 v1, v1, 0x1

    .line 45
    .line 46
    goto :goto_c

    .line 47
    :catch_2e
    :cond_2e
    return-object v0
.end method
