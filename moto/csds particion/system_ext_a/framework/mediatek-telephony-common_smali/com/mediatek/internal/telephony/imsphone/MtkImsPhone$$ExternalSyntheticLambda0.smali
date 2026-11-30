.class public final synthetic Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/internal/telephony/imsphone/ImsPhone$ImsManagerFactory;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final blacklist create(Landroid/content/Context;I)Lcom/android/ims/ImsManager;
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object p1

    return-object p1
.end method
