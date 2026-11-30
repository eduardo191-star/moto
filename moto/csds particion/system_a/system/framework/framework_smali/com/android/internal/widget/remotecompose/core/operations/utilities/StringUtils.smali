.class public Lcom/android/internal/widget/remotecompose/core/operations/utilities/StringUtils;
.super Ljava/lang/Object;
.source "StringUtils.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist floatToString(FIICC)Ljava/lang/String;
    .registers 15
    .param p0, "value"    # F
    .param p1, "beforeDecimalPoint"    # I
    .param p2, "afterDecimalPoint"    # I
    .param p3, "pre"    # C
    .param p4, "post"    # C

    .line 41
    float-to-int v0, p0

    .line 42
    .local v0, "integerPart":I
    const/high16 v1, 0x3f800000    # 1.0f

    rem-float v1, p0, v1

    .line 45
    .local v1, "fractionalPart":F
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 46
    .local v2, "integerPartString":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    .line 47
    .local v3, "iLen":I
    if-ge v3, p1, :cond_2f

    .line 48
    sub-int v4, p1, v3

    .line 49
    .local v4, "spacesToPad":I
    if-eqz p3, :cond_38

    .line 50
    new-array v5, v4, [C

    .line 51
    .local v5, "pad":[C
    invoke-static {v5, p3}, Ljava/util/Arrays;->fill([CC)V

    .line 52
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v5}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_38

    .line 56
    .end local v4    # "spacesToPad":I
    .end local v5    # "pad":[C
    :cond_2f
    if-le v3, p1, :cond_38

    .line 57
    sub-int v4, v3, p1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_39

    .line 56
    :cond_38
    :goto_38
    nop

    .line 59
    :goto_39
    if-nez p2, :cond_3c

    .line 60
    return-object v2

    .line 64
    :cond_3c
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3d
    if-ge v4, p2, :cond_45

    .line 65
    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v1, v5

    .line 64
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    .line 68
    .end local v4    # "i":I
    :cond_45
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-float v1, v4

    .line 70
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_4b
    if-ge v4, p2, :cond_58

    .line 71
    float-to-double v5, v1

    const-wide v7, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v5, v7

    double-to-float v1, v5

    .line 70
    add-int/lit8 v4, v4, 0x1

    goto :goto_4b

    .line 74
    .end local v4    # "i":I
    :cond_58
    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v4

    .line 75
    .local v4, "fact":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v6, p2, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x2

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 76
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    .line 77
    .local v5, "trim":I
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_75
    if-ltz v6, :cond_85

    .line 78
    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x30

    if-eq v7, v8, :cond_80

    .line 79
    goto :goto_85

    .line 81
    :cond_80
    add-int/lit8 v5, v5, -0x1

    .line 77
    add-int/lit8 v6, v6, -0x1

    goto :goto_75

    .line 83
    .end local v6    # "i":I
    :cond_85
    :goto_85
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-eq v5, v6, :cond_90

    .line 84
    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 86
    :cond_90
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    .line 87
    .local v6, "len":I
    if-eqz p4, :cond_b5

    if-ge v6, p2, :cond_b5

    .line 88
    sub-int v7, p2, v6

    new-array v7, v7, [C

    .line 89
    .local v7, "c":[C
    invoke-static {v7, p4}, Ljava/util/Arrays;->fill([CC)V

    .line 90
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    new-instance v9, Ljava/lang/String;

    invoke-direct {v9, v7}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 93
    .end local v7    # "c":[C
    :cond_b5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7
.end method
