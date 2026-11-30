.class public Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;
.super Ljava/lang/Object;
.source "AnimatedFloatExpression.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;
    }
.end annotation


# static fields
.field public static final blacklist ABS:F

.field public static final blacklist ACOS:F

.field public static final blacklist ADD:F

.field public static final blacklist ASIN:F

.field public static final blacklist ATAN:F

.field public static final blacklist ATAN2:F

.field public static final blacklist CBRT:F

.field public static final blacklist CEIL:F

.field public static final blacklist CLAMP:F

.field public static final blacklist COPY_SIGN:F

.field public static final blacklist COS:F

.field public static final blacklist DEG:F

.field public static final blacklist DIV:F

.field public static final blacklist EXP:F

.field public static final blacklist FLOOR:F

.field private static final blacklist FP_PI:F = 3.1415927f

.field private static final blacklist FP_TO_DEG:F = 0.017453292f

.field private static final blacklist FP_TO_RAD:F = 57.29578f

.field public static final blacklist IFELSE:F

.field public static final blacklist LAST_OP:F = 31.0f

.field public static final blacklist LN:F

.field public static final blacklist LOG:F

.field public static final blacklist MAD:F

.field public static final blacklist MAX:F

.field public static final blacklist MIN:F

.field public static final blacklist MOD:F

.field public static final blacklist MUL:F

.field static final blacklist NO_OF_OPS:[I

.field public static final blacklist OFFSET:I = 0x100

.field public static final blacklist POW:F

.field public static final blacklist RAD:F

.field public static final blacklist ROUND:F

.field public static final blacklist SIGN:F

.field public static final blacklist SIN:F

.field public static final blacklist SQRT:F

.field public static final blacklist SUB:F

.field public static final blacklist TAN:F

.field public static final blacklist VAR1:F

.field public static final blacklist VAR2:F

.field static blacklist sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field blacklist mLocalStack:[F

.field blacklist mOps:[Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;

.field blacklist mStack:[F

.field blacklist mVar:[F


# direct methods
.method public static synthetic blacklist $r8$lambda$0iEaoY6VBWj7L05S7oxooynR5Rc(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$20(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$12Yaczvh4_shkfKtzU3OYDk6dJs(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$9(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$5ICRRiGODhkcPJhBMhLa5Brcu1E(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$18(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$5zGsx7KqO6gcGTS8PTJ2fuU8Urk(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$12(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$AGV-PDys-B7KLK4hX1nltk7u340(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$11(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$GNUrsFqJVQPzg2QIBF1C3K8FLiQ(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$17(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$HbVsW64WF4Yerf5t1Xw54J1IQa8(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$22(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$HlNiWqvINigjEUBu--T3uLrYQe0(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$29(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$IlHmbAb7G0MQ19HOIq5CSp4iZjs(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$14(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$J-qKbpJT25qI1PcGTNwGflXSNv4(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$8(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Kug_eDrFYvAdtCdBuPSUzUAg4vQ(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$13(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$PZ8IfdiiVsvO-IOm-FNIOuhDrRc(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$0(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Q0RY6YEKWo_lvc3JmmGifkU2SW4(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$31(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Rt3Gqgxr-YDMT5L-CkDAJMThwws(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$21(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$S_4RCgu1-IiEjqEX1jAzPgQ1Sy4(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$19(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$UecsYAhwwvQ4QqtvmFuAMGWiuJA(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$25(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$UwOoWsxt2sSLJy4MbMkuYsbiGew(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$4(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$W62TbzubV594HI-Xp_Igm2LxJgc(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$10(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$X5_70z2d7dsuDCWce1d_Pct6AxI(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$7(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$XJ0rAxRrY1yGQpXOUfnKIpiU49k(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$32(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$YWxZ2ef0WTVRjsLxhCQLCOq6B4Q(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$26(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$_crwlMXKNyyK4om1-bk4-b4bIpM(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$27(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$aNjnuk1bUn47HqB5BpGBuRKszk0(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$6(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$eh0noEQwOcxj_630ZZ1hItDuB10(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$24(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$jliZ6PShTpM4iH7WoI6hxbi6iHY(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$1(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$nGDHfBOJtlOOidh1B7tV3QIUSto(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$23(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$ngqgtq74zWUT_bXHgDQctnijmxc(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$16(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$nrQc8GZzlyvtmnpTtDQyPEeBo6g(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$33(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$p8tBIW4RqCqa6WfnbZxKuFdzTNg(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$15(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$rEp9UmBoSIkgv2A8SNqC9x-vXNk(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$2(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$rwzNvgON-pbwtUVqhdFhgOxGHc4(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$3(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$v_zo9gRzRHDKOZyacZkR6d4SB-Q(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$30(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$xUopQ2LJ371n5MjuIQvy9UlI9as(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$28(I)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$xbKwOMIX98Qvy9icPfsQxgADdaw(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->lambda$new$5(I)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 22
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    invoke-direct {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;-><init>()V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    .line 24
    const/16 v0, 0x101

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->ADD:F

    .line 25
    const/16 v0, 0x102

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->SUB:F

    .line 26
    const/16 v0, 0x103

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->MUL:F

    .line 27
    const/16 v0, 0x104

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->DIV:F

    .line 28
    const/16 v0, 0x105

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->MOD:F

    .line 29
    const/16 v0, 0x106

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->MIN:F

    .line 30
    const/16 v0, 0x107

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->MAX:F

    .line 31
    const/16 v0, 0x108

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->POW:F

    .line 32
    const/16 v0, 0x109

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->SQRT:F

    .line 33
    const/16 v0, 0x10a

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->ABS:F

    .line 34
    const/16 v0, 0x10b

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->SIGN:F

    .line 35
    const/16 v0, 0x10c

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->COPY_SIGN:F

    .line 36
    const/16 v0, 0x10d

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->EXP:F

    .line 37
    const/16 v0, 0x10e

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->FLOOR:F

    .line 38
    const/16 v0, 0x10f

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->LOG:F

    .line 39
    const/16 v0, 0x110

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->LN:F

    .line 40
    const/16 v0, 0x111

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->ROUND:F

    .line 41
    const/16 v0, 0x112

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->SIN:F

    .line 42
    const/16 v0, 0x113

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->COS:F

    .line 43
    const/16 v0, 0x114

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->TAN:F

    .line 44
    const/16 v0, 0x115

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->ASIN:F

    .line 45
    const/16 v0, 0x116

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->ACOS:F

    .line 47
    const/16 v0, 0x117

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->ATAN:F

    .line 49
    const/16 v0, 0x118

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->ATAN2:F

    .line 50
    const/16 v0, 0x119

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->MAD:F

    .line 51
    const/16 v0, 0x11a

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->IFELSE:F

    .line 53
    const/16 v0, 0x11b

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v1

    sput v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->CLAMP:F

    .line 54
    const/16 v1, 0x11c

    invoke-static {v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v2

    sput v2, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->CBRT:F

    .line 55
    const/16 v2, 0x11d

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v2

    sput v2, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->DEG:F

    .line 56
    const/16 v2, 0x11e

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v2

    sput v2, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->RAD:F

    .line 57
    const/16 v2, 0x11f

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v2

    sput v2, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->CEIL:F

    .line 63
    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->VAR1:F

    .line 64
    invoke-static {v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->asNan(I)F

    move-result v0

    sput v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->VAR2:F

    .line 301
    const/4 v0, 0x0

    .line 302
    .local v0, "k":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "k":I
    .local v2, "k":I
    const-string v3, "NOP"

    invoke-virtual {v1, v0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 303
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .local v1, "k":I
    const-string v3, "+"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 304
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "-"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 305
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "*"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 306
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "/"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 307
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "%"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 308
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "min"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 309
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "max"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 310
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "pow"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 311
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "sqrt"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 312
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "abs"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 313
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "sign"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 314
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "copySign"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 315
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "exp"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 316
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "floor"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 317
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "log"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 318
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "ln"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 319
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "round"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 320
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "sin"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 321
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "cos"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 322
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "tan"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 323
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "asin"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 324
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "acos"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 325
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "atan"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 326
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "atan2"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 327
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "mad"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 328
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "ifElse"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 329
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "clamp"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 330
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "cbrt"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 331
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "deg"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 332
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "rad"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 333
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "ceil"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 334
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "a[0]"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 335
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "k":I
    .restart local v1    # "k":I
    const-string v3, "a[1]"

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 336
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "k":I
    .restart local v2    # "k":I
    const-string v3, "a[2]"

    invoke-virtual {v0, v1, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    .line 413
    .end local v2    # "k":I
    const/16 v0, 0x23

    new-array v0, v0, [I

    fill-array-data v0, :array_252

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->NO_OF_OPS:[I

    return-void

    nop

    :array_252
    .array-data 4
        -0x1
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x2
        0x3
        0x3
        0x3
        0x1
        0x1
        0x1
        0x1
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public constructor blacklist <init>()V
    .registers 4

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    const/16 v0, 0x80

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mLocalStack:[F

    .line 158
    const/16 v0, 0x23

    new-array v0, v0, [Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v2, v0, v1

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda11;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda22;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda27;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda28;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda29;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda30;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda31;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda32;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda33;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda6;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda7;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda8;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda12;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x15

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda13;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x16

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda14;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x17

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda15;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x18

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda16;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x19

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda17;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda18;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda19;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda20;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda21;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda23;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda24;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x20

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda25;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x21

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$$ExternalSyntheticLambda26;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;)V

    const/16 v2, 0x22

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mOps:[Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;

    return-void
.end method

.method public static blacklist asNan(I)F
    .registers 2
    .param p0, "v"    # I

    .line 439
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    or-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public static blacklist fromNaN(F)I
    .registers 3
    .param p0, "v"    # F

    .line 448
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    .line 449
    .local v0, "b":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    return v1
.end method

.method static blacklist infix(I)Z
    .registers 2
    .param p0, "n"    # I

    .line 430
    const/4 v0, 0x6

    if-lt p0, v0, :cond_e

    const/16 v0, 0x19

    if-eq p0, v0, :cond_e

    const/16 v0, 0x1a

    if-ne p0, v0, :cond_c

    goto :goto_e

    :cond_c
    const/4 v0, 0x0

    goto :goto_f

    :cond_e
    :goto_e
    const/4 v0, 0x1

    :goto_f
    return v0
.end method

.method public static blacklist isMathOperator(F)Z
    .registers 5
    .param p0, "v"    # F

    .line 81
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 82
    invoke-static {p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v0

    .line 83
    .local v0, "pos":I
    const/16 v2, 0x100

    if-le v0, v2, :cond_18

    int-to-float v2, v0

    const v3, 0x438f8000    # 287.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_18

    const/4 v1, 0x1

    :cond_18
    return v1

    .line 85
    .end local v0    # "pos":I
    :cond_19
    return v1
.end method

.method private synthetic blacklist lambda$new$0(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 161
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 162
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$1(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 165
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    sub-float/2addr v2, v3

    aput v2, v0, v1

    .line 166
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$10(I)I
    .registers 4
    .param p1, "sp"    # I

    .line 201
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    aput v1, v0, p1

    .line 202
    return p1
.end method

.method private synthetic blacklist lambda$new$11(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 205
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->copySign(FF)F

    move-result v2

    aput v2, v0, v1

    .line 206
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$12(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 209
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 210
    return p1
.end method

.method private synthetic blacklist lambda$new$13(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 213
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 214
    return p1
.end method

.method private synthetic blacklist lambda$new$14(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 217
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->log10(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 218
    return p1
.end method

.method private synthetic blacklist lambda$new$15(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 221
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->log(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 222
    return p1
.end method

.method private synthetic blacklist lambda$new$16(I)I
    .registers 4
    .param p1, "sp"    # I

    .line 225
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    aput v1, v0, p1

    .line 226
    return p1
.end method

.method private synthetic blacklist lambda$new$17(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 229
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 230
    return p1
.end method

.method private synthetic blacklist lambda$new$18(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 233
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 234
    return p1
.end method

.method private synthetic blacklist lambda$new$19(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 237
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->tan(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 238
    return p1
.end method

.method private synthetic blacklist lambda$new$2(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 169
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    mul-float/2addr v2, v3

    aput v2, v0, v1

    .line 170
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$20(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 241
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 242
    return p1
.end method

.method private synthetic blacklist lambda$new$21(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 245
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->acos(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 246
    return p1
.end method

.method private synthetic blacklist lambda$new$22(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 249
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->atan(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 250
    return p1
.end method

.method private synthetic blacklist lambda$new$23(I)I
    .registers 8
    .param p1, "sp"    # I

    .line 253
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    float-to-double v2, v2

    iget-object v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v4, v4, p1

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v2, v2

    aput v2, v0, v1

    .line 254
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$24(I)I
    .registers 8
    .param p1, "sp"    # I

    .line 257
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x2

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v2, v2, p1

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v4, p1, -0x1

    aget v3, v3, v4

    iget-object v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v5, p1, -0x2

    aget v4, v4, v5

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 258
    add-int/lit8 v0, p1, -0x2

    return v0
.end method

.method private synthetic blacklist lambda$new$25(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 261
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x2

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v2, v2, p1

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_14

    .line 262
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    goto :goto_1a

    :cond_14
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x2

    aget v2, v2, v3

    :goto_1a
    aput v2, v0, v1

    .line 263
    add-int/lit8 v0, p1, -0x2

    return v0
.end method

.method private synthetic blacklist lambda$new$26(I)I
    .registers 7
    .param p1, "sp"    # I

    .line 266
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x2

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x2

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v4, p1, -0x1

    aget v3, v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    aput v2, v0, v1

    .line 268
    add-int/lit8 v0, p1, -0x2

    return v0
.end method

.method private synthetic blacklist lambda$new$27(I)I
    .registers 7
    .param p1, "sp"    # I

    .line 271
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    const-wide v3, 0x3fd5555555555555L    # 0.3333333333333333

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 272
    return p1
.end method

.method private synthetic blacklist lambda$new$28(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 275
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    const v2, 0x42652ee1

    mul-float/2addr v1, v2

    aput v1, v0, p1

    .line 276
    return p1
.end method

.method private synthetic blacklist lambda$new$29(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 279
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    const v2, 0x3c8efa35

    mul-float/2addr v1, v2

    aput v1, v0, p1

    .line 280
    return p1
.end method

.method private synthetic blacklist lambda$new$3(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 173
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    div-float/2addr v2, v3

    aput v2, v0, v1

    .line 174
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$30(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 283
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 284
    return p1
.end method

.method private synthetic blacklist lambda$new$31(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 287
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mVar:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, p1

    .line 288
    return p1
.end method

.method private synthetic blacklist lambda$new$32(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 291
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mVar:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, p1

    .line 292
    return p1
.end method

.method private synthetic blacklist lambda$new$33(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 295
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mVar:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    aput v1, v0, p1

    .line 296
    return p1
.end method

.method private synthetic blacklist lambda$new$4(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 177
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    rem-float/2addr v2, v3

    aput v2, v0, v1

    .line 178
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$5(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 181
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    aput v2, v0, v1

    .line 182
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$6(I)I
    .registers 6
    .param p1, "sp"    # I

    .line 185
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v0, v1

    .line 186
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$7(I)I
    .registers 8
    .param p1, "sp"    # I

    .line 189
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v1, p1, -0x1

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v3, p1, -0x1

    aget v2, v2, v3

    float-to-double v2, v2

    iget-object v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v4, v4, p1

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v2, v2

    aput v2, v0, v1

    .line 190
    add-int/lit8 v0, p1, -0x1

    return v0
.end method

.method private synthetic blacklist lambda$new$8(I)I
    .registers 5
    .param p1, "sp"    # I

    .line 193
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, v0, p1

    .line 194
    return p1
.end method

.method private synthetic blacklist lambda$new$9(I)I
    .registers 4
    .param p1, "sp"    # I

    .line 197
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    aput v1, v0, p1

    .line 198
    return p1
.end method

.method public static blacklist toMathName(F)Ljava/lang/String;
    .registers 3
    .param p0, "f"    # F

    .line 345
    invoke-static {p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v0

    add-int/lit16 v0, v0, -0x100

    .line 346
    .local v0, "id":I
    sget-object v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    invoke-virtual {v1, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method static blacklist toString([FI)Ljava/lang/String;
    .registers 9
    .param p0, "exp"    # [F
    .param p1, "sp"    # I

    .line 379
    array-length v0, p0

    new-array v0, v0, [Ljava/lang/String;

    .line 380
    .local v0, "str":[Ljava/lang/String;
    aget v1, p0, p1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_14b

    .line 381
    aget v1, p0, p1

    invoke-static {v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v1

    add-int/lit16 v1, v1, -0x100

    .line 382
    .local v1, "id":I
    sget-object v2, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->NO_OF_OPS:[I

    aget v2, v2, v1

    const-string v3, ") "

    const-string v4, ")"

    const-string v5, ", "

    const-string v6, "("

    packed-switch v2, :pswitch_data_152

    :pswitch_22
    goto/16 :goto_14b

    .line 398
    :pswitch_24
    invoke-static {v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->infix(I)Z

    move-result v2

    if-eqz v2, :cond_68

    .line 399
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") ? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x2

    .line 400
    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x3

    .line 401
    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 399
    return-object v2

    .line 403
    :cond_68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    invoke-virtual {v3, v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    .line 404
    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x2

    .line 405
    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x3

    .line 406
    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 403
    return-object v2

    .line 388
    :pswitch_ac
    invoke-static {v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->infix(I)Z

    move-result v2

    if-eqz v2, :cond_ea

    .line 389
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v4, p1, 0x1

    invoke-static {p0, v4}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    .line 390
    invoke-virtual {v4, v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v4, p1, 0x2

    .line 391
    invoke-static {p0, v4}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 389
    return-object v2

    .line 393
    :cond_ea
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    invoke-virtual {v3, v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    .line 394
    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x2

    .line 395
    invoke-static {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 393
    return-object v2

    .line 386
    :pswitch_120
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    invoke-virtual {v4, v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v4, p1, 0x1

    invoke-static {p0, v4}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toString([FI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 384
    :pswitch_148
    const-string v2, "nop"

    return-object v2

    .line 410
    .end local v1    # "id":I
    :cond_14b
    :goto_14b
    aget v1, p0, p1

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_152
    .packed-switch -0x1
        :pswitch_148
        :pswitch_22
        :pswitch_120
        :pswitch_ac
        :pswitch_24
    .end packed-switch
.end method

.method public static blacklist toString([F[Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "exp"    # [F
    .param p1, "labels"    # [Ljava/lang/String;

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 357
    .local v0, "s":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p0

    if-ge v1, v2, :cond_45

    .line 358
    aget v2, p0, v1

    .line 359
    .local v2, "v":F
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 360
    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->isMathOperator(F)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 361
    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->toMathName(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3d

    .line 363
    :cond_1f
    const-string v3, "["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 365
    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3d

    .line 368
    :cond_31
    aget-object v3, p1, v1

    if-eqz v3, :cond_3a

    .line 369
    aget-object v3, p1, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    :cond_3a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 373
    :goto_3d
    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    .end local v2    # "v":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 375
    .end local v1    # "i":I
    :cond_45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public varargs blacklist eval([FI[F)F
    .registers 9
    .param p1, "exp"    # [F
    .param p2, "len"    # I
    .param p3, "var"    # [F

    .line 121
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mLocalStack:[F

    invoke-static {p1, v0, v1, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 122
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mLocalStack:[F

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    .line 123
    iput-object p3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mVar:[F

    .line 124
    const/4 v0, -0x1

    .line 125
    .local v0, "sp":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_e
    if-ge v1, p2, :cond_32

    .line 126
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v2, v2, v1

    .line 127
    .local v2, "v":F
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_29

    .line 128
    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mOps:[Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v4

    add-int/lit16 v4, v4, -0x100

    aget-object v3, v3, v4

    invoke-interface {v3, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;->eval(I)I

    move-result v0

    goto :goto_2f

    .line 130
    :cond_29
    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v0, v0, 0x1

    aput v2, v3, v0

    .line 125
    .end local v2    # "v":F
    :goto_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 133
    .end local v1    # "i":I
    :cond_32
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, v0

    return v1
.end method

.method public varargs blacklist eval([F[F)F
    .registers 8
    .param p1, "exp"    # [F
    .param p2, "var"    # [F

    .line 99
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    .line 100
    iput-object p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mVar:[F

    .line 101
    const/4 v0, -0x1

    .line 102
    .local v0, "sp":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    array-length v2, v2

    if-ge v1, v2, :cond_2d

    .line 103
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v2, v2, v1

    .line 104
    .local v2, "v":F
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 105
    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mOps:[Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v4

    add-int/lit16 v4, v4, -0x100

    aget-object v3, v3, v4

    invoke-interface {v3, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;->eval(I)I

    move-result v0

    goto :goto_2a

    .line 107
    :cond_24
    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v0, v0, 0x1

    aput v2, v3, v0

    .line 102
    .end local v2    # "v":F
    :goto_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 110
    .end local v1    # "i":I
    :cond_2d
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, v0

    return v1
.end method

.method public varargs blacklist evalDB([F[F)F
    .registers 11
    .param p1, "exp"    # [F
    .param p2, "var"    # [F

    .line 143
    iput-object p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    .line 144
    iput-object p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mVar:[F

    .line 145
    const/4 v0, -0x1

    .line 146
    .local v0, "sp":I
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_65

    aget v3, p1, v2

    .line 147
    .local v3, "v":F
    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    const-string v5, " "

    if-eqz v4, :cond_46

    .line 148
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->sNames:Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;

    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v7

    add-int/lit16 v7, v7, -0x100

    invoke-virtual {v6, v7}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/IntMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 149
    iget-object v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mOps:[Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;

    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->fromNaN(F)I

    move-result v5

    add-int/lit16 v5, v5, -0x100

    aget-object v4, v4, v5

    invoke-interface {v4, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression$Op;->eval(I)I

    move-result v0

    goto :goto_62

    .line 151
    :cond_46
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 152
    iget-object v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    add-int/lit8 v0, v0, 0x1

    aput v3, v4, v0

    .line 146
    .end local v3    # "v":F
    :goto_62
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 155
    :cond_65
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/AnimatedFloatExpression;->mStack:[F

    aget v1, v1, v0

    return v1
.end method
