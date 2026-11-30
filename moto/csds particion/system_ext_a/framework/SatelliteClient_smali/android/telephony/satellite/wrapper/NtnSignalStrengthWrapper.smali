.class public final Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;
.super Ljava/lang/Object;
.source "NtnSignalStrengthWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper$NtnSignalStrengthLevel;
    }
.end annotation


# static fields
.field public static final NTN_SIGNAL_STRENGTH_GOOD:I = 0x3

.field public static final NTN_SIGNAL_STRENGTH_GREAT:I = 0x4

.field public static final NTN_SIGNAL_STRENGTH_MODERATE:I = 0x2

.field public static final NTN_SIGNAL_STRENGTH_NONE:I = 0x0

.field public static final NTN_SIGNAL_STRENGTH_POOR:I = 0x1


# instance fields
.field private final mLevel:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "level"    # I

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput p1, p0, Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;->mLevel:I

    .line 61
    return-void
.end method


# virtual methods
.method public getLevel()I
    .registers 2

    .line 65
    iget v0, p0, Landroid/telephony/satellite/wrapper/NtnSignalStrengthWrapper;->mLevel:I

    return v0
.end method
