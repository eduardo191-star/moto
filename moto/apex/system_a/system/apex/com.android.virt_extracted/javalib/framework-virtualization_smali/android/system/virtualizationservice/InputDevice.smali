.class public final Landroid/system/virtualizationservice/InputDevice;
.super Ljava/lang/Object;
.source "InputDevice.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualizationservice/InputDevice$SingleTouch;,
        Landroid/system/virtualizationservice/InputDevice$EvDev;,
        Landroid/system/virtualizationservice/InputDevice$Keyboard;,
        Landroid/system/virtualizationservice/InputDevice$Mouse;,
        Landroid/system/virtualizationservice/InputDevice$Tag;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/system/virtualizationservice/InputDevice;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist evDev:I = 0x1

.field public static final blacklist keyboard:I = 0x2

.field public static final blacklist mouse:I = 0x3

.field public static final blacklist singleTouch:I


# instance fields
.field private blacklist _tag:I

.field private blacklist _value:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 96
    new-instance v0, Landroid/system/virtualizationservice/InputDevice$1;

    invoke-direct {v0}, Landroid/system/virtualizationservice/InputDevice$1;-><init>()V

    sput-object v0, Landroid/system/virtualizationservice/InputDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const/4 v0, 0x0

    .line 19
    .local v0, "_value":Landroid/system/virtualizationservice/InputDevice$SingleTouch;
    const/4 v1, 0x0

    iput v1, p0, Landroid/system/virtualizationservice/InputDevice;->_tag:I

    .line 20
    iput-object v0, p0, Landroid/system/virtualizationservice/InputDevice;->_value:Ljava/lang/Object;

    .line 21
    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/Object;)V
    .registers 3
    .param p1, "_tag"    # I
    .param p2, "_value"    # Ljava/lang/Object;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Landroid/system/virtualizationservice/InputDevice;->_tag:I

    .line 29
    iput-object p2, p0, Landroid/system/virtualizationservice/InputDevice;->_value:Ljava/lang/Object;

    .line 30
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-virtual {p0, p1}, Landroid/system/virtualizationservice/InputDevice;->readFromParcel(Landroid/os/Parcel;)V

    .line 25
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/system/virtualizationservice/InputDevice-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/system/virtualizationservice/InputDevice;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private blacklist _assertTag(I)V
    .registers 5
    .param p1, "tag"    # I

    .line 182
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getTag()I

    move-result v0

    if-ne v0, p1, :cond_7

    .line 185
    return-void

    .line 183
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad access: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Landroid/system/virtualizationservice/InputDevice;->_tagString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getTag()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/system/virtualizationservice/InputDevice;->_tagString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is available."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist _set(ILjava/lang/Object;)V
    .registers 3
    .param p1, "_tag"    # I
    .param p2, "_value"    # Ljava/lang/Object;

    .line 198
    iput p1, p0, Landroid/system/virtualizationservice/InputDevice;->_tag:I

    .line 199
    iput-object p2, p0, Landroid/system/virtualizationservice/InputDevice;->_value:Ljava/lang/Object;

    .line 200
    return-void
.end method

.method private blacklist _tagString(I)Ljava/lang/String;
    .registers 5
    .param p1, "_tag"    # I

    .line 188
    packed-switch p1, :pswitch_data_28

    .line 194
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown field: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 192
    :pswitch_1c
    const-string v0, "mouse"

    return-object v0

    .line 191
    :pswitch_1f
    const-string v0, "keyboard"

    return-object v0

    .line 190
    :pswitch_22
    const-string v0, "evDev"

    return-object v0

    .line 189
    :pswitch_25
    const-string v0, "singleTouch"

    return-object v0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
    .end packed-switch
.end method

.method private blacklist describeContents(Ljava/lang/Object;)I
    .registers 4
    .param p1, "_v"    # Ljava/lang/Object;

    .line 174
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 175
    :cond_4
    instance-of v1, p1, Landroid/os/Parcelable;

    if-eqz v1, :cond_10

    .line 176
    move-object v0, p1

    check-cast v0, Landroid/os/Parcelable;

    invoke-interface {v0}, Landroid/os/Parcelable;->describeContents()I

    move-result v0

    return v0

    .line 178
    :cond_10
    return v0
.end method

.method public static blacklist evDev(Landroid/system/virtualizationservice/InputDevice$EvDev;)Landroid/system/virtualizationservice/InputDevice;
    .registers 3
    .param p0, "_value"    # Landroid/system/virtualizationservice/InputDevice$EvDev;

    .line 54
    new-instance v0, Landroid/system/virtualizationservice/InputDevice;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Landroid/system/virtualizationservice/InputDevice;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static blacklist keyboard(Landroid/system/virtualizationservice/InputDevice$Keyboard;)Landroid/system/virtualizationservice/InputDevice;
    .registers 3
    .param p0, "_value"    # Landroid/system/virtualizationservice/InputDevice$Keyboard;

    .line 69
    new-instance v0, Landroid/system/virtualizationservice/InputDevice;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Landroid/system/virtualizationservice/InputDevice;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static blacklist mouse(Landroid/system/virtualizationservice/InputDevice$Mouse;)Landroid/system/virtualizationservice/InputDevice;
    .registers 3
    .param p0, "_value"    # Landroid/system/virtualizationservice/InputDevice$Mouse;

    .line 84
    new-instance v0, Landroid/system/virtualizationservice/InputDevice;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Landroid/system/virtualizationservice/InputDevice;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static blacklist singleTouch(Landroid/system/virtualizationservice/InputDevice$SingleTouch;)Landroid/system/virtualizationservice/InputDevice;
    .registers 3
    .param p0, "_value"    # Landroid/system/virtualizationservice/InputDevice$SingleTouch;

    .line 39
    new-instance v0, Landroid/system/virtualizationservice/InputDevice;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Landroid/system/virtualizationservice/InputDevice;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 3

    .line 156
    const/4 v0, 0x0

    .line 157
    .local v0, "_mask":I
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getTag()I

    move-result v1

    packed-switch v1, :pswitch_data_32

    goto :goto_31

    .line 168
    :pswitch_9
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getMouse()Landroid/system/virtualizationservice/InputDevice$Mouse;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/InputDevice;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    goto :goto_31

    .line 165
    :pswitch_13
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getKeyboard()Landroid/system/virtualizationservice/InputDevice$Keyboard;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/InputDevice;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 166
    goto :goto_31

    .line 162
    :pswitch_1d
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getEvDev()Landroid/system/virtualizationservice/InputDevice$EvDev;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/InputDevice;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 163
    goto :goto_31

    .line 159
    :pswitch_27
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getSingleTouch()Landroid/system/virtualizationservice/InputDevice$SingleTouch;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/system/virtualizationservice/InputDevice;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 160
    nop

    .line 171
    :goto_31
    return v0

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_27
        :pswitch_1d
        :pswitch_13
        :pswitch_9
    .end packed-switch
.end method

.method public blacklist getEvDev()Landroid/system/virtualizationservice/InputDevice$EvDev;
    .registers 2

    .line 58
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/system/virtualizationservice/InputDevice;->_assertTag(I)V

    .line 59
    iget-object v0, p0, Landroid/system/virtualizationservice/InputDevice;->_value:Ljava/lang/Object;

    check-cast v0, Landroid/system/virtualizationservice/InputDevice$EvDev;

    return-object v0
.end method

.method public blacklist getKeyboard()Landroid/system/virtualizationservice/InputDevice$Keyboard;
    .registers 2

    .line 73
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/system/virtualizationservice/InputDevice;->_assertTag(I)V

    .line 74
    iget-object v0, p0, Landroid/system/virtualizationservice/InputDevice;->_value:Ljava/lang/Object;

    check-cast v0, Landroid/system/virtualizationservice/InputDevice$Keyboard;

    return-object v0
.end method

.method public blacklist getMouse()Landroid/system/virtualizationservice/InputDevice$Mouse;
    .registers 2

    .line 88
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Landroid/system/virtualizationservice/InputDevice;->_assertTag(I)V

    .line 89
    iget-object v0, p0, Landroid/system/virtualizationservice/InputDevice;->_value:Ljava/lang/Object;

    check-cast v0, Landroid/system/virtualizationservice/InputDevice$Mouse;

    return-object v0
.end method

.method public blacklist getSingleTouch()Landroid/system/virtualizationservice/InputDevice$SingleTouch;
    .registers 2

    .line 43
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/system/virtualizationservice/InputDevice;->_assertTag(I)V

    .line 44
    iget-object v0, p0, Landroid/system/virtualizationservice/InputDevice;->_value:Ljava/lang/Object;

    check-cast v0, Landroid/system/virtualizationservice/InputDevice$SingleTouch;

    return-object v0
.end method

.method public blacklist getTag()I
    .registers 2

    .line 33
    iget v0, p0, Landroid/system/virtualizationservice/InputDevice;->_tag:I

    return v0
.end method

.method public blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 128
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 129
    .local v0, "_aidl_tag":I
    packed-switch v0, :pswitch_data_50

    .line 151
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "union: unknown tag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 147
    :pswitch_20
    sget-object v1, Landroid/system/virtualizationservice/InputDevice$Mouse;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/system/virtualizationservice/InputDevice$Mouse;

    .line 148
    .local v1, "_aidl_value":Landroid/system/virtualizationservice/InputDevice$Mouse;
    invoke-direct {p0, v0, v1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 149
    return-void

    .line 142
    .end local v1    # "_aidl_value":Landroid/system/virtualizationservice/InputDevice$Mouse;
    :pswitch_2c
    sget-object v1, Landroid/system/virtualizationservice/InputDevice$Keyboard;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/system/virtualizationservice/InputDevice$Keyboard;

    .line 143
    .local v1, "_aidl_value":Landroid/system/virtualizationservice/InputDevice$Keyboard;
    invoke-direct {p0, v0, v1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 144
    return-void

    .line 137
    .end local v1    # "_aidl_value":Landroid/system/virtualizationservice/InputDevice$Keyboard;
    :pswitch_38
    sget-object v1, Landroid/system/virtualizationservice/InputDevice$EvDev;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/system/virtualizationservice/InputDevice$EvDev;

    .line 138
    .local v1, "_aidl_value":Landroid/system/virtualizationservice/InputDevice$EvDev;
    invoke-direct {p0, v0, v1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 139
    return-void

    .line 132
    .end local v1    # "_aidl_value":Landroid/system/virtualizationservice/InputDevice$EvDev;
    :pswitch_44
    sget-object v1, Landroid/system/virtualizationservice/InputDevice$SingleTouch;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/system/virtualizationservice/InputDevice$SingleTouch;

    .line 133
    .local v1, "_aidl_value":Landroid/system/virtualizationservice/InputDevice$SingleTouch;
    invoke-direct {p0, v0, v1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 134
    return-void

    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_44
        :pswitch_38
        :pswitch_2c
        :pswitch_20
    .end packed-switch
.end method

.method public blacklist setEvDev(Landroid/system/virtualizationservice/InputDevice$EvDev;)V
    .registers 3
    .param p1, "_value"    # Landroid/system/virtualizationservice/InputDevice$EvDev;

    .line 63
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 64
    return-void
.end method

.method public blacklist setKeyboard(Landroid/system/virtualizationservice/InputDevice$Keyboard;)V
    .registers 3
    .param p1, "_value"    # Landroid/system/virtualizationservice/InputDevice$Keyboard;

    .line 78
    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 79
    return-void
.end method

.method public blacklist setMouse(Landroid/system/virtualizationservice/InputDevice$Mouse;)V
    .registers 3
    .param p1, "_value"    # Landroid/system/virtualizationservice/InputDevice$Mouse;

    .line 93
    const/4 v0, 0x3

    invoke-direct {p0, v0, p1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 94
    return-void
.end method

.method public blacklist setSingleTouch(Landroid/system/virtualizationservice/InputDevice$SingleTouch;)V
    .registers 3
    .param p1, "_value"    # Landroid/system/virtualizationservice/InputDevice$SingleTouch;

    .line 48
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Landroid/system/virtualizationservice/InputDevice;->_set(ILjava/lang/Object;)V

    .line 49
    return-void
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 109
    iget v0, p0, Landroid/system/virtualizationservice/InputDevice;->_tag:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    iget v0, p0, Landroid/system/virtualizationservice/InputDevice;->_tag:I

    packed-switch v0, :pswitch_data_2c

    goto :goto_2b

    .line 121
    :pswitch_b
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getMouse()Landroid/system/virtualizationservice/InputDevice$Mouse;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto :goto_2b

    .line 118
    :pswitch_13
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getKeyboard()Landroid/system/virtualizationservice/InputDevice$Keyboard;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 119
    goto :goto_2b

    .line 115
    :pswitch_1b
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getEvDev()Landroid/system/virtualizationservice/InputDevice$EvDev;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 116
    goto :goto_2b

    .line 112
    :pswitch_23
    invoke-virtual {p0}, Landroid/system/virtualizationservice/InputDevice;->getSingleTouch()Landroid/system/virtualizationservice/InputDevice$SingleTouch;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 113
    nop

    .line 124
    :goto_2b
    return-void

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_23
        :pswitch_1b
        :pswitch_13
        :pswitch_b
    .end packed-switch
.end method
