.class public final Landroid/hardware/input/VirtualStylusMotionEvent;
.super Ljava/lang/Object;
.source "VirtualStylusMotionEvent.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/input/VirtualStylusMotionEvent$Builder;,
        Landroid/hardware/input/VirtualStylusMotionEvent$Action;,
        Landroid/hardware/input/VirtualStylusMotionEvent$ToolType;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_DOWN:I = 0x0

.field public static final whitelist ACTION_MOVE:I = 0x2

.field public static final blacklist ACTION_UNKNOWN:I = -0x1

.field public static final whitelist ACTION_UP:I = 0x1

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/hardware/input/VirtualStylusMotionEvent;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist PRESSURE_MAX:I = 0xff

.field private static final blacklist PRESSURE_MIN:I = 0x0

.field private static final blacklist TILT_MAX:I = 0x5a

.field private static final blacklist TILT_MIN:I = -0x5a

.field public static final whitelist TOOL_TYPE_ERASER:I = 0x4

.field public static final whitelist TOOL_TYPE_STYLUS:I = 0x2

.field public static final blacklist TOOL_TYPE_UNKNOWN:I


# instance fields
.field private final blacklist mAction:I

.field private final blacklist mEventTimeNanos:J

.field private final blacklist mPressure:I

.field private final blacklist mTiltX:I

.field private final blacklist mTiltY:I

.field private final blacklist mToolType:I

.field private final blacklist mX:I

.field private final blacklist mY:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 402
    new-instance v0, Landroid/hardware/input/VirtualStylusMotionEvent$1;

    invoke-direct {v0}, Landroid/hardware/input/VirtualStylusMotionEvent$1;-><init>()V

    sput-object v0, Landroid/hardware/input/VirtualStylusMotionEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(IIIIIIIJ)V
    .registers 10
    .param p1, "toolType"    # I
    .param p2, "action"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "pressure"    # I
    .param p6, "tiltX"    # I
    .param p7, "tiltY"    # I
    .param p8, "eventTimeNanos"    # J

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput p1, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mToolType:I

    .line 100
    iput p2, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mAction:I

    .line 101
    iput p3, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mX:I

    .line 102
    iput p4, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mY:I

    .line 103
    iput p5, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mPressure:I

    .line 104
    iput p6, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltX:I

    .line 105
    iput p7, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltY:I

    .line 106
    iput-wide p8, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mEventTimeNanos:J

    .line 107
    return-void
.end method

.method synthetic constructor blacklist <init>(IIIIIIIJLandroid/hardware/input/VirtualStylusMotionEvent-IA;)V
    .registers 11

    invoke-direct/range {p0 .. p9}, Landroid/hardware/input/VirtualStylusMotionEvent;-><init>(IIIIIIIJ)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mToolType:I

    .line 111
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mAction:I

    .line 112
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mX:I

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mY:I

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mPressure:I

    .line 115
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltX:I

    .line 116
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltY:I

    .line 117
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mEventTimeNanos:J

    .line 118
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/hardware/input/VirtualStylusMotionEvent-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/hardware/input/VirtualStylusMotionEvent;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 134
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getAction()I
    .registers 2

    .line 150
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mAction:I

    return v0
.end method

.method public whitelist getEventTimeNanos()J
    .registers 3

    .line 206
    iget-wide v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mEventTimeNanos:J

    return-wide v0
.end method

.method public whitelist getPressure()I
    .registers 2

    .line 172
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mPressure:I

    return v0
.end method

.method public whitelist getTiltX()I
    .registers 2

    .line 184
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltX:I

    return v0
.end method

.method public whitelist getTiltY()I
    .registers 2

    .line 196
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltY:I

    return v0
.end method

.method public whitelist getToolType()I
    .registers 2

    .line 142
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mToolType:I

    return v0
.end method

.method public whitelist getX()I
    .registers 2

    .line 157
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mX:I

    return v0
.end method

.method public whitelist getY()I
    .registers 2

    .line 164
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mY:I

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 122
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mToolType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mAction:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 124
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mX:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mY:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 126
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mPressure:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 127
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltX:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    iget v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mTiltY:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    iget-wide v0, p0, Landroid/hardware/input/VirtualStylusMotionEvent;->mEventTimeNanos:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 130
    return-void
.end method
