.class public Landroid/app/CameraCompatTaskInfo;
.super Ljava/lang/Object;
.source "CameraCompatTaskInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/CameraCompatTaskInfo$FreeformCameraCompatMode;,
        Landroid/app/CameraCompatTaskInfo$CameraCompatControlState;
    }
.end annotation


# static fields
.field public static final blacklist CAMERA_COMPAT_CONTROL_DISMISSED:I = 0x3

.field public static final blacklist CAMERA_COMPAT_CONTROL_HIDDEN:I = 0x0

.field public static final blacklist CAMERA_COMPAT_CONTROL_TREATMENT_APPLIED:I = 0x2

.field public static final blacklist CAMERA_COMPAT_CONTROL_TREATMENT_SUGGESTED:I = 0x1

.field public static final blacklist CAMERA_COMPAT_FREEFORM_LANDSCAPE:I = 0x2

.field public static final blacklist CAMERA_COMPAT_FREEFORM_NONE:I = 0x0

.field public static final blacklist CAMERA_COMPAT_FREEFORM_PORTRAIT:I = 0x1

.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/CameraCompatTaskInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist cameraCompatControlState:I

.field public blacklist freeformCameraCompatMode:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 123
    new-instance v0, Landroid/app/CameraCompatTaskInfo$1;

    invoke-direct {v0}, Landroid/app/CameraCompatTaskInfo$1;-><init>()V

    sput-object v0, Landroid/app/CameraCompatTaskInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    const/4 v0, 0x0

    iput v0, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    .line 107
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "source"    # Landroid/os/Parcel;

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    const/4 v0, 0x0

    iput v0, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    .line 115
    invoke-virtual {p0, p1}, Landroid/app/CameraCompatTaskInfo;->readFromParcel(Landroid/os/Parcel;)V

    .line 116
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/app/CameraCompatTaskInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/app/CameraCompatTaskInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public static blacklist cameraCompatControlStateToString(I)Ljava/lang/String;
    .registers 4
    .param p0, "cameraCompatControlState"    # I

    .line 203
    packed-switch p0, :pswitch_data_2a

    .line 208
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected camera compat control state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 207
    :pswitch_1c
    const-string v0, "dismissed"

    goto :goto_29

    .line 206
    :pswitch_1f
    const-string/jumbo v0, "treatment-applied"

    goto :goto_29

    .line 205
    :pswitch_23
    const-string/jumbo v0, "treatment-suggested"

    goto :goto_29

    .line 204
    :pswitch_27
    const-string v0, "hidden"

    .line 203
    :goto_29
    return-object v0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_27
        :pswitch_23
        :pswitch_1f
        :pswitch_1c
    .end packed-switch
.end method

.method static blacklist create()Landroid/app/CameraCompatTaskInfo;
    .registers 1

    .line 111
    new-instance v0, Landroid/app/CameraCompatTaskInfo;

    invoke-direct {v0}, Landroid/app/CameraCompatTaskInfo;-><init>()V

    return-object v0
.end method

.method public static blacklist freeformCameraCompatModeToString(I)Ljava/lang/String;
    .registers 4
    .param p0, "freeformCameraCompatMode"    # I

    .line 217
    packed-switch p0, :pswitch_data_28

    .line 221
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected camera compat mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 220
    :pswitch_1c
    const-string/jumbo v0, "landscape"

    goto :goto_26

    .line 219
    :pswitch_20
    const-string/jumbo v0, "portrait"

    goto :goto_26

    .line 218
    :pswitch_24
    const-string v0, "inactive"

    .line 217
    :goto_26
    return-object v0

    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_24
        :pswitch_20
        :pswitch_1c
    .end packed-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 120
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist equalsForCompatUi(Landroid/app/CameraCompatTaskInfo;)Z
    .registers 5
    .param p1, "that"    # Landroid/app/CameraCompatTaskInfo;

    .line 183
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 184
    return v0

    .line 186
    :cond_4
    iget v1, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    iget v2, p1, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    if-ne v1, v2, :cond_11

    iget v1, p0, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatMode:I

    iget v2, p1, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatMode:I

    if-ne v1, v2, :cond_11

    const/4 v0, 0x1

    :cond_11
    return v0
.end method

.method public blacklist equalsForTaskOrganizer(Landroid/app/CameraCompatTaskInfo;)Z
    .registers 5
    .param p1, "that"    # Landroid/app/CameraCompatTaskInfo;

    .line 173
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 174
    return v0

    .line 176
    :cond_4
    iget v1, p0, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatMode:I

    iget v2, p1, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatMode:I

    if-ne v1, v2, :cond_b

    const/4 v0, 0x1

    :cond_b
    return v0
.end method

.method public blacklist hasCameraCompatControl()Z
    .registers 3

    .line 157
    iget v0, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    if-eqz v0, :cond_b

    iget v0, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public blacklist hasCameraCompatUI()Z
    .registers 2

    .line 165
    invoke-virtual {p0}, Landroid/app/CameraCompatTaskInfo;->hasCameraCompatControl()Z

    move-result v0

    return v0
.end method

.method blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "source"    # Landroid/os/Parcel;

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatMode:I

    .line 142
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CameraCompatTaskInfo { cameraCompatControlState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    .line 193
    invoke-static {v1}, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " freeformCameraCompatMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatMode:I

    .line 195
    invoke-static {v1}, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatModeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 192
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 149
    iget v0, p0, Landroid/app/CameraCompatTaskInfo;->cameraCompatControlState:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    iget v0, p0, Landroid/app/CameraCompatTaskInfo;->freeformCameraCompatMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 151
    return-void
.end method
