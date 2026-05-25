# 📱 Device Access Guide - Robo Learn

> Access your project from any device on the same WiFi network!

---

## 🚀 Quick Start

### **Step 1: Start the Server**

**On Windows:**
```bash
# Using PowerShell
.\start_backend.ps1

# Or using Command Prompt
start_backend.bat

# Or manually
python app.py
```

**On Mac/Linux:**
```bash
bash start_backend.sh
```

### **Step 2: Check Your Local IP**

When the server starts, you'll see output like:
```
🚀 ROBO LEARN - WEBSITE ONLINE & ACCESSIBLE FROM ANY DEVICE
================================================================================

📱 ACCESS YOUR WEBSITE:

🖥️  ON YOUR COMPUTER (Local):
   🏠 Home: http://localhost:5000
   📤 Upload Project: http://localhost:5000/upload-project
   🎨 Projects Gallery: http://localhost:5000/projects-gallery
   📧 Contact: http://localhost:5000/contact-page

📱 FROM MOBILE/TABLET/OTHER COMPUTERS (Same WiFi):
   🏠 Home: http://192.168.x.x:5000
   📤 Upload Project: http://192.168.x.x:5000/upload-project
   🎨 Projects Gallery: http://192.168.x.x:5000/projects-gallery
   📧 Contact: http://192.168.x.x:5000/contact-page
```

**Note the IP address shown (e.g., `192.168.1.100`)** - You'll use this to access from other devices.

---

## 💻 Device Access Methods

### **1️⃣ Windows Computer**

1. Open any web browser (Chrome, Edge, Firefox, etc.)
2. Type in the address bar:
   ```
   http://192.168.x.x:5000
   ```
   (Replace `192.168.x.x` with your actual IP from Step 2)
3. Press Enter ✅

---

### **2️⃣ Mac or Linux Computer**

1. Open Safari, Chrome, or Firefox
2. Type in the address bar:
   ```
   http://192.168.x.x:5000
   ```
3. Press Enter ✅

---

### **3️⃣ iPhone/iPad**

1. Make sure your device is on the **same WiFi** as your computer
2. Open Safari (or any browser)
3. Tap the address bar
4. Type:
   ```
   http://192.168.x.x:5000
   ```
5. Tap "Go" ✅

---

### **4️⃣ Android Phone/Tablet**

1. Connect to the **same WiFi** as your computer
2. Open Chrome, Firefox, or your preferred browser
3. Tap the address bar
4. Type:
   ```
   http://192.168.x.x:5000
   ```
5. Tap the search/go button ✅

---

### **5️⃣ Smart TV / Roku / Apple TV**

1. Open the web browser app on your device
2. Enter the URL:
   ```
   http://192.168.x.x:5000
   ```
3. Navigate and enjoy! ✅

---

## 🔍 Different Pages to Access

Once connected via the IP address, you can visit these pages:

| Page | URL |
|------|-----|
| **Home** | `http://192.168.x.x:5000` |
| **Upload Projects** | `http://192.168.x.x:5000/upload-project` |
| **Projects Gallery** | `http://192.168.x.x:5000/projects-gallery` |
| **Contact Us** | `http://192.168.x.x:5000/contact-page` |
| **Robotics Courses** | `http://192.168.x.x:5000/robotics` |
| **Drone Projects** | `http://192.168.x.x:5000/drone` |

---

## ✅ Troubleshooting

### **Issue: "Cannot connect to the server"**

**Solution 1: Check WiFi Connection**
- Ensure your device is connected to the **same WiFi network** as your computer
- Look for the same WiFi name (SSID) on both devices

**Solution 2: Check if Server is Running**
- Your computer terminal should show "Running on" message
- If not, start the server again: `python app.py`

**Solution 3: Correct IP Address**
- Verify the IP address from the terminal output
- Common formats: `192.168.1.x` or `192.168.0.x` or `10.0.0.x`
- Make sure you didn't mistype any digits

**Solution 4: Firewall Issue**
- Windows: Check if Python is allowed in Windows Defender Firewall
- Mac/Linux: Check firewall settings if having connectivity issues

**Solution 5: Port Already in Use**
- If port 5000 is busy, you can change it in `app.py`:
  ```python
  app.run(debug=True, host='0.0.0.0', port=8000)  # Use 8000 instead
  ```

---

## 🌐 Find Your IP Address Manually

If you want to find your IP address without starting the server:

### **Windows**
1. Open Command Prompt
2. Type: `ipconfig`
3. Look for "IPv4 Address" under your WiFi adapter
4. It will be something like `192.168.1.100`

### **Mac**
1. Open Terminal
2. Type: `ifconfig | grep "inet "`
3. Look for the line without `127.0.0.1`

### **Linux**
1. Open Terminal
2. Type: `hostname -I`
3. Use the first IP address shown

---

## 🔒 Security Notes

⚠️ **WARNING:** This setup shares your website on your **local network only**. 

- ✅ Safe on your home/office WiFi
- ❌ Not accessible from the internet (unless you use additional tools)
- 🔐 No password protection by default

### To Enable Password Protection:
(Optional advanced setup - contact if needed)

---

## 🎯 Testing Checklist

- [ ] Server is running (`python app.py`)
- [ ] IP address noted from terminal
- [ ] Device is on same WiFi network
- [ ] Can access `http://192.168.x.x:5000` from computer
- [ ] Can access from phone/tablet
- [ ] All pages load correctly
- [ ] Upload feature works
- [ ] Contact form functions properly

---

## 📞 Contact & Support

- **Email:** `soumyendubikashgayen@gmail.com`
- **WhatsApp:** `917029709096`
- **Report Issues:** Check the server terminal for error messages

---

**Happy Testing! 🎉**

Test your project across all devices and ensure everything works perfectly before deployment!
