package moe.baas.aio;
import android.os.ParcelFileDescriptor;
import android.view.Surface;
import android.view.MotionEvent;

interface ISocketBroker {
    ParcelFileDescriptor openCompanionSocket();
    void ensureCompanion();
    boolean attachCompanionSocket(in ParcelFileDescriptor peer);
    String ping();
    String readProbeState();
    void setPreviewSurface(in Surface surface, IBinder owner);
    boolean touch(in MotionEvent event);
    void attachClient(IBinder owner);
    String preparePreview(boolean createIfMissing);
    String launchPreviewGame(String packageName);
    String currentPreviewPackage(int displayId);
    void stopGame(String packageName);
    String closePreviewGame();
    String gameOptions(String packageName);
    void managedActivityPulse();
    boolean unlockDevice(String pin);
    void beginManagedScreen();
    void endManagedScreen(boolean sleep);
    void awaitGameInput(String packageName);
    String debugRuntimeState(boolean includeFocus);
    void finishManagedScreen();
    boolean lockManagedScreen();
    void writeLocalizeConfig(String packageName, String content);
    String debugStallState();
}
