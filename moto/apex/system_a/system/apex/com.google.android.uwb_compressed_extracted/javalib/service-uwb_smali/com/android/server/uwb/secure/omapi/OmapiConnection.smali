.class public interface abstract Lcom/android/server/uwb/secure/omapi/OmapiConnection;
.super Ljava/lang/Object;
.source "OmapiConnection.java"


# virtual methods
.method public abstract closeChannel()V
.end method

.method public abstract init(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V
.end method

.method public abstract openChannel()Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
.end method

.method public abstract transmit(Lcom/android/server/uwb/secure/iso7816/CommandApdu;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
.end method
