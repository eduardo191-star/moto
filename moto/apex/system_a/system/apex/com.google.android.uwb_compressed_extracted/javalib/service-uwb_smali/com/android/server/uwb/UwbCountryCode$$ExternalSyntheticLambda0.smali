.class public final synthetic Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/location/LocationListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbCountryCode;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbCountryCode;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/UwbCountryCode;

    return-void
.end method


# virtual methods
.method public final onLocationChanged(Landroid/location/Location;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->$r8$lambda$j2efOkFjd2jeRxeWj6ehrGXuW1U(Lcom/android/server/uwb/UwbCountryCode;Landroid/location/Location;)V

    return-void
.end method
