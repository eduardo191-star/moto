.class public abstract Lcom/android/server/uwb/secure/SecureFactory;
.super Ljava/lang/Object;
.source "SecureFactory.java"


# direct methods
.method public static makeResponderSecureSession(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;Lcom/android/server/uwb/discovery/Transport;Z)Lcom/android/server/uwb/secure/SecureSession;
    .registers 7

    .line 77
    new-instance v0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;-><init>(Landroid/content/Context;)V

    .line 78
    new-instance p0, Lcom/android/server/uwb/secure/SecureElementChannel;

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/SecureElementChannel;-><init>(Lcom/android/server/uwb/secure/omapi/OmapiConnection;)V

    .line 79
    new-instance v0, Lcom/android/server/uwb/secure/ResponderSecureChannel;

    invoke-direct {v0, p0, p4, p1, p3}, Lcom/android/server/uwb/secure/ResponderSecureChannel;-><init>(Lcom/android/server/uwb/secure/SecureElementChannel;Lcom/android/server/uwb/discovery/Transport;Landroid/os/Looper;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V

    if-eqz p5, :cond_17

    .line 83
    new-instance p0, Lcom/android/server/uwb/secure/ControllerResponderSession;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/uwb/secure/ControllerResponderSession;-><init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V

    return-object p0

    .line 89
    :cond_17
    new-instance p0, Lcom/android/server/uwb/secure/ControleeResponderSession;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/uwb/secure/ControleeResponderSession;-><init>(Landroid/os/Looper;Lcom/android/server/uwb/secure/FiRaSecureChannel;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;)V

    return-object p0
.end method
