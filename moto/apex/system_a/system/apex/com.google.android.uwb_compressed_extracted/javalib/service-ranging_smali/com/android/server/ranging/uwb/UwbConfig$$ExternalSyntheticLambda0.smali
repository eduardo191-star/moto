.class public final synthetic Lcom/android/server/ranging/uwb/UwbConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Landroid/ranging/uwb/UwbAddress;

    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->$r8$lambda$Ypt0dcskIvtwcyQm1Q5CoVkQrV8(Landroid/ranging/uwb/UwbAddress;)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p0

    return-object p0
.end method
