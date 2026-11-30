.class public final Ljava/util/regex/Pattern;
.super Ljava/lang/Object;
.source "Pattern.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final blacklist ALL_FLAGS:I = 0x7f

.field public static final whitelist test-api CANON_EQ:I = 0x80

.field public static final whitelist test-api CASE_INSENSITIVE:I = 0x2

.field public static final whitelist test-api COMMENTS:I = 0x4

.field public static final whitelist test-api DOTALL:I = 0x20

.field private static final greylist-max-o FASTSPLIT_METACHARACTERS:Ljava/lang/String; = "\\?*+[](){}^$.|"

.field public static final whitelist test-api LITERAL:I = 0x10

.field public static final whitelist test-api MULTILINE:I = 0x8

.field public static final blacklist SPLIT_AS_STREAM_RETURNS_SINGLE_EMPTY_STRING:J = 0x11376e21L

.field public static final whitelist test-api UNICODE_CASE:I = 0x40

.field public static final whitelist test-api UNICODE_CHARACTER_CLASS:I = 0x100

.field public static final whitelist test-api UNIX_LINES:I = 0x1

.field private static final whitelist serialVersionUID:J = 0x4667d56b6e49020dL


# instance fields
.field private final greylist-max-o flags:I

.field transient blacklist nativePattern:Lcom/android/icu/util/regex/PatternNative;

.field private final greylist-max-o pattern:Ljava/lang/String;


# direct methods
.method public static synthetic blacklist $r8$lambda$NUQq-hQpjFGmDTjWbkLuWUG4zEE(Ljava/util/regex/Pattern;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/regex/Pattern;->lambda$asPredicate$0(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$kfp4c-7L1auD_WycRhsoLemecG4(Ljava/util/regex/Pattern;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/regex/Pattern;->lambda$asMatchPredicate$1(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private constructor greylist-max-o <init>(Ljava/lang/String;I)V
    .registers 6
    .param p1, "p"    # Ljava/lang/String;
    .param p2, "f"    # I

    .line 1371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1373
    and-int/lit16 v0, p2, 0x80

    if-nez v0, :cond_3a

    .line 1376
    and-int/lit16 v0, p2, 0x100

    if-nez v0, :cond_32

    .line 1380
    and-int/lit8 v0, p2, -0x80

    if-nez v0, :cond_17

    .line 1384
    iput-object p1, p0, Ljava/util/regex/Pattern;->pattern:Ljava/lang/String;

    .line 1385
    iput p2, p0, Ljava/util/regex/Pattern;->flags:I

    .line 1413
    invoke-direct {p0}, Ljava/util/regex/Pattern;->compile()V

    .line 1415
    return-void

    .line 1381
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown flag 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1382
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1377
    :cond_32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "UNICODE_CHARACTER_CLASS flag not supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1374
    :cond_3a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "CANON_EQ flag isn\'t supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    .registers 3
    .param p0, "regex"    # Ljava/lang/String;

    .line 915
    new-instance v0, Ljava/util/regex/Pattern;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/util/regex/Pattern;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method public static whitelist test-api compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    .registers 3
    .param p0, "regex"    # Ljava/lang/String;
    .param p1, "flags"    # I

    .line 941
    new-instance v0, Ljava/util/regex/Pattern;

    invoke-direct {v0, p0, p1}, Ljava/util/regex/Pattern;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method private greylist-max-o compile()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/regex/PatternSyntaxException;
        }
    .end annotation

    .line 3515
    iget-object v0, p0, Ljava/util/regex/Pattern;->pattern:Ljava/lang/String;

    if-eqz v0, :cond_1d

    .line 3519
    iget-object v0, p0, Ljava/util/regex/Pattern;->pattern:Ljava/lang/String;

    .line 3520
    .local v0, "icuPattern":Ljava/lang/String;
    iget v1, p0, Ljava/util/regex/Pattern;->flags:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_12

    .line 3521
    iget-object v1, p0, Ljava/util/regex/Pattern;->pattern:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3526
    :cond_12
    iget v1, p0, Ljava/util/regex/Pattern;->flags:I

    and-int/lit8 v1, v1, 0x2f

    .line 3527
    .local v1, "icuFlags":I
    invoke-static {v0, v1}, Lcom/android/icu/util/regex/PatternNative;->create(Ljava/lang/String;I)Lcom/android/icu/util/regex/PatternNative;

    move-result-object v2

    iput-object v2, p0, Ljava/util/regex/Pattern;->nativePattern:Lcom/android/icu/util/regex/PatternNative;

    .line 3528
    return-void

    .line 3516
    .end local v0    # "icuPattern":Ljava/lang/String;
    .end local v1    # "icuFlags":I
    :cond_1d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "pattern == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static greylist-max-o fastSplit(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;
    .registers 12
    .param p0, "re"    # Ljava/lang/String;
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "limit"    # I

    .line 1183
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 1184
    .local v0, "len":I
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1185
    return-object v1

    .line 1187
    :cond_8
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1188
    .local v2, "ch":C
    const-string v3, "\\?*+[](){}^$.|"

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ne v0, v5, :cond_21

    .line 1189
    invoke-static {v2}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 1191
    return-object v1

    .line 1192
    :cond_1a
    invoke-virtual {v3, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-eq v3, v4, :cond_33

    .line 1194
    return-object v1

    .line 1197
    :cond_21
    const/4 v6, 0x2

    if-ne v0, v6, :cond_8f

    const/16 v6, 0x5c

    if-ne v2, v6, :cond_8f

    .line 1200
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1201
    invoke-virtual {v3, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ne v3, v4, :cond_33

    .line 1202
    return-object v1

    .line 1212
    :cond_33
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 1213
    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1217
    :cond_40
    const/4 v1, 0x0

    .line 1218
    .local v1, "separatorCount":I
    const/4 v3, 0x0

    .line 1220
    .local v3, "begin":I
    :goto_42
    add-int/lit8 v5, v1, 0x1

    nop

    if-eq v5, p2, :cond_53

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    move v6, v5

    .local v6, "end":I
    if-eq v5, v4, :cond_53

    .line 1221
    add-int/lit8 v1, v1, 0x1

    .line 1222
    add-int/lit8 v3, v6, 0x1

    goto :goto_42

    .line 1224
    .end local v6    # "end":I
    :cond_53
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    .line 1225
    .local v5, "lastPartEnd":I
    if-nez p2, :cond_70

    if-ne v3, v5, :cond_70

    .line 1227
    if-ne v1, v5, :cond_60

    .line 1229
    sget-object v4, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    return-object v4

    .line 1233
    :cond_60
    add-int/2addr v3, v4

    .line 1234
    add-int/lit8 v6, v3, -0x1

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v6, v2, :cond_60

    .line 1236
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    sub-int/2addr v1, v4

    .line 1237
    move v5, v3

    .line 1241
    :cond_70
    add-int/lit8 v4, v1, 0x1

    new-array v4, v4, [Ljava/lang/String;

    .line 1242
    .local v4, "result":[Ljava/lang/String;
    const/4 v3, 0x0

    .line 1243
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_76
    if-eq v6, v1, :cond_87

    .line 1244
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 1245
    .local v7, "end":I
    invoke-virtual {p1, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v4, v6

    .line 1246
    add-int/lit8 v3, v7, 0x1

    .line 1243
    add-int/lit8 v6, v6, 0x1

    goto :goto_76

    .end local v7    # "end":I
    :cond_87
    nop

    .line 1249
    .end local v6    # "i":I
    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v1

    .line 1250
    return-object v4

    .line 1205
    .end local v1    # "separatorCount":I
    .end local v3    # "begin":I
    .end local v4    # "result":[Ljava/lang/String;
    .end local v5    # "lastPartEnd":I
    :cond_8f
    return-object v1
.end method

.method private synthetic blacklist lambda$asMatchPredicate$1(Ljava/lang/String;)Z
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 5668
    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    return v0
.end method

.method private synthetic blacklist lambda$asPredicate$0(Ljava/lang/String;)Z
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 5648
    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    return v0
.end method

.method public static whitelist test-api matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    .registers 5
    .param p0, "regex"    # Ljava/lang/String;
    .param p1, "input"    # Ljava/lang/CharSequence;

    .line 1025
    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 1026
    .local v0, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 1027
    .local v1, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    return v2
.end method

.method public static whitelist test-api quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p0, "s"    # Ljava/lang/String;

    .line 1307
    const-string v0, "\\E"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 1308
    .local v1, "slashEIndex":I
    const-string v2, "\\Q"

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1e

    .line 1309
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1311
    :cond_1e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    .line 1312
    .local v4, "lenHint":I
    const v5, 0x7ffffff7

    sub-int v6, v5, v4

    if-ge v4, v6, :cond_2c

    .line 1313
    shl-int/lit8 v5, v4, 0x1

    goto :goto_2d

    :cond_2c
    nop

    .line 1315
    .end local v4    # "lenHint":I
    .local v5, "lenHint":I
    :goto_2d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1316
    .local v4, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1317
    const/4 v2, 0x0

    .line 1319
    .local v2, "current":I
    :cond_36
    invoke-virtual {v4, p0, v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1320
    const-string v6, "\\E\\\\E\\Q"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1321
    add-int/lit8 v2, v1, 0x2

    .line 1322
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    move v1, v6

    if-ne v6, v3, :cond_36

    .line 1324
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v4, p0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1325
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1326
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1324
    return-object v0
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .param p1, "s"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 1338
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 1360
    invoke-direct {p0}, Ljava/util/regex/Pattern;->compile()V

    .line 1361
    return-void
.end method


# virtual methods
.method public whitelist test-api asMatchPredicate()Ljava/util/function/Predicate;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5668
    new-instance v0, Ljava/util/regex/Pattern$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Ljava/util/regex/Pattern$$ExternalSyntheticLambda1;-><init>(Ljava/util/regex/Pattern;)V

    return-object v0
.end method

.method public whitelist test-api asPredicate()Ljava/util/function/Predicate;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5648
    new-instance v0, Ljava/util/regex/Pattern$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Ljava/util/regex/Pattern$$ExternalSyntheticLambda0;-><init>(Ljava/util/regex/Pattern;)V

    return-object v0
.end method

.method public whitelist test-api flags()I
    .registers 2

    .line 995
    iget v0, p0, Ljava/util/regex/Pattern;->flags:I

    return v0
.end method

.method public whitelist test-api matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    .registers 3
    .param p1, "input"    # Ljava/lang/CharSequence;

    .line 983
    new-instance v0, Ljava/util/regex/Matcher;

    invoke-direct {v0, p0, p1}, Ljava/util/regex/Matcher;-><init>(Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)V

    .line 984
    .local v0, "m":Ljava/util/regex/Matcher;
    return-object v0
.end method

.method public whitelist test-api pattern()Ljava/lang/String;
    .registers 2

    .line 950
    iget-object v0, p0, Ljava/util/regex/Pattern;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    .registers 3
    .param p1, "input"    # Ljava/lang/CharSequence;

    .line 1289
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;I)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api split(Ljava/lang/CharSequence;I)[Ljava/lang/String;
    .registers 11
    .param p1, "input"    # Ljava/lang/CharSequence;
    .param p2, "limit"    # I

    .line 1114
    iget-object v0, p0, Ljava/util/regex/Pattern;->pattern:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Ljava/util/regex/Pattern;->fastSplit(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 1115
    .local v0, "fast":[Ljava/lang/String;
    if-eqz v0, :cond_d

    .line 1116
    return-object v0

    .line 1119
    :cond_d
    const/4 v1, 0x0

    .line 1120
    .local v1, "index":I
    const/4 v2, 0x0

    if-lez p2, :cond_13

    const/4 v3, 0x1

    goto :goto_14

    :cond_13
    move v3, v2

    .line 1121
    .local v3, "matchLimited":Z
    :goto_14
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1122
    .local v4, "matchList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 1125
    .local v5, "m":Ljava/util/regex/Matcher;
    :goto_1d
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_7e

    .line 1126
    if-eqz v3, :cond_2d

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v7, p2, -0x1

    if-ge v6, v7, :cond_2e

    :cond_2d
    goto :goto_4b

    .line 1141
    :cond_2e
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v7, p2, -0x1

    if-ne v6, v7, :cond_7d

    .line 1142
    nop

    .line 1143
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    .line 1142
    invoke-interface {p1, v1, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    .line 1143
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1144
    .local v6, "match":Ljava/lang/String;
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1145
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    .line 1146
    .end local v6    # "match":Ljava/lang/String;
    goto :goto_1d

    .line 1127
    :goto_4b
    if-nez v1, :cond_6a

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->start()I

    move-result v6

    if-ne v1, v6, :cond_6a

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->start()I

    move-result v6

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->end()I

    move-result v7

    if-ne v6, v7, :cond_6a

    .line 1132
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v6

    invoke-virtual {v6}, Ldalvik/system/VMRuntime;->getTargetSdkVersion()I

    move-result v6

    .line 1133
    .local v6, "targetSdkVersion":I
    const/16 v7, 0x1c

    if-le v6, v7, :cond_6a

    .line 1134
    goto :goto_1d

    .line 1138
    .end local v6    # "targetSdkVersion":I
    :cond_6a
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->start()I

    move-result v6

    invoke-interface {p1, v1, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1139
    .local v6, "match":Ljava/lang/String;
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1140
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    .line 1141
    .end local v6    # "match":Ljava/lang/String;
    :cond_7d
    goto :goto_1d

    .line 1150
    :cond_7e
    if-nez v1, :cond_89

    .line 1151
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1154
    :cond_89
    if-eqz v3, :cond_91

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v6, p2, :cond_a0

    .line 1155
    :cond_91
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-interface {p1, v1, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1158
    :cond_a0
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 1159
    .local v6, "resultSize":I
    nop

    nop

    if-nez p2, :cond_bb

    .line 1160
    :goto_a8
    if-lez v6, :cond_bb

    add-int/lit8 v7, v6, -0x1

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_bb

    .line 1161
    add-int/lit8 v6, v6, -0x1

    goto :goto_a8

    .line 1162
    :cond_bb
    new-array v7, v6, [Ljava/lang/String;

    .line 1163
    .local v7, "result":[Ljava/lang/String;
    invoke-virtual {v4, v2, v6}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    return-object v2
.end method

.method public whitelist test-api splitAsStream(Ljava/lang/CharSequence;)Ljava/util/stream/Stream;
    .registers 4
    .param p1, "input"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5777
    new-instance v0, Ljava/util/regex/Pattern$1MatcherIterator;

    invoke-direct {v0, p0, p1}, Ljava/util/regex/Pattern$1MatcherIterator;-><init>(Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)V

    const/16 v1, 0x110

    invoke-static {v0, v1}, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 962
    iget-object v0, p0, Ljava/util/regex/Pattern;->pattern:Ljava/lang/String;

    return-object v0
.end method
