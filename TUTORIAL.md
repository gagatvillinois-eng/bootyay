# Jelly OS — build & install tutorial

A minimal Debian-based OS that boots straight into the Jellyfin desktop app
(Jellyfin Media Player) full-screen, with Wi-Fi and Bluetooth menus and no browser.
You build the ISO inside Docker (works on your Mac), flash it to a USB stick, and
install/boot it on the Dell.

---

## A. Build the ISO (on your Mac)

1. Install **Docker Desktop** → https://www.docker.com/products/docker-desktop/  (open it once so it's running).
2. Unzip this folder. Open **Terminal** and `cd` into it:
       cd ~/Downloads/jellyos
3. Build the builder image:
       docker build -t jellyos-builder .
4. Run the build (needs internet; takes 15–40 min; `--privileged` is required because
   live-build creates a disk image):
       docker run --privileged -v "$PWD/out:/build/out" jellyos-builder
5. When it finishes you'll have **out/jellyos.iso**.

If step 4 fails on the Jellyfin-app download, open `config/hooks/normal/0100-jmp.hook.chroot`,
check the current filename at https://github.com/jellyfin/jellyfin-media-player/releases,
fix the URL, and rerun step 4.

---

## B. Flash it to USB

1. Get **balenaEtcher** → https://etcher.balena.io/ (Mac app).
2. Flash **out/jellyos.iso** to a USB stick (8 GB+). This erases the stick.

---

## C. Boot/install on the Dell

1. Insert the USB. Power on and tap the boot menu key (**F12** on most Dells; BIOS setup is **F2**).
2. In BIOS/Setup: **disable Secure Boot**, set boot mode to **UEFI**. Save & exit.
3. Pick the USB from the F12 boot menu. It boots to the Jelly kiosk (the Jellyfin app).
   - This runs it **live** off the USB — nothing on the Dell is touched yet.
4. To install it permanently onto the Dell's drive (ERASES that drive): this live image
   runs from USB by default. Tell me once it boots OK and I'll add a one-click installer
   step — I kept v1 as "boot from USB" so you can test safely before wiping anything.

---

## D. Using it

- **Connect to your Jellyfin server:** on first launch the app asks for your server
  address (e.g. `http://192.168.1.155:8096`) and login.
- **Wi-Fi menu:**  press **Super + W**  (Super = the Windows/⌘ key)
- **Bluetooth menu:** press **Super + B**
- **Rescue terminal:** **Super + Enter**   •   relaunch app: **Super + J**
- Login user if asked: `jelly` / `jelly`.

---

## E. Make it look like Jelly (the Aero glass skin)

The OS runs the app; the Jelly *look* comes from your Jellyfin **server**:
1. On your Jellyfin server: **Dashboard → General → Custom CSS**.
2. Paste the contents of **jelly-theme.css** (in this folder). Save.
3. Every client — including Jelly OS — now has the frosted-glass Aero Jelly look.

---

## F. If something's wrong

First boot of a custom OS often needs a tweak. If it won't boot, shows a black screen,
Wi-Fi sees no adapter, or the app doesn't start:
- From the rescue terminal (Super+Enter, or add `3` then Enter at boot) run:
      journalctl -b --no-pager | tail -n 100
      ip link        # is there a wlan0?
- Send me what you see (a photo of the screen is fine) and I'll fix the config and give
  you an updated build. Most fixes are one line in the sway config or the package list.
