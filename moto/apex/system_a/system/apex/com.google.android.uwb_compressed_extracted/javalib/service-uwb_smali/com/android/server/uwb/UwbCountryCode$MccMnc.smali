.class Lcom/android/server/uwb/UwbCountryCode$MccMnc;
.super Ljava/lang/Object;
.source "UwbCountryCode.java"


# instance fields
.field private final mMcc:I

.field private final mMnc:I


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbCountryCode;II)V
    .registers 4

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 199
    iput p2, p0, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->mMcc:I

    .line 200
    iput p3, p0, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->mMnc:I

    return-void
.end method


# virtual methods
.method public getMcc()I
    .registers 1

    .line 203
    iget p0, p0, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->mMcc:I

    return p0
.end method

.method public getMnc()I
    .registers 1

    .line 206
    iget p0, p0, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->mMnc:I

    return p0
.end method
