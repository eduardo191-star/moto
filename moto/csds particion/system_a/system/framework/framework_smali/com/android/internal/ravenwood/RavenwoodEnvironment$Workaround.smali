.class public Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;
.super Ljava/lang/Object;
.source "RavenwoodEnvironment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/ravenwood/RavenwoodEnvironment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Workaround"
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    return-void
.end method


# virtual methods
.method public blacklist isTargetSdkAtLeastQ()Z
    .registers 2

    .line 103
    const/4 v0, 0x1

    return v0
.end method
