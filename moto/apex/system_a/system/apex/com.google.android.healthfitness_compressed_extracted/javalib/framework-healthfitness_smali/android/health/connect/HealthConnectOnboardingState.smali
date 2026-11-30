.class public Landroid/health/connect/HealthConnectOnboardingState;
.super Ljava/lang/Object;
.source "HealthConnectOnboardingState.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/HealthConnectOnboardingState$OnboardingState;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/HealthConnectOnboardingState;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist ONBOARDING_BANNER_STATE_HIDE:I = 0x2

.field public static final blacklist ONBOARDING_BANNER_STATE_ONE_APP_CONNECTED:I = 0x1

.field public static final blacklist ONBOARDING_BANNER_STATE_ZERO_APPS_CONNECTED:I


# instance fields
.field private final blacklist mOnboardingState:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 100
    new-instance v0, Landroid/health/connect/HealthConnectOnboardingState$1;

    invoke-direct {v0}, Landroid/health/connect/HealthConnectOnboardingState$1;-><init>()V

    sput-object v0, Landroid/health/connect/HealthConnectOnboardingState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 2
    .param p1, "onboardingState"    # I

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput p1, p0, Landroid/health/connect/HealthConnectOnboardingState;->mOnboardingState:I

    .line 97
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/HealthConnectOnboardingState;->mOnboardingState:I

    .line 125
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/HealthConnectOnboardingState-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/HealthConnectOnboardingState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 115
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getOnboardingState()I
    .registers 2

    .line 91
    iget v0, p0, Landroid/health/connect/HealthConnectOnboardingState;->mOnboardingState:I

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 120
    iget v0, p0, Landroid/health/connect/HealthConnectOnboardingState;->mOnboardingState:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    return-void
.end method
