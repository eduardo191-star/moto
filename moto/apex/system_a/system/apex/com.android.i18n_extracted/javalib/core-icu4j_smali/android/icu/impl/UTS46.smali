.class public final Landroid/icu/impl/UTS46;
.super Landroid/icu/text/IDNA;
.source "UTS46.java"


# static fields
.field private static final blacklist EN_AN_MASK:I

.field private static final blacklist ES_CS_ET_ON_BN_NSM_MASK:I

.field private static final blacklist L_EN_ES_CS_ET_ON_BN_NSM_MASK:I

.field private static final blacklist L_EN_MASK:I

.field private static final blacklist L_MASK:I

.field private static final blacklist L_R_AL_MASK:I

.field private static final blacklist R_AL_AN_EN_ES_CS_ET_ON_BN_NSM_MASK:I

.field private static final blacklist R_AL_AN_MASK:I

.field private static final blacklist R_AL_EN_AN_MASK:I

.field private static final blacklist R_AL_MASK:I

.field private static blacklist U_GC_M_MASK:I

.field private static final blacklist asciiData:[B

.field private static final blacklist severeErrors:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Landroid/icu/text/IDNA$Error;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist uts46Norm2:Landroid/icu/text/Normalizer2;


# instance fields
.field final blacklist options:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 69
    sget-object v0, Landroid/icu/text/Normalizer2$Mode;->COMPOSE:Landroid/icu/text/Normalizer2$Mode;

    .line 70
    const/4 v1, 0x0

    const-string v2, "uts46"

    invoke-static {v1, v2, v0}, Landroid/icu/text/Normalizer2;->getInstance(Ljava/io/InputStream;Ljava/lang/String;Landroid/icu/text/Normalizer2$Mode;)Landroid/icu/text/Normalizer2;

    move-result-object v0

    sput-object v0, Landroid/icu/impl/UTS46;->uts46Norm2:Landroid/icu/text/Normalizer2;

    .line 74
    sget-object v0, Landroid/icu/text/IDNA$Error;->LEADING_COMBINING_MARK:Landroid/icu/text/IDNA$Error;

    sget-object v1, Landroid/icu/text/IDNA$Error;->DISALLOWED:Landroid/icu/text/IDNA$Error;

    sget-object v2, Landroid/icu/text/IDNA$Error;->PUNYCODE:Landroid/icu/text/IDNA$Error;

    sget-object v3, Landroid/icu/text/IDNA$Error;->LABEL_HAS_DOT:Landroid/icu/text/IDNA$Error;

    sget-object v4, Landroid/icu/text/IDNA$Error;->INVALID_ACE_LABEL:Landroid/icu/text/IDNA$Error;

    invoke-static {v0, v1, v2, v3, v4}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Landroid/icu/impl/UTS46;->severeErrors:Ljava/util/EnumSet;

    .line 99
    const/16 v0, 0x80

    new-array v0, v0, [B

    fill-array-data v0, :array_b8

    sput-object v0, Landroid/icu/impl/UTS46;->asciiData:[B

    .line 530
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v0

    sput v0, Landroid/icu/impl/UTS46;->L_MASK:I

    .line 531
    nop

    .line 532
    const/4 v0, 0x1

    invoke-static {v0}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v0

    .line 533
    const/16 v1, 0xd

    invoke-static {v1}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v1

    or-int/2addr v0, v1

    sput v0, Landroid/icu/impl/UTS46;->R_AL_MASK:I

    .line 534
    sget v0, Landroid/icu/impl/UTS46;->L_MASK:I

    sget v1, Landroid/icu/impl/UTS46;->R_AL_MASK:I

    or-int/2addr v0, v1

    sput v0, Landroid/icu/impl/UTS46;->L_R_AL_MASK:I

    .line 536
    sget v0, Landroid/icu/impl/UTS46;->R_AL_MASK:I

    const/4 v1, 0x5

    invoke-static {v1}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    or-int/2addr v0, v2

    sput v0, Landroid/icu/impl/UTS46;->R_AL_AN_MASK:I

    .line 538
    nop

    .line 539
    const/4 v0, 0x2

    invoke-static {v0}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    .line 540
    invoke-static {v1}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v1

    or-int/2addr v1, v2

    sput v1, Landroid/icu/impl/UTS46;->EN_AN_MASK:I

    .line 541
    sget v1, Landroid/icu/impl/UTS46;->R_AL_MASK:I

    sget v2, Landroid/icu/impl/UTS46;->EN_AN_MASK:I

    or-int/2addr v1, v2

    sput v1, Landroid/icu/impl/UTS46;->R_AL_EN_AN_MASK:I

    .line 542
    sget v1, Landroid/icu/impl/UTS46;->L_MASK:I

    invoke-static {v0}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v0

    or-int/2addr v0, v1

    sput v0, Landroid/icu/impl/UTS46;->L_EN_MASK:I

    .line 544
    nop

    .line 545
    const/4 v0, 0x3

    invoke-static {v0}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v0

    .line 546
    const/4 v1, 0x6

    invoke-static {v1}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    or-int/2addr v0, v2

    .line 547
    const/4 v2, 0x4

    invoke-static {v2}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    or-int/2addr v0, v2

    .line 548
    const/16 v2, 0xa

    invoke-static {v2}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    or-int/2addr v0, v2

    .line 549
    const/16 v2, 0x12

    invoke-static {v2}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    or-int/2addr v0, v2

    .line 550
    const/16 v2, 0x11

    invoke-static {v2}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    or-int/2addr v0, v2

    sput v0, Landroid/icu/impl/UTS46;->ES_CS_ET_ON_BN_NSM_MASK:I

    .line 551
    sget v0, Landroid/icu/impl/UTS46;->L_EN_MASK:I

    sget v2, Landroid/icu/impl/UTS46;->ES_CS_ET_ON_BN_NSM_MASK:I

    or-int/2addr v0, v2

    sput v0, Landroid/icu/impl/UTS46;->L_EN_ES_CS_ET_ON_BN_NSM_MASK:I

    .line 552
    sget v0, Landroid/icu/impl/UTS46;->R_AL_MASK:I

    sget v2, Landroid/icu/impl/UTS46;->EN_AN_MASK:I

    or-int/2addr v0, v2

    sget v2, Landroid/icu/impl/UTS46;->ES_CS_ET_ON_BN_NSM_MASK:I

    or-int/2addr v0, v2

    sput v0, Landroid/icu/impl/UTS46;->R_AL_AN_EN_ES_CS_ET_ON_BN_NSM_MASK:I

    .line 848
    nop

    .line 849
    invoke-static {v1}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v0

    .line 850
    const/4 v1, 0x7

    invoke-static {v1}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v1

    or-int/2addr v0, v1

    .line 851
    const/16 v1, 0x8

    invoke-static {v1}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v1

    or-int/2addr v0, v1

    sput v0, Landroid/icu/impl/UTS46;->U_GC_M_MASK:I

    .line 848
    return-void

    nop

    :array_b8
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        0x0t
        0x0t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method

.method public constructor blacklist <init>(I)V
    .registers 2
    .param p1, "options"    # I

    .line 38
    invoke-direct {p0}, Landroid/icu/text/IDNA;-><init>()V

    .line 39
    iput p1, p0, Landroid/icu/impl/UTS46;->options:I

    .line 40
    return-void
.end method

.method private static blacklist U_GET_GC_MASK(I)I
    .registers 3
    .param p0, "c"    # I

    .line 846
    const/4 v0, 0x1

    invoke-static {p0}, Landroid/icu/lang/UCharacter;->getType(I)I

    move-result v1

    shl-int/2addr v0, v1

    return v0
.end method

.method private static blacklist U_MASK(I)I
    .registers 2
    .param p0, "x"    # I

    .line 843
    const/4 v0, 0x1

    shl-int/2addr v0, p0

    return v0
.end method

.method private blacklist checkLabelBiDi(Ljava/lang/CharSequence;IILandroid/icu/text/IDNA$Info;)V
    .registers 13
    .param p1, "label"    # Ljava/lang/CharSequence;
    .param p2, "labelStart"    # I
    .param p3, "labelLength"    # I
    .param p4, "info"    # Landroid/icu/text/IDNA$Info;

    .line 564
    move v0, p2

    .line 565
    .local v0, "i":I
    invoke-static {p1, v0}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 566
    .local v1, "c":I
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 567
    sget-object v2, Landroid/icu/impl/UBiDiProps;->INSTANCE:Landroid/icu/impl/UBiDiProps;

    invoke-virtual {v2, v1}, Landroid/icu/impl/UBiDiProps;->getClass(I)I

    move-result v2

    invoke-static {v2}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v2

    .line 571
    .local v2, "firstMask":I
    sget v3, Landroid/icu/impl/UTS46;->L_R_AL_MASK:I

    not-int v3, v3

    and-int/2addr v3, v2

    if-eqz v3, :cond_1d

    .line 572
    invoke-static {p4}, Landroid/icu/impl/UTS46;->setNotOkBiDi(Landroid/icu/text/IDNA$Info;)V

    .line 576
    :cond_1d
    add-int v3, p2, p3

    .line 578
    .local v3, "labelLimit":I
    :goto_1f
    if-lt v0, v3, :cond_23

    .line 579
    move v4, v2

    .line 580
    .local v4, "lastMask":I
    goto :goto_3b

    .line 582
    .end local v4    # "lastMask":I
    :cond_23
    invoke-static {p1, v3}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 583
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    sub-int/2addr v3, v4

    .line 584
    sget-object v4, Landroid/icu/impl/UBiDiProps;->INSTANCE:Landroid/icu/impl/UBiDiProps;

    invoke-virtual {v4, v1}, Landroid/icu/impl/UBiDiProps;->getClass(I)I

    move-result v4

    .line 585
    .local v4, "dir":I
    const/16 v5, 0x11

    if-eq v4, v5, :cond_94

    .line 586
    invoke-static {v4}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v5

    .line 587
    .local v5, "lastMask":I
    move v4, v5

    .line 596
    .end local v5    # "lastMask":I
    .local v4, "lastMask":I
    :goto_3b
    sget v5, Landroid/icu/impl/UTS46;->L_MASK:I

    and-int/2addr v5, v2

    if-eqz v5, :cond_47

    sget v5, Landroid/icu/impl/UTS46;->L_EN_MASK:I

    not-int v5, v5

    and-int/2addr v5, v4

    if-eqz v5, :cond_50

    goto :goto_4d

    :cond_47
    sget v5, Landroid/icu/impl/UTS46;->R_AL_EN_AN_MASK:I

    not-int v5, v5

    and-int/2addr v5, v4

    if-eqz v5, :cond_50

    .line 600
    :goto_4d
    invoke-static {p4}, Landroid/icu/impl/UTS46;->setNotOkBiDi(Landroid/icu/text/IDNA$Info;)V

    .line 603
    :cond_50
    or-int v5, v2, v4

    .line 604
    .local v5, "mask":I
    :goto_52
    if-ge v0, v3, :cond_69

    .line 605
    invoke-static {p1, v0}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 606
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v0, v6

    .line 607
    sget-object v6, Landroid/icu/impl/UBiDiProps;->INSTANCE:Landroid/icu/impl/UBiDiProps;

    invoke-virtual {v6, v1}, Landroid/icu/impl/UBiDiProps;->getClass(I)I

    move-result v6

    invoke-static {v6}, Landroid/icu/impl/UTS46;->U_MASK(I)I

    move-result v6

    or-int/2addr v5, v6

    goto :goto_52

    .line 609
    :cond_69
    sget v6, Landroid/icu/impl/UTS46;->L_MASK:I

    and-int/2addr v6, v2

    if-eqz v6, :cond_78

    .line 612
    sget v6, Landroid/icu/impl/UTS46;->L_EN_ES_CS_ET_ON_BN_NSM_MASK:I

    not-int v6, v6

    and-int/2addr v6, v5

    if-eqz v6, :cond_8b

    .line 613
    invoke-static {p4}, Landroid/icu/impl/UTS46;->setNotOkBiDi(Landroid/icu/text/IDNA$Info;)V

    goto :goto_8b

    .line 618
    :cond_78
    sget v6, Landroid/icu/impl/UTS46;->R_AL_AN_EN_ES_CS_ET_ON_BN_NSM_MASK:I

    not-int v6, v6

    and-int/2addr v6, v5

    if-eqz v6, :cond_81

    .line 619
    invoke-static {p4}, Landroid/icu/impl/UTS46;->setNotOkBiDi(Landroid/icu/text/IDNA$Info;)V

    .line 623
    :cond_81
    sget v6, Landroid/icu/impl/UTS46;->EN_AN_MASK:I

    and-int/2addr v6, v5

    sget v7, Landroid/icu/impl/UTS46;->EN_AN_MASK:I

    if-ne v6, v7, :cond_8b

    .line 624
    invoke-static {p4}, Landroid/icu/impl/UTS46;->setNotOkBiDi(Landroid/icu/text/IDNA$Info;)V

    .line 633
    :cond_8b
    :goto_8b
    sget v6, Landroid/icu/impl/UTS46;->R_AL_AN_MASK:I

    and-int/2addr v6, v5

    if-eqz v6, :cond_93

    .line 634
    invoke-static {p4}, Landroid/icu/impl/UTS46;->setBiDi(Landroid/icu/text/IDNA$Info;)V

    .line 636
    :cond_93
    return-void

    .line 589
    .end local v4    # "lastMask":I
    .end local v5    # "mask":I
    :cond_94
    goto :goto_1f
.end method

.method private blacklist checkLabelContextO(Ljava/lang/CharSequence;IILandroid/icu/text/IDNA$Info;)V
    .registers 12
    .param p1, "label"    # Ljava/lang/CharSequence;
    .param p2, "labelStart"    # I
    .param p3, "labelLength"    # I
    .param p4, "info"    # Landroid/icu/text/IDNA$Info;

    .line 753
    add-int v0, p2, p3

    add-int/lit8 v0, v0, -0x1

    .line 754
    .local v0, "labelEnd":I
    const/4 v1, 0x0

    .line 755
    .local v1, "arabicDigits":I
    move v2, p2

    .local v2, "i":I
    :goto_6
    if-gt v2, v0, :cond_b7

    .line 756
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 757
    .local v3, "c":I
    const/16 v4, 0xb7

    if-ge v3, v4, :cond_12

    goto/16 :goto_b3

    .line 759
    :cond_12
    const/16 v5, 0x6f9

    if-gt v3, v5, :cond_8b

    .line 760
    if-ne v3, v4, :cond_35

    .line 766
    if-ge p2, v2, :cond_2e

    add-int/lit8 v4, v2, -0x1

    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0x6c

    if-ne v4, v5, :cond_2e

    if-ge v2, v0, :cond_2e

    add-int/lit8 v4, v2, 0x1

    .line 767
    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-eq v4, v5, :cond_b3

    .line 768
    :cond_2e
    sget-object v4, Landroid/icu/text/IDNA$Error;->CONTEXTO_PUNCTUATION:Landroid/icu/text/IDNA$Error;

    invoke-static {p4, v4}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    goto/16 :goto_b3

    .line 770
    :cond_35
    const/16 v4, 0x375

    if-ne v3, v4, :cond_50

    .line 775
    if-ge v2, v0, :cond_49

    add-int/lit8 v4, v2, 0x1

    .line 776
    invoke-static {p1, v4}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v4

    invoke-static {v4}, Landroid/icu/lang/UScript;->getScript(I)I

    move-result v4

    const/16 v5, 0xe

    if-eq v5, v4, :cond_b3

    .line 777
    :cond_49
    sget-object v4, Landroid/icu/text/IDNA$Error;->CONTEXTO_PUNCTUATION:Landroid/icu/text/IDNA$Error;

    invoke-static {p4, v4}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    goto/16 :goto_b3

    .line 779
    :cond_50
    const/16 v4, 0x5f3

    if-eq v3, v4, :cond_77

    const/16 v4, 0x5f4

    if-ne v3, v4, :cond_59

    goto :goto_77

    .line 793
    :cond_59
    const/16 v4, 0x660

    if-gt v4, v3, :cond_b3

    .line 807
    const/16 v4, 0x669

    if-gt v3, v4, :cond_6a

    .line 808
    if-lez v1, :cond_68

    .line 809
    sget-object v4, Landroid/icu/text/IDNA$Error;->CONTEXTO_DIGITS:Landroid/icu/text/IDNA$Error;

    invoke-static {p4, v4}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 811
    :cond_68
    const/4 v1, -0x1

    goto :goto_b3

    .line 812
    :cond_6a
    const/16 v4, 0x6f0

    if-gt v4, v3, :cond_b3

    .line 813
    if-gez v1, :cond_75

    .line 814
    sget-object v4, Landroid/icu/text/IDNA$Error;->CONTEXTO_DIGITS:Landroid/icu/text/IDNA$Error;

    invoke-static {p4, v4}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 816
    :cond_75
    const/4 v1, 0x1

    goto :goto_b3

    .line 789
    :cond_77
    :goto_77
    if-ge p2, v2, :cond_85

    .line 790
    invoke-static {p1, v2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v4

    invoke-static {v4}, Landroid/icu/lang/UScript;->getScript(I)I

    move-result v4

    const/16 v5, 0x13

    if-eq v5, v4, :cond_b3

    .line 791
    :cond_85
    sget-object v4, Landroid/icu/text/IDNA$Error;->CONTEXTO_PUNCTUATION:Landroid/icu/text/IDNA$Error;

    invoke-static {p4, v4}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    goto :goto_b3

    .line 819
    :cond_8b
    const/16 v4, 0x30fb

    if-ne v3, v4, :cond_b3

    .line 826
    move v4, p2

    .line 827
    .local v4, "j":I
    :goto_90
    if-le v4, v0, :cond_98

    .line 828
    sget-object v5, Landroid/icu/text/IDNA$Error;->CONTEXTO_PUNCTUATION:Landroid/icu/text/IDNA$Error;

    invoke-static {p4, v5}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 829
    goto :goto_b3

    .line 831
    :cond_98
    invoke-static {p1, v4}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 832
    invoke-static {v3}, Landroid/icu/lang/UScript;->getScript(I)I

    move-result v5

    .line 833
    .local v5, "script":I
    const/16 v6, 0x14

    if-eq v5, v6, :cond_b3

    const/16 v6, 0x16

    if-eq v5, v6, :cond_b3

    const/16 v6, 0x11

    if-ne v5, v6, :cond_ad

    .line 834
    goto :goto_b3

    .line 826
    .end local v5    # "script":I
    :cond_ad
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v5

    add-int/2addr v4, v5

    goto :goto_90

    .line 755
    .end local v3    # "c":I
    .end local v4    # "j":I
    :cond_b3
    :goto_b3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_6

    .line 839
    .end local v2    # "i":I
    :cond_b7
    return-void
.end method

.method private static blacklist isASCIIOkBiDi(Ljava/lang/CharSequence;I)Z
    .registers 9
    .param p0, "s"    # Ljava/lang/CharSequence;
    .param p1, "length"    # I

    .line 653
    const/4 v0, 0x0

    .line 654
    .local v0, "labelStart":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    if-ge v1, p1, :cond_44

    .line 655
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 656
    .local v2, "c":C
    const/16 v3, 0x2e

    const/16 v4, 0x7a

    const/16 v5, 0x61

    const/4 v6, 0x0

    if-ne v2, v3, :cond_29

    .line 657
    if-le v1, v0, :cond_26

    .line 658
    add-int/lit8 v3, v1, -0x1

    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 659
    if-gt v5, v2, :cond_1d

    if-le v2, v4, :cond_26

    :cond_1d
    const/16 v3, 0x30

    if-gt v3, v2, :cond_25

    const/16 v3, 0x39

    if-le v2, v3, :cond_26

    .line 661
    :cond_25
    return v6

    .line 664
    :cond_26
    add-int/lit8 v0, v1, 0x1

    goto :goto_41

    .line 665
    :cond_29
    if-ne v1, v0, :cond_30

    .line 666
    if-gt v5, v2, :cond_2f

    if-le v2, v4, :cond_41

    .line 668
    :cond_2f
    return v6

    .line 671
    :cond_30
    const/16 v3, 0x20

    if-gt v2, v3, :cond_41

    const/16 v3, 0x1c

    if-ge v2, v3, :cond_40

    const/16 v3, 0x9

    if-gt v3, v2, :cond_41

    const/16 v3, 0xd

    if-gt v2, v3, :cond_41

    .line 673
    :cond_40
    return v6

    .line 654
    .end local v2    # "c":C
    :cond_41
    :goto_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 677
    .end local v1    # "i":I
    :cond_44
    const/4 v1, 0x1

    return v1
.end method

.method private static blacklist isASCIIString(Ljava/lang/CharSequence;)Z
    .registers 5
    .param p0, "dest"    # Ljava/lang/CharSequence;

    .line 83
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 84
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_14

    .line 85
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x7f

    if-le v2, v3, :cond_11

    .line 86
    const/4 v2, 0x0

    return v2

    .line 84
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 89
    .end local v1    # "i":I
    :cond_14
    const/4 v1, 0x1

    return v1
.end method

.method private blacklist isLabelOkContextJ(Ljava/lang/CharSequence;II)Z
    .registers 13
    .param p1, "label"    # Ljava/lang/CharSequence;
    .param p2, "labelStart"    # I
    .param p3, "labelLength"    # I

    .line 684
    add-int v0, p2, p3

    .line 685
    .local v0, "labelLimit":I
    move v1, p2

    .local v1, "i":I
    :goto_3
    if-ge v1, v0, :cond_7e

    .line 686
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x200c

    const/16 v4, 0x9

    const/4 v5, 0x0

    if-ne v2, v3, :cond_62

    .line 693
    if-ne v1, p2, :cond_13

    .line 694
    return v5

    .line 697
    :cond_13
    move v2, v1

    .line 698
    .local v2, "j":I
    invoke-static {p1, v2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 699
    .local v3, "c":I
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    sub-int/2addr v2, v6

    .line 700
    sget-object v6, Landroid/icu/impl/UTS46;->uts46Norm2:Landroid/icu/text/Normalizer2;

    invoke-virtual {v6, v3}, Landroid/icu/text/Normalizer2;->getCombiningClass(I)I

    move-result v6

    if-ne v6, v4, :cond_26

    .line 701
    goto :goto_7b

    .line 705
    :cond_26
    :goto_26
    sget-object v4, Landroid/icu/impl/UBiDiProps;->INSTANCE:Landroid/icu/impl/UBiDiProps;

    invoke-virtual {v4, v3}, Landroid/icu/impl/UBiDiProps;->getJoiningType(I)I

    move-result v4

    .line 706
    .local v4, "type":I
    const/4 v6, 0x5

    if-ne v4, v6, :cond_3c

    .line 707
    if-nez v2, :cond_32

    .line 708
    return v5

    .line 710
    :cond_32
    invoke-static {p1, v2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 711
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    sub-int/2addr v2, v6

    .line 717
    .end local v4    # "type":I
    goto :goto_26

    .line 712
    .restart local v4    # "type":I
    :cond_3c
    const/4 v7, 0x3

    const/4 v8, 0x2

    if-eq v4, v7, :cond_44

    if-ne v4, v8, :cond_43

    .line 713
    goto :goto_44

    .line 715
    :cond_43
    return v5

    .line 719
    .end local v4    # "type":I
    :cond_44
    :goto_44
    add-int/lit8 v2, v1, 0x1

    .line 720
    :goto_46
    if-ne v2, v0, :cond_49

    .line 721
    return v5

    .line 723
    :cond_49
    invoke-static {p1, v2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 724
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v2, v4

    .line 725
    sget-object v4, Landroid/icu/impl/UBiDiProps;->INSTANCE:Landroid/icu/impl/UBiDiProps;

    invoke-virtual {v4, v3}, Landroid/icu/impl/UBiDiProps;->getJoiningType(I)I

    move-result v4

    .line 726
    .restart local v4    # "type":I
    if-ne v4, v6, :cond_5b

    .line 733
    .end local v4    # "type":I
    goto :goto_46

    .line 728
    .restart local v4    # "type":I
    :cond_5b
    const/4 v6, 0x4

    if-eq v4, v6, :cond_7a

    if-ne v4, v8, :cond_61

    .line 729
    goto :goto_7a

    .line 731
    :cond_61
    return v5

    .line 734
    .end local v2    # "j":I
    .end local v3    # "c":I
    .end local v4    # "type":I
    :cond_62
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x200d

    if-ne v2, v3, :cond_7a

    .line 739
    if-ne v1, p2, :cond_6d

    .line 740
    return v5

    .line 742
    :cond_6d
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v2

    .line 743
    .local v2, "c":I
    sget-object v3, Landroid/icu/impl/UTS46;->uts46Norm2:Landroid/icu/text/Normalizer2;

    invoke-virtual {v3, v2}, Landroid/icu/text/Normalizer2;->getCombiningClass(I)I

    move-result v3

    if-eq v3, v4, :cond_7b

    .line 744
    return v5

    .line 734
    .end local v2    # "c":I
    :cond_7a
    :goto_7a
    nop

    .line 685
    :cond_7b
    :goto_7b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 748
    .end local v1    # "i":I
    :cond_7e
    const/4 v1, 0x1

    return v1
.end method

.method private blacklist mapDevChars(Ljava/lang/StringBuilder;II)I
    .registers 10
    .param p1, "dest"    # Ljava/lang/StringBuilder;
    .param p2, "labelStart"    # I
    .param p3, "mappingStart"    # I

    .line 267
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 268
    .local v0, "length":I
    const/4 v1, 0x0

    .line 269
    .local v1, "didMapDevChars":Z
    move v2, p3

    .local v2, "i":I
    :goto_6
    if-ge v2, v0, :cond_36

    .line 270
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    .line 271
    .local v3, "c":C
    sparse-switch v3, :sswitch_data_52

    .line 290
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    .line 285
    :sswitch_12
    const/4 v1, 0x1

    .line 286
    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p1, v2, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 287
    add-int/lit8 v0, v0, -0x1

    .line 288
    goto :goto_35

    .line 280
    :sswitch_1b
    const/4 v1, 0x1

    .line 281
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "i":I
    .local v4, "i":I
    const/16 v5, 0x3c3

    invoke-virtual {p1, v2, v5}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 282
    move v2, v4

    goto :goto_35

    .line 274
    .end local v4    # "i":I
    .restart local v2    # "i":I
    :sswitch_25
    const/4 v1, 0x1

    .line 275
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "i":I
    .restart local v4    # "i":I
    const/16 v5, 0x73

    invoke-virtual {p1, v2, v5}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 276
    add-int/lit8 v2, v4, 0x1

    .end local v4    # "i":I
    .restart local v2    # "i":I
    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 277
    add-int/lit8 v0, v0, 0x1

    .line 278
    nop

    .line 293
    .end local v3    # "c":C
    :goto_35
    goto :goto_6

    .line 294
    .end local v2    # "i":I
    :cond_36
    if-eqz v1, :cond_51

    .line 298
    sget-object v2, Landroid/icu/impl/UTS46;->uts46Norm2:Landroid/icu/text/Normalizer2;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {p1, p2, v3}, Ljava/lang/StringBuilder;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/icu/text/Normalizer2;->normalize(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 299
    .local v2, "normalized":Ljava/lang/String;
    const v3, 0x7fffffff

    invoke-virtual {p1, p2, v3, v2}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    return v3

    .line 302
    .end local v2    # "normalized":Ljava/lang/String;
    :cond_51
    return v0

    :sswitch_data_52
    .sparse-switch
        0xdf -> :sswitch_25
        0x3c2 -> :sswitch_1b
        0x200c -> :sswitch_12
        0x200d -> :sswitch_12
    .end sparse-switch
.end method

.method private blacklist markBadACELabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I
    .registers 15
    .param p1, "dest"    # Ljava/lang/StringBuilder;
    .param p2, "labelStart"    # I
    .param p3, "labelLength"    # I
    .param p4, "toASCII"    # Z
    .param p5, "info"    # Landroid/icu/text/IDNA$Info;

    .line 496
    iget v0, p0, Landroid/icu/impl/UTS46;->options:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    move v0, v1

    .line 497
    .local v0, "disallowNonLDHDot":Z
    :goto_a
    const/4 v2, 0x1

    .line 498
    .local v2, "isASCII":Z
    const/4 v3, 0x1

    .line 499
    .local v3, "onlyLDH":Z
    add-int v4, p2, p3

    .line 501
    .local v4, "limit":I
    add-int/lit8 v5, p2, 0x4

    .local v5, "i":I
    :goto_10
    const v6, 0xfffd

    if-ge v5, v4, :cond_3f

    .line 502
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v7

    .line 503
    .local v7, "c":C
    const/16 v8, 0x7f

    if-gt v7, v8, :cond_3a

    .line 504
    const/16 v8, 0x2e

    if-ne v7, v8, :cond_2c

    .line 505
    sget-object v8, Landroid/icu/text/IDNA$Error;->LABEL_HAS_DOT:Landroid/icu/text/IDNA$Error;

    invoke-static {p5, v8}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 506
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 507
    move v3, v1

    move v2, v1

    goto :goto_3c

    .line 508
    :cond_2c
    sget-object v8, Landroid/icu/impl/UTS46;->asciiData:[B

    aget-byte v8, v8, v7

    if-gez v8, :cond_3c

    .line 509
    const/4 v3, 0x0

    .line 510
    if-eqz v0, :cond_3c

    .line 511
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 512
    const/4 v2, 0x0

    goto :goto_3c

    .line 516
    :cond_3a
    move v3, v1

    move v2, v1

    .line 501
    .end local v7    # "c":C
    :cond_3c
    :goto_3c
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 519
    .end local v5    # "i":I
    :cond_3f
    if-eqz v3, :cond_49

    .line 520
    add-int v1, p2, p3

    invoke-virtual {p1, v1, v6}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 521
    add-int/lit8 p3, p3, 0x1

    goto :goto_56

    .line 523
    :cond_49
    if-eqz p4, :cond_56

    if-eqz v2, :cond_56

    const/16 v1, 0x3f

    if-le p3, v1, :cond_56

    .line 524
    sget-object v1, Landroid/icu/text/IDNA$Error;->LABEL_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {p5, v1}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 527
    :cond_56
    :goto_56
    return p3
.end method

.method private blacklist process(Ljava/lang/CharSequence;ZZLjava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;
    .registers 22
    .param p1, "src"    # Ljava/lang/CharSequence;
    .param p2, "isLabel"    # Z
    .param p3, "toASCII"    # Z
    .param p4, "dest"    # Ljava/lang/StringBuilder;
    .param p5, "info"    # Landroid/icu/text/IDNA$Info;

    .line 122
    move-object/from16 v8, p1

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    if-eq v9, v8, :cond_f6

    .line 126
    const v0, 0x7fffffff

    const/4 v1, 0x0

    invoke-virtual {v9, v1, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 127
    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->resetInfo(Landroid/icu/text/IDNA$Info;)V

    .line 128
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v11

    .line 129
    .local v11, "srcLength":I
    if-nez v11, :cond_1e

    .line 130
    sget-object v0, Landroid/icu/text/IDNA$Error;->EMPTY_LABEL:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->addError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 131
    return-object v9

    .line 134
    :cond_1e
    move-object/from16 v12, p0

    iget v0, v12, Landroid/icu/impl/UTS46;->options:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_27

    const/4 v1, 0x1

    :cond_27
    move v13, v1

    .line 135
    .local v13, "disallowNonLDHDot":Z
    const/4 v0, 0x0

    .line 137
    .local v0, "labelStart":I
    const/4 v1, 0x0

    move v14, v0

    .line 138
    .end local v0    # "labelStart":I
    .local v1, "i":I
    .local v14, "labelStart":I
    :goto_2b
    const/16 v0, 0x3f

    if-ne v1, v11, :cond_4d

    .line 139
    if-eqz p3, :cond_49

    .line 140
    sub-int v2, v1, v14

    if-le v2, v0, :cond_3a

    .line 141
    sget-object v0, Landroid/icu/text/IDNA$Error;->LABEL_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 144
    :cond_3a
    if-nez p2, :cond_49

    const/16 v0, 0xfe

    if-lt v1, v0, :cond_49

    if-gt v1, v0, :cond_44

    if-ge v14, v1, :cond_49

    .line 145
    :cond_44
    sget-object v0, Landroid/icu/text/IDNA$Error;->DOMAIN_NAME_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->addError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 148
    :cond_49
    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->promoteAndResetLabelErrors(Landroid/icu/text/IDNA$Info;)V

    .line 149
    return-object v9

    .line 151
    :cond_4d
    invoke-interface {v8, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 152
    .local v2, "c":C
    const/16 v3, 0x7f

    if-le v2, v3, :cond_56

    .line 153
    goto :goto_69

    .line 155
    :cond_56
    sget-object v3, Landroid/icu/impl/UTS46;->asciiData:[B

    aget-byte v3, v3, v2

    .line 156
    .local v3, "cData":I
    if-lez v3, :cond_64

    .line 157
    add-int/lit8 v0, v2, 0x20

    int-to-char v0, v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_f2

    .line 158
    :cond_64
    if-gez v3, :cond_6b

    if-eqz v13, :cond_6b

    .line 159
    nop

    .line 193
    .end local v2    # "c":C
    .end local v3    # "cData":I
    :goto_69
    move v15, v1

    goto :goto_a4

    .line 161
    .restart local v2    # "c":C
    .restart local v3    # "cData":I
    :cond_6b
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 162
    const/16 v4, 0x2e

    const/16 v5, 0x2d

    if-ne v2, v5, :cond_9d

    .line 163
    add-int/lit8 v0, v14, 0x3

    if-ne v1, v0, :cond_84

    add-int/lit8 v0, v1, -0x1

    invoke-interface {v8, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, v5, :cond_84

    .line 165
    add-int/lit8 v1, v1, 0x1

    .line 166
    move v15, v1

    goto :goto_a4

    .line 168
    :cond_84
    if-ne v1, v14, :cond_8b

    .line 170
    sget-object v0, Landroid/icu/text/IDNA$Error;->LEADING_HYPHEN:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 172
    :cond_8b
    add-int/lit8 v0, v1, 0x1

    if-eq v0, v11, :cond_97

    add-int/lit8 v0, v1, 0x1

    invoke-interface {v8, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, v4, :cond_f2

    .line 174
    :cond_97
    sget-object v0, Landroid/icu/text/IDNA$Error;->TRAILING_HYPHEN:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    goto :goto_f2

    .line 176
    :cond_9d
    if-ne v2, v4, :cond_f2

    .line 177
    if-eqz p2, :cond_da

    .line 179
    add-int/lit8 v1, v1, 0x1

    .line 180
    move v15, v1

    .line 193
    .end local v1    # "i":I
    .end local v2    # "c":C
    .end local v3    # "cData":I
    .local v15, "i":I
    :goto_a4
    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->promoteAndResetLabelErrors(Landroid/icu/text/IDNA$Info;)V

    .line 194
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v14

    move v3, v15

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Landroid/icu/impl/UTS46;->processUnicode(Ljava/lang/CharSequence;IIZZLjava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;

    .line 195
    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->isBiDi(Landroid/icu/text/IDNA$Info;)Z

    move-result v0

    if-eqz v0, :cond_d9

    sget-object v0, Landroid/icu/impl/UTS46;->severeErrors:Ljava/util/EnumSet;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->hasCertainErrors(Landroid/icu/text/IDNA$Info;Ljava/util/EnumSet;)Z

    move-result v0

    if-nez v0, :cond_d9

    .line 196
    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->isOkBiDi(Landroid/icu/text/IDNA$Info;)Z

    move-result v0

    if-eqz v0, :cond_d4

    if-lez v14, :cond_d9

    invoke-static {v9, v14}, Landroid/icu/impl/UTS46;->isASCIIOkBiDi(Ljava/lang/CharSequence;I)Z

    move-result v0

    if-nez v0, :cond_d9

    .line 198
    :cond_d4
    sget-object v0, Landroid/icu/text/IDNA$Error;->BIDI:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->addError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 200
    :cond_d9
    return-object v9

    .line 182
    .end local v15    # "i":I
    .restart local v1    # "i":I
    .restart local v2    # "c":C
    .restart local v3    # "cData":I
    :cond_da
    if-ne v1, v14, :cond_e1

    .line 183
    sget-object v4, Landroid/icu/text/IDNA$Error;->EMPTY_LABEL:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v4}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 185
    :cond_e1
    if-eqz p3, :cond_ec

    sub-int v4, v1, v14

    if-le v4, v0, :cond_ec

    .line 186
    sget-object v0, Landroid/icu/text/IDNA$Error;->LABEL_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {v10, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 188
    :cond_ec
    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->promoteAndResetLabelErrors(Landroid/icu/text/IDNA$Info;)V

    .line 189
    add-int/lit8 v0, v1, 0x1

    move v14, v0

    .line 137
    .end local v2    # "c":C
    .end local v3    # "cData":I
    :cond_f2
    :goto_f2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2b

    .line 123
    .end local v1    # "i":I
    .end local v11    # "srcLength":I
    .end local v13    # "disallowNonLDHDot":Z
    .end local v14    # "labelStart":I
    :cond_f6
    move-object/from16 v12, p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private blacklist processLabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I
    .registers 26
    .param p1, "dest"    # Ljava/lang/StringBuilder;
    .param p2, "labelStart"    # I
    .param p3, "labelLength"    # I
    .param p4, "toASCII"    # Z
    .param p5, "info"    # Landroid/icu/text/IDNA$Info;

    .line 329
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v1, p3

    move-object/from16 v9, p5

    move/from16 v10, p2

    .line 330
    .local v10, "destLabelStart":I
    move/from16 v2, p3

    .line 332
    .local v2, "destLabelLength":I
    const/4 v0, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x2d

    const/4 v5, 0x4

    if-lt v1, v5, :cond_81

    .line 333
    invoke-virtual/range {p1 .. p2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    const/16 v11, 0x78

    if-ne v6, v11, :cond_81

    add-int/lit8 v6, p2, 0x1

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    const/16 v11, 0x6e

    if-ne v6, v11, :cond_81

    add-int/lit8 v6, p2, 0x2

    .line 334
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_81

    add-int/lit8 v6, p2, 0x3

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_81

    .line 343
    if-eq v1, v5, :cond_77

    const/4 v6, 0x5

    if-le v1, v6, :cond_44

    add-int v6, p2, v1

    sub-int/2addr v6, v3

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_44

    goto :goto_77

    .line 347
    :cond_44
    const/4 v6, 0x1

    .line 349
    .local v6, "wasPunycode":Z
    add-int/lit8 v11, p2, 0x4

    add-int v12, p2, v1

    :try_start_49
    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-static {v11, v0}, Landroid/icu/impl/Punycode;->decode(Ljava/lang/CharSequence;[Z)Ljava/lang/StringBuilder;

    move-result-object v11
    :try_end_51
    .catch Landroid/icu/text/StringPrepParseException; {:try_start_49 .. :try_end_51} :catch_6c

    .line 353
    .local v11, "fromPunycode":Ljava/lang/StringBuilder;
    nop

    .line 361
    sget-object v12, Landroid/icu/impl/UTS46;->uts46Norm2:Landroid/icu/text/Normalizer2;

    invoke-virtual {v12, v11}, Landroid/icu/text/Normalizer2;->isNormalized(Ljava/lang/CharSequence;)Z

    move-result v12

    .line 362
    .local v12, "isValid":Z
    if-nez v12, :cond_64

    .line 363
    sget-object v0, Landroid/icu/text/IDNA$Error;->INVALID_ACE_LABEL:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 364
    invoke-direct/range {p0 .. p5}, Landroid/icu/impl/UTS46;->markBadACELabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I

    move-result v0

    return v0

    .line 366
    :cond_64
    move-object v13, v11

    .line 367
    .local v13, "labelString":Ljava/lang/StringBuilder;
    const/4 v14, 0x0

    .line 368
    .end local p2    # "labelStart":I
    .local v14, "labelStart":I
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    .line 369
    .end local v12    # "isValid":Z
    .end local p3    # "labelLength":I
    .local v1, "labelLength":I
    move v11, v6

    goto :goto_87

    .line 350
    .end local v1    # "labelLength":I
    .end local v11    # "fromPunycode":Ljava/lang/StringBuilder;
    .end local v13    # "labelString":Ljava/lang/StringBuilder;
    .end local v14    # "labelStart":I
    .restart local p2    # "labelStart":I
    .restart local p3    # "labelLength":I
    :catch_6c
    move-exception v0

    .line 351
    .local v0, "e":Landroid/icu/text/StringPrepParseException;
    sget-object v3, Landroid/icu/text/IDNA$Error;->PUNYCODE:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v3}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 352
    invoke-direct/range {p0 .. p5}, Landroid/icu/impl/UTS46;->markBadACELabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I

    move-result v3

    return v3

    .line 344
    .end local v0    # "e":Landroid/icu/text/StringPrepParseException;
    .end local v6    # "wasPunycode":Z
    :cond_77
    :goto_77
    sget-object v0, Landroid/icu/text/IDNA$Error;->INVALID_ACE_LABEL:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 345
    invoke-direct/range {p0 .. p5}, Landroid/icu/impl/UTS46;->markBadACELabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I

    move-result v0

    return v0

    .line 370
    :cond_81
    const/4 v6, 0x0

    .line 371
    .restart local v6    # "wasPunycode":Z
    move-object/from16 v13, p1

    move/from16 v14, p2

    move v11, v6

    .line 374
    .end local v6    # "wasPunycode":Z
    .end local p2    # "labelStart":I
    .end local p3    # "labelLength":I
    .restart local v1    # "labelLength":I
    .local v11, "wasPunycode":Z
    .restart local v13    # "labelString":Ljava/lang/StringBuilder;
    .restart local v14    # "labelStart":I
    :goto_87
    if-nez v1, :cond_93

    .line 375
    sget-object v0, Landroid/icu/text/IDNA$Error;->EMPTY_LABEL:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 376
    invoke-static {v8, v10, v2, v13, v1}, Landroid/icu/impl/UTS46;->replaceLabel(Ljava/lang/StringBuilder;IILjava/lang/CharSequence;I)I

    move-result v0

    return v0

    .line 379
    :cond_93
    if-lt v1, v5, :cond_aa

    add-int/lit8 v6, v14, 0x2

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_aa

    add-int/lit8 v6, v14, 0x3

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_aa

    .line 381
    sget-object v6, Landroid/icu/text/IDNA$Error;->HYPHEN_3_4:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v6}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 383
    :cond_aa
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_b5

    .line 385
    sget-object v6, Landroid/icu/text/IDNA$Error;->LEADING_HYPHEN:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v6}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 387
    :cond_b5
    add-int v6, v14, v1

    sub-int/2addr v6, v3

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_c3

    .line 389
    sget-object v4, Landroid/icu/text/IDNA$Error;->TRAILING_HYPHEN:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v4}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 400
    :cond_c3
    move v4, v14

    .line 401
    .local v4, "i":I
    add-int v12, v14, v1

    .line 402
    .local v12, "limit":I
    const/4 v6, 0x0

    .line 404
    .local v6, "oredChars":C
    iget v15, v7, Landroid/icu/impl/UTS46;->options:I

    and-int/lit8 v15, v15, 0x2

    if-eqz v15, :cond_d0

    const/16 v16, 0x1

    goto :goto_d2

    :cond_d0
    const/16 v16, 0x0

    :goto_d2
    move/from16 v15, v16

    .line 406
    .local v15, "disallowNonLDHDot":Z
    :goto_d4
    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    .line 407
    .local v3, "c":C
    const/16 v0, 0x7f

    const v5, 0xfffd

    if-gt v3, v0, :cond_fd

    .line 408
    const/16 v0, 0x2e

    if-ne v3, v0, :cond_ec

    .line 409
    sget-object v0, Landroid/icu/text/IDNA$Error;->LABEL_HAS_DOT:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 410
    invoke-virtual {v13, v4, v5}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_108

    .line 411
    :cond_ec
    if-eqz v15, :cond_108

    sget-object v0, Landroid/icu/impl/UTS46;->asciiData:[B

    aget-byte v0, v0, v3

    if-gez v0, :cond_108

    .line 412
    sget-object v0, Landroid/icu/text/IDNA$Error;->DISALLOWED:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 413
    invoke-virtual {v13, v4, v5}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_108

    .line 416
    :cond_fd
    or-int v0, v6, v3

    int-to-char v0, v0

    .line 417
    .end local v6    # "oredChars":C
    .local v0, "oredChars":C
    if-ne v3, v5, :cond_107

    .line 418
    sget-object v6, Landroid/icu/text/IDNA$Error;->DISALLOWED:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v6}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 421
    :cond_107
    move v6, v0

    .end local v0    # "oredChars":C
    .restart local v6    # "oredChars":C
    :cond_108
    :goto_108
    nop

    .end local v3    # "c":C
    add-int/lit8 v4, v4, 0x1

    .line 422
    if-lt v4, v12, :cond_215

    .line 427
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->codePointAt(I)I

    move-result v3

    .line 428
    .local v3, "c":I
    invoke-static {v3}, Landroid/icu/impl/UTS46;->U_GET_GC_MASK(I)I

    move-result v0

    sget v18, Landroid/icu/impl/UTS46;->U_GC_M_MASK:I

    and-int v0, v0, v18

    if-eqz v0, :cond_137

    .line 429
    sget-object v0, Landroid/icu/text/IDNA$Error;->LEADING_COMBINING_MARK:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 430
    invoke-virtual {v13, v14, v5}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 431
    const v0, 0xffff

    if-le v3, v0, :cond_137

    .line 433
    add-int/lit8 v0, v14, 0x1

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 434
    add-int/lit8 v1, v1, -0x1

    .line 435
    if-ne v13, v8, :cond_135

    .line 436
    add-int/lit8 v2, v2, -0x1

    move v5, v1

    goto :goto_138

    .line 435
    :cond_135
    move v5, v1

    goto :goto_138

    .line 440
    :cond_137
    move v5, v1

    .end local v1    # "labelLength":I
    .local v5, "labelLength":I
    :goto_138
    sget-object v0, Landroid/icu/impl/UTS46;->severeErrors:Ljava/util/EnumSet;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->hasCertainLabelErrors(Landroid/icu/text/IDNA$Info;Ljava/util/EnumSet;)Z

    move-result v0

    if-nez v0, :cond_1e6

    .line 443
    iget v0, v7, Landroid/icu/impl/UTS46;->options:I

    const/16 v17, 0x4

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_157

    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->isBiDi(Landroid/icu/text/IDNA$Info;)Z

    move-result v0

    if-eqz v0, :cond_154

    invoke-static/range {p5 .. p5}, Landroid/icu/impl/UTS46;->isOkBiDi(Landroid/icu/text/IDNA$Info;)Z

    move-result v0

    if-eqz v0, :cond_157

    .line 444
    :cond_154
    invoke-direct {v7, v13, v14, v5, v9}, Landroid/icu/impl/UTS46;->checkLabelBiDi(Ljava/lang/CharSequence;IILandroid/icu/text/IDNA$Info;)V

    .line 446
    :cond_157
    iget v0, v7, Landroid/icu/impl/UTS46;->options:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_16e

    and-int/lit16 v0, v6, 0x200c

    const/16 v1, 0x200c

    if-ne v0, v1, :cond_16e

    .line 447
    invoke-direct {v7, v13, v14, v5}, Landroid/icu/impl/UTS46;->isLabelOkContextJ(Ljava/lang/CharSequence;II)Z

    move-result v0

    if-nez v0, :cond_16e

    .line 449
    sget-object v0, Landroid/icu/text/IDNA$Error;->CONTEXTJ:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 451
    :cond_16e
    iget v0, v7, Landroid/icu/impl/UTS46;->options:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_17b

    const/16 v0, 0xb7

    if-lt v6, v0, :cond_17b

    .line 452
    invoke-direct {v7, v13, v14, v5, v9}, Landroid/icu/impl/UTS46;->checkLabelContextO(Ljava/lang/CharSequence;IILandroid/icu/text/IDNA$Info;)V

    .line 454
    :cond_17b
    if-eqz p4, :cond_1dc

    .line 455
    const/16 v0, 0x3f

    if-eqz v11, :cond_189

    .line 457
    if-le v2, v0, :cond_188

    .line 458
    sget-object v0, Landroid/icu/text/IDNA$Error;->LABEL_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 460
    :cond_188
    return v2

    .line 461
    :cond_189
    const/16 v1, 0x80

    if-lt v6, v1, :cond_1c1

    .line 465
    add-int v1, v14, v5

    :try_start_18f
    invoke-virtual {v13, v14, v1}, Ljava/lang/StringBuilder;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v0, 0x0

    invoke-static {v1, v0}, Landroid/icu/impl/Punycode;->encode(Ljava/lang/CharSequence;[Z)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_198
    .catch Landroid/icu/text/StringPrepParseException; {:try_start_18f .. :try_end_198} :catch_1b8

    .line 468
    .local v0, "punycode":Ljava/lang/StringBuilder;
    nop

    .line 469
    const-string v1, "xn--"

    move/from16 v16, v3

    const/4 v3, 0x0

    .end local v3    # "c":I
    .local v16, "c":I
    invoke-virtual {v0, v3, v1}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 470
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/16 v3, 0x3f

    if-le v1, v3, :cond_1ae

    .line 471
    sget-object v1, Landroid/icu/text/IDNA$Error;->LABEL_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v1}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 473
    :cond_1ae
    nop

    .line 474
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    .line 473
    invoke-static {v8, v10, v2, v0, v1}, Landroid/icu/impl/UTS46;->replaceLabel(Ljava/lang/StringBuilder;IILjava/lang/CharSequence;I)I

    move-result v1

    return v1

    .line 466
    .end local v0    # "punycode":Ljava/lang/StringBuilder;
    .end local v16    # "c":I
    .restart local v3    # "c":I
    :catch_1b8
    move-exception v0

    move/from16 v16, v3

    .line 467
    .end local v3    # "c":I
    .local v0, "e":Landroid/icu/text/StringPrepParseException;
    .restart local v16    # "c":I
    new-instance v1, Landroid/icu/util/ICUException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 477
    .end local v0    # "e":Landroid/icu/text/StringPrepParseException;
    .end local v16    # "c":I
    .restart local v3    # "c":I
    :cond_1c1
    move/from16 v16, v3

    .end local v3    # "c":I
    .restart local v16    # "c":I
    const/16 v0, 0x3f

    if-le v5, v0, :cond_1d4

    .line 478
    sget-object v0, Landroid/icu/text/IDNA$Error;->LABEL_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    move/from16 p2, v2

    move/from16 v18, v4

    move v7, v5

    move/from16 v19, v6

    goto :goto_20e

    .line 477
    :cond_1d4
    move/from16 p2, v2

    move/from16 v18, v4

    move v7, v5

    move/from16 v19, v6

    goto :goto_20e

    .line 454
    .end local v16    # "c":I
    .restart local v3    # "c":I
    :cond_1dc
    move/from16 v16, v3

    .end local v3    # "c":I
    .restart local v16    # "c":I
    move/from16 p2, v2

    move/from16 v18, v4

    move v7, v5

    move/from16 v19, v6

    goto :goto_20e

    .line 485
    .end local v16    # "c":I
    .restart local v3    # "c":I
    :cond_1e6
    move/from16 v16, v3

    .end local v3    # "c":I
    .restart local v16    # "c":I
    if-eqz v11, :cond_207

    .line 486
    sget-object v0, Landroid/icu/text/IDNA$Error;->INVALID_ACE_LABEL:Landroid/icu/text/IDNA$Error;

    invoke-static {v9, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 487
    move-object/from16 v1, p0

    move v3, v2

    .end local v2    # "destLabelLength":I
    .local v3, "destLabelLength":I
    move-object/from16 v2, p1

    move/from16 p2, v3

    .end local v3    # "destLabelLength":I
    .local p2, "destLabelLength":I
    move v3, v10

    move/from16 v18, v4

    .end local v4    # "i":I
    .local v18, "i":I
    move/from16 v4, p2

    move v7, v5

    .end local v5    # "labelLength":I
    .local v7, "labelLength":I
    move/from16 v5, p4

    move/from16 v19, v6

    .end local v6    # "oredChars":C
    .local v19, "oredChars":C
    move-object/from16 v6, p5

    invoke-direct/range {v1 .. v6}, Landroid/icu/impl/UTS46;->markBadACELabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I

    move-result v0

    return v0

    .line 485
    .end local v7    # "labelLength":I
    .end local v18    # "i":I
    .end local v19    # "oredChars":C
    .end local p2    # "destLabelLength":I
    .restart local v2    # "destLabelLength":I
    .restart local v4    # "i":I
    .restart local v5    # "labelLength":I
    .restart local v6    # "oredChars":C
    :cond_207
    move/from16 p2, v2

    move/from16 v18, v4

    move v7, v5

    move/from16 v19, v6

    .line 490
    .end local v2    # "destLabelLength":I
    .end local v4    # "i":I
    .end local v5    # "labelLength":I
    .end local v6    # "oredChars":C
    .restart local v7    # "labelLength":I
    .restart local v18    # "i":I
    .restart local v19    # "oredChars":C
    .restart local p2    # "destLabelLength":I
    :goto_20e
    move/from16 v2, p2

    .end local p2    # "destLabelLength":I
    .restart local v2    # "destLabelLength":I
    invoke-static {v8, v10, v2, v13, v7}, Landroid/icu/impl/UTS46;->replaceLabel(Ljava/lang/StringBuilder;IILjava/lang/CharSequence;I)I

    move-result v0

    return v0

    .line 422
    .end local v7    # "labelLength":I
    .end local v16    # "c":I
    .end local v18    # "i":I
    .end local v19    # "oredChars":C
    .restart local v1    # "labelLength":I
    .restart local v4    # "i":I
    .restart local v6    # "oredChars":C
    :cond_215
    move/from16 v18, v4

    move/from16 v19, v6

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/16 v17, 0x4

    .end local v4    # "i":I
    .end local v6    # "oredChars":C
    .restart local v18    # "i":I
    .restart local v19    # "oredChars":C
    move-object/from16 v7, p0

    move/from16 v5, v17

    goto/16 :goto_d4
.end method

.method private blacklist processUnicode(Ljava/lang/CharSequence;IIZZLjava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;
    .registers 24
    .param p1, "src"    # Ljava/lang/CharSequence;
    .param p2, "labelStart"    # I
    .param p3, "mappingStart"    # I
    .param p4, "isLabel"    # Z
    .param p5, "toASCII"    # Z
    .param p6, "dest"    # Ljava/lang/StringBuilder;
    .param p7, "info"    # Landroid/icu/text/IDNA$Info;

    .line 209
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    move-object/from16 v9, p6

    if-nez v8, :cond_10

    .line 210
    sget-object v0, Landroid/icu/impl/UTS46;->uts46Norm2:Landroid/icu/text/Normalizer2;

    invoke-virtual {v0, v7, v9}, Landroid/icu/text/Normalizer2;->normalize(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    goto :goto_1d

    .line 212
    :cond_10
    sget-object v0, Landroid/icu/impl/UTS46;->uts46Norm2:Landroid/icu/text/Normalizer2;

    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-interface {v7, v8, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v9, v1}, Landroid/icu/text/Normalizer2;->normalizeSecondAndAppend(Ljava/lang/StringBuilder;Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 215
    :goto_1d
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p5, :cond_29

    iget v2, v6, Landroid/icu/impl/UTS46;->options:I

    and-int/lit8 v2, v2, 0x10

    if-nez v2, :cond_30

    move v0, v1

    goto :goto_30

    .line 216
    :cond_29
    iget v2, v6, Landroid/icu/impl/UTS46;->options:I

    and-int/lit8 v2, v2, 0x20

    if-nez v2, :cond_30

    move v0, v1

    :cond_30
    :goto_30
    nop

    .line 217
    .local v0, "doMapDevChars":Z
    invoke-virtual/range {p6 .. p6}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    .line 218
    .local v1, "destLength":I
    move/from16 v2, p2

    move/from16 v10, p2

    move v11, v0

    move v12, v1

    move v13, v2

    .line 219
    .end local v0    # "doMapDevChars":Z
    .end local v1    # "destLength":I
    .end local p2    # "labelStart":I
    .local v10, "labelStart":I
    .local v11, "doMapDevChars":Z
    .local v12, "destLength":I
    .local v13, "labelLimit":I
    :goto_3c
    if-ge v13, v12, :cond_ce

    .line 220
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v14

    .line 221
    .local v14, "c":C
    const/16 v0, 0x2e

    if-ne v14, v0, :cond_64

    if-nez p4, :cond_64

    .line 222
    sub-int v15, v13, v10

    .line 223
    .local v15, "labelLength":I
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move v2, v10

    move v3, v15

    move/from16 v4, p5

    move-object/from16 v5, p7

    invoke-direct/range {v0 .. v5}, Landroid/icu/impl/UTS46;->processLabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I

    move-result v0

    .line 225
    .local v0, "newLength":I
    invoke-static/range {p7 .. p7}, Landroid/icu/impl/UTS46;->promoteAndResetLabelErrors(Landroid/icu/text/IDNA$Info;)V

    .line 226
    sub-int v1, v0, v15

    add-int/2addr v12, v1

    .line 227
    add-int/lit8 v1, v0, 0x1

    add-int/2addr v1, v10

    move v10, v1

    move v13, v1

    .line 228
    goto :goto_3c

    .line 229
    .end local v0    # "newLength":I
    .end local v15    # "labelLength":I
    :cond_64
    const/16 v0, 0xdf

    if-ge v14, v0, :cond_6b

    move-object/from16 v15, p7

    goto :goto_c9

    .line 231
    :cond_6b
    const/16 v1, 0x200d

    if-gt v14, v1, :cond_87

    if-eq v14, v0, :cond_79

    const/16 v0, 0x3c2

    if-eq v14, v0, :cond_79

    const/16 v0, 0x200c

    if-lt v14, v0, :cond_87

    .line 232
    :cond_79
    invoke-static/range {p7 .. p7}, Landroid/icu/impl/UTS46;->setTransitionalDifferent(Landroid/icu/text/IDNA$Info;)V

    .line 233
    if-eqz v11, :cond_84

    .line 234
    invoke-direct {v6, v9, v10, v13}, Landroid/icu/impl/UTS46;->mapDevChars(Ljava/lang/StringBuilder;II)I

    move-result v12

    .line 236
    const/4 v11, 0x0

    .line 238
    goto :goto_3c

    .line 233
    :cond_84
    move-object/from16 v15, p7

    goto :goto_c9

    .line 240
    :cond_87
    invoke-static {v14}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_c7

    .line 241
    invoke-static {v14}, Landroid/icu/impl/Normalizer2Impl$UTF16Plus;->isSurrogateLead(I)Z

    move-result v0

    if-eqz v0, :cond_a7

    add-int/lit8 v0, v13, 0x1

    if-eq v0, v12, :cond_b9

    add-int/lit8 v0, v13, 0x1

    .line 243
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v0

    if-nez v0, :cond_a4

    goto :goto_b9

    :cond_a4
    move-object/from16 v15, p7

    goto :goto_c9

    :cond_a7
    if-eq v13, v10, :cond_b9

    add-int/lit8 v0, v13, -0x1

    .line 245
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v0

    if-nez v0, :cond_b6

    goto :goto_b9

    :cond_b6
    move-object/from16 v15, p7

    goto :goto_c9

    .line 248
    :cond_b9
    :goto_b9
    sget-object v0, Landroid/icu/text/IDNA$Error;->DISALLOWED:Landroid/icu/text/IDNA$Error;

    move-object/from16 v15, p7

    invoke-static {v15, v0}, Landroid/icu/impl/UTS46;->addLabelError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 249
    const v0, 0xfffd

    invoke-virtual {v9, v13, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_c9

    .line 240
    :cond_c7
    move-object/from16 v15, p7

    .line 252
    :goto_c9
    nop

    .end local v14    # "c":C
    add-int/lit8 v13, v13, 0x1

    .line 253
    goto/16 :goto_3c

    .line 257
    :cond_ce
    move-object/from16 v15, p7

    if-eqz v10, :cond_d4

    if-ge v10, v13, :cond_e5

    .line 258
    :cond_d4
    sub-int v3, v13, v10

    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move v2, v10

    move/from16 v4, p5

    move-object/from16 v5, p7

    invoke-direct/range {v0 .. v5}, Landroid/icu/impl/UTS46;->processLabel(Ljava/lang/StringBuilder;IIZLandroid/icu/text/IDNA$Info;)I

    .line 259
    invoke-static/range {p7 .. p7}, Landroid/icu/impl/UTS46;->promoteAndResetLabelErrors(Landroid/icu/text/IDNA$Info;)V

    .line 261
    :cond_e5
    return-object v9
.end method

.method private static blacklist replaceLabel(Ljava/lang/StringBuilder;IILjava/lang/CharSequence;I)I
    .registers 6
    .param p0, "dest"    # Ljava/lang/StringBuilder;
    .param p1, "destLabelStart"    # I
    .param p2, "destLabelLength"    # I
    .param p3, "label"    # Ljava/lang/CharSequence;
    .param p4, "labelLength"    # I

    .line 313
    if-eq p3, p0, :cond_b

    .line 314
    add-int v0, p1, p2

    invoke-virtual {p0, p1, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p3}, Ljava/lang/StringBuilder;->insert(ILjava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 318
    :cond_b
    return p4
.end method


# virtual methods
.method public whitelist test-api labelToASCII(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;
    .registers 10
    .param p1, "label"    # Ljava/lang/CharSequence;
    .param p2, "dest"    # Ljava/lang/StringBuilder;
    .param p3, "info"    # Landroid/icu/text/IDNA$Info;

    .line 44
    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/icu/impl/UTS46;->process(Ljava/lang/CharSequence;ZZLjava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api labelToUnicode(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;
    .registers 10
    .param p1, "label"    # Ljava/lang/CharSequence;
    .param p2, "dest"    # Ljava/lang/StringBuilder;
    .param p3, "info"    # Landroid/icu/text/IDNA$Info;

    .line 49
    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/icu/impl/UTS46;->process(Ljava/lang/CharSequence;ZZLjava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api nameToASCII(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;
    .registers 10
    .param p1, "name"    # Ljava/lang/CharSequence;
    .param p2, "dest"    # Ljava/lang/StringBuilder;
    .param p3, "info"    # Landroid/icu/text/IDNA$Info;

    .line 54
    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/icu/impl/UTS46;->process(Ljava/lang/CharSequence;ZZLjava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0xfe

    if-lt v0, v1, :cond_38

    invoke-virtual {p3}, Landroid/icu/text/IDNA$Info;->getErrors()Ljava/util/Set;

    move-result-object v0

    sget-object v2, Landroid/icu/text/IDNA$Error;->DOMAIN_NAME_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 56
    invoke-static {p2}, Landroid/icu/impl/UTS46;->isASCIIString(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 57
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-gt v0, v1, :cond_33

    const/16 v0, 0xfd

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/16 v1, 0x2e

    if-eq v0, v1, :cond_38

    .line 59
    :cond_33
    sget-object v0, Landroid/icu/text/IDNA$Error;->DOMAIN_NAME_TOO_LONG:Landroid/icu/text/IDNA$Error;

    invoke-static {p3, v0}, Landroid/icu/impl/UTS46;->addError(Landroid/icu/text/IDNA$Info;Landroid/icu/text/IDNA$Error;)V

    .line 61
    :cond_38
    return-object p2
.end method

.method public whitelist test-api nameToUnicode(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;
    .registers 10
    .param p1, "name"    # Ljava/lang/CharSequence;
    .param p2, "dest"    # Ljava/lang/StringBuilder;
    .param p3, "info"    # Landroid/icu/text/IDNA$Info;

    .line 66
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/icu/impl/UTS46;->process(Ljava/lang/CharSequence;ZZLjava/lang/StringBuilder;Landroid/icu/text/IDNA$Info;)Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method
