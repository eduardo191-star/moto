.class public final synthetic Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

.field public final synthetic f$1:Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda0;->f$1:Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda0;->f$1:Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;

    invoke-static {v0, p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->$r8$lambda$zhfx_zWvhMAO-TUZv4YgP33IS7I(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V

    return-void
.end method
