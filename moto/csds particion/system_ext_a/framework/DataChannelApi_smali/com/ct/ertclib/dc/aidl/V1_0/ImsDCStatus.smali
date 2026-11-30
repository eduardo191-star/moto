.class public final enum Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
.super Ljava/lang/Enum;
.source "ImsDCStatus.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;",
        ">;",
        "Landroid/os/Parcelable;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum DC_STATE_CLOSED:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

.field public static final enum DC_STATE_CLOSING:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

.field public static final enum DC_STATE_CONNECTING:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

.field public static final enum DC_STATE_OPEN:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;


# direct methods
.method private static synthetic $values()[Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    .registers 4

    .line 6
    sget-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_CONNECTING:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    sget-object v1, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_OPEN:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    sget-object v2, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_CLOSING:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    sget-object v3, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_CLOSED:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    filled-new-array {v0, v1, v2, v3}, [Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 10
    new-instance v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    const-string v1, "DC_STATE_CONNECTING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_CONNECTING:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    .line 11
    new-instance v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    const-string v1, "DC_STATE_OPEN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_OPEN:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    .line 12
    new-instance v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    const-string v1, "DC_STATE_CLOSING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_CLOSING:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    .line 13
    new-instance v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    const-string v1, "DC_STATE_CLOSED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->DC_STATE_CLOSED:Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    .line 6
    invoke-static {}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->$values()[Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    move-result-object v0

    sput-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->$VALUES:[Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    .line 19
    new-instance v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus$1;

    invoke-direct {v0}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus$1;-><init>()V

    sput-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInteger(I)Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    .registers 2
    .param p0, "value"    # I

    .line 16
    invoke-static {}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->values()[Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    move-result-object v0

    aget-object v0, v0, p0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 6
    const-class v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    return-object v0
.end method

.method public static values()[Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;
    .registers 1

    .line 6
    sget-object v0, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->$VALUES:[Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    invoke-virtual {v0}, [Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public toInteger()I
    .registers 2

    .line 42
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->ordinal()I

    move-result v0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 38
    invoke-virtual {p0}, Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;->toInteger()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 39
    return-void
.end method
