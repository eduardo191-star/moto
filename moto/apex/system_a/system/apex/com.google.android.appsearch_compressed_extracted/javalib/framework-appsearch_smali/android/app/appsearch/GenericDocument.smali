.class public Landroid/app/appsearch/GenericDocument;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/GenericDocument$Builder;
    }
.end annotation


# static fields
.field public static final blacklist EMPTY:Landroid/app/appsearch/GenericDocument;

.field private static final blacklist MAX_INDEXED_PROPERTIES:I = 0x10

.field public static final blacklist PARENT_TYPES_SYNTHETIC_PROPERTY:Ljava/lang/String; = "$$__AppSearch__parentTypes"

.field private static final blacklist TAG:Ljava/lang/String; = "AppSearchGenericDocumen"


# instance fields
.field private final blacklist mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDocumentParcel(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/app/appsearch/GenericDocument$Builder;

    .line 2
    .line 3
    const-string v1, ""

    .line 4
    .line 5
    invoke-direct {v0, v1, v1, v1}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    sput-object v0, Landroid/app/appsearch/GenericDocument;->EMPTY:Landroid/app/appsearch/GenericDocument;

    .line 13
    .line 14
    return-void
.end method

.method protected constructor whitelist <init>(Landroid/app/appsearch/GenericDocument;)V
    .registers 2

    .line 13
    iget-object p1, p1, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-object v0, p1

    .line 8
    check-cast v0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 9
    .line 10
    iput-object p1, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 11
    .line 12
    return-void
.end method

.method private blacklist appendPropertyString(Ljava/lang/String;Ljava/lang/Object;Landroid/app/appsearch/util/IndentingStringBuilder;)V
    .registers 7

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    const-string p0, "\""

    .line 11
    .line 12
    invoke-virtual {p3, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0, p1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string v0, "\": ["

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 23
    .line 24
    .line 25
    instance-of p1, p2, [Landroid/app/appsearch/GenericDocument;

    .line 26
    .line 27
    const/4 v0, 0x0

    .line 28
    if-eqz p1, :cond_42

    .line 29
    .line 30
    check-cast p2, [Landroid/app/appsearch/GenericDocument;

    .line 31
    .line 32
    :goto_1f
    array-length p0, p2

    .line 33
    if-ge v0, p0, :cond_81

    .line 34
    .line 35
    const-string p0, "\n"

    .line 36
    .line 37
    invoke-virtual {p3, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p3}, Landroid/app/appsearch/util/IndentingStringBuilder;->increaseIndentLevel()Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 41
    .line 42
    .line 43
    aget-object p1, p2, v0

    .line 44
    .line 45
    invoke-virtual {p1, p3}, Landroid/app/appsearch/GenericDocument;->appendGenericDocumentString(Landroid/app/appsearch/util/IndentingStringBuilder;)V

    .line 46
    .line 47
    .line 48
    array-length p1, p2

    .line 49
    add-int/lit8 p1, p1, -0x1

    .line 50
    .line 51
    if-eq v0, p1, :cond_39

    .line 52
    .line 53
    const-string p1, ","

    .line 54
    .line 55
    invoke-virtual {p3, p1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 56
    .line 57
    .line 58
    :cond_39
    invoke-virtual {p3, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p3}, Landroid/app/appsearch/util/IndentingStringBuilder;->decreaseIndentLevel()Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 62
    .line 63
    .line 64
    add-int/lit8 v0, v0, 0x1

    .line 65
    .line 66
    goto :goto_1f

    .line 67
    :cond_42
    invoke-static {p2}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    .line 68
    .line 69
    .line 70
    move-result p1

    .line 71
    :goto_46
    if-ge v0, p1, :cond_81

    .line 72
    .line 73
    invoke-static {p2, v0}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    instance-of v2, v1, Ljava/lang/String;

    .line 78
    .line 79
    if-eqz v2, :cond_5e

    .line 80
    .line 81
    invoke-virtual {p3, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    check-cast v1, Ljava/lang/String;

    .line 86
    .line 87
    invoke-virtual {v2, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    invoke-virtual {v1, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 92
    .line 93
    .line 94
    goto :goto_75

    .line 95
    :cond_5e
    instance-of v2, v1, [B

    .line 96
    .line 97
    if-eqz v2, :cond_6c

    .line 98
    .line 99
    check-cast v1, [B

    .line 100
    .line 101
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-virtual {p3, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 106
    .line 107
    .line 108
    goto :goto_75

    .line 109
    :cond_6c
    if-eqz v1, :cond_75

    .line 110
    .line 111
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    invoke-virtual {p3, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 116
    .line 117
    .line 118
    :cond_75
    :goto_75
    add-int/lit8 v1, p1, -0x1

    .line 119
    .line 120
    if-eq v0, v1, :cond_7e

    .line 121
    .line 122
    const-string v1, ", "

    .line 123
    .line 124
    invoke-virtual {p3, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 125
    .line 126
    .line 127
    :cond_7e
    add-int/lit8 v0, v0, 0x1

    .line 128
    .line 129
    goto :goto_46

    .line 130
    :cond_81
    const-string p0, "]"

    .line 131
    .line 132
    invoke-virtual {p3, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 133
    .line 134
    .line 135
    return-void
.end method

.method public static blacklist createFromParcel(Landroid/os/Parcel;)Landroid/app/appsearch/GenericDocument;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 5
    .line 6
    const/16 v1, 0x22

    .line 7
    .line 8
    if-lt v0, v1, :cond_18

    .line 9
    .line 10
    const-class v0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-class v1, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 17
    .line 18
    invoke-virtual {p0, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 23
    .line 24
    goto :goto_24

    .line 25
    :cond_18
    const-class v0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    check-cast p0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 36
    .line 37
    :goto_24
    new-instance v0, Landroid/app/appsearch/GenericDocument;

    .line 38
    .line 39
    invoke-direct {v0, p0}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    .line 40
    .line 41
    .line 42
    return-object v0
.end method

.method private static blacklist flattenAccumulator(Ljava/util/List;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const/4 v0, 0x0

    .line 2
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 3
    instance-of v2, v1, [Ljava/lang/String;

    if-eqz v2, :cond_3e

    move v1, v0

    move v2, v1

    .line 4
    :goto_13
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_24

    .line 5
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 6
    :cond_24
    new-array v1, v2, [Ljava/lang/String;

    move v2, v0

    move v3, v2

    .line 7
    :goto_28
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_3d

    .line 8
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 9
    array-length v5, v4

    invoke-static {v4, v0, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 10
    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_3d
    return-object v1

    .line 11
    :cond_3e
    instance-of v2, v1, [J

    if-eqz v2, :cond_6f

    move v1, v0

    move v2, v1

    .line 12
    :goto_44
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_55

    .line 13
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_44

    .line 14
    :cond_55
    new-array v1, v2, [J

    move v2, v0

    move v3, v2

    .line 15
    :goto_59
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_6e

    .line 16
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [J

    .line 17
    array-length v5, v4

    invoke-static {v4, v0, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 18
    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_59

    :cond_6e
    return-object v1

    .line 19
    :cond_6f
    instance-of v2, v1, [D

    if-eqz v2, :cond_a0

    move v1, v0

    move v2, v1

    .line 20
    :goto_75
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_86

    .line 21
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [D

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_75

    .line 22
    :cond_86
    new-array v1, v2, [D

    move v2, v0

    move v3, v2

    .line 23
    :goto_8a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_9f

    .line 24
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [D

    .line 25
    array-length v5, v4

    invoke-static {v4, v0, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_8a

    :cond_9f
    return-object v1

    .line 27
    :cond_a0
    instance-of v2, v1, [Z

    if-eqz v2, :cond_d1

    move v1, v0

    move v2, v1

    .line 28
    :goto_a6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_b7

    .line 29
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Z

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_a6

    .line 30
    :cond_b7
    new-array v1, v2, [Z

    move v2, v0

    move v3, v2

    .line 31
    :goto_bb
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_d0

    .line 32
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Z

    .line 33
    array-length v5, v4

    invoke-static {v4, v0, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 34
    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_bb

    :cond_d0
    return-object v1

    .line 35
    :cond_d1
    instance-of v2, v1, [[B

    if-eqz v2, :cond_102

    move v1, v0

    move v2, v1

    .line 36
    :goto_d7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_e8

    .line 37
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[B

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_d7

    .line 38
    :cond_e8
    new-array v1, v2, [[B

    move v2, v0

    move v3, v2

    .line 39
    :goto_ec
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_101

    .line 40
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[B

    .line 41
    array-length v5, v4

    invoke-static {v4, v0, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 42
    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_ec

    :cond_101
    return-object v1

    .line 43
    :cond_102
    instance-of v2, v1, [Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    if-eqz v2, :cond_133

    move v1, v0

    move v2, v1

    .line 44
    :goto_108
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_119

    .line 45
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_108

    .line 46
    :cond_119
    new-array v1, v2, [Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    move v2, v0

    move v3, v2

    .line 47
    :goto_11d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_132

    .line 48
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 49
    array-length v5, v4

    invoke-static {v4, v0, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 50
    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_11d

    :cond_132
    return-object v1

    .line 51
    :cond_133
    const-string p0, "Unexpected property type: "

    invoke-static {v1, p0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static whitelist getMaxIndexedProperties()I
    .registers 1

    .line 1
    const/16 v0, 0x10

    .line 2
    .line 3
    return v0
.end method

.method private static blacklist getRawPropertyFromRawDocument(Landroid/app/appsearch/PropertyPath;ILjava/util/Map;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/appsearch/PropertyPath;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/app/appsearch/safeparcel/PropertyParcel;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    :goto_6
    invoke-virtual {p0}, Landroid/app/appsearch/PropertyPath;->size()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x0

    .line 12
    if-ge p1, v0, :cond_15c

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Landroid/app/appsearch/PropertyPath;->get(I)Landroid/app/appsearch/PropertyPath$PathSegment;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0}, Landroid/app/appsearch/PropertyPath$PathSegment;->getPropertyName()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    if-nez v2, :cond_1c

    .line 27
    .line 28
    return-object v1

    .line 29
    :cond_1c
    invoke-virtual {v0}, Landroid/app/appsearch/PropertyPath$PathSegment;->getPropertyIndex()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    const/4 v3, -0x1

    .line 34
    if-eq v0, v3, :cond_df

    .line 35
    .line 36
    move-object v3, v2

    .line 37
    check-cast v3, Landroid/app/appsearch/safeparcel/PropertyParcel;

    .line 38
    .line 39
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getStringValues()[Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    if-eqz v4, :cond_40

    .line 44
    .line 45
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getStringValues()[Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    if-eqz v2, :cond_3c

    .line 50
    .line 51
    array-length v3, v2

    .line 52
    if-ge v0, v3, :cond_3c

    .line 53
    .line 54
    add-int/lit8 v3, v0, 0x1

    .line 55
    .line 56
    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    goto :goto_3d

    .line 61
    :cond_3c
    move-object v0, v1

    .line 62
    :goto_3d
    move-object v2, v0

    .line 63
    goto/16 :goto_df

    .line 64
    .line 65
    :cond_40
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getLongValues()[J

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    if-eqz v4, :cond_56

    .line 70
    .line 71
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getLongValues()[J

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    if-eqz v2, :cond_3c

    .line 76
    .line 77
    array-length v3, v2

    .line 78
    if-ge v0, v3, :cond_3c

    .line 79
    .line 80
    add-int/lit8 v3, v0, 0x1

    .line 81
    .line 82
    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([JII)[J

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    goto :goto_3d

    .line 87
    :cond_56
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getDoubleValues()[D

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    if-eqz v4, :cond_6c

    .line 92
    .line 93
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getDoubleValues()[D

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    if-eqz v2, :cond_3c

    .line 98
    .line 99
    array-length v3, v2

    .line 100
    if-ge v0, v3, :cond_3c

    .line 101
    .line 102
    add-int/lit8 v3, v0, 0x1

    .line 103
    .line 104
    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([DII)[D

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    goto :goto_3d

    .line 109
    :cond_6c
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getBooleanValues()[Z

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    if-eqz v4, :cond_82

    .line 114
    .line 115
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getBooleanValues()[Z

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    if-eqz v2, :cond_3c

    .line 120
    .line 121
    array-length v3, v2

    .line 122
    if-ge v0, v3, :cond_3c

    .line 123
    .line 124
    add-int/lit8 v3, v0, 0x1

    .line 125
    .line 126
    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([ZII)[Z

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    goto :goto_3d

    .line 131
    :cond_82
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getBytesValues()[[B

    .line 132
    .line 133
    .line 134
    move-result-object v4

    .line 135
    if-eqz v4, :cond_98

    .line 136
    .line 137
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getBytesValues()[[B

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    if-eqz v2, :cond_3c

    .line 142
    .line 143
    array-length v3, v2

    .line 144
    if-ge v0, v3, :cond_3c

    .line 145
    .line 146
    add-int/lit8 v3, v0, 0x1

    .line 147
    .line 148
    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    goto :goto_3d

    .line 153
    :cond_98
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getDocumentValues()[Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 154
    .line 155
    .line 156
    move-result-object v4

    .line 157
    if-eqz v4, :cond_aa

    .line 158
    .line 159
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getDocumentValues()[Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 160
    .line 161
    .line 162
    move-result-object v2

    .line 163
    if-eqz v2, :cond_3c

    .line 164
    .line 165
    array-length v3, v2

    .line 166
    if-ge v0, v3, :cond_3c

    .line 167
    .line 168
    aget-object v0, v2, v0

    .line 169
    .line 170
    goto :goto_3d

    .line 171
    :cond_aa
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getEmbeddingValues()[Landroid/app/appsearch/EmbeddingVector;

    .line 172
    .line 173
    .line 174
    move-result-object v4

    .line 175
    if-eqz v4, :cond_c1

    .line 176
    .line 177
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getEmbeddingValues()[Landroid/app/appsearch/EmbeddingVector;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    if-eqz v2, :cond_3c

    .line 182
    .line 183
    array-length v3, v2

    .line 184
    if-ge v0, v3, :cond_3c

    .line 185
    .line 186
    add-int/lit8 v3, v0, 0x1

    .line 187
    .line 188
    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    goto/16 :goto_3d

    .line 193
    .line 194
    :cond_c1
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getBlobHandleValues()[Landroid/app/appsearch/AppSearchBlobHandle;

    .line 195
    .line 196
    .line 197
    move-result-object v4

    .line 198
    if-eqz v4, :cond_d8

    .line 199
    .line 200
    invoke-virtual {v3}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getBlobHandleValues()[Landroid/app/appsearch/AppSearchBlobHandle;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    if-eqz v2, :cond_3c

    .line 205
    .line 206
    array-length v3, v2

    .line 207
    if-ge v0, v3, :cond_3c

    .line 208
    .line 209
    add-int/lit8 v3, v0, 0x1

    .line 210
    .line 211
    invoke-static {v2, v0, v3}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    goto/16 :goto_3d

    .line 216
    .line 217
    :cond_d8
    const-string p0, "Unsupported value type: "

    .line 218
    .line 219
    invoke-static {v2, p0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    .line 221
    .line 222
    const/4 p0, 0x0

    .line 223
    return-object p0

    .line 224
    :cond_df
    :goto_df
    if-eqz v2, :cond_14e

    .line 225
    .line 226
    invoke-virtual {p0}, Landroid/app/appsearch/PropertyPath;->size()I

    .line 227
    .line 228
    .line 229
    move-result v0

    .line 230
    const/4 v3, 0x1

    .line 231
    sub-int/2addr v0, v3

    .line 232
    if-ne p1, v0, :cond_ea

    .line 233
    .line 234
    goto :goto_14e

    .line 235
    :cond_ea
    instance-of v0, v2, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 236
    .line 237
    if-eqz v0, :cond_f5

    .line 238
    .line 239
    check-cast v2, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 240
    .line 241
    invoke-virtual {v2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getPropertyMap()Ljava/util/Map;

    .line 242
    .line 243
    .line 244
    move-result-object p2

    .line 245
    goto :goto_136

    .line 246
    :cond_f5
    instance-of v0, v2, Landroid/app/appsearch/safeparcel/PropertyParcel;

    .line 247
    .line 248
    if-eqz v0, :cond_13a

    .line 249
    .line 250
    check-cast v2, Landroid/app/appsearch/safeparcel/PropertyParcel;

    .line 251
    .line 252
    invoke-virtual {v2}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getDocumentValues()[Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 253
    .line 254
    .line 255
    move-result-object v0

    .line 256
    if-eqz v0, :cond_13a

    .line 257
    .line 258
    invoke-virtual {v2}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getDocumentValues()[Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    const/4 v1, 0x0

    .line 263
    if-eqz v0, :cond_112

    .line 264
    .line 265
    array-length v2, v0

    .line 266
    if-ne v2, v3, :cond_112

    .line 267
    .line 268
    aget-object p2, v0, v1

    .line 269
    .line 270
    invoke-virtual {p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getPropertyMap()Ljava/util/Map;

    .line 271
    .line 272
    .line 273
    move-result-object p2

    .line 274
    goto :goto_136

    .line 275
    :cond_112
    if-eqz v0, :cond_136

    .line 276
    .line 277
    new-instance p2, Ljava/util/ArrayList;

    .line 278
    .line 279
    array-length v2, v0

    .line 280
    invoke-direct {p2, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 281
    .line 282
    .line 283
    array-length v2, v0

    .line 284
    :goto_11b
    if-ge v1, v2, :cond_131

    .line 285
    .line 286
    aget-object v4, v0, v1

    .line 287
    .line 288
    add-int/lit8 v5, p1, 0x1

    .line 289
    .line 290
    invoke-virtual {v4}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getPropertyMap()Ljava/util/Map;

    .line 291
    .line 292
    .line 293
    move-result-object v4

    .line 294
    invoke-static {p0, v5, v4}, Landroid/app/appsearch/GenericDocument;->getRawPropertyFromRawDocument(Landroid/app/appsearch/PropertyPath;ILjava/util/Map;)Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    move-result-object v4

    .line 298
    if-eqz v4, :cond_12e

    .line 299
    .line 300
    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 301
    .line 302
    .line 303
    :cond_12e
    add-int/lit8 v1, v1, 0x1

    .line 304
    .line 305
    goto :goto_11b

    .line 306
    :cond_131
    invoke-static {p2}, Landroid/app/appsearch/GenericDocument;->flattenAccumulator(Ljava/util/List;)Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    move-result-object p0

    .line 310
    return-object p0

    .line 311
    :cond_136
    :goto_136
    add-int/lit8 p1, p1, 0x1

    .line 312
    .line 313
    goto/16 :goto_6

    .line 314
    .line 315
    :cond_13a
    new-instance p1, Ljava/lang/StringBuilder;

    .line 316
    .line 317
    const-string p2, "Failed to apply path to document; no nested value found: "

    .line 318
    .line 319
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 323
    .line 324
    .line 325
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object p0

    .line 329
    const-string p1, "AppSearchGenericDocumen"

    .line 330
    .line 331
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    .line 333
    .line 334
    return-object v1

    .line 335
    :cond_14e
    :goto_14e
    if-eqz v2, :cond_15b

    .line 336
    .line 337
    instance-of p0, v2, Landroid/app/appsearch/safeparcel/PropertyParcel;

    .line 338
    .line 339
    if-eqz p0, :cond_15b

    .line 340
    .line 341
    check-cast v2, Landroid/app/appsearch/safeparcel/PropertyParcel;

    .line 342
    .line 343
    invoke-virtual {v2}, Landroid/app/appsearch/safeparcel/PropertyParcel;->getValues()Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object p0

    .line 347
    return-object p0

    .line 348
    :cond_15b
    return-object v2

    .line 349
    :cond_15c
    return-object v1
.end method

.method private static blacklist safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_4

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_4
    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0
    :try_end_8
    .catch Ljava/lang/ClassCastException; {:try_start_4 .. :try_end_8} :catch_9

    .line 9
    return-object p0

    .line 10
    :catch_9
    move-exception p1

    .line 11
    new-instance p2, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "Error casting to requested type for path \""

    .line 14
    .line 15
    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string p0, "\""

    .line 22
    .line 23
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    const-string p2, "AppSearchGenericDocumen"

    .line 31
    .line 32
    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    return-object v0
.end method

.method private static blacklist warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    if-le p2, v0, :cond_33

    .line 3
    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    const-string v1, "The value for \""

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    const-string p1, "\" contains "

    .line 15
    .line 16
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string p1, " elements. Only the first one will be returned from getProperty"

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string p1, "(). Try getProperty"

    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const-string p0, "Array()."

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    const-string p1, "AppSearchGenericDocumen"

    .line 48
    .line 49
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    :cond_33
    return-void
.end method


# virtual methods
.method blacklist appendGenericDocumentString(Landroid/app/appsearch/util/IndentingStringBuilder;)V
    .registers 8

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    const-string v0, "{\n"

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/app/appsearch/util/IndentingStringBuilder;->increaseIndentLevel()Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 10
    .line 11
    .line 12
    const-string v0, "namespace: \""

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getNamespace()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {v0, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    const-string v1, "\",\n"

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 29
    .line 30
    .line 31
    const-string v0, "id: \""

    .line 32
    .line 33
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-virtual {v0, v2}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-virtual {v0, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 46
    .line 47
    .line 48
    const-string v0, "score: "

    .line 49
    .line 50
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getScore()I

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    invoke-virtual {v0, v2}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/Object;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    const-string v2, ",\n"

    .line 67
    .line 68
    invoke-virtual {v0, v2}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 69
    .line 70
    .line 71
    const-string v0, "schemaType: \""

    .line 72
    .line 73
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getSchemaType()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v0, v3}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-virtual {v0, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getParentTypes()Ljava/util/List;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    const-string v1, "\n"

    .line 93
    .line 94
    if-eqz v0, :cond_6c

    .line 95
    .line 96
    const-string v3, "parentTypes: "

    .line 97
    .line 98
    invoke-virtual {p1, v3}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 99
    .line 100
    .line 101
    move-result-object v3

    .line 102
    invoke-virtual {v3, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/Object;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    invoke-virtual {v0, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 107
    .line 108
    .line 109
    :cond_6c
    const-string v0, "creationTimestampMillis: "

    .line 110
    .line 111
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 116
    .line 117
    .line 118
    move-result-wide v3

    .line 119
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 120
    .line 121
    .line 122
    move-result-object v3

    .line 123
    invoke-virtual {v0, v3}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/Object;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-virtual {v0, v2}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 128
    .line 129
    .line 130
    const-string v0, "timeToLiveMillis: "

    .line 131
    .line 132
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getTtlMillis()J

    .line 137
    .line 138
    .line 139
    move-result-wide v3

    .line 140
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 141
    .line 142
    .line 143
    move-result-object v3

    .line 144
    invoke-virtual {v0, v3}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/Object;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    invoke-virtual {v0, v2}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 149
    .line 150
    .line 151
    const-string v0, "properties: {\n"

    .line 152
    .line 153
    invoke-virtual {p1, v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 154
    .line 155
    .line 156
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getPropertyNames()Ljava/util/Set;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    const/4 v3, 0x0

    .line 161
    new-array v4, v3, [Ljava/lang/String;

    .line 162
    .line 163
    invoke-interface {v0, v4}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    check-cast v0, [Ljava/lang/String;

    .line 168
    .line 169
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 170
    .line 171
    .line 172
    :goto_ab
    array-length v4, v0

    .line 173
    if-ge v3, v4, :cond_cd

    .line 174
    .line 175
    aget-object v4, v0, v3

    .line 176
    .line 177
    invoke-virtual {p0, v4}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v4

    .line 181
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    invoke-virtual {p1}, Landroid/app/appsearch/util/IndentingStringBuilder;->increaseIndentLevel()Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 185
    .line 186
    .line 187
    aget-object v5, v0, v3

    .line 188
    .line 189
    invoke-direct {p0, v5, v4, p1}, Landroid/app/appsearch/GenericDocument;->appendPropertyString(Ljava/lang/String;Ljava/lang/Object;Landroid/app/appsearch/util/IndentingStringBuilder;)V

    .line 190
    .line 191
    .line 192
    array-length v4, v0

    .line 193
    add-int/lit8 v4, v4, -0x1

    .line 194
    .line 195
    if-eq v3, v4, :cond_c7

    .line 196
    .line 197
    invoke-virtual {p1, v2}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 198
    .line 199
    .line 200
    :cond_c7
    invoke-virtual {p1}, Landroid/app/appsearch/util/IndentingStringBuilder;->decreaseIndentLevel()Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 201
    .line 202
    .line 203
    add-int/lit8 v3, v3, 0x1

    .line 204
    .line 205
    goto :goto_ab

    .line 206
    :cond_cd
    invoke-virtual {p1, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 207
    .line 208
    .line 209
    const-string p0, "}"

    .line 210
    .line 211
    invoke-virtual {p1, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 212
    .line 213
    .line 214
    invoke-virtual {p1}, Landroid/app/appsearch/util/IndentingStringBuilder;->decreaseIndentLevel()Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 215
    .line 216
    .line 217
    invoke-virtual {p1, v1}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 218
    .line 219
    .line 220
    invoke-virtual {p1, p0}, Landroid/app/appsearch/util/IndentingStringBuilder;->append(Ljava/lang/String;)Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 221
    .line 222
    .line 223
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    if-ne p0, p1, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_4
    instance-of v0, p1, Landroid/app/appsearch/GenericDocument;

    .line 6
    .line 7
    if-nez v0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_a
    check-cast p1, Landroid/app/appsearch/GenericDocument;

    .line 12
    .line 13
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 14
    .line 15
    iget-object p1, p1, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method

.method public whitelist getCreationTimestampMillis()J
    .registers 3

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getCreationTimestampMillis()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public blacklist getDocumentParcel()Landroid/app/appsearch/safeparcel/GenericDocumentParcel;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist getId()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getId()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public whitelist getNamespace()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getNamespace()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public blacklist getParentTypes()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getParentTypes()Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public whitelist getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/app/appsearch/PropertyPath;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Landroid/app/appsearch/PropertyPath;-><init>(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getPropertyMap()Ljava/util/Map;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-static {v0, v1, p0}, Landroid/app/appsearch/GenericDocument;->getRawPropertyFromRawDocument(Landroid/app/appsearch/PropertyPath;ILjava/util/Map;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    instance-of v0, p0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 21
    .line 22
    if-eqz v0, :cond_23

    .line 23
    .line 24
    new-instance p1, Landroid/app/appsearch/GenericDocument;

    .line 25
    .line 26
    check-cast p0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 27
    .line 28
    invoke-direct {p1, p0}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    .line 29
    .line 30
    .line 31
    filled-new-array {p1}, [Landroid/app/appsearch/GenericDocument;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :cond_23
    instance-of v0, p0, [Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 37
    .line 38
    if-eqz v0, :cond_5a

    .line 39
    .line 40
    check-cast p0, [Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 41
    .line 42
    array-length v0, p0

    .line 43
    new-array v0, v0, [Landroid/app/appsearch/GenericDocument;

    .line 44
    .line 45
    :goto_2c
    array-length v2, p0

    .line 46
    if-ge v1, v2, :cond_59

    .line 47
    .line 48
    aget-object v2, p0, v1

    .line 49
    .line 50
    if-nez v2, :cond_4f

    .line 51
    .line 52
    new-instance v2, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    const-string v3, "The inner parcel is null at "

    .line 55
    .line 56
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    const-string v3, ", for path: "

    .line 63
    .line 64
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    const-string v3, "AppSearchGenericDocumen"

    .line 75
    .line 76
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    goto :goto_56

    .line 80
    :cond_4f
    new-instance v3, Landroid/app/appsearch/GenericDocument;

    .line 81
    .line 82
    invoke-direct {v3, v2}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    .line 83
    .line 84
    .line 85
    aput-object v3, v0, v1

    .line 86
    .line 87
    :goto_56
    add-int/lit8 v1, v1, 0x1

    .line 88
    .line 89
    goto :goto_2c

    .line 90
    :cond_59
    return-object v0

    .line 91
    :cond_5a
    return-object p0
.end method

.method public whitelist getPropertyBlobHandle(Ljava/lang/String;)Landroid/app/appsearch/AppSearchBlobHandle;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyBlobHandleArray(Ljava/lang/String;)[Landroid/app/appsearch/AppSearchBlobHandle;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_17

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_17

    .line 14
    :cond_d
    const-string v0, "BlobHandle"

    .line 15
    .line 16
    array-length v1, p0

    .line 17
    invoke-static {v0, p1, v1}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    aget-object p0, p0, p1

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    :goto_17
    const/4 p0, 0x0

    .line 25
    return-object p0
.end method

.method public whitelist getPropertyBlobHandleArray(Ljava/lang/String;)[Landroid/app/appsearch/AppSearchBlobHandle;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [Landroid/app/appsearch/AppSearchBlobHandle;

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [Landroid/app/appsearch/AppSearchBlobHandle;

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getPropertyBoolean(Ljava/lang/String;)Z
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyBooleanArray(Ljava/lang/String;)[Z

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const/4 v0, 0x0

    .line 9
    if-eqz p0, :cond_17

    .line 10
    .line 11
    array-length v1, p0

    .line 12
    if-nez v1, :cond_e

    .line 13
    .line 14
    goto :goto_17

    .line 15
    :cond_e
    const-string v1, "Boolean"

    .line 16
    .line 17
    array-length v2, p0

    .line 18
    invoke-static {v1, p1, v2}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 19
    .line 20
    .line 21
    aget-boolean p0, p0, v0

    .line 22
    .line 23
    return p0

    .line 24
    :cond_17
    :goto_17
    return v0
.end method

.method public whitelist getPropertyBooleanArray(Ljava/lang/String;)[Z
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [Z

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [Z

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getPropertyBytes(Ljava/lang/String;)[B
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyBytesArray(Ljava/lang/String;)[[B

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_17

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_17

    .line 14
    :cond_d
    const-string v0, "ByteArray"

    .line 15
    .line 16
    array-length v1, p0

    .line 17
    invoke-static {v0, p1, v1}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    aget-object p0, p0, p1

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    :goto_17
    const/4 p0, 0x0

    .line 25
    return-object p0
.end method

.method public whitelist getPropertyBytesArray(Ljava/lang/String;)[[B
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [[B

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [[B

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getPropertyDocument(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyDocumentArray(Ljava/lang/String;)[Landroid/app/appsearch/GenericDocument;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_17

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_17

    .line 14
    :cond_d
    const-string v0, "Document"

    .line 15
    .line 16
    array-length v1, p0

    .line 17
    invoke-static {v0, p1, v1}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    aget-object p0, p0, p1

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    :goto_17
    const/4 p0, 0x0

    .line 25
    return-object p0
.end method

.method public whitelist getPropertyDocumentArray(Ljava/lang/String;)[Landroid/app/appsearch/GenericDocument;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [Landroid/app/appsearch/GenericDocument;

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [Landroid/app/appsearch/GenericDocument;

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getPropertyDouble(Ljava/lang/String;)D
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyDoubleArray(Ljava/lang/String;)[D

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_17

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_17

    .line 14
    :cond_d
    const-string v0, "Double"

    .line 15
    .line 16
    array-length v1, p0

    .line 17
    invoke-static {v0, p1, v1}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    aget-wide p0, p0, p1

    .line 22
    .line 23
    return-wide p0

    .line 24
    :cond_17
    :goto_17
    const-wide/16 p0, 0x0

    .line 25
    .line 26
    return-wide p0
.end method

.method public whitelist getPropertyDoubleArray(Ljava/lang/String;)[D
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [D

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [D

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getPropertyEmbedding(Ljava/lang/String;)Landroid/app/appsearch/EmbeddingVector;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyEmbeddingArray(Ljava/lang/String;)[Landroid/app/appsearch/EmbeddingVector;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_17

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_17

    .line 14
    :cond_d
    const-string v0, "Embedding"

    .line 15
    .line 16
    array-length v1, p0

    .line 17
    invoke-static {v0, p1, v1}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    aget-object p0, p0, p1

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    :goto_17
    const/4 p0, 0x0

    .line 25
    return-object p0
.end method

.method public whitelist getPropertyEmbeddingArray(Ljava/lang/String;)[Landroid/app/appsearch/EmbeddingVector;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [Landroid/app/appsearch/EmbeddingVector;

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [Landroid/app/appsearch/EmbeddingVector;

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getPropertyLong(Ljava/lang/String;)J
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyLongArray(Ljava/lang/String;)[J

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_17

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_17

    .line 14
    :cond_d
    const-string v0, "Long"

    .line 15
    .line 16
    array-length v1, p0

    .line 17
    invoke-static {v0, p1, v1}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    aget-wide p0, p0, p1

    .line 22
    .line 23
    return-wide p0

    .line 24
    :cond_17
    :goto_17
    const-wide/16 p0, 0x0

    .line 25
    .line 26
    return-wide p0
.end method

.method public whitelist getPropertyLongArray(Ljava/lang/String;)[J
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [J

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [J

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getPropertyNames()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getPropertyNames()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public whitelist getPropertyString(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getPropertyStringArray(Ljava/lang/String;)[Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_17

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_17

    .line 14
    :cond_d
    const-string v0, "String"

    .line 15
    .line 16
    array-length v1, p0

    .line 17
    invoke-static {v0, p1, v1}, Landroid/app/appsearch/GenericDocument;->warnIfSinglePropertyTooLong(Ljava/lang/String;Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    aget-object p0, p0, p1

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    :goto_17
    const/4 p0, 0x0

    .line 25
    return-object p0
.end method

.method public whitelist getPropertyStringArray(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-class v0, [Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {p1, p0, v0}, Landroid/app/appsearch/GenericDocument;->safeCastProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, [Ljava/lang/String;

    .line 15
    .line 16
    return-object p0
.end method

.method public whitelist getSchemaType()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getSchemaType()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public whitelist getScore()I
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getScore()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public whitelist getTtlMillis()J
    .registers 3

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->getTtlMillis()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 1
    new-instance v0, Landroid/app/appsearch/util/IndentingStringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/util/IndentingStringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/appsearch/GenericDocument;->appendGenericDocumentString(Landroid/app/appsearch/util/IndentingStringBuilder;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/app/appsearch/util/IndentingStringBuilder;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public final blacklist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument;->mDocumentParcel:Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 5
    .line 6
    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
