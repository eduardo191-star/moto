.class public Landroid/icu/impl/locale/LocaleValidityChecker;
.super Ljava/lang/Object;
.source "LocaleValidityChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/locale/LocaleValidityChecker$Where;,
        Landroid/icu/impl/locale/LocaleValidityChecker$SpecialCase;
    }
.end annotation


# static fields
.field static final blacklist REGULAR_ONLY:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/icu/impl/ValidIdentifiers$Datasubtype;",
            ">;"
        }
    .end annotation
.end field

.field static final blacklist REORDERING_EXCLUDE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final blacklist REORDERING_INCLUDE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static blacklist SEPARATOR:Ljava/util/regex/Pattern;

.field private static final blacklist VALID_X:Ljava/util/regex/Pattern;


# instance fields
.field private final blacklist allowsDeprecated:Z

.field private final blacklist datasubtypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/icu/impl/ValidIdentifiers$Datasubtype;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 8

    .line 69
    const-string v0, "[-_]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/icu/impl/locale/LocaleValidityChecker;->SEPARATOR:Ljava/util/regex/Pattern;

    .line 72
    const-string v0, "[a-zA-Z0-9]{2,8}(-[a-zA-Z0-9]{2,8})*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/icu/impl/locale/LocaleValidityChecker;->VALID_X:Ljava/util/regex/Pattern;

    .line 296
    new-instance v0, Ljava/util/HashSet;

    const-string v6, "others"

    const-string v7, "zzzz"

    const-string v1, "space"

    const-string v2, "punct"

    const-string v3, "symbol"

    const-string v4, "currency"

    const-string v5, "digit"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Landroid/icu/impl/locale/LocaleValidityChecker;->REORDERING_INCLUDE:Ljava/util/Set;

    .line 297
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "zinh"

    const-string v2, "zyyy"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Landroid/icu/impl/locale/LocaleValidityChecker;->REORDERING_EXCLUDE:Ljava/util/Set;

    .line 298
    sget-object v0, Landroid/icu/impl/ValidIdentifiers$Datasubtype;->regular:Landroid/icu/impl/ValidIdentifiers$Datasubtype;

    invoke-static {v0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Landroid/icu/impl/locale/LocaleValidityChecker;->REGULAR_ONLY:Ljava/util/Set;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/icu/impl/ValidIdentifiers$Datasubtype;",
            ">;)V"
        }
    .end annotation

    .line 52
    .local p1, "datasubtypes":Ljava/util/Set;, "Ljava/util/Set<Landroid/icu/impl/ValidIdentifiers$Datasubtype;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->datasubtypes:Ljava/util/Set;

    .line 54
    sget-object v0, Landroid/icu/impl/ValidIdentifiers$Datasubtype;->deprecated:Landroid/icu/impl/ValidIdentifiers$Datasubtype;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->allowsDeprecated:Z

    .line 55
    return-void
.end method

.method public varargs constructor blacklist <init>([Landroid/icu/impl/ValidIdentifiers$Datasubtype;)V
    .registers 4
    .param p1, "datasubtypes"    # [Landroid/icu/impl/ValidIdentifiers$Datasubtype;

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->datasubtypes:Ljava/util/Set;

    .line 59
    iget-object v0, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->datasubtypes:Ljava/util/Set;

    sget-object v1, Landroid/icu/impl/ValidIdentifiers$Datasubtype;->deprecated:Landroid/icu/impl/ValidIdentifiers$Datasubtype;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->allowsDeprecated:Z

    .line 60
    return-void
.end method

.method private blacklist isScriptReorder(Ljava/lang/String;)Z
    .registers 6
    .param p1, "subtag"    # Ljava/lang/String;

    .line 304
    invoke-static {p1}, Landroid/icu/impl/locale/AsciiUtil;->toLowerString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 305
    sget-object v0, Landroid/icu/impl/locale/LocaleValidityChecker;->REORDERING_INCLUDE:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_e

    .line 306
    return v1

    .line 307
    :cond_e
    sget-object v0, Landroid/icu/impl/locale/LocaleValidityChecker;->REORDERING_EXCLUDE:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    .line 308
    return v2

    .line 310
    :cond_18
    sget-object v0, Landroid/icu/impl/ValidIdentifiers$Datatype;->script:Landroid/icu/impl/ValidIdentifiers$Datatype;

    sget-object v3, Landroid/icu/impl/locale/LocaleValidityChecker;->REGULAR_ONLY:Ljava/util/Set;

    invoke-static {v0, v3, p1}, Landroid/icu/impl/ValidIdentifiers;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/util/Set;Ljava/lang/String;)Landroid/icu/impl/ValidIdentifiers$Datasubtype;

    move-result-object v0

    if-eqz v0, :cond_23

    goto :goto_24

    :cond_23
    move v1, v2

    :goto_24
    return v1
.end method

.method private blacklist isSubdivision(Landroid/icu/util/ULocale;Ljava/lang/String;)Z
    .registers 8
    .param p1, "locale"    # Landroid/icu/util/ULocale;
    .param p2, "subtag"    # Ljava/lang/String;

    .line 276
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ge v0, v2, :cond_9

    .line 277
    return v1

    .line 279
    :cond_9
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x39

    if-gt v0, v3, :cond_12

    goto :goto_13

    :cond_12
    const/4 v2, 0x2

    :goto_13
    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 280
    .local v0, "region":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 281
    .local v2, "subdivision":Ljava/lang/String;
    sget-object v3, Landroid/icu/impl/ValidIdentifiers$Datatype;->subdivision:Landroid/icu/impl/ValidIdentifiers$Datatype;

    iget-object v4, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->datasubtypes:Ljava/util/Set;

    invoke-static {v3, v4, v0, v2}, Landroid/icu/impl/ValidIdentifiers;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Landroid/icu/impl/ValidIdentifiers$Datasubtype;

    move-result-object v3

    if-nez v3, :cond_2a

    .line 282
    return v1

    .line 285
    :cond_2a
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v3

    .line 286
    .local v3, "localeRegion":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 287
    invoke-static {p1}, Landroid/icu/util/ULocale;->addLikelySubtags(Landroid/icu/util/ULocale;)Landroid/icu/util/ULocale;

    move-result-object v4

    .line 288
    .local v4, "max":Landroid/icu/util/ULocale;
    invoke-virtual {v4}, Landroid/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v3

    .line 290
    .end local v4    # "max":Landroid/icu/util/ULocale;
    :cond_3c
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_43

    .line 291
    return v1

    .line 293
    :cond_43
    const/4 v1, 0x1

    return v1
.end method

.method private blacklist isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z
    .registers 6
    .param p1, "datatype"    # Landroid/icu/impl/ValidIdentifiers$Datatype;
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "where"    # Landroid/icu/impl/locale/LocaleValidityChecker$Where;

    .line 344
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 345
    return v1

    .line 357
    :cond_8
    sget-object v0, Landroid/icu/impl/ValidIdentifiers$Datatype;->variant:Landroid/icu/impl/ValidIdentifiers$Datatype;

    if-ne p1, v0, :cond_15

    const-string v0, "posix"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 358
    return v1

    .line 361
    :cond_15
    iget-object v0, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->datasubtypes:Ljava/util/Set;

    invoke-static {p1, v0, p2}, Landroid/icu/impl/ValidIdentifiers;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/util/Set;Ljava/lang/String;)Landroid/icu/impl/ValidIdentifiers$Datasubtype;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 362
    goto :goto_26

    :cond_1e
    if-nez p3, :cond_22

    const/4 v1, 0x0

    goto :goto_26

    :cond_22
    invoke-virtual {p3, p1, p2}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v1

    .line 361
    :goto_26
    return v1
.end method

.method private blacklist isValidLocale(Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z
    .registers 8
    .param p1, "extensionString"    # Ljava/lang/String;
    .param p2, "where"    # Landroid/icu/impl/locale/LocaleValidityChecker$Where;

    .line 326
    :try_start_0
    new-instance v0, Landroid/icu/util/ULocale$Builder;

    invoke-direct {v0}, Landroid/icu/util/ULocale$Builder;-><init>()V

    invoke-virtual {v0, p1}, Landroid/icu/util/ULocale$Builder;->setLanguageTag(Ljava/lang/String;)Landroid/icu/util/ULocale$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/util/ULocale$Builder;->build()Landroid/icu/util/ULocale;

    move-result-object v0

    .line 327
    .local v0, "locale":Landroid/icu/util/ULocale;
    invoke-virtual {p0, v0, p2}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValid(Landroid/icu/util/ULocale;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v1
    :try_end_11
    .catch Landroid/icu/util/IllformedLocaleException; {:try_start_0 .. :try_end_11} :catch_1e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    return v1

    .line 332
    .end local v0    # "locale":Landroid/icu/util/ULocale;
    :catch_12
    move-exception v0

    .line 333
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Landroid/icu/impl/ValidIdentifiers$Datatype;->t:Landroid/icu/impl/ValidIdentifiers$Datatype;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 328
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1e
    move-exception v0

    .line 329
    .local v0, "e":Landroid/icu/util/IllformedLocaleException;
    invoke-virtual {v0}, Landroid/icu/util/IllformedLocaleException;->getErrorIndex()I

    move-result v1

    .line 330
    .local v1, "startIndex":I
    sget-object v2, Landroid/icu/impl/locale/LocaleValidityChecker;->SEPARATOR:Ljava/util/regex/Pattern;

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v2

    .line 331
    .local v2, "list":[Ljava/lang/String;
    sget-object v3, Landroid/icu/impl/ValidIdentifiers$Datatype;->t:Landroid/icu/impl/ValidIdentifiers$Datatype;

    const/4 v4, 0x0

    aget-object v4, v2, v4

    invoke-virtual {p2, v3, v4}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v3

    return v3
.end method

.method private blacklist isValidU(Landroid/icu/util/ULocale;Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z
    .registers 26
    .param p1, "locale"    # Landroid/icu/util/ULocale;
    .param p2, "datatype"    # Landroid/icu/impl/ValidIdentifiers$Datatype;
    .param p3, "extensionString"    # Ljava/lang/String;
    .param p4, "where"    # Landroid/icu/impl/locale/LocaleValidityChecker$Where;

    .line 152
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    const-string v0, ""

    .line 153
    .local v0, "key":Ljava/lang/String;
    const/4 v4, 0x0

    .line 154
    .local v4, "typeCount":I
    const/4 v5, 0x0

    .line 155
    .local v5, "valueType":Landroid/icu/impl/locale/KeyTypeData$ValueType;
    const/4 v6, 0x0

    .line 156
    .local v6, "specialCase":Landroid/icu/impl/locale/LocaleValidityChecker$SpecialCase;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 157
    .local v7, "prefix":Ljava/lang/StringBuilder;
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 159
    .local v8, "seen":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    sget-object v9, Landroid/icu/impl/ValidIdentifiers$Datatype;->t:Landroid/icu/impl/ValidIdentifiers$Datatype;

    if-ne v2, v9, :cond_1f

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_20

    :cond_1f
    const/4 v9, 0x0

    .line 163
    .local v9, "tBuffer":Ljava/lang/StringBuilder;
    :goto_20
    sget-object v10, Landroid/icu/impl/locale/LocaleValidityChecker;->SEPARATOR:Ljava/util/regex/Pattern;

    move-object/from16 v11, p3

    invoke-virtual {v10, v11}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v10

    array-length v12, v10

    const/4 v14, 0x0

    move/from16 v20, v4

    move-object v4, v0

    move/from16 v0, v20

    .local v0, "typeCount":I
    .local v4, "key":Ljava/lang/String;
    :goto_2f
    if-ge v14, v12, :cond_202

    aget-object v13, v10, v14

    .line 164
    .local v13, "subtag":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    move-object/from16 v17, v10

    const/4 v10, 0x2

    if-ne v15, v10, :cond_81

    if-eqz v9, :cond_47

    .line 165
    const/4 v10, 0x1

    invoke-virtual {v13, v10}, Ljava/lang/String;->charAt(I)C

    move-result v15

    const/16 v10, 0x39

    if-gt v15, v10, :cond_81

    .line 167
    :cond_47
    if-eqz v9, :cond_5c

    .line 169
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-eqz v10, :cond_5b

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10, v3}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValidLocale(Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v10

    if-nez v10, :cond_5b

    .line 170
    const/4 v10, 0x0

    return v10

    .line 172
    :cond_5b
    const/4 v9, 0x0

    .line 174
    :cond_5c
    invoke-static {v13}, Landroid/icu/impl/locale/KeyTypeData;->toBcpKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 175
    if-nez v4, :cond_67

    .line 176
    invoke-virtual {v3, v2, v13}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v10

    return v10

    .line 178
    :cond_67
    iget-boolean v10, v1, Landroid/icu/impl/locale/LocaleValidityChecker;->allowsDeprecated:Z

    if-nez v10, :cond_76

    invoke-static {v4}, Landroid/icu/impl/locale/KeyTypeData;->isDeprecated(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_76

    .line 179
    invoke-virtual {v3, v2, v4}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v10

    return v10

    .line 181
    :cond_76
    invoke-static {v4}, Landroid/icu/impl/locale/KeyTypeData;->getValueType(Ljava/lang/String;)Landroid/icu/impl/locale/KeyTypeData$ValueType;

    move-result-object v5

    .line 182
    invoke-static {v4}, Landroid/icu/impl/locale/LocaleValidityChecker$SpecialCase;->get(Ljava/lang/String;)Landroid/icu/impl/locale/LocaleValidityChecker$SpecialCase;

    move-result-object v6

    .line 183
    const/4 v0, 0x0

    goto/16 :goto_1fc

    .line 184
    :cond_81
    const/16 v10, 0x2d

    if-eqz v9, :cond_93

    .line 185
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v15

    if-eqz v15, :cond_8e

    .line 186
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 188
    :cond_8e
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1fc

    .line 190
    :cond_93
    add-int/lit8 v15, v0, 0x1

    .line 191
    .end local v0    # "typeCount":I
    .local v15, "typeCount":I
    sget-object v0, Landroid/icu/impl/locale/LocaleValidityChecker$1;->$SwitchMap$android$icu$impl$locale$KeyTypeData$ValueType:[I

    invoke-virtual {v5}, Landroid/icu/impl/locale/KeyTypeData$ValueType;->ordinal()I

    move-result v18

    aget v0, v0, v18

    const-string v10, "-"

    packed-switch v0, :pswitch_data_21a

    goto :goto_e0

    .line 207
    :pswitch_a3
    const/4 v0, 0x1

    if-ne v15, v0, :cond_e0

    .line 208
    invoke-interface {v8}, Ljava/util/Set;->clear()V

    goto :goto_e0

    .line 198
    :pswitch_aa
    const/4 v0, 0x1

    if-ne v15, v0, :cond_b5

    .line 199
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 200
    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_e0

    .line 202
    :cond_b5
    const/16 v0, 0x2d

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 205
    goto :goto_e0

    .line 193
    :pswitch_c3
    const/4 v0, 0x1

    if-le v15, v0, :cond_e0

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 214
    :cond_e0
    :goto_e0
    invoke-virtual {v6}, Landroid/icu/impl/locale/LocaleValidityChecker$SpecialCase;->ordinal()I

    move-result v0

    move-object/from16 v18, v5

    .end local v5    # "valueType":Landroid/icu/impl/locale/KeyTypeData$ValueType;
    .local v18, "valueType":Landroid/icu/impl/locale/KeyTypeData$ValueType;
    const-string v5, "zzzz"

    packed-switch v0, :pswitch_data_224

    .line 251
    new-instance v0, Landroid/icu/util/Output;

    invoke-direct {v0}, Landroid/icu/util/Output;-><init>()V

    .line 252
    .local v0, "isKnownKey":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    new-instance v5, Landroid/icu/util/Output;

    invoke-direct {v5}, Landroid/icu/util/Output;-><init>()V

    .line 253
    .local v5, "isSpecialType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    invoke-static {v4, v13, v0, v5}, Landroid/icu/impl/locale/KeyTypeData;->toBcpType(Ljava/lang/String;Ljava/lang/String;Landroid/icu/util/Output;Landroid/icu/util/Output;)Ljava/lang/String;

    move-result-object v16

    .line 254
    .local v16, "type":Ljava/lang/String;
    if-nez v16, :cond_1d3

    .line 255
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v2, v10}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v10

    return v10

    .line 238
    .end local v0    # "isKnownKey":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    .end local v5    # "isSpecialType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    .end local v16    # "type":Ljava/lang/String;
    :pswitch_115
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v10, 0x6

    if-lt v0, v10, :cond_137

    invoke-virtual {v13, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_123

    goto :goto_137

    .line 241
    :cond_123
    sget-object v0, Landroid/icu/impl/ValidIdentifiers$Datatype;->region:Landroid/icu/impl/ValidIdentifiers$Datatype;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x4

    const/4 v10, 0x0

    invoke-virtual {v13, v10, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v0, v5, v3}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v0

    if-nez v0, :cond_1f9

    .line 242
    return v10

    .line 239
    :cond_137
    :goto_137
    invoke-virtual {v3, v2, v13}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 233
    :pswitch_13c
    move-object/from16 v5, p1

    invoke-direct {v1, v5, v13}, Landroid/icu/impl/locale/LocaleValidityChecker;->isSubdivision(Landroid/icu/util/ULocale;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f9

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 219
    :pswitch_15e
    move-object/from16 v5, p1

    const/16 v0, 0x10

    :try_start_162
    invoke-static {v13, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const v5, 0x10ffff

    if-le v0, v5, :cond_185

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v0
    :try_end_184
    .catch Ljava/lang/NumberFormatException; {:try_start_162 .. :try_end_184} :catch_187

    return v0

    .line 224
    :cond_185
    goto/16 :goto_1f9

    .line 222
    :catch_187
    move-exception v0

    .line 223
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v5

    return v5

    .line 227
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :pswitch_1a2
    invoke-virtual {v13, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ab

    const-string v0, "others"

    goto :goto_1ac

    :cond_1ab
    move-object v0, v13

    :goto_1ac
    invoke-interface {v8, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    .line 228
    .local v0, "newlyAdded":Z
    if-eqz v0, :cond_1b8

    invoke-direct {v1, v13}, Landroid/icu/impl/locale/LocaleValidityChecker;->isScriptReorder(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1f9

    .line 229
    :cond_1b8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v5

    return v5

    .line 216
    .end local v0    # "newlyAdded":Z
    :pswitch_1d2
    goto :goto_1f9

    .line 257
    .local v0, "isKnownKey":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    .restart local v5    # "isSpecialType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    .restart local v16    # "type":Ljava/lang/String;
    :cond_1d3
    move-object/from16 v19, v0

    .end local v0    # "isKnownKey":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    .local v19, "isKnownKey":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    iget-boolean v0, v1, Landroid/icu/impl/locale/LocaleValidityChecker;->allowsDeprecated:Z

    if-nez v0, :cond_1f9

    invoke-static {v4, v13}, Landroid/icu/impl/locale/KeyTypeData;->isDeprecated(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f9

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 163
    .end local v5    # "isSpecialType":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    .end local v13    # "subtag":Ljava/lang/String;
    .end local v16    # "type":Ljava/lang/String;
    .end local v19    # "isKnownKey":Landroid/icu/util/Output;, "Landroid/icu/util/Output<Ljava/lang/Boolean;>;"
    :cond_1f9
    :goto_1f9
    move v0, v15

    move-object/from16 v5, v18

    .end local v15    # "typeCount":I
    .end local v18    # "valueType":Landroid/icu/impl/locale/KeyTypeData$ValueType;
    .local v0, "typeCount":I
    .local v5, "valueType":Landroid/icu/impl/locale/KeyTypeData$ValueType;
    :goto_1fc
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v10, v17

    goto/16 :goto_2f

    .line 263
    :cond_202
    move-object/from16 v18, v5

    .end local v5    # "valueType":Landroid/icu/impl/locale/KeyTypeData$ValueType;
    .restart local v18    # "valueType":Landroid/icu/impl/locale/KeyTypeData$ValueType;
    if-eqz v9, :cond_218

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-eqz v5, :cond_218

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5, v3}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValidLocale(Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v5

    if-nez v5, :cond_218

    .line 264
    const/4 v5, 0x0

    return v5

    .line 266
    :cond_218
    const/4 v5, 0x1

    return v5

    :pswitch_data_21a
    .packed-switch 0x1
        :pswitch_c3
        :pswitch_aa
        :pswitch_a3
    .end packed-switch

    :pswitch_data_224
    .packed-switch 0x1
        :pswitch_1d2
        :pswitch_1a2
        :pswitch_15e
        :pswitch_13c
        :pswitch_115
    .end packed-switch
.end method


# virtual methods
.method public blacklist getDatasubtypes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/icu/impl/ValidIdentifiers$Datasubtype;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Landroid/icu/impl/locale/LocaleValidityChecker;->datasubtypes:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object v0

    return-object v0
.end method

.method public blacklist isValid(Landroid/icu/util/ULocale;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z
    .registers 16
    .param p1, "locale"    # Landroid/icu/util/ULocale;
    .param p2, "where"    # Landroid/icu/impl/locale/LocaleValidityChecker$Where;

    .line 75
    const-string v0, ""

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v1}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    .line 76
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    .line 77
    .local v2, "language":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getScript()Ljava/lang/String;

    move-result-object v3

    .line 78
    .local v3, "script":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getCountry()Ljava/lang/String;

    move-result-object v4

    .line 79
    .local v4, "region":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getVariant()Ljava/lang/String;

    move-result-object v5

    .line 80
    .local v5, "variantString":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/icu/util/ULocale;->getExtensionKeys()Ljava/util/Set;

    move-result-object v6

    .line 89
    .local v6, "extensionKeys":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Character;>;"
    sget-object v7, Landroid/icu/impl/ValidIdentifiers$Datatype;->language:Landroid/icu/impl/ValidIdentifiers$Datatype;

    invoke-direct {p0, v7, v2, p2}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v7, :cond_31

    .line 91
    const-string v0, "x"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 92
    invoke-virtual {p2, v1, v1}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    .line 93
    return v8

    .line 95
    :cond_30
    return v9

    .line 97
    :cond_31
    sget-object v1, Landroid/icu/impl/ValidIdentifiers$Datatype;->script:Landroid/icu/impl/ValidIdentifiers$Datatype;

    invoke-direct {p0, v1, v3, p2}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v1

    if-nez v1, :cond_3a

    return v9

    .line 98
    :cond_3a
    sget-object v1, Landroid/icu/impl/ValidIdentifiers$Datatype;->region:Landroid/icu/impl/ValidIdentifiers$Datatype;

    invoke-direct {p0, v1, v4, p2}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v1

    if-nez v1, :cond_43

    return v9

    .line 99
    :cond_43
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_61

    .line 100
    sget-object v1, Landroid/icu/impl/locale/LocaleValidityChecker;->SEPARATOR:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v5}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    array-length v7, v1

    move v10, v9

    :goto_51
    if-ge v10, v7, :cond_61

    aget-object v11, v1, v10

    .line 101
    .local v11, "variant":Ljava/lang/String;
    sget-object v12, Landroid/icu/impl/ValidIdentifiers$Datatype;->variant:Landroid/icu/impl/ValidIdentifiers$Datatype;

    invoke-direct {p0, v12, v11, p2}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValid(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v12

    if-nez v12, :cond_5e

    return v9

    .line 100
    .end local v11    # "variant":Ljava/lang/String;
    :cond_5e
    add-int/lit8 v10, v10, 0x1

    goto :goto_51

    .line 104
    :cond_61
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_65
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_bd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Character;

    .line 106
    .local v7, "c":Ljava/lang/Character;
    :try_start_71
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/icu/impl/ValidIdentifiers$Datatype;->valueOf(Ljava/lang/String;)Landroid/icu/impl/ValidIdentifiers$Datatype;

    move-result-object v10

    .line 107
    .local v10, "datatype":Landroid/icu/impl/ValidIdentifiers$Datatype;
    sget-object v11, Landroid/icu/impl/locale/LocaleValidityChecker$1;->$SwitchMap$android$icu$impl$ValidIdentifiers$Datatype:[I

    invoke-virtual {v10}, Landroid/icu/impl/ValidIdentifiers$Datatype;->ordinal()I

    move-result v12

    aget v11, v11, v12

    packed-switch v11, :pswitch_data_be

    goto :goto_a2

    .line 112
    :pswitch_92
    invoke-virtual {v7}, Ljava/lang/Character;->charValue()C

    move-result v11

    invoke-virtual {p1, v11}, Landroid/icu/util/ULocale;->getExtension(C)Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, p1, v10, v11, p2}, Landroid/icu/impl/locale/LocaleValidityChecker;->isValidU(Landroid/icu/util/ULocale;Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;Landroid/icu/impl/locale/LocaleValidityChecker$Where;)Z

    move-result v11
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_9e} :catch_a4

    if-nez v11, :cond_a2

    return v9

    .line 109
    :pswitch_a1
    return v8

    .line 119
    .end local v10    # "datatype":Landroid/icu/impl/ValidIdentifiers$Datatype;
    :cond_a2
    :goto_a2
    nop

    .line 120
    .end local v7    # "c":Ljava/lang/Character;
    goto :goto_65

    .line 117
    .restart local v7    # "c":Ljava/lang/Character;
    :catch_a4
    move-exception v1

    .line 118
    .local v1, "e":Ljava/lang/Exception;
    sget-object v8, Landroid/icu/impl/ValidIdentifiers$Datatype;->illegal:Landroid/icu/impl/ValidIdentifiers$Datatype;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v8, v0}, Landroid/icu/impl/locale/LocaleValidityChecker$Where;->set(Landroid/icu/impl/ValidIdentifiers$Datatype;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 121
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v7    # "c":Ljava/lang/Character;
    :cond_bd
    return v8

    :pswitch_data_be
    .packed-switch 0x1
        :pswitch_a1
        :pswitch_92
        :pswitch_92
    .end packed-switch
.end method
