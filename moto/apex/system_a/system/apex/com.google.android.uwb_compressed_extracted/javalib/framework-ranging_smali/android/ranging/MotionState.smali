.class public final Landroid/ranging/MotionState;
.super Ljava/lang/Object;
.source "MotionState.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/MotionState$Motion;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/MotionState;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist MOTION_LARGE:I = 0x3

.field public static final blacklist MOTION_MODERATE:I = 0x2

.field public static final blacklist MOTION_NOT_DETECTED:I = 0x0

.field public static final blacklist MOTION_SLIGHT:I = 0x1


# instance fields
.field private final blacklist mMotionState:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 127
    new-instance v0, Landroid/ranging/MotionState$1;

    invoke-direct {v0}, Landroid/ranging/MotionState$1;-><init>()V

    sput-object v0, Landroid/ranging/MotionState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 2
    .param p1, "motionState"    # I

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput p1, p0, Landroid/ranging/MotionState;->mMotionState:I

    .line 68
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/MotionState;->mMotionState:I

    .line 72
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/MotionState-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/MotionState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private static blacklist motionStateToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "state"    # I

    .line 113
    packed-switch p0, :pswitch_data_2a

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    .line 117
    :pswitch_1d
    const-string v0, "LARGE"

    goto :goto_28

    .line 116
    :pswitch_20
    const-string v0, "MODERATE"

    goto :goto_28

    .line 115
    :pswitch_23
    const-string v0, "SLIGHT"

    goto :goto_28

    .line 114
    :pswitch_26
    const-string v0, "NOT_DETECTED"

    .line 113
    :goto_28
    return-object v0

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
    .end packed-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 87
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 97
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 98
    return v0

    .line 100
    :cond_4
    instance-of v1, p1, Landroid/ranging/MotionState;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 101
    return v2

    .line 103
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/ranging/MotionState;

    .line 104
    .local v1, "that":Landroid/ranging/MotionState;
    iget v3, p0, Landroid/ranging/MotionState;->mMotionState:I

    iget v4, v1, Landroid/ranging/MotionState;->mMotionState:I

    if-ne v3, v4, :cond_14

    goto :goto_15

    :cond_14
    move v0, v2

    :goto_15
    return v0
.end method

.method public blacklist getMotionState()I
    .registers 2

    .line 82
    iget v0, p0, Landroid/ranging/MotionState;->mMotionState:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 109
    iget v0, p0, Landroid/ranging/MotionState;->mMotionState:I

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MotionState { Motion = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/MotionState;->mMotionState:I

    invoke-static {v1}, Landroid/ranging/MotionState;->motionStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 92
    iget v0, p0, Landroid/ranging/MotionState;->mMotionState:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    return-void
.end method
