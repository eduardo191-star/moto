.class public Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;
.super Ljava/lang/Object;
.source "RequiredParam.java"


# instance fields
.field private mIsSet:Z

.field private mValue:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->mIsSet:Z

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .registers 2

    .line 30
    iget-boolean v0, p0, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->mIsSet:Z

    if-eqz v0, :cond_7

    .line 33
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->mValue:Ljava/lang/Object;

    return-object p0

    .line 31
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Required Parameter not set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isSet()Z
    .registers 1

    .line 37
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->mIsSet:Z

    return p0
.end method

.method public set(Ljava/lang/Object;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->mValue:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 26
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->mIsSet:Z

    return-void
.end method
