.class public Lcom/android/sdksandbox/tools/smali/util/Range;
.super Ljava/lang/Object;
.source "Range.java"


# static fields
.field public static final RANGE_LEX_COMPARATOR:Ljava/util/Comparator;


# instance fields
.field private allValues:Z

.field private lowerBound:Ljava/lang/Comparable;

.field private lowerOpen:Z

.field private upperBound:Ljava/lang/Comparable;

.field private upperOpen:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetlowerBound(Lcom/android/sdksandbox/tools/smali/util/Range;)Ljava/lang/Comparable;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetupperBound(Lcom/android/sdksandbox/tools/smali/util/Range;)Ljava/lang/Comparable;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/Range$1;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/util/Range$1;-><init>()V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/util/Range;->RANGE_LEX_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 141
    iput-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->allValues:Z

    const/4 v0, 0x0

    .line 142
    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 143
    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    const/4 v0, 0x0

    .line 144
    iput-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    .line 145
    iput-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    return-void
.end method

.method private constructor <init>(Ljava/lang/Comparable;Ljava/lang/Comparable;ZZ)V
    .registers 5

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 134
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 135
    iput-boolean p3, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    .line 136
    iput-boolean p4, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    const/4 p1, 0x0

    .line 137
    iput-boolean p1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->allValues:Z

    return-void
.end method

.method public static allValues()Lcom/android/sdksandbox/tools/smali/util/Range;
    .registers 1

    .line 129
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/Range;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/util/Range;-><init>()V

    return-object v0
.end method

.method public static atLeast(Ljava/lang/Comparable;)Lcom/android/sdksandbox/tools/smali/util/Range;
    .registers 4

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/Range;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2, v2}, Lcom/android/sdksandbox/tools/smali/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;ZZ)V

    return-object v0
.end method

.method public static atMost(Ljava/lang/Comparable;)Lcom/android/sdksandbox/tools/smali/util/Range;
    .registers 4

    .line 123
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 125
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/Range;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2, v2}, Lcom/android/sdksandbox/tools/smali/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;ZZ)V

    return-object v0
.end method

.method public static closed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/sdksandbox/tools/smali/util/Range;
    .registers 4

    if-eqz p0, :cond_19

    if-eqz p1, :cond_19

    .line 78
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_11

    .line 81
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/Range;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, v1}, Lcom/android/sdksandbox/tools/smali/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;ZZ)V

    return-object v0

    .line 79
    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "lowerBound must be <= upperBound"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_19
    const/4 p0, 0x0

    .line 76
    throw p0
.end method

.method public static openClosed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/sdksandbox/tools/smali/util/Range;
    .registers 5

    if-eqz p0, :cond_1a

    if-eqz p1, :cond_1a

    .line 98
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_12

    .line 101
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/Range;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/android/sdksandbox/tools/smali/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;ZZ)V

    return-object v0

    .line 99
    :cond_12
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "lowerBound must be <= upperBound"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1a
    const/4 p0, 0x0

    .line 96
    throw p0
.end method


# virtual methods
.method public contains(Ljava/lang/Comparable;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 187
    :cond_4
    iget-boolean v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->allValues:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    return v2

    .line 191
    :cond_a
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    if-eqz v1, :cond_22

    .line 192
    iget-boolean v3, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    if-eqz v3, :cond_19

    invoke-interface {p1, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-nez v1, :cond_19

    return v0

    .line 195
    :cond_19
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-interface {p1, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_22

    return v0

    .line 199
    :cond_22
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    if-eqz v1, :cond_3a

    .line 200
    iget-boolean v3, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    if-eqz v3, :cond_31

    invoke-interface {p1, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-nez v1, :cond_31

    return v0

    .line 203
    :cond_31
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    invoke-interface {p1, p0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_3a

    return v0

    :cond_3a
    return v2
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 260
    :cond_4
    instance-of v1, p1, Lcom/android/sdksandbox/tools/smali/util/Range;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 263
    :cond_a
    check-cast p1, Lcom/android/sdksandbox/tools/smali/util/Range;

    .line 265
    iget-boolean v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->allValues:Z

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasAllValues()Z

    move-result v3

    if-eq v1, v3, :cond_15

    return v2

    .line 269
    :cond_15
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    iget-object v3, p1, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    iget-object v3, p1, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 270
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-boolean v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    .line 271
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->openLowerBound()Z

    move-result v3

    if-ne v1, v3, :cond_3a

    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    .line 272
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->openUpperBound()Z

    move-result p1

    if-ne p0, p1, :cond_3a

    return v0

    :cond_3a
    return v2
.end method

.method public getLowerBound()Ljava/lang/Comparable;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    return-object p0
.end method

.method public getUpperBound()Ljava/lang/Comparable;
    .registers 1

    .line 159
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    return-object p0
.end method

.method public hasAllValues()Z
    .registers 1

    .line 171
    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->allValues:Z

    return p0
.end method

.method public hasLowerBound()Z
    .registers 1

    .line 175
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public hasUpperBound()Z
    .registers 1

    .line 179
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public intersection(Lcom/android/sdksandbox/tools/smali/util/Range;)Lcom/android/sdksandbox/tools/smali/util/Range;
    .registers 5

    .line 223
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->isConnected(Lcom/android/sdksandbox/tools/smali/util/Range;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 230
    :cond_8
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_36

    .line 232
    :cond_15
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->getLowerBound()Ljava/lang/Comparable;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 233
    iget-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    if-eqz v0, :cond_27

    :goto_25
    move-object v0, p0

    goto :goto_3d

    :cond_27
    move-object v0, p1

    goto :goto_3d

    .line 235
    :cond_29
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->getLowerBound()Ljava/lang/Comparable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-lez v0, :cond_27

    goto :goto_25

    .line 231
    :cond_36
    :goto_36
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_25

    .line 240
    :goto_3d
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v1

    if-eqz v1, :cond_6a

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v1

    if-nez v1, :cond_4a

    goto :goto_6a

    .line 242
    :cond_4a
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->getUpperBound()Ljava/lang/Comparable;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 243
    iget-boolean v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    if-eqz v1, :cond_5b

    goto :goto_70

    :cond_5b
    move-object p0, p1

    goto :goto_70

    .line 245
    :cond_5d
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->getUpperBound()Ljava/lang/Comparable;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_5b

    goto :goto_70

    .line 241
    :cond_6a
    :goto_6a
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 248
    :goto_70
    new-instance p1, Lcom/android/sdksandbox/tools/smali/util/Range;

    .line 249
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/util/Range;->getLowerBound()Ljava/lang/Comparable;

    move-result-object v1

    .line 250
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->getUpperBound()Ljava/lang/Comparable;

    move-result-object v2

    .line 251
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/util/Range;->openLowerBound()Z

    move-result v0

    .line 252
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->openUpperBound()Z

    move-result p0

    invoke-direct {p1, v1, v2, v0, p0}, Lcom/android/sdksandbox/tools/smali/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;ZZ)V

    return-object p1
.end method

.method public isConnected(Lcom/android/sdksandbox/tools/smali/util/Range;)Z
    .registers 4

    .line 215
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 216
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->getUpperBound()Ljava/lang/Comparable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_31

    .line 217
    :cond_18
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->hasLowerBound()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 218
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/util/Range;->getLowerBound()Ljava/lang/Comparable;

    move-result-object p1

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    invoke-interface {p1, p0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-gtz p0, :cond_31

    goto :goto_33

    :cond_31
    const/4 p0, 0x0

    return p0

    :cond_33
    :goto_33
    const/4 p0, 0x1

    return p0
.end method

.method public isEmpty()Z
    .registers 3

    .line 149
    iget-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->allValues:Z

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 150
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    if-nez v0, :cond_16

    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    if-eqz p0, :cond_18

    :cond_16
    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public openLowerBound()Z
    .registers 1

    .line 163
    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    return p0
.end method

.method public openUpperBound()Z
    .registers 1

    .line 167
    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 277
    iget-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->allValues:Z

    if-eqz v0, :cond_7

    .line 278
    const-string p0, "[*]"

    return-object p0

    .line 281
    :cond_7
    iget-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerOpen:Z

    const-string v1, ""

    if-eqz v0, :cond_1f

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    .line 284
    :cond_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 286
    :goto_30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 289
    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/util/Range;->upperOpen:Z

    if-eqz p0, :cond_79

    .line 290
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 292
    :cond_79
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
