.class public Lcom/mediatek/boostfwk/BoostFwkManager;
.super Ljava/lang/Object;
.source "BoostFwkManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/BoostFwkManager$ViewEvent;,
        Lcom/mediatek/boostfwk/BoostFwkManager$RefreshRate;,
        Lcom/mediatek/boostfwk/BoostFwkManager$IME;,
        Lcom/mediatek/boostfwk/BoostFwkManager$Message;,
        Lcom/mediatek/boostfwk/BoostFwkManager$Launch;,
        Lcom/mediatek/boostfwk/BoostFwkManager$Draw;,
        Lcom/mediatek/boostfwk/BoostFwkManager$Scroll;
    }
.end annotation


# static fields
.field public static final blacklist BOOST_BEGIN:I = 0x0

.field public static final blacklist BOOST_END:I = 0x1

.field public static final blacklist UX_FRAME:I = 0x2

.field public static final blacklist UX_IME:I = 0x5

.field public static final blacklist UX_LAUNCH:I = 0x3

.field public static final blacklist UX_MSG:I = 0x4

.field public static final blacklist UX_REFRESHRATE:I = 0x6

.field public static final blacklist UX_SCROLL:I = 0x1

.field public static final blacklist UX_VIEWEVENT:I = 0x7


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V
    .registers 2
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 115
    return-void
.end method

.method public varargs blacklist perfHint([Lcom/mediatek/boostfwk/scenario/BasicScenario;)V
    .registers 2
    .param p1, "scenarios"    # [Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 124
    return-void
.end method
