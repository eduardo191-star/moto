.class public final Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;
.super Ljava/lang/Object;
.source "SymptomTypePermissionMapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;
    }
.end annotation


# static fields
.field private static final blacklist SYMPTOM_CATEGORIES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist SYMPTOM_MAPPINGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TYPE_TO_CATEGORY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TYPE_TO_READ_PERMISSION:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TYPE_TO_WRITE_PERMISSION:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 7

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_READ_PERMISSION:Ljava/util/Map;

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_WRITE_PERMISSION:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_CATEGORY:Ljava/util/Map;

    .line 46
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_CATEGORIES:Ljava/util/Set;

    .line 49
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x2d

    const/4 v6, 0x0

    const/4 v2, 0x1

    const-string v3, "android.permission.health.READ_SYMPTOM_ABDOMINAL_PAIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_ABDOMINAL_PAIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 55
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x2e

    const/4 v2, 0x2

    const-string v3, "android.permission.health.READ_SYMPTOM_ACNE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_ACNE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 61
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x2f

    const/4 v2, 0x3

    const-string v3, "android.permission.health.READ_SYMPTOM_BACK_PAIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_BACK_PAIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 67
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x30

    const/4 v2, 0x4

    const-string v3, "android.permission.health.READ_SYMPTOM_BLOATING"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_BLOATING"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 73
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x31

    const/4 v2, 0x5

    const-string v3, "android.permission.health.READ_SYMPTOM_BRAIN_FOG"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_BRAIN_FOG"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 79
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x32

    const/4 v2, 0x6

    const-string v3, "android.permission.health.READ_SYMPTOM_BREAST_TENDERNESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_BREAST_TENDERNESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 85
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x33

    const/4 v2, 0x7

    const-string v3, "android.permission.health.READ_SYMPTOM_BRITTLE_NAILS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_BRITTLE_NAILS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 91
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x34

    const/16 v2, 0x8

    const-string v3, "android.permission.health.READ_SYMPTOM_BURNING_MOUTH"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_BURNING_MOUTH"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 97
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x35

    const/16 v2, 0x9

    const-string v3, "android.permission.health.READ_SYMPTOM_CHEST_PAIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_CHEST_PAIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 103
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x36

    const/16 v2, 0xa

    const-string v3, "android.permission.health.READ_SYMPTOM_CHEST_TIGHTNESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_CHEST_TIGHTNESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 109
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x37

    const/16 v2, 0xb

    const-string v3, "android.permission.health.READ_SYMPTOM_CHILLS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_CHILLS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 115
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x38

    const/16 v2, 0xc

    const-string v3, "android.permission.health.READ_SYMPTOM_CONSTIPATION"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_CONSTIPATION"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 121
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x39

    const/16 v2, 0xd

    const-string v3, "android.permission.health.READ_SYMPTOM_COUGH"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_COUGH"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 127
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x3a

    const/16 v2, 0xe

    const-string v3, "android.permission.health.READ_SYMPTOM_CRAMPS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_CRAMPS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 133
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x3b

    const/16 v2, 0xf

    const-string v3, "android.permission.health.READ_SYMPTOM_CRAVINGS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_CRAVINGS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 139
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x3c

    const/16 v2, 0x10

    const-string v3, "android.permission.health.READ_SYMPTOM_DEHYDRATION"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_DEHYDRATION"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 145
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x3d

    const/16 v2, 0x11

    const-string v3, "android.permission.health.READ_SYMPTOM_DIARRHEA"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_DIARRHEA"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 151
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x3e

    const/16 v2, 0x12

    const-string v3, "android.permission.health.READ_SYMPTOM_DIFFICULTY_SWALLOWING"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_DIFFICULTY_SWALLOWING"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 157
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x3f

    const/16 v2, 0x13

    const-string v3, "android.permission.health.READ_SYMPTOM_DIZZINESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_DIZZINESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 163
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x40

    const/16 v2, 0x14

    const-string v3, "android.permission.health.READ_SYMPTOM_DRY_SKIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_DRY_SKIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 169
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x41

    const/16 v2, 0x15

    const-string v3, "android.permission.health.READ_SYMPTOM_EARACHES"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_EARACHES"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 175
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x42

    const/16 v2, 0x16

    const-string v3, "android.permission.health.READ_SYMPTOM_FATIGUE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_FATIGUE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 181
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x43

    const/16 v2, 0x17

    const-string v3, "android.permission.health.READ_SYMPTOM_FEVER"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_FEVER"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 187
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x44

    const/16 v2, 0x18

    const-string v3, "android.permission.health.READ_SYMPTOM_GENERALIZED_BODY_ACHE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_GENERALIZED_BODY_ACHE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 193
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x45

    const/16 v2, 0x19

    const-string v3, "android.permission.health.READ_SYMPTOM_HAIR_LOSS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_HAIR_LOSS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 199
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x46

    const/16 v2, 0x1a

    const-string v3, "android.permission.health.READ_SYMPTOM_HEADACHE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_HEADACHE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 205
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x47

    const/16 v2, 0x1b

    const-string v3, "android.permission.health.READ_SYMPTOM_HEARTBURN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_HEARTBURN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 211
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x48

    const/16 v2, 0x1c

    const-string v3, "android.permission.health.READ_SYMPTOM_HEART_PALPITATIONS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_HEART_PALPITATIONS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 217
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x49

    const/16 v2, 0x1d

    const-string v3, "android.permission.health.READ_SYMPTOM_HOT_FLASHES"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_HOT_FLASHES"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 223
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x4a

    const/16 v2, 0x1e

    const-string v3, "android.permission.health.READ_SYMPTOM_INSOMNIA"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_INSOMNIA"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 229
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x4b

    const/16 v2, 0x1f

    const-string v3, "android.permission.health.READ_SYMPTOM_JOINT_PAIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_JOINT_PAIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 235
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x4c

    const/16 v2, 0x20

    const-string v3, "android.permission.health.READ_SYMPTOM_JOINT_STIFFNESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_JOINT_STIFFNESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 241
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x4d

    const/16 v2, 0x21

    const-string v3, "android.permission.health.READ_SYMPTOM_LOSS_OF_APPETITE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_LOSS_OF_APPETITE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 247
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x4e

    const/16 v2, 0x22

    const-string v3, "android.permission.health.READ_SYMPTOM_LOSS_OF_CONSCIOUSNESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_LOSS_OF_CONSCIOUSNESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 253
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x4f

    const/16 v2, 0x23

    const-string v3, "android.permission.health.READ_SYMPTOM_LOWER_BACK_PAIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_LOWER_BACK_PAIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 259
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x50

    const/16 v2, 0x24

    const-string v3, "android.permission.health.READ_SYMPTOM_MEMORY_LAPSE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_MEMORY_LAPSE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 265
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x51

    const/16 v2, 0x25

    const-string v3, "android.permission.health.READ_SYMPTOM_MOOD_CHANGE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_MOOD_CHANGE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 271
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x52

    const/16 v2, 0x26

    const-string v3, "android.permission.health.READ_SYMPTOM_MUSCLE_PAIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_MUSCLE_PAIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 277
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x53

    const/16 v2, 0x27

    const-string v3, "android.permission.health.READ_SYMPTOM_NAUSEA"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_NAUSEA"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 283
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x54

    const/16 v2, 0x28

    const-string v3, "android.permission.health.READ_SYMPTOM_NIGHT_SWEATS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_NIGHT_SWEATS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 289
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x55

    const/16 v2, 0x29

    const-string v3, "android.permission.health.READ_SYMPTOM_PELVIC_PAIN"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_PELVIC_PAIN"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 295
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x56

    const/16 v2, 0x2a

    const-string v3, "android.permission.health.READ_SYMPTOM_RAPID_POUNDING_OR_FLUTTERING_HEARTBEAT"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_RAPID_POUNDING_OR_FLUTTERING_HEARTBEAT"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 301
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x57

    const/16 v2, 0x2b

    const-string v3, "android.permission.health.READ_SYMPTOM_REDUCED_CAPACITY_FOR_EXERCISE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_REDUCED_CAPACITY_FOR_EXERCISE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 307
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x58

    const/16 v2, 0x2c

    const-string v3, "android.permission.health.READ_SYMPTOM_RUNNY_NOSE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_RUNNY_NOSE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 313
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x59

    const/16 v2, 0x2d

    const-string v3, "android.permission.health.READ_SYMPTOM_SHORTNESS_OF_BREATH"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_SHORTNESS_OF_BREATH"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 319
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x5a

    const/16 v2, 0x2e

    const-string v3, "android.permission.health.READ_SYMPTOM_SKIPPED_HEARTBEAT"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_SKIPPED_HEARTBEAT"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 325
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x5b

    const/16 v2, 0x30

    const-string v3, "android.permission.health.READ_SYMPTOM_SLEEP_CHANGES"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_SLEEP_CHANGES"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 331
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x5c

    const/16 v2, 0x2f

    const-string v3, "android.permission.health.READ_SYMPTOM_SLEEPINESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_SLEEPINESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 337
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x5d

    const/16 v2, 0x31

    const-string v3, "android.permission.health.READ_SYMPTOM_SNEEZING"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_SNEEZING"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 343
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x5e

    const/16 v2, 0x32

    const-string v3, "android.permission.health.READ_SYMPTOM_SNORE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_SNORE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 349
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x5f

    const/16 v2, 0x33

    const-string v3, "android.permission.health.READ_SYMPTOM_SORE_THROAT"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_SORE_THROAT"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 355
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x60

    const/16 v2, 0x34

    const-string v3, "android.permission.health.READ_SYMPTOM_STOMACH_ACHE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_STOMACH_ACHE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 361
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x61

    const/16 v2, 0x35

    const-string v3, "android.permission.health.READ_SYMPTOM_STUFFY_NOSE"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_STUFFY_NOSE"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 367
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x62

    const/16 v2, 0x36

    const-string v3, "android.permission.health.READ_SYMPTOM_UNEXPLAINED_WEIGHT_CHANGES"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_UNEXPLAINED_WEIGHT_CHANGES"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 373
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x63

    const/16 v2, 0x37

    const-string v3, "android.permission.health.READ_SYMPTOM_VAGINAL_DRYNESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_VAGINAL_DRYNESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 379
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x64

    const/16 v2, 0x38

    const-string v3, "android.permission.health.READ_SYMPTOM_VAGINAL_ITCHINESS"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_VAGINAL_ITCHINESS"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 385
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x65

    const/16 v2, 0x39

    const-string v3, "android.permission.health.READ_SYMPTOM_VOMITING"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_VOMITING"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 391
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x66

    const/16 v2, 0x3a

    const-string v3, "android.permission.health.READ_SYMPTOM_WATER_RETENTION"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_WATER_RETENTION"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 397
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    const/16 v5, 0x67

    const/16 v2, 0x3b

    const-string v3, "android.permission.health.READ_SYMPTOM_WHEEZING"

    const-string v4, "android.permission.health.WRITE_SYMPTOM_WHEEZING"

    invoke-direct/range {v1 .. v6}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;-><init>(ILjava/lang/String;Ljava/lang/String;ILandroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 404
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_MAPPINGS:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_449
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;

    .line 405
    .local v1, "mapping":Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;
    sget-object v2, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_READ_PERMISSION:Ljava/util/Map;

    invoke-static {v1}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->-$$Nest$fgetsymptomType(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->-$$Nest$fgetreadPermission(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    sget-object v2, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_WRITE_PERMISSION:Ljava/util/Map;

    invoke-static {v1}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->-$$Nest$fgetsymptomType(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->-$$Nest$fgetwritePermission(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    sget-object v2, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_CATEGORY:Ljava/util/Map;

    invoke-static {v1}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->-$$Nest$fgetsymptomType(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->-$$Nest$fgetpermissionCategory(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    sget-object v2, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_CATEGORIES:Ljava/util/Set;

    invoke-static {v1}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;->-$$Nest$fgetpermissionCategory(Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 409
    .end local v1    # "mapping":Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper$SymptomMapping;
    goto :goto_449

    .line 410
    :cond_49a
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getReadPermission(I)Ljava/lang/String;
    .registers 4
    .param p0, "symptomType"    # I

    .line 414
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_READ_PERMISSION:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 417
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_READ_PERMISSION:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 415
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid symptom type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist getSymptomTypes()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 430
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_READ_PERMISSION:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getWritePermission(I)Ljava/lang/String;
    .registers 4
    .param p0, "symptomType"    # I

    .line 422
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_WRITE_PERMISSION:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 425
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->TYPE_TO_WRITE_PERMISSION:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 423
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid symptom type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist isSymptomCategory(I)Z
    .registers 3
    .param p0, "healthPermissionCategory"    # I

    .line 435
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->SYMPTOM_CATEGORIES:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
