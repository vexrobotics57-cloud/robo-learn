# 🌐 Network Setup & Troubleshooting Guide

## What You Need to Know

### ✅ What Works
- Access from any device on the **same WiFi network**
- Full functionality: Upload, browse, contact form, etc.
- Real-time updates across all devices
- Works with phones, tablets, laptops, Smart TVs

### ❌ What Doesn't Work (Without Extra Tools)
- Access from devices on **different WiFi networks**
- Access from internet (public access) requires deployment
- Access after WiFi is disconnected

---

## 🔧 Setup Requirements

1. **Flask Server Running**
   - Started on your computer: `python app.py`
   - Running on address: `0.0.0.0:5000` (all network interfaces)

2. **Network Connection**
   - All devices on the same WiFi network
   - WiFi name doesn't matter, just same network
   - Ports 5000 needs to be accessible (not blocked by firewall)

3. **Valid IP Address**
   - Format: `xxx.xxx.xxx.xxx` (e.g., `192.168.1.100`)
   - Usually starts with `192.168.x.x` or `10.0.0.x`

---

## 🔍 Find Your Local IP Address

### **Windows - Command Prompt**
```cmd
ipconfig

# Look for section with your WiFi name (WLAN adapter)
# Find "IPv4 Address: 192.168.x.x"
```

### **Windows - PowerShell**
```powershell
Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -like "*WiFi*" -or $_.InterfaceAlias -like "*Ethernet*"}
```

### **Mac - Terminal**
```bash
ifconfig | grep "inet " | grep -v "127.0.0.1"

# OR simpler:
ipconfig getifaddr en0  # WiFi
ipconfig getifaddr en1  # Ethernet
```

### **Linux - Terminal**
```bash
hostname -I
# Shows all IP addresses, use the WiFi one

# OR detailed:
ip addr show
```

---

## 🔐 Network Security

### **Your Home/Office WiFi**
- ✅ Safe - only local devices can connect
- ✅ No internet exposure
- ✅ Default settings are fine

### **Public WiFi (Coffee Shop, etc.)**
- ⚠️ Others on same network could theoretically access it
- 💡 Recommended: Don't use public WiFi for testing
- 💡 Or: Stop the server when done

### **To Enable Password Protection** (Optional)
```python
# In app.py, you can add authentication:
# (Contact if you need this set up)
```

---

## 🛠️ Advanced Troubleshooting

### **Issue: "Address already in use"**
Someone else is using port 5000. Solution:

```python
# In app.py, change:
app.run(debug=True, host='0.0.0.0', port=5000)

# To:
app.run(debug=True, host='0.0.0.0', port=8000)

# Then access via: http://192.168.x.x:8000
```

### **Issue: Firewall Blocking**

**Windows Defender:**
1. Open "Windows Defender Firewall"
2. Click "Allow an app through firewall"
3. Find "Python" and check both "Private" and "Public"
4. Click "OK"

**Mac Firewall:**
1. System Preferences → Security & Privacy → Firewall Options
2. Add Python to exceptions (if needed)

**Linux:**
```bash
# If using UFW:
sudo ufw allow 5000
```

### **Issue: Device Can't Find Server**

Checklist:
- [ ] Server is running (terminal shows "Running on...")
- [ ] IP address is correct (check with `ipconfig`)
- [ ] Device on same WiFi (check network name)
- [ ] Full URL: `http://192.168.x.x:5000` (with http://)
- [ ] Port number 5000 is included
- [ ] No extra spaces or typos in URL

### **Issue: Some Pages Don't Load**

Check browser console for errors:
1. Right-click → Inspect (or F12)
2. Go to Console tab
3. Look for red error messages
4. Take screenshot and contact support

---

## 📊 Network Diagram

```
┌─────────────────────────────────────────┐
│         YOUR WiFi NETWORK               │
│  (Same WiFi = Connected)                │
└─────────────────────────────────────────┘
        │         │         │
        ↓         ↓         ↓
    ┌────────┐ ┌────────┐ ┌────────┐
    │Laptop  │ │Phone   │ │Tablet  │
    │192.xxx │ │192.xxx │ │192.xxx │
    └────────┘ └────────┘ └────────┘
        ↓         ↓         ↓
        └────────→ http://192.168.x.x:5000 ←────────┘
                            │
                            ↓
                  ┌──────────────────────┐
                  │ Your Computer (Server)
                  │ Flask App Running    │
                  │ 192.168.x.x:5000     │
                  └──────────────────────┘
```

---

## ✅ Testing Checklist

- [ ] Server started with `python app.py`
- [ ] Terminal shows "Running on..." message
- [ ] IP address copied from terminal
- [ ] All devices connected to same WiFi
- [ ] Tested on phone: Can load home page ✅
- [ ] Tested upload feature
- [ ] Tested contact form
- [ ] Tested all menu links
- [ ] Checked on tablet/other device
- [ ] Firewall is not blocking (if issues)

---

## 🚀 For Public Access (Beyond Local Network)

If you want to access from anywhere (not just local WiFi):

**Option 1: Deploy to Cloud**
- Services: Heroku, Render, Railway, PythonAnywhere
- Pro: Professional hosting
- Con: Requires setup

**Option 2: Use ngrok Tunnel** (Temporary)
```bash
pip install ngrok
python -m ngrok.main http 5000
# Get a public URL, valid for 2 hours
```

**Option 3: Port Forwarding**
- Requires router configuration
- Not recommended for beginners
- Poses security risks

---

## 📞 Need Help?

**Contact Information:**
- 📧 Email: soumyendubikashgayen@gmail.com
- 💬 WhatsApp: 917029709096

**Include in your message:**
- Operating system (Windows/Mac/Linux)
- Device type (Phone/Tablet/Laptop)
- Error message (screenshot)
- Steps you've already tried

---

**Happy Testing! 🎉**

Your Robo Learn project is now accessible from any device on your network!
