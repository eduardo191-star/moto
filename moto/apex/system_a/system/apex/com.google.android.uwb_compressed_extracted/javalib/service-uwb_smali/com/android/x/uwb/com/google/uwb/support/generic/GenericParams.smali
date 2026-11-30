.class public abstract Lcom/android/x/uwb/com/google/uwb/support/generic/GenericParams;
.super Lcom/android/x/uwb/com/google/uwb/support/base/Params;
.source "GenericParams.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;-><init>()V

    return-void
.end method


# virtual methods
.method public final getProtocolName()Ljava/lang/String;
    .registers 1

    .line 33
    const-string p0, "generic"

    return-object p0
.end method
