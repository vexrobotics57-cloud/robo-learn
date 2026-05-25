"""
Generate a public ngrok URL for accessing your Flask app from anywhere
"""

from pyngrok import ngrok
import time

print("\n" + "="*70)
print("🌐 GENERATING PUBLIC LINK WITH NGROK")
print("="*70)

try:
    # Open a tunnel to the Flask server
    public_url = ngrok.connect(5000)
    
    print("\n✅ SUCCESS! Your website is now publicly accessible!\n")
    print("🔗 PUBLIC URL:")
    print(f"   {public_url}\n")
    
    print("📱 Use this link on ANY device, ANY network:")
    print(f"   Phone: {public_url}")
    print(f"   Laptop: {public_url}")
    print(f"   Tablet: {public_url}")
    print(f"   Computer: {public_url}\n")
    
    print("="*70)
    print("⏰ This link will work for 8 hours (or until you stop ngrok)")
    print("📍 Local access still works: http://192.168.0.13:5000")
    print("="*70)
    print("\nKeep this window open! Press Ctrl+C to stop.\n")
    
    # Keep the tunnel open
    ngrok_process = ngrok.get_ngrok_process()
    ngrok_process.proc.wait()
    
except Exception as e:
    print(f"\n❌ Error: {e}")
    print("\nMake sure:")
    print("  1. Flask server is running (python app.py)")
    print("  2. Port 5000 is not blocked")
    print("\nTroubleshooting:")
    print("  - Check if Flask app is running in another terminal")
    print("  - Try restarting the Flask server")
