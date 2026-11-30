.class public Lcom/mediatek/duraspeed/policy/PolicyImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Lcom/mediatek/duraspeed/policy/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/policy/PolicyImpl$b;,
        Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;
    }
.end annotation


# static fields
.field private static final A:F = 60.0f

.field private static final B:F = 80.0f

.field private static final C:I = 0x1

.field private static final D:I = 0x2

.field private static final E:I = 0x3

.field private static final F:I = 0x4

.field private static final G:I = 0x5

.field private static final H:I = 0x6

.field public static final I:I = 0x0

.field public static final J:I = 0x1

.field public static final K:I = 0x2

.field private static L:Z = false

.field private static M:Z = false

.field private static final p:F = 0.2f

.field private static final q:Ljava/lang/String; = "1"

.field private static final r:Ljava/lang/String; = "0"

.field private static final s:I = 0x64

.field private static final t:I = 0x2

.field private static final u:I = 0x64

.field private static final v:I = 0xc8

.field private static final w:I = 0x12c

.field private static final x:I = 0x190

.field private static final y:F = 20.0f

.field private static final z:F = 40.0f


# instance fields
.field public a:Lcom/mediatek/duraspeed/policy/b;

.field private b:Landroid/content/Context;

.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private f:F

.field private g:J

.field private h:D

.field private i:D

.field private j:F

.field private k:F

.field private l:I

.field private m:I

.field private mActionPackages:[[Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private n:Lcom/mediatek/duraspeed/manager/g;

.field private o:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->s()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    sput-boolean v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->L:Z

    .line 6
    .line 7
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->w()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    sput-boolean v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->M:Z

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    .line 10
    .line 11
    new-instance v0, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    .line 17
    .line 18
    new-instance v0, Ljava/util/Vector;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->e:Ljava/util/Vector;

    .line 24
    .line 25
    const-wide/16 v0, 0x0

    .line 26
    .line 27
    iput-wide v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->h:D

    .line 28
    .line 29
    iput-wide v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->i:D

    .line 30
    .line 31
    const/high16 v0, -0x40800000    # -1.0f

    .line 32
    .line 33
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    .line 34
    .line 35
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->m:I

    .line 39
    .line 40
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->o:Z

    .line 41
    .line 42
    iput-object p1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->b:Landroid/content/Context;

    .line 43
    .line 44
    new-instance v0, Lcom/mediatek/duraspeed/policy/b;

    .line 45
    .line 46
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/policy/b;-><init>(Landroid/content/Context;)V

    .line 47
    .line 48
    .line 49
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->a:Lcom/mediatek/duraspeed/policy/b;

    .line 50
    .line 51
    invoke-static {}, Lcom/mediatek/duraspeed/manager/g;->b()Lcom/mediatek/duraspeed/manager/g;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    iput-object p1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->n:Lcom/mediatek/duraspeed/manager/g;

    .line 56
    .line 57
    invoke-direct {p0}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->p()V

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method private d(Landroid/util/ArrayMap;JI)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;JI)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_a2

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    check-cast v2, Lcom/mediatek/duraspeed/manager/a;

    .line 26
    .line 27
    if-eqz v2, :cond_8

    .line 28
    .line 29
    iget v3, v2, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 30
    .line 31
    const/16 v4, 0x2710

    .line 32
    .line 33
    if-ne v3, v4, :cond_23

    .line 34
    .line 35
    goto :goto_8

    .line 36
    :cond_23
    iget-wide v3, v2, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 37
    .line 38
    long-to-float v3, v3

    .line 39
    long-to-float v4, p2

    .line 40
    div-float/2addr v3, v4

    .line 41
    const/high16 v4, 0x42c80000    # 100.0f

    .line 42
    .line 43
    mul-float/2addr v3, v4

    .line 44
    const/4 v5, 0x0

    .line 45
    if-eqz p4, :cond_35

    .line 46
    .line 47
    iget v6, v2, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 48
    .line 49
    int-to-float v6, v6

    .line 50
    int-to-float v7, p4

    .line 51
    div-float/2addr v6, v7

    .line 52
    mul-float/2addr v6, v4

    .line 53
    goto :goto_36

    .line 54
    :cond_35
    move v6, v5

    .line 55
    :goto_36
    iget-wide v7, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->i:D

    .line 56
    .line 57
    double-to-float v7, v7

    .line 58
    sub-float v3, v4, v3

    .line 59
    .line 60
    mul-float/2addr v7, v3

    .line 61
    iget-wide v8, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->h:D

    .line 62
    .line 63
    double-to-float v3, v8

    .line 64
    iget v8, v2, Lcom/mediatek/duraspeed/manager/a;->f:F

    .line 65
    .line 66
    sub-float v8, v4, v8

    .line 67
    .line 68
    mul-float/2addr v3, v8

    .line 69
    iget v8, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 70
    .line 71
    invoke-direct {p0, v8}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j(I)Z

    .line 72
    .line 73
    .line 74
    move-result v8

    .line 75
    const/high16 v9, 0x43960000    # 300.0f

    .line 76
    .line 77
    if-eqz v8, :cond_51

    .line 78
    .line 79
    const/high16 v8, 0x43c80000    # 400.0f

    .line 80
    .line 81
    goto :goto_71

    .line 82
    :cond_51
    iget v8, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 83
    .line 84
    invoke-direct {p0, v8}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->l(I)Z

    .line 85
    .line 86
    .line 87
    move-result v8

    .line 88
    if-eqz v8, :cond_5b

    .line 89
    .line 90
    move v8, v9

    .line 91
    goto :goto_71

    .line 92
    :cond_5b
    iget v8, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 93
    .line 94
    invoke-direct {p0, v8}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k(I)Z

    .line 95
    .line 96
    .line 97
    move-result v8

    .line 98
    if-eqz v8, :cond_66

    .line 99
    .line 100
    const/high16 v8, 0x43480000    # 200.0f

    .line 101
    .line 102
    goto :goto_71

    .line 103
    :cond_66
    iget v8, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 104
    .line 105
    invoke-direct {p0, v8}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->m(I)Z

    .line 106
    .line 107
    .line 108
    move-result v8

    .line 109
    if-eqz v8, :cond_70

    .line 110
    .line 111
    move v8, v4

    .line 112
    goto :goto_71

    .line 113
    :cond_70
    move v8, v5

    .line 114
    :goto_71
    cmpl-float v9, v8, v9

    .line 115
    .line 116
    if-ltz v9, :cond_76

    .line 117
    .line 118
    goto :goto_7a

    .line 119
    :cond_76
    const v5, 0x3e4ccccd    # 0.2f

    .line 120
    .line 121
    .line 122
    mul-float/2addr v5, v6

    .line 123
    :goto_7a
    add-float/2addr v7, v3

    .line 124
    add-float/2addr v7, v5

    .line 125
    add-float/2addr v7, v8

    .line 126
    const/high16 v3, 0x40a00000    # 5.0f

    .line 127
    .line 128
    div-float/2addr v7, v3

    .line 129
    iget-wide v5, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->h:D

    .line 130
    .line 131
    const-wide/16 v8, 0x0

    .line 132
    .line 133
    cmpl-double v3, v5, v8

    .line 134
    .line 135
    if-lez v3, :cond_91

    .line 136
    .line 137
    iget v3, v2, Lcom/mediatek/duraspeed/manager/a;->f:F

    .line 138
    .line 139
    sget v5, Lcom/mediatek/duraspeed/utils/c;->A:F

    .line 140
    .line 141
    cmpg-float v3, v3, v5

    .line 142
    .line 143
    if-gez v3, :cond_91

    .line 144
    .line 145
    goto :goto_92

    .line 146
    :cond_91
    move v4, v7

    .line 147
    :goto_92
    iget-object v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    .line 148
    .line 149
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 150
    .line 151
    .line 152
    move-result-object v4

    .line 153
    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    iget-object v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    .line 157
    .line 158
    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    goto/16 :goto_8

    .line 162
    .line 163
    :cond_a2
    return-void
.end method

.method private e(Landroid/util/ArrayMap;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;)Z"
        }
    .end annotation

    .line 1
    if-eqz p1, :cond_11

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_11

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-nez p0, :cond_f

    .line 14
    .line 15
    goto :goto_11

    .line 16
    :cond_f
    const/4 p0, 0x1

    .line 17
    goto :goto_12

    .line 18
    :cond_11
    :goto_11
    const/4 p0, 0x0

    .line 19
    :goto_12
    return p0
.end method

.method private f([[Ljava/lang/String;Landroid/util/ArrayMap;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[",
            "Ljava/lang/String;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;)V"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_2
    array-length v2, p1

    .line 4
    if-ge v1, v2, :cond_3d

    .line 5
    .line 6
    aget-object v2, p1, v1

    .line 7
    .line 8
    if-eqz v2, :cond_3a

    .line 9
    .line 10
    move v3, v0

    .line 11
    :goto_a
    array-length v4, v2

    .line 12
    if-ge v3, v4, :cond_3a

    .line 13
    .line 14
    aget-object v4, p1, v1

    .line 15
    .line 16
    aget-object v4, v4, v3

    .line 17
    .line 18
    if-eqz v4, :cond_37

    .line 19
    .line 20
    if-eqz v1, :cond_19

    .line 21
    .line 22
    const/4 v5, 0x1

    .line 23
    if-eq v1, v5, :cond_19

    .line 24
    .line 25
    goto :goto_37

    .line 26
    :cond_19
    iget v5, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->f:F

    .line 27
    .line 28
    iget-object v6, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    .line 29
    .line 30
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    check-cast v6, Lcom/mediatek/duraspeed/manager/a;

    .line 35
    .line 36
    iget v6, v6, Lcom/mediatek/duraspeed/manager/a;->f:F

    .line 37
    .line 38
    add-float/2addr v5, v6

    .line 39
    iput v5, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->f:F

    .line 40
    .line 41
    iget-wide v5, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->g:J

    .line 42
    .line 43
    iget-object v7, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    .line 44
    .line 45
    invoke-virtual {v7, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    check-cast v4, Lcom/mediatek/duraspeed/manager/a;

    .line 50
    .line 51
    iget-wide v7, v4, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 52
    .line 53
    add-long/2addr v5, v7

    .line 54
    iput-wide v5, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->g:J

    .line 55
    .line 56
    :cond_37
    :goto_37
    add-int/lit8 v3, v3, 0x1

    .line 57
    .line 58
    goto :goto_a

    .line 59
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    .line 60
    .line 61
    goto :goto_2

    .line 62
    :cond_3d
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->a:Lcom/mediatek/duraspeed/policy/b;

    .line 63
    .line 64
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/duraspeed/policy/b;->a([[Ljava/lang/String;Landroid/util/ArrayMap;)V

    .line 65
    .line 66
    .line 67
    return-void
.end method

.method private g(Landroid/util/ArrayMap;Lcom/mediatek/duraspeed/monitor/HealthType;F)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;",
            "Lcom/mediatek/duraspeed/monitor/HealthType;",
            "F)V"
        }
    .end annotation

    if-eqz p1, :cond_154

    .line 1
    invoke-virtual {p1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_154

    .line 2
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_154

    .line 3
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "System unhealthy type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    sget-object v2, Lcom/mediatek/duraspeed/monitor/HealthType;->c:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-eq v2, p2, :cond_3b

    sget-boolean v2, Lcom/mediatek/duraspeed/policy/PolicyImpl;->L:Z

    if-nez v2, :cond_3b

    .line 6
    const-string v2, "Need release resource: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    :cond_3b
    sget-boolean v2, Lcom/mediatek/duraspeed/policy/PolicyImpl;->L:Z

    if-nez v2, :cond_7b

    .line 8
    sget-object v2, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v2, p2, :cond_5f

    .line 9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v3, 0x44800000    # 1024.0f

    div-float/2addr p3, v3

    invoke-static {p3}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    move-result p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, "MB\n"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7b

    .line 10
    :cond_5f
    sget-object v2, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v2, p2, :cond_7b

    .line 11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p3}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    move-result p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, "%\n"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    :cond_7b
    :goto_7b
    invoke-virtual {p1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_83
    :goto_83
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13e

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 13
    invoke-virtual {p1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/duraspeed/manager/a;

    if-eqz v3, :cond_83

    .line 14
    iget v4, v3, Lcom/mediatek/duraspeed/manager/a;->d:I

    const/16 v5, 0x2710

    if-ne v4, v5, :cond_9e

    goto :goto_83

    .line 15
    :cond_9e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ", appType: 0x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v3, Lcom/mediatek/duraspeed/manager/a;->c:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%04x"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ", adj: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v3, Lcom/mediatek/duraspeed/manager/a;->d:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    sget-object v2, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v2, p2, :cond_116

    .line 19
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ", memory: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v3, Lcom/mediatek/duraspeed/manager/a;->g:J

    const-wide/16 v5, 0xa

    mul-long/2addr v3, v5

    const-wide/16 v5, 0x400

    div-long/2addr v3, v5

    long-to-float v3, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, "MB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_139

    .line 20
    :cond_116
    sget-object v2, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v2, p2, :cond_139

    .line 21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ", cpuLoading: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Lcom/mediatek/duraspeed/manager/a;->f:F

    invoke-static {v3}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    :cond_139
    :goto_139
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_83

    :cond_13e
    const/4 p1, 0x1

    .line 23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 24
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->n:Lcom/mediatek/duraspeed/manager/g;

    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/mediatek/duraspeed/manager/g;->p(Ljava/util/Date;Ljava/lang/String;)V

    :cond_154
    :goto_154
    return-void
.end method

.method private h([[Ljava/lang/String;Lcom/mediatek/duraspeed/monitor/HealthType;F)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-nez v1, :cond_9

    return-void

    .line 1
    :cond_9
    array-length v3, v1

    if-eqz v3, :cond_133

    .line 2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 3
    sget-object v5, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    const-string v6, "MB\n"

    const/high16 v7, 0x41200000    # 10.0f

    const-wide/16 v8, 0x400

    const-wide/16 v10, 0xa

    const-string v12, "%\n"

    const/4 v13, 0x1

    if-eq v5, v2, :cond_4c

    sget-object v5, Lcom/mediatek/duraspeed/monitor/HealthType;->c:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v5, v2, :cond_25

    goto :goto_4c

    .line 4
    :cond_25
    sget-object v5, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v5, v2, :cond_69

    .line 5
    sget v5, Lcom/mediatek/duraspeed/utils/c;->H:I

    add-int/2addr v5, v13

    sput v5, Lcom/mediatek/duraspeed/utils/c;->H:I

    .line 6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "CPU total released about: "

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->f:F

    .line 7
    invoke-static {v14}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    move-result v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 8
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_69

    .line 9
    :cond_4c
    :goto_4c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Memory total released about: "

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->g:J

    mul-long/2addr v14, v10

    div-long/2addr v14, v8

    long-to-float v14, v14

    div-float/2addr v14, v7

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_69
    :goto_69
    const/4 v14, 0x0

    :goto_6a
    if-ge v14, v3, :cond_11e

    if-eqz v14, :cond_75

    if-eq v14, v13, :cond_75

    :cond_70
    move-wide/from16 v16, v8

    move v8, v7

    goto/16 :goto_117

    .line 10
    :cond_75
    aget-object v15, v1, v14

    if-eqz v15, :cond_70

    const/4 v15, 0x0

    .line 11
    :goto_7a
    aget-object v5, v1, v14

    array-length v7, v5

    if-ge v15, v7, :cond_113

    .line 12
    aget-object v5, v5, v15

    if-eqz v5, :cond_108

    .line 13
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  Release "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", type: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v14, v13, :cond_a1

    .line 14
    const-string v7, "kill, "

    goto :goto_a3

    :cond_a1
    const-string v7, "suppress, "

    :goto_a3
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    sget-object v7, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-eq v7, v2, :cond_dd

    sget-object v7, Lcom/mediatek/duraspeed/monitor/HealthType;->c:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v7, v2, :cond_af

    goto :goto_dd

    .line 16
    :cond_af
    sget-object v7, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v7, v2, :cond_d8

    .line 17
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "CPU: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    .line 18
    invoke-virtual {v8, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/duraspeed/manager/a;

    iget v5, v5, Lcom/mediatek/duraspeed/manager/a;->f:F

    .line 19
    invoke-static {v5}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    move-result v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d8
    const/high16 v8, 0x41200000    # 10.0f

    const-wide/16 v16, 0x400

    goto :goto_10c

    .line 20
    :cond_dd
    :goto_dd
    iget-object v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/duraspeed/manager/a;

    iget-wide v7, v5, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 21
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "PSS: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-long/2addr v7, v10

    const-wide/16 v16, 0x400

    div-long v7, v7, v16

    long-to-float v7, v7

    const/high16 v8, 0x41200000    # 10.0f

    div-float/2addr v7, v8

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10c

    :cond_108
    move-wide/from16 v16, v8

    const/high16 v8, 0x41200000    # 10.0f

    :goto_10c
    add-int/lit8 v15, v15, 0x1

    move v7, v8

    move-wide/from16 v8, v16

    goto/16 :goto_7a

    :cond_113
    move-wide/from16 v16, v8

    const/high16 v8, 0x41200000    # 10.0f

    :goto_117
    add-int/lit8 v14, v14, 0x1

    move v7, v8

    move-wide/from16 v8, v16

    goto/16 :goto_6a

    .line 22
    :cond_11e
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v13, v1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 23
    iget-object v0, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->n:Lcom/mediatek/duraspeed/manager/g;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/duraspeed/manager/g;->p(Ljava/util/Date;Ljava/lang/String;)V

    :cond_133
    return-void
.end method

.method private i(FLcom/mediatek/duraspeed/monitor/HealthType;Ljava/util/List;Landroid/util/ArrayMap;)[[Ljava/lang/String;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Lcom/mediatek/duraspeed/monitor/HealthType;",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;>;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;)[[",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    .line 1
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v3

    .line 2
    invoke-static {}, Lcom/mediatek/duraspeed/policy/ActionType;->values()[Lcom/mediatek/duraspeed/policy/ActionType;

    move-result-object v4

    array-length v4, v4

    const/4 v5, 0x2

    new-array v6, v5, [I

    const/4 v7, 0x1

    aput v3, v6, v7

    const/4 v8, 0x0

    aput v4, v6, v8

    const-class v4, Ljava/lang/String;

    invoke-static {v4, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[Ljava/lang/String;

    .line 3
    invoke-virtual/range {p4 .. p4}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v9, v8

    :cond_29
    :goto_29
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/16 v11, 0x2001

    const/16 v12, 0xc8

    if-eqz v10, :cond_4c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 4
    invoke-virtual {v2, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mediatek/duraspeed/manager/a;

    if-eqz v10, :cond_29

    .line 5
    iget v13, v10, Lcom/mediatek/duraspeed/manager/a;->d:I

    if-ne v13, v12, :cond_29

    iget v10, v10, Lcom/mediatek/duraspeed/manager/a;->c:I

    if-ne v10, v11, :cond_29

    add-int/lit8 v9, v9, 0x1

    goto :goto_29

    .line 6
    :cond_4c
    iget v6, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->l:I

    if-le v9, v6, :cond_52

    sub-int/2addr v9, v6

    goto :goto_53

    :cond_52
    move v9, v8

    :goto_53
    move/from16 v10, p1

    move v6, v8

    :goto_56
    if-ge v6, v3, :cond_169

    move-object/from16 v13, p3

    .line 7
    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-nez v14, :cond_6a

    goto/16 :goto_164

    .line 8
    :cond_6a
    iget-object v15, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Float;

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    .line 9
    invoke-virtual {v2, v14}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v11, v16

    check-cast v11, Lcom/mediatek/duraspeed/manager/a;

    .line 10
    sget-object v12, Lcom/mediatek/duraspeed/monitor/HealthType;->c:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-eq v12, v1, :cond_121

    sget-boolean v12, Lcom/mediatek/duraspeed/policy/PolicyImpl;->L:Z

    if-eqz v12, :cond_88

    goto/16 :goto_121

    :cond_88
    const/4 v12, 0x0

    cmpl-float v12, v10, v12

    if-lez v12, :cond_112

    .line 11
    iget v12, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    cmpg-float v12, v15, v12

    if-gez v12, :cond_98

    .line 12
    aget-object v11, v4, v8

    aput-object v14, v11, v6

    goto :goto_e2

    .line 13
    :cond_98
    iget v12, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    cmpg-float v12, v15, v12

    if-gez v12, :cond_a3

    .line 14
    aget-object v11, v4, v7

    aput-object v14, v11, v6

    goto :goto_e2

    :cond_a3
    if-gtz v9, :cond_aa

    .line 15
    aget-object v11, v4, v5

    aput-object v14, v11, v6

    goto :goto_e2

    :cond_aa
    if-eqz v11, :cond_de

    .line 16
    iget v12, v11, Lcom/mediatek/duraspeed/manager/a;->d:I

    const/16 v7, 0xc8

    if-ne v12, v7, :cond_de

    iget v7, v11, Lcom/mediatek/duraspeed/manager/a;->c:I

    const/16 v11, 0x2001

    if-ne v7, v11, :cond_de

    add-int/lit8 v9, v9, -0x1

    .line 17
    aget-object v7, v4, v8

    aput-object v14, v7, v6

    .line 18
    sget-object v7, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v7, v1, :cond_cf

    .line 19
    iget-object v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    invoke-virtual {v7, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/duraspeed/manager/a;

    iget-wide v11, v7, Lcom/mediatek/duraspeed/manager/a;->g:J

    long-to-float v7, v11

    :goto_cd
    sub-float/2addr v10, v7

    goto :goto_e2

    .line 20
    :cond_cf
    sget-object v7, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v7, v1, :cond_e2

    .line 21
    iget-object v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    invoke-virtual {v7, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/duraspeed/manager/a;

    iget v7, v7, Lcom/mediatek/duraspeed/manager/a;->f:F

    goto :goto_cd

    .line 22
    :cond_de
    aget-object v7, v4, v5

    aput-object v14, v7, v6

    .line 23
    :cond_e2
    :goto_e2
    iget v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    iget v11, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    invoke-static {v7, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    cmpg-float v7, v15, v7

    if-gez v7, :cond_fe

    .line 24
    sget-object v7, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v7, v1, :cond_103

    .line 25
    iget-object v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    invoke-virtual {v7, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/duraspeed/manager/a;

    iget-wide v11, v7, Lcom/mediatek/duraspeed/manager/a;->g:J

    long-to-float v7, v11

    :goto_fd
    sub-float/2addr v10, v7

    :cond_fe
    :goto_fe
    const/16 v11, 0x2001

    const/16 v12, 0xc8

    goto :goto_164

    .line 26
    :cond_103
    sget-object v7, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v7, v1, :cond_fe

    .line 27
    iget-object v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    invoke-virtual {v7, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/duraspeed/manager/a;

    iget v7, v7, Lcom/mediatek/duraspeed/manager/a;->f:F

    goto :goto_fd

    .line 28
    :cond_112
    iget-object v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    invoke-virtual {v7, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/duraspeed/manager/a;

    iget v7, v7, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 29
    aget-object v7, v4, v5

    aput-object v14, v7, v6

    goto :goto_fe

    .line 30
    :cond_121
    :goto_121
    iget v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    cmpg-float v7, v15, v7

    if-gez v7, :cond_131

    iget v7, v11, Lcom/mediatek/duraspeed/manager/a;->c:I

    and-int/2addr v7, v5

    if-nez v7, :cond_131

    .line 31
    aget-object v7, v4, v8

    aput-object v14, v7, v6

    goto :goto_fe

    .line 32
    :cond_131
    iget v7, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    cmpg-float v7, v15, v7

    if-gez v7, :cond_13d

    const/4 v7, 0x1

    .line 33
    aget-object v11, v4, v7

    aput-object v14, v11, v6

    goto :goto_fe

    :cond_13d
    if-gtz v9, :cond_144

    .line 34
    aget-object v7, v4, v5

    aput-object v14, v7, v6

    goto :goto_fe

    :cond_144
    if-eqz v11, :cond_15c

    .line 35
    iget v7, v11, Lcom/mediatek/duraspeed/manager/a;->d:I

    const/16 v12, 0xc8

    if-ne v7, v12, :cond_159

    iget v7, v11, Lcom/mediatek/duraspeed/manager/a;->c:I

    const/16 v11, 0x2001

    if-ne v7, v11, :cond_160

    add-int/lit8 v9, v9, -0x1

    .line 36
    aget-object v7, v4, v8

    aput-object v14, v7, v6

    goto :goto_164

    :cond_159
    const/16 v11, 0x2001

    goto :goto_160

    :cond_15c
    const/16 v11, 0x2001

    const/16 v12, 0xc8

    .line 37
    :cond_160
    :goto_160
    aget-object v7, v4, v5

    aput-object v14, v7, v6

    :goto_164
    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x1

    goto/16 :goto_56

    .line 38
    :cond_169
    iget-boolean v3, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->o:Z

    if-eqz v3, :cond_1d2

    .line 39
    sget-object v3, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    if-ne v3, v1, :cond_186

    cmpl-float v1, v10, p1

    if-nez v1, :cond_186

    sget v1, Lcom/mediatek/duraspeed/utils/c;->x:I

    sget v3, Lcom/mediatek/duraspeed/utils/c;->z:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_186

    .line 40
    iget v1, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->m:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->m:I

    goto :goto_188

    .line 41
    :cond_186
    iput v8, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->m:I

    .line 42
    :goto_188
    iget v1, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->m:I

    if-ne v1, v5, :cond_1d2

    .line 43
    iput v8, v0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->m:I

    .line 44
    aget-object v0, v4, v5

    move v1, v8

    .line 45
    :goto_191
    array-length v3, v0

    if-ge v1, v3, :cond_1d2

    .line 46
    aget-object v3, v0, v1

    .line 47
    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mediatek/duraspeed/manager/a;

    if-eqz v6, :cond_1ce

    .line 48
    iget v6, v6, Lcom/mediatek/duraspeed/manager/a;->c:I

    and-int/lit16 v7, v6, 0x2000

    if-nez v7, :cond_1ce

    and-int/lit16 v7, v6, 0x100

    if-nez v7, :cond_1ce

    and-int/lit16 v7, v6, 0x1000

    if-nez v7, :cond_1ce

    and-int/lit16 v7, v6, 0x4000

    if-nez v7, :cond_1bc

    and-int/lit8 v7, v6, 0x2

    if-nez v7, :cond_1bc

    and-int/lit8 v7, v6, 0x4

    if-nez v7, :cond_1bc

    and-int/lit8 v6, v6, 0x10

    if-eqz v6, :cond_1be

    :cond_1bc
    const/4 v6, 0x1

    goto :goto_1c4

    .line 49
    :cond_1be
    aget-object v6, v4, v8

    aput-object v3, v6, v1

    const/4 v6, 0x1

    goto :goto_1c8

    .line 50
    :goto_1c4
    aget-object v7, v4, v6

    aput-object v3, v7, v1

    .line 51
    :goto_1c8
    aget-object v3, v4, v5

    const/4 v7, 0x0

    aput-object v7, v3, v1

    goto :goto_1cf

    :cond_1ce
    const/4 v6, 0x1

    :goto_1cf
    add-int/lit8 v1, v1, 0x1

    goto :goto_191

    :cond_1d2
    return-object v4
.end method

.method private j(I)Z
    .registers 2

    .line 1
    and-int/lit16 p0, p1, 0x3110

    .line 2
    .line 3
    if-eqz p0, :cond_6

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    goto :goto_7

    .line 7
    :cond_6
    const/4 p0, 0x0

    .line 8
    :goto_7
    return p0
.end method

.method private k(I)Z
    .registers 2

    .line 1
    and-int/lit8 p0, p1, 0xc

    .line 2
    .line 3
    if-eqz p0, :cond_6

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    goto :goto_7

    .line 7
    :cond_6
    const/4 p0, 0x0

    .line 8
    :goto_7
    return p0
.end method

.method private l(I)Z
    .registers 2

    .line 1
    and-int/lit16 p0, p1, 0x4ee0

    .line 2
    .line 3
    if-eqz p0, :cond_6

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    goto :goto_7

    .line 7
    :cond_6
    const/4 p0, 0x0

    .line 8
    :goto_7
    return p0
.end method

.method private m(I)Z
    .registers 2

    .line 1
    and-int/lit8 p0, p1, 0x2

    .line 2
    .line 3
    if-eqz p0, :cond_6

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    goto :goto_7

    .line 7
    :cond_6
    const/4 p0, 0x0

    .line 8
    :goto_7
    return p0
.end method

.method private n()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    .line 7
    .line 8
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 13
    .line 14
    .line 15
    new-instance p0, Lcom/mediatek/duraspeed/policy/PolicyImpl$b;

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    invoke-direct {p0, v1}, Lcom/mediatek/duraspeed/policy/PolicyImpl$b;-><init>(Lcom/mediatek/duraspeed/policy/c;)V

    .line 19
    .line 20
    .line 21
    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method private o()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d:Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->f:F

    .line 13
    .line 14
    const-wide/16 v0, 0x0

    .line 15
    .line 16
    iput-wide v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->g:J

    .line 17
    .line 18
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->e:Ljava/util/Vector;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/util/Vector;->clear()V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method private p()V
    .registers 5

    .line 1
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->n()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const-wide/32 v2, 0x100000

    .line 6
    .line 7
    .line 8
    cmp-long v0, v0, v2

    .line 9
    .line 10
    if-gez v0, :cond_f

    .line 11
    .line 12
    const/4 v0, 0x2

    .line 13
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->l:I

    .line 14
    .line 15
    goto :goto_30

    .line 16
    :cond_f
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->n()J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    const-wide/32 v2, 0x300000

    .line 21
    .line 22
    .line 23
    cmp-long v0, v0, v2

    .line 24
    .line 25
    if-gez v0, :cond_1e

    .line 26
    .line 27
    const/4 v0, 0x3

    .line 28
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->l:I

    .line 29
    .line 30
    goto :goto_30

    .line 31
    :cond_1e
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->n()J

    .line 32
    .line 33
    .line 34
    move-result-wide v0

    .line 35
    const-wide/32 v2, 0x500000

    .line 36
    .line 37
    .line 38
    cmp-long v0, v0, v2

    .line 39
    .line 40
    if-gez v0, :cond_2d

    .line 41
    .line 42
    const/4 v0, 0x4

    .line 43
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->l:I

    .line 44
    .line 45
    goto :goto_30

    .line 46
    :cond_2d
    const/4 v0, 0x6

    .line 47
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->l:I

    .line 48
    .line 49
    :goto_30
    return-void
.end method

.method private q()V
    .registers 6

    .line 1
    sget v0, Lcom/mediatek/duraspeed/utils/c;->D:I

    .line 2
    .line 3
    const/high16 v1, 0x42a00000    # 80.0f

    .line 4
    .line 5
    const/high16 v2, 0x42700000    # 60.0f

    .line 6
    .line 7
    const/high16 v3, 0x41a00000    # 20.0f

    .line 8
    .line 9
    const/high16 v4, 0x42200000    # 40.0f

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_2e

    .line 12
    .line 13
    .line 14
    goto :goto_2d

    .line 15
    :pswitch_e
    iput v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    .line 16
    .line 17
    const/high16 v0, -0x40800000    # -1.0f

    .line 18
    .line 19
    iput v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    .line 20
    .line 21
    goto :goto_2d

    .line 22
    :pswitch_15
    iput v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    .line 23
    .line 24
    iput v4, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    .line 25
    .line 26
    goto :goto_2d

    .line 27
    :pswitch_1a
    iput v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    .line 28
    .line 29
    iput v2, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    .line 30
    .line 31
    goto :goto_2d

    .line 32
    :pswitch_1f
    iput v4, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    .line 33
    .line 34
    iput v2, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    .line 35
    .line 36
    goto :goto_2d

    .line 37
    :pswitch_24
    iput v4, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    .line 38
    .line 39
    iput v1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    .line 40
    .line 41
    goto :goto_2d

    .line 42
    :pswitch_29
    iput v1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->j:F

    .line 43
    .line 44
    iput v4, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->k:F

    .line 45
    .line 46
    :goto_2d
    return-void

    .line 47
    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_29
        :pswitch_24
        :pswitch_1f
        :pswitch_1a
        :pswitch_15
        :pswitch_e
    .end packed-switch
.end method

.method private r(Lcom/mediatek/duraspeed/monitor/HealthType;)V
    .registers 7

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/policy/PolicyImpl$a;->a:[I

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    aget p1, v0, p1

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    const-wide v1, 0x3fe99999a0000000L    # 0.800000011920929

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    const-wide/16 v3, 0x0

    .line 16
    .line 17
    if-eq p1, v0, :cond_1e

    .line 18
    .line 19
    const/4 v0, 0x2

    .line 20
    if-eq p1, v0, :cond_19

    .line 21
    .line 22
    const/4 v0, 0x3

    .line 23
    if-eq p1, v0, :cond_19

    .line 24
    .line 25
    goto :goto_22

    .line 26
    :cond_19
    iput-wide v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->h:D

    .line 27
    .line 28
    iput-wide v1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->i:D

    .line 29
    .line 30
    goto :goto_22

    .line 31
    :cond_1e
    iput-wide v1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->h:D

    .line 32
    .line 33
    iput-wide v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->i:D

    .line 34
    .line 35
    :goto_22
    return-void
.end method


# virtual methods
.method public a(Lcom/mediatek/duraspeed/manager/a;)V
    .registers 5

    .line 1
    iget v0, p1, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 2
    .line 3
    and-int/lit16 v0, v0, 0x1016

    .line 4
    .line 5
    if-nez v0, :cond_44

    .line 6
    .line 7
    iget-object v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->a:Lcom/mediatek/duraspeed/policy/b;

    .line 8
    .line 9
    iget-object v1, p1, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lcom/mediatek/duraspeed/policy/b;->b(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    .line 18
    .line 19
    const-string v1, "suppress "

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    iget-object v2, p1, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const/4 v2, 0x1

    .line 34
    invoke-static {p0, v2, v0}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->n:Lcom/mediatek/duraspeed/manager/g;

    .line 38
    .line 39
    new-instance v0, Ljava/util/Date;

    .line 40
    .line 41
    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 42
    .line 43
    .line 44
    new-instance v2, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    iget-object p1, p1, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    .line 53
    .line 54
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    const-string p1, "\n"

    .line 58
    .line 59
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {p0, v0, p1}, Lcom/mediatek/duraspeed/manager/g;->p(Ljava/util/Date;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    :cond_44
    return-void
.end method

.method public b(Landroid/util/ArrayMap;JILcom/mediatek/duraspeed/monitor/HealthType;F)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;JI",
            "Lcom/mediatek/duraspeed/monitor/HealthType;",
            "F)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->o()V

    .line 2
    .line 3
    .line 4
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->e(Landroid/util/ArrayMap;)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_a

    .line 9
    .line 10
    return-void

    .line 11
    :cond_a
    invoke-direct {p0, p1, p5, p6}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->g(Landroid/util/ArrayMap;Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 12
    .line 13
    .line 14
    invoke-direct {p0, p5}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->r(Lcom/mediatek/duraspeed/monitor/HealthType;)V

    .line 15
    .line 16
    .line 17
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->d(Landroid/util/ArrayMap;JI)V

    .line 18
    .line 19
    .line 20
    invoke-direct {p0}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->n()Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-direct {p0}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->q()V

    .line 25
    .line 26
    .line 27
    invoke-direct {p0, p6, p5, p2, p1}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->i(FLcom/mediatek/duraspeed/monitor/HealthType;Ljava/util/List;Landroid/util/ArrayMap;)[[Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    iput-object p2, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->mActionPackages:[[Ljava/lang/String;

    .line 32
    .line 33
    invoke-direct {p0, p2, p1}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->f([[Ljava/lang/String;Landroid/util/ArrayMap;)V

    .line 34
    .line 35
    .line 36
    iget-object p1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->mActionPackages:[[Ljava/lang/String;

    .line 37
    .line 38
    invoke-direct {p0, p1, p5, p6}, Lcom/mediatek/duraspeed/policy/PolicyImpl;->h([[Ljava/lang/String;Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public c()V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->o:Z

    .line 3
    .line 4
    return-void
.end method

.method public getActionsApps()[[Ljava/lang/String;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->mActionPackages:[[Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getAppScores()Ljava/util/Map;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method public getCpuReleased()F
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget p0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->f:F

    .line 2
    .line 3
    return p0
.end method

.method public getMemoryReleased()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-wide v0, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->g:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getProtectTypes()Ljava/util/Map;
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    .line 7
    .line 8
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_36

    .line 21
    .line 22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    check-cast v2, Ljava/lang/String;

    .line 27
    .line 28
    iget-object v3, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->c:Ljava/util/Map;

    .line 29
    .line 30
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    check-cast v3, Ljava/lang/Float;

    .line 35
    .line 36
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    const/high16 v4, 0x41a00000    # 20.0f

    .line 41
    .line 42
    cmpg-float v3, v3, v4

    .line 43
    .line 44
    if-gez v3, :cond_30

    .line 45
    .line 46
    sget-object v3, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->b:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 47
    .line 48
    goto :goto_32

    .line 49
    :cond_30
    sget-object v3, Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;->a:Lcom/mediatek/duraspeed/policy/PolicyImpl$ProtectType;

    .line 50
    .line 51
    :goto_32
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    goto :goto_f

    .line 55
    :cond_36
    return-object v0
.end method

.method public setPolicyExcutor(Lcom/mediatek/duraspeed/policy/b;)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/policy/PolicyImpl;->a:Lcom/mediatek/duraspeed/policy/b;

    .line 2
    .line 3
    return-void
.end method
