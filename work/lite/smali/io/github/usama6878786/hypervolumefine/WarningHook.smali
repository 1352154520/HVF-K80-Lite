.class public final synthetic Lio/github/usama6878786/hypervolumefine/WarningHook;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


.field public csd:Ljava/lang/reflect/Field;
.field public final synthetic f$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;


# direct methods
.method public synthetic constructor <init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/WarningHook;->f$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    .locals 4
    invoke-interface {p1},Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;
    move-result-object v0
    :start
    sget-object v1,Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-virtual {v1,v0},Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1,:end
    const/4 v1,0
    invoke-interface {p1,v1},Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1,Ljava/lang/Integer;
    invoke-virtual {v1},Ljava/lang/Integer;->intValue()I
    move-result v1
    const/4 v2,3
    if-ne v1,v2,:end
    invoke-interface {p1},Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;
    move-result-object v1
    iget-object v2,p0,Lio/github/usama6878786/hypervolumefine/WarningHook;->csd:Ljava/lang/reflect/Field;
    invoke-virtual {v2,v1},Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1,Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual {v1},Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result v1
    if-nez v1,:end
    iget-object v1,p0,Lio/github/usama6878786/hypervolumefine/WarningHook;->f$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;
    invoke-virtual {v1},Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->warningEnabled()Z
    move-result v1
    if-nez v1,:end
    sget-object v0,Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :end
    return-object v0
    .catchall {:start .. :end} :exception
    :exception
    move-exception v1
    return-object v0
.end method
