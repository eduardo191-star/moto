.class public final synthetic Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/util/ArrayMap;


# direct methods
.method public synthetic constructor <init>(Landroid/util/ArrayMap;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda0;->f$0:Landroid/util/ArrayMap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener$$ExternalSyntheticLambda0;->f$0:Landroid/util/ArrayMap;

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lcom/android/server/sdksandbox/proto/Activity$AllowedActivities;

    invoke-static {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->$r8$lambda$69oVyGvY56dMmVbJOPhLZW8I8Q0(Landroid/util/ArrayMap;Ljava/lang/Integer;Lcom/android/server/sdksandbox/proto/Activity$AllowedActivities;)V

    return-void
.end method
