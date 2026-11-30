.class public Lcom/android/server/wifi/hal/WifiChip$Response;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field private mMutable:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

.field private mStatusCode:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 3

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiChip$Response;->mMutable:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/16 p1, 0x9

    .line 130
    iput p1, p0, Lcom/android/server/wifi/hal/WifiChip$Response;->mStatusCode:I

    return-void
.end method


# virtual methods
.method public getStatusCode()I
    .registers 1

    .line 146
    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$Response;->mStatusCode:I

    return p0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 1

    .line 138
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$Response;->mMutable:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    iget-object p0, p0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public setStatusCode(I)V
    .registers 2

    .line 142
    iput p1, p0, Lcom/android/server/wifi/hal/WifiChip$Response;->mStatusCode:I

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .registers 2

    .line 134
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$Response;->mMutable:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    iput-object p1, p0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    return-void
.end method
